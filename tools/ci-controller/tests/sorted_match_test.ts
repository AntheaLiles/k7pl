// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// C4 at two ordered levels. One operation label. Identity is local to a sort.
type Atom = {
  kind: "program" | "time" | "link" | "operation";
  level: 0 | 1;
  id: number;
};
const same = (a: Atom, b: Atom) => a.kind === b.kind && a.level === b.level;
const receive = (c: Atom, x: Atom) =>
  x.kind === "program" && x.level <= c.level;
const send = (c: Atom, v: Atom) =>
  receive(c, v) ||
  (["link", "time"].includes(c.kind) && v.kind === "link" &&
    v.level === c.level);
const restrict = (a: Atom) => a.kind === "program" || a.kind === "link";
const swap = (a: Atom): Atom => ({ ...a, id: 1 - a.id });
function match(c: Atom, x: Atom, v: Atom) {
  return receive(c, x) && send(c, v) && same(x, v) ? [v] : [];
}

Deno.test("C4: two legal prefixes need not induce a legal substitution", () => {
  const c: Atom = { kind: "program", level: 1, id: 0 };
  const x: Atom = { ...c, id: 1 };
  const v: Atom = { ...c, level: 0 };
  assert(send(c, v) && receive(c, x));
  assertEquals(match(c, x, v), []);
  assertEquals(match(c, { ...x, level: 0 }, v), [v]);
  // The result of an unrestricted match would violate Def. 2.5.
  assert(!same(x, v));
});

Deno.test("C4: restriction, variable matching and same-sort permutations", () => {
  const atoms: Atom[] = [];
  for (const kind of ["program", "time", "link", "operation"] as const) {
    for (const level of [0, 1] as const) {
      for (const id of [0, 1]) atoms.push({ kind, level, id });
    }
  }
  for (const c of atoms) {
    assertEquals(restrict(swap(c)), restrict(c));
    for (const x of atoms) {
      for (const v of atoms) {
        const hits = match(c, x, v);
        assertEquals(match(swap(c), swap(x), swap(v)), hits.map(swap));
        assertEquals(match(c, swap(x), v), hits);
        for (const h of hits) assert(h === v && same(x, h));
      }
    }
  }
  assertEquals(atoms.filter(restrict).length, 8);
});

Deno.test("C4: a named substitution under restriction can capture a free output", () => {
  // All names at the same program sort. Encode (nu y) c(x).out(x,z)
  // by nearest-binder indices; compare z := y before and after freshening.
  function body(outer: string, inner: string, value: string) {
    const env = [inner, outer];
    return [inner, value].map((n) =>
      env.includes(n) ? { bound: env.indexOf(n) } : { free: n }
    );
  }
  const expected = body("y", "x", "z").map((t) =>
    t.free === "z" ? { free: "y" } : t
  );
  assertEquals(body("fresh", "x", "y"), expected);
  assertEquals(body("y", "x", "y"), [{ bound: 0 }, { bound: 1 }]);
  assertEquals(expected, [{ bound: 0 }, { free: "y" }]);
});
