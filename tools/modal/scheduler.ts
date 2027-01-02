// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

/** Specialised replay of K7PLScheduler with the two TLA03-FairScheduler
 * fibres. Only FairPerFibre may vary. Each local code is 0 for not yet
 * served, 1 for served at pc 1, 2 for served at pc 0. */
import { evaluate } from "./finite.ts";

type Move = "A" | "B" | "stay";
type Row = Record<Move, number>;

const code = (a: number, b: number) => 3 * a + b;
const tick = (i: number) => i === 1 ? 2 : 1;
export const graph: Row[] = Array.from({ length: 9 }, (_, i) => {
  const a = Math.floor(i / 3), b = i % 3;
  return { A: code(tick(a), b), B: code(a, tick(b)), stay: i };
});

/** Check the complete DOT dump against all enabled actions, including
 * stuttering. Preserve 64-bit TLC fingerprints as strings. Reject drift
 * instead of silently treating a new action as stuttering. */
export function replay(dot: string): Row[] {
  const states = new Map<string, number>();
  const edges: string[][] = [];
  const seen = new Set<number>();
  let initial = 0;
  for (const line of dot.split(/\r?\n/)) {
    if (line.includes(" -> ")) {
      const m = line.match(
        /^(-?\d+) -> (-?\d+) \[(label="RunStep",.*|style="dashed")\];$/,
      );
      if (!m) throw Error("Unexpected transition");
      edges.push(m.slice(1));
      continue;
    }
    if (!/^-?\d+ \[/.test(line)) continue;
    const key = line.split(" ")[0];
    const pc = line.match(/ pc = \(FibreA :> ([01]) @@ FibreB :> ([01])\)/);
    const names = line.match(/ served = \{([^}]*)\}/);
    if (
      !pc || !names || !line.includes("stalled = FALSE") ||
      !line.includes("terminatedAtPc = (FibreA :> 0 @@ FibreB :> 0)") ||
      !line.includes(
        'fibreStatus = (FibreA :> \\"Ready\\" @@ FibreB :> \\"Ready\\")',
      )
    ) {
      throw Error("Unexpected TLA-03 state");
    }
    const served = names[1] ? names[1].split(", ") : [];
    if (served.some((x) => x !== "FibreA" && x !== "FibreB")) {
      throw Error("Unexpected fibre");
    }
    const local = (name: string, bit: string) => {
      if (served.includes(name)) return bit === "1" ? 1 : 2;
      if (bit !== "0") throw Error("Unserved fibre has advanced");
      return 0;
    };
    const i = code(local("FibreA", pc[1]), local("FibreB", pc[2]));
    if (seen.has(i) || states.has(key)) throw Error("Duplicate state");
    if (line.includes("style = filled")) {
      if (i !== 0) throw Error("Invalid initial state");
      initial++;
    }
    seen.add(i);
    states.set(key, i);
  }
  if (initial !== 1 || states.size !== graph.length) {
    throw Error("Incomplete scheduler state space");
  }
  const rows = graph.map(() => ({} as Row));
  for (const [from, to, action] of edges) {
    const i = states.get(from), j = states.get(to);
    if (i === undefined || j === undefined) throw Error("Missing state");
    const label = action.startsWith("style")
      ? "stay"
      : Math.floor(i / 3) !== Math.floor(j / 3)
      ? "A"
      : "B";
    if (graph[i][label] !== j || Object.hasOwn(rows[i], label)) {
      throw Error("Invalid scheduler edge");
    }
    rows[i][label] = j;
  }
  if (rows.some((r) => Object.keys(r).length !== 3)) {
    throw Error("Incomplete action coverage");
  }
  return rows;
}

// RunStep is continuously enabled for both fibres and changes pc, even
// after service. WF_vars thus requires GF RunStep for each fibre. Use
// Duret-Lutz, LTL Translation Improvements in Spot 1.0, levels 0..m.
// Restrict paths to unserved states *after* fixing the enabled classes.
export function check(rows: Row[], obligations: readonly ("A" | "B")[]) {
  const width = obligations.length + 1;
  const states = rows.flatMap((_, i) =>
    Array.from({ length: width }, (_, level) => ({ i, level }))
  );
  const accepting = states.map(({ level }) => level === obligations.length);
  function exists(allowed: (i: number) => boolean) {
    const g = states.map(({ i, level }) =>
      !allowed(i) ? [] : (["A", "B", "stay"] as const).flatMap((move) => {
        const next = rows[i][move];
        const l = level === obligations.length
          ? 0
          : level + Number(move === obligations[level]);
        return allowed(next) ? [next * width + l] : [];
      })
    );
    return evaluate(g, accepting).recurring[0];
  }
  const feasible = exists(() => true);
  if (!feasible) throw Error("No fair behaviour");
  const avoidsA = exists((i) => i < 3), avoidsB = exists((i) => i % 3 === 0);
  return {
    feasible,
    avoidsA,
    avoidsB,
    eventuallyEachServed: !avoidsA && !avoidsB,
  };
}

if (import.meta.main) {
  if (Deno.args.length !== 1) {
    throw Error("Pass a TLC 1.7.4 dot,actionlabels dump");
  }
  const rows = replay(await Deno.readTextFile(Deno.args[0]));
  console.log({
    states: rows.length,
    steps: rows.flatMap(Object.values).length,
    fair: check(rows, ["A", "B"]),
    unrestricted: check(rows, []),
  });
}
