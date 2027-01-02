// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { closure, type Edge } from "./reachability.ts";

// Bounded Case III reference solver. One unit buys one complete candidate
// assignment, regardless of wall time. Not the compiler or its SMT backend.
export type Dependency = readonly [
  head: number,
  body: number,
  negative: boolean,
];
export function solve(
  size: number,
  deps: readonly Dependency[],
  budget: number,
) {
  if (
    !Number.isInteger(size) || size < 1 || size > 6 ||
    !Number.isSafeInteger(budget) || budget < 0
  ) {
    throw new RangeError("solver bounds");
  }
  for (const [x, y] of deps) {
    for (const v of [x, y]) {
      if (!Number.isInteger(v) || v < 0 || v >= size) {
        throw new RangeError("unknown predicate");
      }
    }
  }
  let spent = 0;
  for (let i = 0; i < size ** size; i++) {
    if (spent === budget) return { status: "unknown", spent } as const;
    spent++;
    const levels = Array.from(
      { length: size },
      (_, j) => Math.floor(i / size ** (size - 1 - j)) % size,
    );
    if (deps.every(([x, y, neg]) => levels[x] >= levels[y] + Number(neg))) {
      return { status: "sat", spent, levels } as const;
    }
  }
  return { status: "unsat", spent } as const;
}

// Independent witness: start with a negative edge, then find a path back.
export function cycle(deps: readonly Dependency[]): Dependency[] | undefined {
  for (const first of deps) {
    if (!first[2]) continue;
    const queue: Dependency[][] = [[first]], seen = new Set<number>();
    for (const path of queue) {
      const p = path[path.length - 1][1];
      if (p === first[0]) return path;
      if (seen.has(p)) continue;
      seen.add(p);
      for (const d of deps) if (d[0] === p) queue.push([...path, d]);
    }
  }
}

// Predicates 0..3: edge, vertex, reach, missing. Head to body.
// Missing is a closed-world complement of the completed Boolean query.
export const dependencies: Dependency[] = [[2, 0, false], [2, 2, false], [
  3,
  1,
  false,
], [3, 2, true]];
export function query(
  n: number,
  edges: readonly Edge[],
  budget: number,
  mode: "naive" | "delta",
) {
  const certificate = solve(4, dependencies, budget);
  if (certificate.status !== "sat") return { certificate };
  if (n < 1) throw new RangeError("source a must exist");
  const table = closure(n, edges, mode);
  const reached = new Set<number>();
  table.source.forEach((v, i) => {
    if (v === 0) reached.add(table.target[i]);
  });
  const missing = Array.from({ length: n }, (_, i) => i).filter((x) =>
    !reached.has(x)
  );
  return { certificate, table, missing };
}

// Positive path provenance only. Every list denotes a product of base
// edge tags. Alternative lists are added, including later derivations.
// Depth, not Boolean stability, bounds this deliberately small enumerator.
export function products(
  edges: readonly Edge[],
  depth: number,
  target: number,
) {
  if (!Number.isInteger(depth) || depth < 0 || depth > 8) {
    throw new RangeError("depth");
  }
  const unique = [...new Map(edges.map((e) => [e.join(","), e])).values()];
  let paths = [{ v: 0, tags: [] as string[] }];
  const result: string[][] = [];
  for (let i = 0; i < depth; i++) {
    const next: typeof paths = [];
    for (const { v, tags } of paths) {
      for (const [x, y] of unique) {
        if (v === x) {
          const term = [...tags, x + "->" + y];
          next.push({ v: y, tags: term });
          if (y === target) result.push(term);
        }
      }
    }
    paths = next;
  }
  return result;
}
