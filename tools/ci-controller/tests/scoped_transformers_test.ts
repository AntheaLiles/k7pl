// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Original C3 comparison: ordered words and finite time profiles.
// Decoding is limited to this two-letter syntax. Equality uses exact
// BigInt exponents. Only the finite experiments materialise a word.
type NF = { n: bigint; mask: number };
const ident: NF = { n: 1n, mask: 0 };
function compose(outer: NF, inner: NF): NF {
  const n = outer.n * inner.n;
  return { n, mask: n === 0n ? 0 : outer.mask | inner.mask };
}
function normal(word: readonly string[]): NF {
  return word.reduce((p, g) => {
    if (g === "drop:a" || g === "drop:b") {
      return compose({ n: 1n, mask: g === "drop:a" ? 1 : 2 }, p);
    }
    if (!/^repeat:(0|[1-9][0-9]*)$/.test(g)) {
      throw new Error("invalid generator");
    }
    return compose({ n: BigInt(g.slice(7)), mask: 0 }, p);
  }, ident);
}
function same(x: NF, y: NF) {
  return x.n === y.n && x.mask === y.mask;
}
function apply(x: NF, w: string) {
  return [...w].filter((c) => !(x.mask & (c === "a" ? 1 : 2))).join("").repeat(
    Number(x.n),
  );
}
Deno.test("syntax acceptance, zero absorption and exact exponents", () => {
  for (
    const bad of ["repeat:-1", "repeat:1.5", "drop:c", "program", "repeat:ω"]
  ) {
    let rejected = false;
    try {
      normal([bad]);
    } catch (e) {
      rejected = e instanceof Error && e.message === "invalid generator";
    }
    assert(rejected);
  }
  assert(same(normal(["repeat:0", "drop:a"]), normal(["drop:b", "repeat:0"])));
  assert(
    same(
      normal(["repeat:9007199254740993", "repeat:2"]),
      normal(["repeat:18014398509481986"]),
    ),
  );
});
Deno.test("compare raw evaluation with normalisation, including temporal scaling", () => {
  const gens = ["repeat:0", "repeat:1", "repeat:2", "drop:a", "drop:b"];
  const todo: string[][] = [[]];
  let seen = 0;
  while (todo.length) {
    const path = todo.pop()!;
    const p = normal(path);
    for (const input of ["", "a", "b", "abba", "ba"]) {
      let out = input, time = 1n;
      for (const g of path) {
        if (g.startsWith("repeat:")) {
          const n = Number(g.slice(7));
          out = out.repeat(n);
          time *= BigInt(n);
        } else out = out.replaceAll(g.slice(5), "");
      }
      assertEquals(apply(p, input), out);
      assert(time === p.n);
    }
    if (path.length < 4) { for (const g of gens) todo.push([...path, g]); }
    seen++;
  }
  assertEquals(seen, 781);
});
Deno.test("identity, associativity and separating probes on canonical samples", () => {
  const samples: NF[] = [normal(["repeat:0"])];
  for (const n of [1n, 2n, 3n]) {
    for (let mask = 0; mask < 4; mask++) samples.push({ n, mask });
  }
  for (const x of samples) {
    assert(same(compose(ident, x), x) && same(compose(x, ident), x));
    for (const y of samples) {
      const wordEq = ["a", "b"].every((w) => apply(x, w) === apply(y, w));
      assertEquals(wordEq && x.n === y.n, same(x, y));
      for (const z of samples) {
        assert(same(compose(x, compose(y, z)), compose(compose(x, y), z)));
      }
    }
  }
  // Without the independent time probe, erasing the alphabet hides the exponent.
  assertEquals(
    apply({ n: 1n, mask: 3 }, "ab"),
    apply({ n: 2n, mask: 3 }, "ab"),
  );
});
Deno.test("squaring commutes with erasure but not concatenation, reversal preserves powers only", () => {
  const square = normal(["repeat:2"]);
  const drop = normal(["drop:b"]);
  const rev = (w: string) => [...w].reverse().join("");
  assertEquals(apply(square, "ab"), "abab");
  assertEquals(apply(square, "a") + apply(square, "b"), "aabb");
  assertEquals(
    apply(drop, apply(square, "ab")),
    apply(square, apply(drop, "ab")),
  );
  assertEquals(rev(apply(square, "ab")), apply(square, rev("ab")));
  assert(rev("ab") !== rev("a") + rev("b"));
});

// Exact membership on a unary alphabet. Compare finite and unbounded
// repetition without using a finite unrolling to interpret the star.
Deno.test("star of square, square of star and the loss of parity", () => {
  const star = (blockSize: number, length: number) => length % blockSize === 0;
  const twoStars = (n: number) =>
    Array.from({ length: n + 1 }, (_, i) => i).some((i) =>
      star(1, i) && star(1, n - i)
    );
  for (let n = 0; n <= 12; n++) {
    assertEquals(star(2, n), n % 2 === 0);
    assertEquals(twoStars(n), star(1, n));
    assert(!star(2, n) || star(1, n));
  }
  assert(!star(2, 1) && twoStars(1));
});

type Time = [number, number];
type Profile = { word: string; low: Time; high: Time };
const scale = ([w, d]: Time, n: number): Time => [w * n, d * n];
const repeat = (p: Profile, n: number): Profile => ({
  word: p.word.repeat(n),
  low: scale(p.low, n),
  high: scale(p.high, n),
});
// a is public, b is secret. The same b is removed in each comparison.
const project = (p: Profile, observe: boolean): Profile => ({
  ...p,
  word: p.word.replaceAll("b", ""),
  high: observe ? [0, 0] : p.high,
});
const cost = (p: Profile) =>
  Math.max(p.low[0] + p.high[0], p.low[1], p.high[1]);
