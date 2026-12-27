// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

/** C7 experiment: positive transitive closure by right extension.
 * One append-only table. [start,end) is the most recent delta. */
export type Edge = readonly [number, number];

export function closure(
  n: number,
  edges: readonly Edge[],
  mode: "naive" | "delta",
) {
  // Limit allocations in this small reference implementation.
  if (!Number.isInteger(n) || n < 0 || n > 1024) {
    throw new RangeError("vertex count");
  }
  const source = new Uint32Array(n * n);
  const target = new Uint32Array(n * n);
  const known = new Uint8Array(n * n);
  const outgoing: number[][] = Array.from({ length: n }, () => []);
  let count = 0;
  function insert(x: number, y: number) {
    const index = x * n + y;
    if (known[index]) return false;
    known[index] = 1;
    source[count] = x;
    target[count++] = y;
    return true;
  }
  for (const [x, y] of edges) {
    if (
      !Number.isInteger(x) || !Number.isInteger(y) || x < 0 || y < 0 ||
      x >= n || y >= n
    ) {
      throw new RangeError("edge outside vertex domain");
    }
    if (insert(x, y)) outgoing[x].push(y);
  }
  const deltas = [count];
  let start = 0, scanned = 0, probes = 0;
  while (true) {
    const end = count;
    // Freeze the read range so discoveries cannot re-enter this same round.
    for (let i = mode === "delta" ? start : 0; i < end; i++) {
      scanned++;
      for (const z of outgoing[target[i]]) {
        probes++;
        insert(source[i], z);
      }
    }
    deltas.push(count - end);
    if (count === end) break;
    start = end;
  }
  return {
    source: source.subarray(0, count),
    target: target.subarray(0, count),
    deltas,
    scanned,
    probes,
    tableBytes: source.byteLength + target.byteLength + known.byteLength,
  };
}

if (import.meta.main) {
  const n = 32;
  const chain: Edge[] = Array.from({ length: n - 1 }, (_, i) => [i, i + 1]);
  const cycle: Edge[] = [...chain, [n - 1, 0]];
  const star: Edge[] = Array.from({ length: n - 1 }, (_, i) => [0, i + 1]);
  for (const [graph, edges] of Object.entries({ chain, cycle, star })) {
    for (const mode of ["naive", "delta"] as const) {
      const { source, deltas, scanned, probes, tableBytes } = closure(
        n,
        edges,
        mode,
      );
      console.log(
        JSON.stringify({
          graph,
          n,
          mode,
          facts: source.length,
          deltas,
          scanned,
          probes,
          tableBytes,
        }),
      );
    }
  }
}
