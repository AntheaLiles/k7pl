// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Closed examples from C1. Indices under opened lambdas denote free
// variables. A repeated deterministic redex certifies a loop. The
// search bound only rejects samples that this experiment cannot classify.
type T = number | { lam: T } | { fn: T; arg: T };
const lam = (body: T): T => ({ lam: body });
const app = (fn: T, arg: T): T => ({ fn, arg });
const isApp = (t: T): t is { fn: T; arg: T } =>
  typeof t !== "number" && "fn" in t;
function walk(t: T, onVar: (i: number, d: number) => T, d = 0): T {
  if (typeof t === "number") return iBound(t, d) ? t : onVar(t, d);
  if (isApp(t)) return app(walk(t.fn, onVar, d), walk(t.arg, onVar, d));
  return lam(walk(t.lam, onVar, d + 1));
}
const iBound = (i: number, d: number) => i < d;

function beta(body: T, arg: T): T {
  return walk(body, (i, d) => i === d ? walk(arg, (j) => j + d) : i - 1);
}

function step(t: T, eager: boolean): T | undefined {
  if (!isApp(t)) return;
  if (isApp(t.fn)) {
    const f = step(t.fn, eager);
    return f === undefined ? undefined : app(f, t.arg);
  }
  if (eager && isApp(t.arg)) {
    const a = step(t.arg, true);
    return a === undefined ? undefined : app(t.fn, a);
  }
  if (typeof t.fn !== "number") return beta(t.fn.lam, t.arg);
}

function weak(t: T, eager: boolean): T | "loop" {
  const seen = new Set<string>();
  for (let n = 0; n < 32; n++) {
    const key = JSON.stringify(t);
    if (seen.has(key)) return "loop";
    seen.add(key);
    const u = step(t, eager);
    if (u === undefined) return t;
    t = u;
  }
  throw Error("unclassified reduction");
}

// Sangiorgi and Xu, Def. 2.1. Only finite trees with finite orders.
// The argument list is visited only after exposing the head variable.
function tree(t: T, kind: "LT" | "BT", depth = 0): string {
  if (depth > 32) throw Error("unclassified tree");
  let binders = "";
  let h = weak(t, false);
  while (typeof h === "object" && !isApp(h)) {
    if (binders.length === 32) throw Error("unclassified order");
    binders += "λ";
    h = weak(h.lam, false);
  }
  if (h === "loop") return (kind === "LT" ? binders : "") + "⊥";
  const args: string[] = [];
  while (isApp(h)) {
    args.unshift(tree(h.arg, kind, depth + 1));
    h = h.fn;
  }
  assert(typeof h === "number");
  return binders + h + "[" + args.join(",") + "]";
}

const id = lam(0), delta = lam(app(0, 0)), omega = app(delta, delta);
const discard = app(lam(id), omega);

Deno.test("beta avoids capturing the free variable below a binder", () => {
  assertEquals(weak(app(lam(lam(1)), 0), true), lam(1));
  assertEquals(weak(app(lam(lam(0)), 0), true), lam(0));
  assertEquals(weak(app(lam(lam(1)), lam(1)), true), lam(lam(2)));
});

Deno.test("unsolvable terms: Levy-Longo retains the abstraction", () => {
  assertEquals(tree(omega, "BT"), tree(lam(omega), "BT"));
  assertEquals(tree(omega, "LT"), "⊥");
  assertEquals(tree(lam(omega), "LT"), "λ⊥");
  assertEquals(weak(omega, true), "loop");
  assertEquals(weak(lam(omega), true), lam(omega));
});

Deno.test("head reduction discards the argument that eager evaluation demands", () => {
  for (const kind of ["BT", "LT"] as const) {
    assertEquals(tree(discard, kind), tree(id, kind));
    assert(tree(discard, kind) !== tree(omega, kind));
  }
  assertEquals(weak(discard, true), "loop");
  assertEquals(weak(id, true), id);
});

Deno.test("terminating open bodies: a blocked call and a value fail Def. 3", () => {
  const body = app(lam(id), app(0, id));
  for (const kind of ["BT", "LT"] as const) {
    assertEquals(tree(lam(body), kind), tree(lam(id), kind));
  }
  // Durier et al., Def. 3: E[f I] and a lambda match different clauses.
  assertEquals(weak(body, true), body);
  assertEquals(weak(id, true), id);
  assertEquals(weak(app(lam(body), id), true), id);
});

// C3/C4 Case, Inj, Ret and function application restricted to the two
// closed unit injections. Evaluate a case using the received payload.
type Tag = 0 | 1;
type Value = { tag: Tag; payload: null };
type Body = { kind: "return" } | { kind: "case"; branches: [Tag, Tag] };
function apply(body: Body, value: Value) {
  if (body.kind === "return") return { result: value, steps: 1 };
  return {
    result: { tag: body.branches[value.tag], payload: value.payload },
    steps: 2,
  };
}

Deno.test("L3 binary observer separates identity and swap on the same input", () => {
  const swap: Body = { kind: "case", branches: [1, 0] };
  for (const tag of [0, 1] as const) {
    const value = { tag, payload: null };
    const direct = apply({ kind: "return" }, value);
    const split = apply({ kind: "case", branches: [0, 1] }, value);
    assertEquals(direct.result, split.result);
    assert(direct.steps !== split.steps);
    assertEquals(apply(swap, value).result.tag, 1 - tag);
    assert(direct.result.tag !== apply(swap, value).result.tag);
  }
});