Deno.test("projection and scaling commute before aggregation, their budgets differ", () => {
  const p: Profile = { word: "ab", low: [2, 1], high: [3, 2] };
  for (const obs of [true, false]) {
    for (const n of [0, 1, 2, 3]) {
      assertEquals(project(repeat(p, n), obs), repeat(project(p, obs), n));
    }
  }
  const charged = project(repeat(p, 2), false);
  const visible = project(repeat(p, 2), true);
  assertEquals(charged, { word: "aa", low: [4, 2], high: [6, 4] });
  assertEquals(visible, { word: "aa", low: [4, 2], high: [0, 0] });
  assertEquals([cost(charged), cost(visible)], [10, 4]);
  assert(cost(visible) <= 5 && cost(charged) > 5);
  // Restriction cannot be reconstructed from total cost.
  const other: Profile = { word: "ab", low: [3, 2], high: [2, 1] };
  assertEquals(cost(p), cost(other));
  assert(cost(project(p, true)) !== cost(project(other, true)));
});
Deno.test("exact cost of first success, upper bound and handler overhead", () => {
  const once = ([first]: number[], overhead: number) => first + overhead;
  const annotation = (xs: number[]) => xs.reduce((a, b) => a + b, 0);
  const p = [1, 3], q = [3, 1];
  assertEquals(annotation(p), annotation(q));
  assert(once(p, 0) !== once(q, 0));
  for (const xs of [p, q]) assert(once(xs, 0) <= annotation(xs));
  assert(once(q, 2) > annotation(q));
  for (const xs of [p, q]) assert(once(xs, 2) <= annotation(xs) + 2);
});
Deno.test("Sc demand zero versus C4 propagation of one tick, conditional on admission", () => {
  const tick: Profile = { word: "", low: [1, 1], high: [0, 0] };
  const throughContext = cost(tick);
  const skip = cost(repeat(tick, 0));
  assert(throughContext > skip);
  assertEquals([0, 1, 2].map((n) => throughContext <= cost(repeat(tick, n))), [
    false,
    true,
    true,
  ]);
});
Deno.test("mixed relations require a check, not automatic rejection", () => {
  const erase = (w: string) => w.replaceAll("a", "");
  // Commuting a,b is preserved, identifying them is not, as b remains observable.
  assertEquals(erase("ab"), erase("ba"));
  assert(erase("a") !== erase("b"));
});

// Kozen, A Completeness Theorem for Kleene Algebras, relational model.
// Kiefer and Ryzhikov, arXiv:2408.05762, section 1, Boolean power sequence.
// Original finite comparison for C3. Bits represent directed edges, not words.
const vertices = [0, 1, 2];
const edge = (i: number, j: number) => 1 << (3 * i + j);
const unit = edge(0, 0) | edge(1, 1) | edge(2, 2);
function product(a: number, b: number): number {
  let result = 0;
  for (const i of vertices) {
    for (const j of vertices) {
      if (vertices.some((k) => (a & edge(i, k)) && (b & edge(k, j)))) {
        result |= edge(i, j);
      }
    }
  }
  return result;
}
// Compute reachability independently by graph traversal, including zero steps.
function star(r: number): number {
  let result = 0;
  for (const i of vertices) {
    const seen = new Set([i]);
    for (const j of seen) {
      result |= edge(i, j);
      for (const k of vertices) if (r & edge(j, k)) seen.add(k);
    }
  }
  return result;
}

Deno.test("omega after a positive power: first failure on each three-state relation", () => {
  const failures = new Map<number, number[]>();
  let reflexive = 0, increasing = 0, exact = 0;
  for (let r = 0; r < 512; r++) {
    const upper = star(r);
    const powers = new Set<number>();
    let union = unit, first = 0;
    for (let p = r; !powers.has(p); p = product(p, r)) {
      powers.add(p);
      union |= p;
      const nested = star(p);
      assert((nested & ~upper) === 0);
      if (first === 0 && nested !== upper) first = powers.size;
    }
    assertEquals(union, upper);
    // Opposite order: all positive powers of the closure remain equal.
    assertEquals(product(upper, upper), upper);
    if ((r & unit) === unit) reflexive++;
    if ((r & ~product(r, r)) === 0) {
      increasing++;
      assertEquals(first, 0);
    }
    if (first === 0) exact++;
    else {
      if (!failures.has(first)) failures.set(first, []);
      failures.get(first)!.push(r);
    }
  }
  assertEquals([reflexive, increasing, exact], [64, 333, 399]);
  assertEquals(failures.get(2)?.length, 111);
  assertEquals(
    failures.get(3),
    [
      edge(0, 1) | edge(1, 2) | edge(2, 0),
      edge(0, 2) | edge(2, 1) | edge(1, 0),
    ].sort((a, b) => a - b),
  );
});

Deno.test("a three-cycle separates grouping by two from grouping by three", () => {
  const cycle = edge(0, 1) | edge(1, 2) | edge(2, 0);
  const square = product(cycle, cycle);
  assertEquals(star(square), 511);
  assertEquals(star(product(square, cycle)), unit);
  // A zero exponent is a separate case, not a positive grouping.
  assertEquals(star(unit), unit);
  assert(star(cycle) !== unit);
});
