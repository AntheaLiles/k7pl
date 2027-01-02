// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Curien, Semantics and syntax (2022), p. 10. CDR projects left.
// Original experiment: explicit source judgement and independent code check.
type Shape = "int" | "bool" | [Shape, Shape];
type Value = number | boolean | [Value, Value];
type Term = "id" | "fst" | "snd" | ["pair" | "then", Term, Term];
type Op = "skip" | "cdr" | "car" | "push" | "swap" | "cons";

function infer(t: Term, a: Shape): Shape | undefined {
  if (t === "id") return a;
  if (typeof t === "string") {
    return Array.isArray(a) ? a[t === "fst" ? 0 : 1] : undefined;
  }
  const left = infer(t[1], a);
  if (!left) return;
  if (t[0] === "then") return infer(t[2], left);
  const right = infer(t[2], a);
  if (right) return [left, right];
}

function evaluate(t: Term, x: Value): Value {
  if (t === "id") return x;
  if (typeof t === "string") {
    assert(Array.isArray(x));
    return x[t === "fst" ? 0 : 1];
  }
  const l = evaluate(t[1], x);
  return t[0] === "then" ? evaluate(t[2], l) : [l, evaluate(t[2], x)];
}

function compile(t: Term): Op[] {
  if (typeof t === "string") {
    return [({ id: "skip", fst: "cdr", snd: "car" } as const)[t]];
  }
  const l = compile(t[1]), r = compile(t[2]);
  return t[0] === "then" ? [...l, ...r] : ["push", ...l, "swap", ...r, "cons"];
}

// A saved suffix cannot be used even temporarily as scratch storage.
function check(code: Op[], a: Shape): Shape | undefined {
  const saved: Shape[] = [];
  for (const op of code) {
    switch (op) {
      case "skip":
        break;
      case "cdr":
      case "car":
        if (!Array.isArray(a)) return;
        a = a[op === "cdr" ? 0 : 1];
        break;
      case "push":
        saved.push(a);
        break;
      case "swap":
      case "cons": {
        const b = saved.pop();
        if (!b) return;
        if (op === "swap") {
          saved.push(a);
          a = b;
        } else a = [b, a];
        break;
      }
    }
  }
  if (saved.length === 0) return a;
}

function run(code: Op[], x: Value, stack: Value[]): Value {
  for (const op of code) {
    switch (op) {
      case "skip":
        break;
      case "push":
        stack.push(x);
        break;
      case "swap": {
        const y = stack.pop();
        assert(y !== undefined);
        stack.push(x);
        x = y;
        break;
      }
      case "cons": {
        const y = stack.pop();
        assert(y !== undefined);
        x = [y, x];
        break;
      }
      case "cdr":
      case "car":
        assert(Array.isArray(x));
        x = x[op === "car" ? 1 : 0];
        break;
    }
  }
  return x;
}

Deno.test("product terms of depth at most two preserve shape, value and saved stack", () => {
  let terms: Term[] = ["id", "fst", "snd"];
  for (let d = 0; d < 2; d++) {
    const next: Term[] = ["id", "fst", "snd"];
    for (const l of terms) {
      for (const r of terms) next.push(["pair", l, r], ["then", l, r]);
    }
    terms = next;
  }
  assertEquals(terms.length, 885);
  const inputs: [Shape, Value][] = [
    ["bool", false],
    [["int", "bool"], [2, false]],
    [["int", "int"], [3, 7]],
    [[["int", "bool"], "int"], [[0, true], -2]],
  ];
  let accepted = 0;
  for (const [a, x] of inputs) {
    for (const t of terms) {
      const b = infer(t, a), code = compile(t);
      assertEquals(check(code, a), b);
      if (!b) continue;
      const saved: Value[] = [false, 23];
      assertEquals(run(code, x, saved), evaluate(t, x));
      assertEquals(saved, [false, 23]);
      accepted++;
    }
  }
  assert(accepted > 0 && accepted < inputs.length * terms.length);
});

Deno.test("well-typed projection exchange changes values and pairing may duplicate", () => {
  const a: Shape = ["int", "int"], x: Value = [2, 5];
  const flip: Term = ["pair", "snd", "fst"];
  const wrong: Op[] = ["push", "cdr", "swap", "car", "cons"];
  assertEquals(check(wrong, a), infer(flip, a));
  assertEquals(run(wrong, x, []), [2, 5]);
  assertEquals(evaluate(flip, x), [5, 2]);
  assertEquals(run(compile(["pair", "id", "id"]), 2, []), [2, 2]);
  assertEquals(check(["push", "car"], a), undefined);
  assertEquals(check(["swap"], a), undefined);
  assertEquals(check(["cons"], a), undefined);
});
