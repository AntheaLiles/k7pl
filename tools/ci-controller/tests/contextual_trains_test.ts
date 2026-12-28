// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Original C5 probe. This is a fixed-arity integer fragment, not a K7PL parser.
// Contextual product X × Stack and one integer result above the saved stack.
type Unary = "abs" | "neg";
type Word = Unary | "sub" | bigint;
type Tree = "x" | bigint | { op: Unary; arg: Tree } | {
  op: "sub";
  left: Tree;
  right: Tree;
};
type Instruction = Word | "x";

function assemble(words: Word[]): Tree | undefined {
  const parts: Tree[] = [];
  for (const w of words.toReversed()) {
    if (typeof w === "bigint") parts.push(w);
    else if (w === "sub") {
      if (!parts.length) return; // A bare dyad is outside this one-input fragment.
      const left = parts.length === 1 ? "x" : parts.pop()!;
      parts.push({ op: w, left, right: parts.pop()! });
    } else parts.push({ op: w, arg: parts.pop() ?? "x" });
  }
  return parts.length === 1 ? parts[0] : undefined;
}
function evalTree(t: Tree, x: bigint): bigint {
  if (typeof t === "bigint") return t;
  if (t === "x") return x;
  if (t.op === "sub") return evalTree(t.left, x) - evalTree(t.right, x);
  const a = evalTree(t.arg, x);
  return t.op === "abs" && a >= 0n ? a : -a;
}
function compile(t: Tree): Instruction[] {
  if (typeof t !== "object") return [t];
  if (t.op === "sub") return [...compile(t.right), ...compile(t.left), "sub"];
  return [...compile(t.arg), t.op];
}

// Stack effects [required, produced] over integers. Protect the incoming suffix.
function shape(code: Instruction[]) {
  let height = 0, peak = 0;
  for (const op of code) {
    const arity = op === "sub" ? 2 : op === "neg" || op === "abs" ? 1 : 0;
    if (height < arity) return;
    height += 1 - arity;
    peak = Math.max(peak, height);
  }
  return height === 1 ? peak : undefined;
}
function run(code: Instruction[], x: bigint, saved: bigint[]) {
  if (shape(code) === undefined) throw new Error("invalid stack effect");
  const stack = saved.slice();
  for (const i of code) {
    if (i === "x") stack.push(x);
    else if (typeof i === "bigint") stack.push(i);
    else if (i === "sub") {
      const left = stack.pop()!;
      stack.push(left - stack.pop()!);
    } else {
      const a = stack.pop()!;
      stack.push(i === "neg" ? -a : a < 0n ? -a : a);
    }
  }
  return stack;
}

// Symbolic execution checks operand order even for inputs where values coincide.
function decompile(code: Instruction[]): Tree {
  const out: Tree[] = [];
  for (const i of code) {
    if (i === "sub") {
      const left = out.pop(), right = out.pop();
      assert(left !== undefined && right !== undefined);
      out.push({ op: i, left, right });
    } else if (i === "abs" || i === "neg") {
      const arg = out.pop();
      assert(arg !== undefined);
      out.push({ op: i, arg });
    } else out.push(i);
  }
  assert(out.length === 1);
  return out[0];
}
function render(t: Tree): string {
  return JSON.stringify(t, (_k, v) => typeof v === "bigint" ? String(v) : v);
}

Deno.test("C5 prefix assembly distinguishes a missing left input from an orphan", () => {
  const ex = assemble(["abs", "sub", 4n, "neg", 7n]);
  assert(ex !== undefined);
  assert(run(compile(ex), 0n, [])[0] === 11n);
  assert(assemble(["abs", 4n, "sub", "neg", 7n]) === undefined);
  const dec = assemble(["sub", 1n]);
  assert(dec !== undefined);
  assertEquals(compile(dec).map(String), ["1", "x", "sub"]);
  assert(run(compile(dec), 5n, [])[0] === 4n);
  const fork = assemble(["sub", "neg"]);
  assert(fork !== undefined);
  assertEquals(compile(fork).map(String), ["x", "neg", "x", "sub"]);
  assert(run(compile(fork), -5n, [])[0] === -10n);
  assert(shape(["sub"]) === undefined && shape(["x", 1n]) === undefined);
  assert(shape([1n, "neg", "sub"]) === undefined);
  // Exchanging operands still typechecks. Subtraction makes it observable.
  assert(run(["x", 1n, "sub"], 5n, [])[0] === -4n);
});

