// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Finite CSP comparison. States numbered from zero. No successful termination
// event. Each side uses the same visible alphabet, determined from both graphs.
type Edge = readonly [number, string, number];
type Graph = readonly Edge[];
type Mode = "T" | "F" | "FD";
type Verdict = {
  trace: string[];
  reason: "trace" | "divergence" | "refusal";
  refused?: string[];
};
const steps = (g: Graph, s: number, e: string) =>
  g.filter(([i, a]) => i === s && a === e).map((t) => t[2]);
function close(g: Graph, start: number[]) {
  const reached = new Set(start);
  for (const s of reached) for (const t of steps(g, s, "tau")) reached.add(t);
  return [...reached].sort((a, b) => a - b);
}
function divergent(g: Graph, states: number[]) {
  return states.some((s) => close(g, steps(g, s, "tau")).includes(s));
}
function check(spec: Graph, impl: Graph, mode: Mode): Verdict | null {
  const alphabet = [...new Set([...spec, ...impl].map((t) => t[1]))].filter(
    (e) => e !== "tau",
  );
  const seen = new Set<string>();
  const todo = [{
    p: close(spec, [0]),
    q: close(impl, [0]),
    trace: [] as string[],
  }];
  while (todo.length) {
    const { p, q, trace } = todo.shift()!;
    const key = JSON.stringify([p, q]);
    if (seen.has(key)) continue;
    seen.add(key);
    // FD saturates every continuation of a specification divergence.
    if (mode === "FD" && divergent(spec, p)) continue;
    if (mode === "FD" && divergent(impl, q)) {
      return { trace, reason: "divergence" };
    }
    if (mode !== "T") {
      for (const s of q) {
        if (steps(impl, s, "tau").length) continue;
        // Stable refusals are downward closed, so test each maximal refusal.
        const refused = alphabet.filter((e) => !steps(impl, s, e).length);
        if (
          !p.some((t) =>
            !steps(spec, t, "tau").length &&
            refused.every((e) => !steps(spec, t, e).length)
          )
        ) {
          return { trace, reason: "refusal", refused };
        }
      }
    }
    for (const e of alphabet) {
      const right = close(impl, q.flatMap((s) => steps(impl, s, e)));
      if (!right.length) continue;
      const left = close(spec, p.flatMap((s) => steps(spec, s, e)));
      const next = [...trace, e];
      if (!left.length) return { trace: next, reason: "trace" };
      todo.push({ p: left, q: right, trace: next });
    }
  }
  return null;
}
const offered: Graph = [[0, "a", 1], [0, "b", 1]];
const committed: Graph = [[0, "tau", 1], [0, "tau", 2], [1, "a", 3], [
  2,
  "b",
  3,
]];
Deno.test("C4: committing to a mailbox arm can introduce stable refusals", () => {
  assertEquals(check(offered, committed, "T"), null);
  assertEquals(check(committed, offered, "T"), null);
  for (const mode of ["F", "FD"] as const) {
    assertEquals(check(committed, offered, mode), null);
    assertEquals(check(offered, committed, mode), {
      trace: [],
      reason: "refusal",
      refused: ["b"],
    });
  }
  // A failure only after an observable prefix must retain that prefix.
  const after = (
    g: Graph,
  ): Graph => [
    [0, "start", 1],
    ...g.map(([s, e, t]): Edge => [s + 1, e, t + 1]),
  ];
  assertEquals(check(after(offered), after(committed), "F"), {
    trace: ["start"],
    reason: "refusal",
    refused: ["start", "b"],
  });
});

const hide = (g: Graph, name: string): Graph =>
  g.map(([s, e, t]) => [s, e === name ? "tau" : e, t]);
Deno.test("C4: a hidden retry cycle adds divergence even when a stable exit exists", () => {
  const once: Graph = [[0, "a", 1]];
  const retry: Graph = [[0, "h", 0], [0, "tau", 1], [1, "a", 2]];
  const hidden = hide(retry, "h");
  assertEquals(check(once, retry, "T"), { trace: ["h"], reason: "trace" });
  for (const mode of ["T", "F"] as const) {
    assertEquals(check(once, hidden, mode), null);
    assertEquals(check(hidden, once, mode), null);
  }
  assertEquals(check(once, hidden, "FD"), { trace: [], reason: "divergence" });
  assertEquals(check(hidden, once, "FD"), null);
  assertEquals(check(hidden, [[0, "b", 0]], "FD"), null);
  assertEquals(check([[0, "a", 0]], [[0, "a", 0]], "FD"), null);
  // A silent cycle need not be a self-loop.
  assert(divergent([[0, "tau", 1], [1, "tau", 0]], [0]));
});

Deno.test("CCS restriction blocks an isolated action but preserves internal synchronization", () => {
  // CCS expansion of h.a.0 in parallel with its complementary prefix ending at 0.
  const expanded: Graph = [
    [0, "h", 1],
    [0, "bar-h", 2],
    [0, "tau", 3],
    [1, "bar-h", 3],
    [1, "a", 4],
    [2, "h", 3],
    [4, "bar-h", 5],
    [3, "a", 5],
  ];
  const restrict = (g: Graph) =>
    g.filter(([, a]) => a !== "h" && a !== "bar-h");
  const alone: Graph = [[0, "h", 1], [1, "a", 2]];
  const stopped: Graph = [];
  assertEquals(check(stopped, restrict(alone), "T"), null);
  assertEquals(check(stopped, hide(alone, "h"), "T"), {
    trace: ["a"],
    reason: "trace",
  });
  assertEquals(check(stopped, restrict(expanded), "T"), {
    trace: ["a"],
    reason: "trace",
  });
});
