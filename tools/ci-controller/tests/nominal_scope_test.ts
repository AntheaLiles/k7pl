// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Original C5 comparison. Each position in the body consumes a resource.
// Zero is a bound index. All free atoms use strings.
type Name = string;
type Ref = Name | 0;
type Scope = { binder: Name; body: Name[] };
const close = ({ binder, body }: Scope): Ref[] =>
  body.map((x) => x === binder ? 0 : x);
const uses = (body: Ref[]) => body.filter((x) => x === 0).length;
const support = (body: Ref[]) =>
  [...new Set(body.filter((x) => x !== 0))].sort();
function swap(x: Name, a: Name, b: Name) {
  return x === a ? b : x === b ? a : x;
}
function freshen(s: Scope, b: Name): Scope {
  if (s.body.includes(b) || s.binder === b) {
    throw Error("representative must be fresh");
  }
  return { binder: b, body: s.body.map((x) => swap(x, s.binder, b)) };
}
function insert(s: Scope, from: Name, to: Name, b: Name): Scope {
  if (b === from || b === to) {
    throw Error("substitution must avoid the new binder");
  }
  const t = freshen(s, b);
  return { ...t, body: t.body.map((x) => x === from ? to : x) };
}

Deno.test("nominal: exchange representatives before substitution and compare to an index", () => {
  for (const binder of ["a", "x", "y"]) {
    for (const from of ["a", "x", "y"]) {
      for (const to of ["a", "x", "y"]) {
        for (const first of ["a", "x", "y"]) {
          for (const second of ["a", "x", "y"]) {
            const s = { binder, body: [first, second] };
            const before = close(s);
            const expected = before.map((x) => x === from ? to : x);
            const left = insert(s, from, to, "b");
            const right = insert(s, from, to, "c");
            assertEquals(close(left), expected);
            assertEquals(close(right), expected);
            assertEquals(uses(close(left)), uses(before));
            assertEquals(freshen(left, "c"), right);
            // Opening the index using this representative recovers the named body.
            assertEquals(expected.map((x) => x === 0 ? "b" : x), left.body);
          }
        }
      }
    }
  }
});

Deno.test("nominal: capture can turn one linear use into two", () => {
  const s = { binder: "a", body: ["a", "x"] };
  const safe = close(insert(s, "x", "a", "b"));
  const blind = close({ ...s, body: s.body.map((x) => x === "x" ? "a" : x) });
  assertEquals(safe, [0, "a"]);
  assertEquals(blind, [0, 0]);
  assertEquals([uses(safe), uses(blind)], [1, 2]);
  assertEquals([support(safe), support(blind)], [["a"], []]);
});

Deno.test("nominal: a fresh representative carries no multiplicity guarantee", () => {
  for (const count of [0, 1, 2]) {
    const s = freshen({
      binder: "a",
      body: [...Array<string>(count).fill("a"), "x"],
    }, "b");
    assertEquals(support(close(s)), ["x"]);
    assertEquals(uses(close(s)), count);
  }
  const choose = (avoid: string[]) =>
    ["b", "c"].find((x) => !avoid.includes(x));
  const permute = (x: string) => swap(x, "b", "c");
  const fixed: string[] = [];
  const selected = choose(fixed);
  assert(selected !== undefined);
  assert(choose(fixed.map(permute)) !== permute(selected));
});
