// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

/** C6 finite experiments. Rows are successors, with no implicit terminal loops.
 * The operators below are positive. Each strict iteration changes at least
 * one bit, and each bit can change only once in the indicated direction. */
type Bits = readonly boolean[];
type Graph = readonly (readonly number[])[];

function fixed(n: number, greatest: boolean, step: (x: Bits) => Bits): Bits {
  let x: Bits = Array<boolean>(n).fill(greatest);
  for (let i = 0; i <= n; i++) {
    const y = step(x);
    if (y.length !== n || x.some((v, j) => v !== y[j] && v !== greatest)) {
      throw new Error("Non-monotone iteration");
    }
    if (x.every((v, j) => v === y[j])) return x;
    x = y;
  }
  throw new Error("Iteration exceeded the height bound");
}

export function evaluate(g: Graph, p: Bits) {
  const n = g.length;
  if (
    p.length !== n ||
    g.some((row) => row.some((i) => !Number.isInteger(i) || i < 0 || i >= n))
  ) throw new RangeError("Invalid graph or valuation");
  const some = (x: Bits) => g.map((row) => row.some((i) => x[i]));
  const possible = fixed(n, false, (x) => some(x).map((v, i) => p[i] || v));
  const inevitable = fixed(
    n,
    false,
    (x) =>
      g.map((row, i) => p[i] || (row.length > 0 && row.every((j) => x[j]))),
  );
  const invariant = fixed(
    n,
    true,
    (x) => g.map((row, i) => p[i] && row.every((j) => x[j])),
  );
  // Wilke (2001), Example 1, formula 2. Require at least one step to
  // each subsequent visit. Restart the inner least fixed point at bottom.
  const recurring = fixed(
    n,
    true,
    (x) =>
      some(fixed(n, false, (y) => some(y).map((v, i) => (p[i] && x[i]) || v))),
  );
  return { possible, inevitable, invariant, recurring };
}

export type Edge = readonly [from: number, label: string, to: number];

/** Lamport (1994), §5.3, equations 17–18 adapted to labelled transitions.
 * The cycle repeats forever. Finite prefixes do not affect GF or FG.
 * A class is supplied as a predicate, with a fixed projection throughout. */
export function fairness(
  edges: readonly Edge[],
  cycle: readonly Edge[],
  member: (edge: Edge) => boolean,
  project: (s: number) => number,
) {
  if (
    !cycle.length ||
    cycle.some(([s, a, t], i) =>
      t !== cycle[(i + 1) % cycle.length][0] ||
      !edges.some(([u, b, v]) => u === s && b === a && t === v)
    )
  ) {
    throw new RangeError("Expected a nonempty cycle of model transitions");
  }
  const active = (e: Edge) => member(e) && project(e[0]) !== project(e[2]);
  const enabled = cycle.map(([s]) =>
    edges.some((e) => e[0] === s && active(e))
  );
  const taken = cycle.some(active);
  return {
    weak: taken || !enabled.every(Boolean),
    strong: taken || !enabled.some(Boolean),
  };
}

if (import.meta.main) {
  // 0 waits, 1 observes service and 2 is a deadlock before service.
  console.log(evaluate([[0, 1, 2], [0], []], [false, true, false]));
  const cycle: Edge[] = [[0, "skip", 1], [1, "skip", 0]];
  const edges: Edge[] = [...cycle, [0, "serve", 1], [1, "serve", 0]];
  console.log(
    "labelled",
    fairness(edges, cycle, (e) => e[1] === "serve", (s) => s),
  );
  console.log("endpoints", fairness(edges, cycle, () => true, (s) => s));
}
