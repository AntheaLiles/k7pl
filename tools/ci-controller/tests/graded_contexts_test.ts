// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

type Binding = { ty: string; uses: number; kind: "linear" | "graded" };
// GrMini §3, one common key. All other keys are disjoint.
function common(a: Binding, b: Binding) {
  if (a.ty !== b.ty || a.kind !== "graded" || b.kind !== "graded") {
    return undefined;
  }
  return a.uses + b.uses;
}
const one: Binding = { ty: "A", uses: 1, kind: "graded" };
const three: Binding = { ...one, uses: 3 };
const promoted = { ...three, uses: 2 * three.uses };
Deno.test("GrMini combination checks the common key before adding", () => {
  assertEquals(common(one, promoted), 7);
  assertEquals(common(one, { ...promoted, ty: "B" }), undefined);
  const linear: Binding = { ...one, kind: "linear" };
  assertEquals(common(linear, linear), undefined);
  assertEquals(common(linear, one), undefined);
});
// C2 Cost_Budget, C3 App. Report the right budget BEFORE context addition.
// Other coordinates and structural side conditions are fixed and compatible.
function passage(beta: number, levels: [number, number][]) {
  const work = levels.reduce((n, [w]) => n + w, 0);
  const cost = Math.max(work, ...levels.map(([, s]) => s));
  if (cost > beta) return undefined;
  return { uses: one.uses + 2 * three.uses, remaining: beta - cost };
}
Deno.test("scaling uses leaves the incoming budget intact, time can block passage", () => {
  const levels: [number, number][] = [[2, 1], [2, 2]];
  assertEquals(passage(5, [[0, 0], [0, 0]]), {
    uses: common(one, promoted),
    remaining: 5,
  });
  assertEquals(passage(5, levels), { uses: 7, remaining: 1 });
  assertEquals(passage(4, levels), { uses: 7, remaining: 0 });
  assertEquals(passage(3, levels), undefined);
  assertEquals(passage(2, [[0, 0], [0, 3]]), undefined);
});
Deno.test("a permutation preserves counts but need not preserve session order", () => {
  const expected = ["Int", "Bool"];
  const reverse = [...expected].reverse();
  assertEquals([...reverse].sort(), [...expected].sort());
  assert(!reverse.every((t, i) => expected[i] === t));
  const permissions = {
    Lin: [false, false],
    Aff: [true, false],
    Unr: [true, true],
  };
  // First bit = weakening, second = nonzero contraction. No exchange bit.
  assertEquals(
    Object.entries(permissions).filter(([, p]) => p[1]).map(([m]) => m),
    ["Unr"],
  );
});
