// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Single level, unit work and depth per arithmetic operation. No machine-time claim.
type Expr = { v: number; w: number; d: number };
const atom = (v: number): Expr => ({ v, w: 0, d: 0 });
function op(kind: "+" | "*", a: Expr, b: Expr): Expr {
  return {
    v: kind === "+" ? a.v + b.v : a.v * b.v,
    w: 1 + a.w + b.w,
    d: 1 + Math.max(a.d, b.d),
  };
}
const times = (x: number, y: Expr) => op("*", atom(x), y);
const squareAction = (a: number, y: number) => times(a, times(a, atom(y)));
const cost = (e: Expr) => Math.max(e.w, e.d);
const consume = (n: number, e: Expr) => cost(e) <= n ? n - cost(e) : undefined;

// Scalar instance of Ehrhard and Regnier's x (x y). x(z)=a*z and u(z)=h*z.
// D1 x applied to direction b yields a*b regardless of the base point.
function derivative(a: number, h: number, y: number) {
  return op("+", times(h, times(a, atom(y))), times(a, times(h, atom(y))));
}
Deno.test("the direction is linear but the finite difference has a quadratic remainder", () => {
  for (let a = -4; a <= 4; a++) {
    for (let y = -4; y <= 4; y++) {
      for (let h = -4; h <= 4; h++) {
        const d = derivative(a, h, y);
        const delta = squareAction(a + h, y).v - squareAction(a, y).v;
        assert([d.v, delta, h * h * y].every(Number.isSafeInteger));
        assertEquals(delta - d.v, h * h * y);
        assertEquals(derivative(a, h + 1, y).v, d.v + derivative(a, 1, y).v);
        assertEquals(derivative(a, 3 * h, y).v, 3 * d.v);
        const abs = (x: number) => x < 0 ? -x : x;
        const r = abs(a) > abs(a + h) ? abs(a) : abs(a + h);
        assert(abs(delta) <= 2 * r * abs(y) * abs(h));
      }
    }
  }
  assertEquals(derivative(0, 1, 1).v, 0);
  assertEquals(squareAction(1, 1).v - squareAction(0, 1).v, 1);
});
Deno.test("same demand and cost, distinct sensitivities; equivalent values with different costs", () => {
  const base = squareAction(2, 3);
  assertEquals(base, { v: 12, w: 2, d: 2 });
  const direct = derivative(2, 1, 3);
  assertEquals(direct, { v: 12, w: 5, d: 3 });
  assertEquals(consume(2, base), 0);
  assertEquals(consume(2, direct), undefined);
  assertEquals(consume(5, direct), 0);
  const larger = derivative(4, 1, 3);
  assertEquals(cost(larger), cost(direct));
  assertEquals(larger.v, 24);
  // Rearrangement is valid for exact commutative scalars only.
  const factored = times(2, times(2, times(1, atom(3))));
  assertEquals(factored, { v: direct.v, w: 3, d: 3 });
  assertEquals(consume(3, factored), 0);
  assertEquals(consume(3, direct), undefined);
});
Deno.test("a singleton replacement keeps both positions, including repeated summands", () => {
  const replace = (n: string) => [[n, "x"], ["x", n]];
  assertEquals(replace("u"), [["u", "x"], ["x", "u"]]);
  assertEquals(replace("x"), [["x", "x"], ["x", "x"]]);
  // Two bags of equal cardinality need not supply the same values.
  const assignments = ([a, b]: [number, number]) =>
    [a - b, b - a].sort((x, y) => x - y);
  assertEquals(assignments([2, 5]), assignments([5, 2]));
  assertEquals(assignments([2, 5]), [-3, 3]);
  assertEquals(assignments([2, 2]), [0, 0]);
});
