// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Original C3 comparison. Brown's two-letter free left regular band,
// its powerset, and two independent time bounds saturated above ten.
const words = ["", "a", "b", "ab", "ba"];
const top = 11, radix = top + 1, width = radix * radix, size = 32 * width;
const cost = (n: number) => Math.min(top, n);
const pack = (s: number, a: number, b: number) =>
  s * width + cost(a) * radix + cost(b);
const unpack = (
  x: number,
) => [Math.floor(x / width), Math.floor(x / radix) % radix, x % radix];
function image(s: number, f: (w: string) => string) {
  let bits = 0;
  for (const [i, w] of words.entries()) {
    if (s & (1 << i)) {
      const j = words.indexOf(f(w));
      if (j === -1) throw Error("outside band");
      bits |= 1 << j;
    }
  }
  return bits;
}
function product(s: number, t: number) {
  let bits = 0;
  for (const [i, w] of words.entries()) {
    if (s & (1 << i)) bits |= image(t, (v) => [...new Set(w + v)].join(""));
  }
  return bits;
}
function star(s: number) {
  let out = 1;
  for (;;) {
    const next = out | product(out, s);
    if (next === out) return out;
    out = next;
  }
}
type Table = Uint16Array;
const table = (f: (s: number, a: number, b: number) => number) =>
  Uint16Array.from({ length: size }, (_, i) => {
    const [s, a, b] = unpack(i);
    const y = f(s, a, b);
    if (y < 0 || y >= size) throw Error("outside carrier");
    return y;
  });
const powers = [Array<number>(32).fill(1)];
for (let n = 1; n <= top + 1; n++) {
  powers.push(powers[n - 1].map((s, i) => product(s, i)));
}
const pow = (n: number) => table((s, a, b) => pack(powers[n][s], n * a, n * b));
const omega = table((s, a, b) => pack(star(s), top * a, top * b));
const drop = (letter: string, visible = false) =>
  table((s, a, b) =>
    pack(
      image(s, (w) => w.replace(letter, "")),
      visible && letter === "a" ? 0 : a,
      visible && letter === "b" ? 0 : b,
    )
  );
const then = (f: Table, g: Table) => f.map((y) => g[y]);
const key = (t: Table) => t.join(",");
const id = pow(1);
const gens = [
  drop("a"),
  drop("b"),
  omega,
  ...Array.from({ length: top + 1 }, (_, i) => pow(i)),
];

// Breadth first, ties by generator index. Exact keys, no hash cutoff.
function closure() {
  const members = new Map<string, { word: number[]; fn: Table }>();
  members.set(key(id), { word: [], fn: id });
  for (const { word, fn } of members.values()) {
    for (const [i, g] of gens.entries()) {
      const next = then(fn, g), k = key(next);
      if (!members.has(k)) members.set(k, { word: [...word, i], fn: next });
    }
  }
  return members;
}
Deno.test("scoped quotient: finite powers stabilise and erasure descends", () => {
  for (let x = 0; x < 5; x++) {
    for (let y = 0; y < 5; y++) {
      for (let z = 0; z < 5; z++) {
        const a = 1 << x, b = 1 << y, c = 1 << z;
        assertEquals(product(product(a, b), c), product(a, product(b, c)));
      }
    }
  }
  assertEquals(powers[top], powers[top + 1]);
  assertEquals(key(pow(top)), key(pow(top + 1)));
  for (const l of ["a", "b"]) {
    const f = (s: number) => image(s, (w) => w.replace(l, ""));
    for (let i = 0; i < 32; i++) {
      for (let j = 0; j < 32; j++) {
        assertEquals(f(product(i, j)), product(f(i), f(j)));
      }
    }
    for (const g of [drop(l), drop(l, true)]) {
      for (const h of gens) {
        assertEquals(key(then(g, h)), key(then(h, g)));
      }
    }
  }
});
Deno.test("scoped quotient: every generated function has a shortlex normal form", () => {
  const m = closure();
  assertEquals(m.size, 49);
  assertEquals(Math.max(...Array.from(m.values(), (v) => v.word.length)), 3);
  assertEquals(key(then(omega, omega)), key(omega));
  for (let n = 1; n <= top; n++) {
    assertEquals(key(then(pow(n), omega)), key(omega));
    assertEquals(key(then(omega, pow(n))), key(omega));
  }
  for (const { fn: f } of m.values()) {
    for (const { fn: g } of m.values()) {
      assert(m.has(key(then(f, g))));
    }
  }
  for (const [k, { word, fn }] of m) {
    assertEquals(key(word.reduce((a, i) => then(a, gens[i]), id)), k);
    assertEquals(key(then(id, fn)), k);
    assertEquals(key(then(fn, id)), k);
    for (const g of gens) assert(m.has(key(then(fn, g))));
    // Inclusion covers and time successors generate the product order.
    for (let x = 0; x < size; x++) {
      const [s, a, b] = unpack(x);
      const [v, c, d] = unpack(fn[x]);
      for (
        const y of [
          pack(s, a + 1, b),
          pack(s, a, b + 1),
          ...words.map((_, j) => pack(s | (1 << j), a, b)),
        ]
      ) {
        const [u, e, f] = unpack(fn[y]);
        assert((v & u) === v && c <= e && d <= f);
      }
    }
  }
  // The observational map must not be used for cost admission.
  assert(!m.has(key(drop("b", true))));
  const sample = pack(8, 2, 3);
  assertEquals(unpack(then(pow(2), drop("b"))[sample]), [2, 4, 6]);
  assertEquals(unpack(then(pow(2), drop("b", true))[sample]), [2, 4, 0]);
  // May perform any finite number of iterations, including zero.
  assertEquals(omega[pack(0, 0, 0)], pack(1, 0, 0));
  assertEquals(then(omega, pow(0))[sample], pack(1, 0, 0));
});
