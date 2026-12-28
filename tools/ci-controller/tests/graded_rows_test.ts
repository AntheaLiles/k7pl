// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// One label with two distinguishable payloads. Compare both biases and
// partial addition. The conflict marker propagates through composition.
type Field = null | "a" | "b";
type Result = Field | "conflict";
type Policy = "left" | "right" | "disjoint";

function combine(p: Policy, x: Result, y: Result): Result {
  if (x === "conflict" || y === "conflict") return "conflict";
  if (x === null) return y;
  if (y === null) return x;
  return p === "left" ? x : p === "right" ? y : "conflict";
}

Deno.test("presence agrees with affine addition only off the collision", () => {
  const fields: Field[] = [null, "a", "b"];
  const presence = (x: Field) => Number(x !== null);
  for (const x of fields) {
    for (const y of fields) {
      const n = presence(x) + presence(y);
      for (const policy of ["left", "right", "disjoint"] as const) {
        const merge = (a: Result, b: Result) => combine(policy, a, b);
        assertEquals(merge(null, x), x);
        assertEquals(merge(x, null), x);
        for (const z of fields) {
          assertEquals(merge(merge(x, y), z), merge(x, merge(y, z)));
        }
        const r = merge(x, y);
        if (r === "conflict") {
          assertEquals(policy, "disjoint");
          assertEquals(n, 2);
        } else {
          assertEquals(presence(r), Math.min(1, n));
          if (n === 2) {
            assert(policy !== "disjoint");
          }
        }
      }
    }
  }
  assertEquals(combine("left", "a", "b"), "a");
  assertEquals(combine("right", "a", "b"), "b");
  assertEquals(combine("disjoint", "a", "a"), "conflict");
});

Deno.test("a default value loses absence on writeback, an explicit option preserves it", () => {
  const get = (x: Field) => x ?? "a";
  const put = (a: Field, _: Field) => a;
  assertEquals(put(get(null), null), "a");
  const fields: Field[] = [null, "a", "b"];
  for (const x of fields) {
    for (const y of fields) {
      const view = (v: Field) => v;
      assertEquals(put(view(x), x), x);
      assertEquals(view(put(y, x)), y);
    }
  }
});

Deno.test("the two lens laws do not imply preservation of an unrelated field", () => {
  type State = { value: number; bound: number };
  const get = (s: State) => s.value;
  const put = (value: number, s: State) => ({
    value,
    bound: s.bound + value - s.value,
  });
  const initial = { value: 2, bound: 8 };
  assertEquals(put(get(initial), initial), initial);
  assertEquals(get(put(3, initial)), 3);
  assertEquals(put(3, initial).bound, 9);
});
