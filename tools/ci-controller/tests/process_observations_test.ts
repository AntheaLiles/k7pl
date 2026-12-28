// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Separation tests for observations in C4. No program admission is inferred.
Deno.test("equal final result need not determine the journal or a residual", () => {
  const run = (log: string) => [...log].reduce((_, x) => x, "");
  assertEquals(run("ab"), run("b"));
  // Binary instance of Yadav et al., Prop. 6. The residual observer
  // accepts multisets containing a and b. The empty extension suffices.
  const accepts = (bag: string) => bag.includes("a") && bag.includes("b");
  assert(accepts("ab") && !accepts("b"));
  // Same multiset for ab and ba, but order matters for replay.
  assertEquals([..."ab"].sort(), [..."ba"].sort());
  assert(run("ab") !== run("ba"));
});

type State = { close: boolean; log: string };
const end = (p: State, q: State) => !(p.close && q.close) || p.log === q.log;
const matched = (p: State, q: State) => p.close === q.close && end(p, q);
const comparable = (p: State, q: State) =>
  (p.log.startsWith(q.log) || q.log.startsWith(p.log)) && end(p, q);

Deno.test("C4 conditional End can relate a closed side to a blocked side", () => {
  const closed = { close: true, log: "a" };
  const blocked = { close: false, log: "" };
  const other = { close: true, log: "b" };
  for (const rel of [end, comparable]) {
    assert(rel(closed, blocked) && rel(blocked, other));
    assert(!rel(closed, other));
  }
  assert(!matched(closed, blocked));
  assert(matched(blocked, blocked)); // matching alone does not ensure progress
  assert(!matched(closed, other));
  assert(matched(closed, closed));
});

type LTS = [string, string, string][];
function moves(g: LTS, s: string) {
  return g.filter(([x]) => x === s);
}
function traces(g: LTS, s: string, n: number): string[] {
  if (n === 0) return [""];
  return [
    "",
    ...moves(g, s).flatMap(([, a, t]) => traces(g, t, n - 1).map((w) => a + w)),
  ];
}

Deno.test("same finite traces but different branching after a", () => {
  // Both graphs are acyclic of depth two. Test the Hennessy-Milner
  // diamond a (diamond b true AND diamond c true).
  const g: LTS = [
    ["p", "a", "u"],
    ["u", "b", "0"],
    ["u", "c", "0"],
    ["q", "a", "v"],
    ["q", "a", "w"],
    ["v", "b", "0"],
    ["w", "c", "0"],
  ];
  const lang = (s: string) => [...new Set(traces(g, s, 2))].sort();
  const test = (s: string) =>
    moves(g, s).some(([, a, u]) =>
      a === "a" &&
      ["b", "c"].every((label) => moves(g, u).some(([, l]) => l === label))
    );
  assertEquals(lang("p"), ["", "a", "ab", "ac"]);
  assertEquals(lang("p"), lang("q"));
  assert(test("p") && !test("q"));
});
