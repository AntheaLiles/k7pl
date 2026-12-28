// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Original scope probes. Variables are de Bruijn indices, newest first.
// The nullary hole has a separate, possibly open assignment.
type Term = number | "hole" | { lam: Term } | { pair: [Term, Term] };
const lam = (body: Term): Term => ({ lam: body });
const pair = (a: Term, b: Term): Term => ({ pair: [a, b] });
function scoped(t: Term, n: number): boolean {
  if (typeof t === "number") return Number.isSafeInteger(t) && t >= 0 && t < n;
  if (t === "hole") return true;
  return "lam" in t ? scoped(t.lam, n + 1) : t.pair.every((u) => scoped(u, n));
}

// A simultaneous substitution does not recursively rewrite its own images.
function direct(
  t: Term,
  sigma: (i: number) => Term,
  theta: Term = "hole",
): Term {
  if (typeof t === "number") return sigma(t);
  if (t === "hole") return theta;
  if ("lam" in t) {
    const shift = (s: Term) => direct(s, (i) => i + 1);
    return lam(
      direct(t.lam, (i) => i === 0 ? 0 : shift(sigma(i - 1)), shift(theta)),
    );
  }
  return pair(direct(t.pair[0], sigma, theta), direct(t.pair[1], sigma, theta));
}
const id = (i: number) => i;
const expand = (t: Term, theta: Term) => direct(t, id, theta);

Deno.test("the fresh index and a transported variable can both be in scope", () => {
  assert(!scoped(1, 1));
  assert(scoped(1, 2) && scoped(0, 2));
  assertEquals(expand(lam("hole"), 0), lam(1));
  assertEquals(expand(lam(lam("hole")), 0), lam(lam(2)));
  assertEquals(expand(lam("hole"), lam(pair(0, 1))), lam(lam(pair(0, 2))));
  // A declared reference to the binder remains local. A blind insertion captures.
  const template = lam(pair(0, "hole"));
  const blind = lam(pair(0, 0));
  assert(scoped(blind, 1));
  assertEquals(expand(template, 0), lam(pair(0, 1)));
});

Deno.test("fixed vs transported assignments distinguish the two readings of C5", () => {
  const swap = (i: number) => 1 - i;
  for (const term of ["hole", lam("hole"), lam(pair(1, "hole"))] as Term[]) {
    const after = direct(expand(term, 0), swap);
    const before = direct(term, swap);
    assertEquals(after, expand(before, direct(0, swap)));
    const closed = lam(0);
    assertEquals(direct(expand(term, closed), swap), expand(before, closed));
  }
  assertEquals(direct(expand("hole", 0), swap), 1);
  assertEquals(expand(direct("hole", swap), 0), 0);
  // A renaming that identifies names can preserve scope but merge demands.
  assertEquals(direct(pair(0, 1), () => 0), pair(0, 0));
});

function size(t: Term): number {
  if (typeof t !== "object") return 1;
  return 1 + ("lam" in t ? size(t.lam) : size(t.pair[0]) + size(t.pair[1]));
}

// A restricted worklist, not the lambda-sigma or lambda-ex calculus.
// Only free variables are substituted, by indices. There is no composition rule.
type Job = { term: Term; depth: number; put: (s: Term) => void };
function pending(t: Term, images: number[], order: "stack" | "queue"): Term {
  let output: Term | undefined;
  const jobs: Job[] = [{ term: t, depth: 0, put: (r) => output = r }];
  const rank = () => jobs.reduce((s, j) => s + size(j.term), 0);
  while (jobs.length) {
    const was = rank();
    const job = order === "stack" ? jobs.pop() : jobs.shift();
    assert(job);
    const { term, depth, put } = job;
    if (typeof term === "number") {
      if (term >= depth) assert(term - depth < images.length);
      put(term < depth ? term : depth + images[term - depth]);
    } else if (term === "hole") {
      put(term);
    } else if ("lam" in term) {
      jobs.push({ term: term.lam, depth: depth + 1, put: (u) => put(lam(u)) });
    } else {
      const pairResult: [Term?, Term?] = [];
      for (const i of [0, 1] as const) {
        jobs.push({
          term: term.pair[i],
          depth,
          put: (u) => {
            pairResult[i] = u;
            const [l, r] = pairResult;
            if (l !== undefined && r !== undefined) put(pair(l, r));
          },
        });
      }
    }
    assertEquals(rank(), was - 1);
  }
  assert(output !== undefined);
  return output;
}

function trees(depth: number, n: number): Term[] {
  const leaves: Term[] = ["hole", ...Array.from({ length: n }, (_, i) => i)];
  if (depth === 0) return leaves;
  const prev = trees(depth - 1, n);
  return [
    ...leaves,
    ...trees(depth - 1, n + 1).map(lam),
    ...prev.flatMap((l) => prev.map((r) => pair(l, r))),
  ];
}

Deno.test("two explicit traversal orders agree with direct transport on small scoped trees", () => {
  for (const t of trees(2, 2)) {
    assert(scoped(t, 2));
    for (const env of [[0, 1], [1, 0], [0, 0], [1, 1]]) {
      const expected = direct(t, (i) => env[i]);
      assert(scoped(expected, 2));
      for (const order of ["stack", "queue"] as const) {
        assertEquals(pending(t, env, order), expected);
      }
    }
  }
});
