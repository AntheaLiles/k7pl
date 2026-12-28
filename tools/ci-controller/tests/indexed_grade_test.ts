// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Original C3 instance, not a K7PL judgement. An index is carried by the
// vector type. No length lookup on the live vector is allowed in formation.
type Entry = { sort: "size" | "vector" | "token"; uses: number };
type Context = Record<string, Entry>;
type Index = { op: "var"; name: string } | { op: "inspect"; name: string } | {
  op: "constant";
  n: number;
};
function zero(ctx: Context): Context {
  return Object.fromEntries(
    Object.entries(ctx).map(([k, v]) => [k, { ...v, uses: 0 }]),
  );
}

function instantiate(ctx: Context, i: Index, n: number) {
  if (
    !Number.isSafeInteger(n) || n < 0 ||
    Object.values(ctx).some((v) => v.uses !== 0)
  ) return;
  if (i.op === "inspect") return;
  if (i.op === "var" && (i.name !== "n" || ctx[i.name]?.sort !== "size")) {
    return;
  }
  const length = i.op === "var" ? n : i.n;
  if (!Number.isSafeInteger(length) || length < 0) return;
  return { resultLength: length, work: length };
}

const source: Context = {
  n: { sort: "size", uses: 0 },
  xs: { sort: "vector", uses: 1 },
  cap: { sort: "token", uses: 1 },
};

Deno.test("zeroing retains index sorts but gives no right to inspect the vector", () => {
  const ctx = zero(source);
  const index: Index = { op: "var", name: "n" };
  assertEquals(instantiate(source, index, 3), undefined);
  assertEquals(instantiate({}, index, 3), undefined);
  assertEquals(instantiate(ctx, { op: "inspect", name: "xs" }, 3), undefined);
  assertEquals(instantiate(ctx, { op: "var", name: "cap" }, 3), undefined);
  assertEquals(instantiate(ctx, index, -1), undefined);
  assertEquals(instantiate(ctx, index, 3), { resultLength: 3, work: 3 });
  assertEquals(source.xs.uses, 1);
});

Deno.test("substitution changes result and grade, not the single vector use", () => {
  for (let n = 0; n <= 32; n++) {
    const ctx = zero(source);
    const inferred = instantiate(ctx, { op: "var", name: "n" }, n);
    assert(inferred !== undefined);
    assertEquals(inferred, instantiate(ctx, { op: "constant", n }, 0));
    const xs = Array.from({ length: n }, (_, i) => i);
    let work = 0;
    const ys = xs.map((x) => {
      work++;
      return x + 1;
    });
    assertEquals(inferred, { resultLength: ys.length, work });
    // A captured token used once per iteration must meet the exact L1
    // obligation. Passing a single token along a chain is a separate model.
    const use = (generation: number, token: number) => {
      return generation === token ? generation + 1 : undefined;
    };
    let live = 0;
    for (let i = 0; i < n; i++) {
      const next = use(live, i);
      assert(next !== undefined);
      live = next;
      assertEquals(use(live, i), undefined);
    }
    assertEquals(live, n);
    assertEquals(xs.length === source.cap.uses, n === 1);
    assertEquals(xs.length <= source.cap.uses, n <= 1);
  }
});

Deno.test("Kura et al. p. 5 counts positive distance, not verification effort", () => {
  for (let n = -8; n <= 8; n++) {
    for (let x = -8; x <= 8; x++) {
      let ticks = 0;
      for (let i = x; i < n; i++) ticks++;
      assertEquals(ticks, Math.max(0, n - x));
    }
  }
});
