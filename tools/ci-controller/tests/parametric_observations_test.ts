// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Finite experiments, not a typing or security oracle for K7PL.
// C3 Var/Pair and Reynolds 1983 sections 3 and 8. Two different carriers.
const left = [false, true];
const right = ["red", "blue"];
const copy = <T>(x: T) => [x, x] as const;
const uses = (term: "x" | readonly ["x", "x"]): number =>
  term === "x" ? 1 : uses(term[0]) + uses(term[1]);

Deno.test("copy preserves all binary relations here but exceeds a unit budget", () => {
  let checks = 0;
  let rejected = 0;
  for (let mask = 0; mask < 16; mask++) {
    const related = (a: boolean, b: string) =>
      (mask & (1 << (2 * Number(a) + right.indexOf(b)))) !== 0;
    for (const x of left) {
      for (const y of right) {
        if (!related(x, y)) continue;
        const [a, b] = copy(x);
        const [c, d] = copy(y);
        assert(related(a, c) && related(b, d));
        // Replacing a component by an unrelated constant is detectable.
        if (!related(b, "red")) rejected++;
        checks++;
      }
    }
  }
  assertEquals(checks, 32);
  assertEquals(rejected, 8);
  assertEquals(uses(["x", "x"]), 2);
  assert(uses(["x", "x"]) > 1);
});

Deno.test("Algehed and Bernardy: hidden inputs require a constant public boolean", () => {
  // Specialise Theorem 2's client premise to a two-point chain.
  const protectedEq = (level: number, x: boolean, y: boolean) =>
    level > 0 || x === y;
  const accepted: number[] = [];
  for (let table = 0; table < 4; table++) {
    const f = (a: boolean) => Boolean(table & (1 << Number(a)));
    if (
      left.every((x) =>
        left.every((y) =>
          !protectedEq(1, x, y) ||
          protectedEq(0, f(x), f(y))
        )
      )
    ) accepted.push(table);
  }
  assertEquals(accepted, [0, 3]);
});

Deno.test("copying a hidden input does not justify releasing a component", () => {
  const related = (k: number, x: boolean, y: boolean) => k > 0 || x === y;
  const hidden = (x: boolean, y: boolean) =>
    copy(x).every((a, i) => related(1, a, copy(y)[i]));
  const clients = [
    (p: readonly [boolean, boolean]) => p[0],
    (p: readonly [boolean, boolean]) => p[0] === p[1],
  ];
  const releases = clients.map((f) =>
    left.every((x) =>
      left.every((y) => !hidden(x, y) || f(copy(x)) === f(copy(y)))
    )
  );
  assertEquals(releases, [false, true]);
});

type Event = "a" | "b";
type Task = (Event | "silent")[];

// All schedules for two independent singleton writes, or for a causal edge.
function histories(before: boolean): Event[][] {
  const traces: Event[][] = [];
  function visit(done: Event[]) {
    if (done.length === 2) traces.push(done);
    for (const e of ["a", "b"] as const) {
      if (done.includes(e) || (before && e === "b" && !done.includes("a"))) {
        continue;
      }
      visit([...done, e]);
    }
  }
  visit([]);
  return traces;
}

const project = (log: Event[]) =>
  ["a", "b"].map((r) => log.filter((e) => e === r));

Deno.test("independent public writes: equal resource views, distinct durable prefixes", () => {
  const logs = histories(false);
  assertEquals(logs, [["a", "b"], ["b", "a"]]);
  const [ab, ba] = logs;
  assertEquals(project(ab), project(ba));
  assert(ab[0] !== ba[0]);
  assertEquals(histories(true), [ab]);
  // The recorded order distinguishes the two recoveries even when
  // both complete replays finish with both resources set.
  const replay = (log: Event[]) =>
    ["a", "b"].map((k) => log.some((x) => x === k));
  assertEquals(replay(ab), replay(ba));
  assertEquals(replay(ab.slice(0, 1)), [true, false]);
  assertEquals(replay(ba.slice(0, 1)), [false, true]);
});

Deno.test("one secret-blind round-robin policy can expose a hidden delay", () => {
  const run = (secret: boolean, concurrent: boolean) => {
    const tasks: Task[] = [secret ? ["silent", "a"] : ["a"]];
    if (concurrent) tasks.push(["b"]);
    const log: Event[] = [];
    while (tasks.some((t) => t.length)) {
      for (const task of tasks) {
        const e = task.shift();
        if (e && e !== "silent") log.push(e);
      }
    }
    return log;
  };
  assertEquals(run(true, false), run(false, false));
  assertEquals(run(false, true), ["a", "b"]);
  assertEquals(run(true, true), ["b", "a"]);
});

Deno.test("Zdancewic and Myers section 2.4: prefix tolerance is not transitive", () => {
  const changes = (s: number[]) =>
    s.filter((x, i) => i === 0 || x !== s[i - 1]);
  const related = (x: number[], y: number[]) => {
    const a = changes(x), b = changes(y);
    return a.slice(0, b.length).every((v, i) => v === b[i]);
  };
  const common = [0, 1], p = [0, 0, 1, 2], q = [0, 1, 3];
  assert(related(p, common) && related(common, q) && !related(p, q));
});
