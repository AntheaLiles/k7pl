// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Original C6 timed automaton. Each edge resets x but leaves elapsed time
// untouched. Its source invariant x <= upper and guard x >= lower define
// a closed interval of real residence times. Only time-divergent runs count.
// No branching or cycles before done: interval addition is exact here.
type Phase = { from: string; to: string; lower: number; upper: number };
function response(phases: Phase[]) {
  let state = "waiting", first = 0, last = 0;
  for (const p of phases) {
    assertEquals(p.from, state);
    assert(p.lower >= 0 && p.lower <= p.upper);
    first += p.lower;
    last += p.upper;
    state = p.to;
  }
  assertEquals(state, "done");
  return { first, last };
}
const prepare = { from: "waiting", to: "active", lower: 1, upper: 2 };
const work = { from: "active", to: "done", lower: 1, upper: 2 };

Deno.test("timed service: distinguish both path quantifiers and strict vs closed deadlines", () => {
  const bounded = response([prepare, work]);
  const late = response([prepare, { ...work, upper: 3 }]);
  assertEquals(bounded, { first: 2, last: 4 });
  assertEquals(late, { first: 2, last: 5 });
  // Existential then universal bounded eventuality. Both endpoints are attained.
  for (
    const [x, expected] of [
      [bounded, [true, true, true, false]],
      [late, [true, false, true, false]],
    ] as const
  ) {
    assertEquals(
      [x.first <= 4, x.last <= 4, x.first < 4, x.last < 4],
      expected,
    );
  }
  // An early guard alone never forces completion.
  assertEquals(
    response([prepare, { ...work, upper: Infinity }]).last,
    Infinity,
  );
});

// C4 PEPA sequential cycle. Stop observation at the first serve action.
// The killed two-phase CTMC has p0'=-r*p0 and p1'=r*(p0-p1).
// Compare the closed form to a separate forward Euler estimate;
// the numerical tolerance is not a real-time guarantee.
function estimate(rate: number, deadline: number) {
  let p0 = 1, p1 = 0;
  const steps = 65536;
  const w = rate * deadline / steps;
  assert(0 < w && w < 1);
  for (let i = 0; i < steps; i++) {
    p1 += w * (p0 - p1);
    p0 -= w * p0;
  }
  return p0 + p1;
}
Deno.test("PEPA service: a shorter mean still permits a late completion", () => {
  const deadline = 4;
  for (const rate of [0.5, 1, 2]) {
    const mean = 2 / rate;
    const tail = Math.exp(-rate * deadline) * (1 + rate * deadline);
    assert(Math.abs(tail - estimate(rate, deadline)) < 0.00001);
    assert(mean <= deadline && tail > 0 && tail < 1);
    if (rate === 1) assertEquals(Math.round(tail * 10000), 916);
  }
});
