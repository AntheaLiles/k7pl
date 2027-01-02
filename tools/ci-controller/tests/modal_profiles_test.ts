// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { type Edge, evaluate, fairness } from "../../modal/finite.ts";
import { assert, assertEquals } from "./assert.ts";

// Independent graph search. Stop each universal path at its first target,
// dead end or repetition. Search separately for a nonempty return from
// each reachable target to distinguish transient from recurring visits.
function oracle(g: number[][], p: boolean[], start: number) {
  const reachable = new Set<number>();
  function visit(s: number) {
    if (reachable.has(s)) return;
    reachable.add(s);
    for (const t of g[s]) visit(t);
  }
  visit(start);
  function all(s: number, past: number[]): boolean {
    if (p[s]) return true;
    if (past.includes(s) || g[s].length === 0) return false;
    return g[s].every((t) => all(t, [...past, s]));
  }
  function returns(s: number, target: number, past: number[]): boolean {
    if (s === target) return true;
    if (past.includes(s)) return false;
    return g[s].some((t) => returns(t, target, [...past, s]));
  }
  return [
    [...reachable].some((s) => p[s]),
    all(start, []),
    [...reachable].every((s) => p[s]),
    [...reachable].some((s) => p[s] && g[s].some((t) => returns(t, s, []))),
  ];
}

Deno.test("C6 fixed points agree with paths and cycles on every three-state graph and valuation", () => {
  const states = [0, 1, 2];
  for (let m = 0; m < 512; m++) {
    const g = states.map((i) => states.filter((j) => m & (1 << (3 * i + j))));
    for (let b = 0; b < 8; b++) {
      const p = states.map((i) => Boolean(b & (1 << i)));
      const r = evaluate(g, p);
      for (const s of states) {
        assertEquals(
          [r.possible[s], r.inevitable[s], r.invariant[s], r.recurring[s]],
          oracle(g, p, s),
          JSON.stringify({ g, p, s }),
        );
      }
    }
  }
});

Deno.test("C6 a service may recur yet be avoidable, and a final service need not recur", () => {
  const r = evaluate([[0, 1, 2], [0], []], [false, true, false]);
  assertEquals(r.possible, [true, true, false]);
  assertEquals(r.inevitable, [false, true, false]);
  assertEquals(r.recurring, [true, true, false]);
  const final = evaluate([[]], [true]);
  assert(final.invariant[0] && final.inevitable[0] && !final.recurring[0]);
});

Deno.test("C6 erasing labels changes both fairness verdicts on the same cycle", () => {
  const cycle: Edge[] = [[0, "skip", 1], [1, "skip", 0]];
  const first: Edge[] = [...cycle, [0, "serve", 1]];
  const both: Edge[] = [...first, [1, "serve", 0]];
  const serve = (e: Edge) => e[1] === "serve";
  const id = (s: number) => s;
  assertEquals(fairness(first, cycle, serve, id), {
    weak: true,
    strong: false,
  });
  assertEquals(fairness(both, cycle, serve, id), {
    weak: false,
    strong: false,
  });
  const erased = ([s, , t]: Edge) =>
    both.some((e) => serve(e) && e[0] === s && e[2] === t);
  assertEquals(fairness(both, cycle, erased, id), { weak: true, strong: true });
  assertEquals(fairness(both, cycle, serve, () => 0), {
    weak: true,
    strong: true,
  });
  assertEquals(fairness(both, [[0, "serve", 1], cycle[1]], serve, id), {
    weak: true,
    strong: true,
  });
});

Deno.test("C6 recording the incoming label preserves both verdicts without making stutters visible", () => {
  // Encode (state, last label) as 2 * state + label. On the periodic
  // suffix the predecessor of the first edge is the last edge.
  const serve = (e: Edge) => e[1] === "serve";
  const record = (s: number, prev: Edge) => 2 * s + Number(serve(prev));
  const graph: Edge[] = [];
  for (const s of [0, 1]) {
    for (const t of [0, 1]) {
      for (const a of ["serve", "skip"]) graph.push([s, a, t]);
    }
  }
  for (let mask = 0; mask < 256; mask++) {
    const edges = graph.filter((_, i) => mask & (1 << i));
    const lifted: Edge[] = edges.flatMap((e) =>
      [0, 1].map((b): Edge => [2 * e[0] + b, "step", record(e[2], e)])
    );
    for (const a of edges) {
      for (const b of edges) {
        if (a[2] !== b[0] || b[2] !== a[0]) continue;
        const x = record(a[0], b);
        const y = record(b[0], a);
        const cycle: Edge[] = [[x, "step", y], [y, "step", x]];
        assertEquals(
          fairness(
            lifted,
            cycle,
            (e) => e[2] % 2 === 1,
            (s) => Math.floor(s / 2),
          ),
          fairness(edges, [a, b], serve, (s) => s),
          JSON.stringify({ mask, a, b }),
        );
      }
    }
  }
});