Deno.test("direct interpretation and compiled code agree above an untouched suffix", () => {
  const alphabet: Word[] = [-2n, 0n, 1n, "abs", "neg", "sub"];
  let accepted = 0, rejected = 0;
  function check(w: Word[]) {
    if (w.length) {
      const tree = assemble(w);
      if (tree === undefined) rejected++;
      else {
        accepted++;
        const code = compile(tree);
        const peak = shape(code);
        assert(peak !== undefined && peak >= 1);
        assertEquals(render(decompile(code)), render(tree));
        for (let x = -4n; x <= 4n; x++) {
          const [a, b, v, ...extra] = run(code, x, [1001n, -57n]);
          assert(
            a === 1001n && b === -57n && !extra.length &&
              v === evalTree(tree, x),
          );
        }
      }
    }
    if (w.length < 5) { for (const token of alphabet) check([...w, token]); }
  }
  check([]);
  assertEquals(accepted + rejected, 9330);
  // Independently count possible residual stack heights from the arity table.
  let counts = [1], singles = 0;
  for (let n = 1; n <= 5; n++) {
    const next = Array<number>(n + 1).fill(0);
    counts.forEach((v, j) => {
      next[j + 1] += 3 * v; // three constants
      next[Math.max(1, j)] += 2 * v; // two unary words
      if (j > 0) next[Math.max(1, j - 1)] += v; // subtraction needs a right operand
    });
    singles += next[1];
    counts = next;
  }
  assertEquals(accepted, singles);
});

Deno.test("C6 specialisation versus a closed tag dispatch on nonempty folds", () => {
  type Tag = "add" | "sub";
  const specialised: Record<Tag, (x: bigint, y: bigint) => bigint> = {
    add: (x, y) => x + y,
    sub: (x, y) => x - y,
  };
  const dispatch = (tag: Tag, x: bigint, y: bigint) =>
    tag === "add" ? x + y : x - y;
  for (const tag of ["add", "sub"] as const) {
    for (const xs of [[8n], [8n, 3n, 2n], [-2n, 5n, 9n]]) {
      const direct = xs.reduce(specialised[tag]);
      assert(direct === xs.reduce((x, y) => dispatch(tag, x, y)));
    }
  }
  // The tag does not justify reassociation.
  assert((8n - 3n) - 2n !== 8n - (3n - 2n));
});

Deno.test("equal rational means need not have equal binary64 values", () => {
  const xs = Array<number>(6).fill(1);
  const add = (a: number, b: number) => a + b;
  const terms = xs.map((x) => x / xs.length);
  const serial = terms.reduce(add);
  const halves = add(terms.slice(0, 3).reduce(add), terms.slice(3).reduce(add));
  const divideLast = xs.reduce(add) / xs.length;
  assertEquals([serial, halves, divideLast], [0.9999999999999999, 1, 1]);
  assert(serial === 1 - 2 ** -53);
  const max = Number.MAX_VALUE;
  assert((max + max) / 2 === Infinity && max / 2 + max / 2 === max);
  // A nonempty domain, an optional answer and a default are different contracts.
  const positive = (ys: [number, ...number[]]) => ys.reduce(add) / ys.length;
  assertEquals(positive([0]), 0);
  assertEquals(xs.slice(0, 0).map((x) => x / 0).reduce(add, 0), 0);
  assert(Number.isNaN([].reduce<number>(add, 0) / 0));
  const optional = (ys: number[]) =>
    ys.length ? ys.reduce(add) / ys.length : undefined;
  const totalised = (ys: number[]) => optional(ys) ?? 0;
  assert(optional([]) === undefined && totalised([]) === totalised([0]));
});
