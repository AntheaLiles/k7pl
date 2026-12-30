// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

/** C7 experiment: positive transitive closure by right extension.
 * One append-only table. [start,end) is the most recent delta. */
export type Edge = readonly [number, number];

export function closure(
  n: number,
  edges: readonly Edge[],
  mode: "naive" | "delta",
  freeze: "view" | "copy" = "view",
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
  let previous = -1,
    adjacent = 0,
    sameRow = 0,
    copiedBytes = 0,
    peakCopyBytes = 0;
  function insert(x: number, y: number) {
    const index = x * n + y;
    // Logical access stream to the byte index, including seeds and duplicates.
    if (previous >= 0) {
      if (Math.abs(index - previous) === 1) adjacent++;
      if (Math.floor(previous / n) === x) sameRow++;
    }
    previous = index;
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
    const begin = mode === "delta" ? start : 0;
    const window = (column: Uint32Array) =>
      freeze === "copy"
        ? column.slice(begin, end)
        : column.subarray(begin, end);
    const from = window(source), to = window(target);
    if (freeze === "copy") {
      const bytes = from.byteLength + to.byteLength;
      copiedBytes += bytes;
      peakCopyBytes = Math.max(peakCopyBytes, bytes);
    }
    for (let i = 0; i < to.length; i++) {
      scanned++;
      for (const z of outgoing[to[i]]) {
        probes++;
        insert(from[i], z);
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
    adjacent,
    sameRow,
    copiedBytes,
    peakCopyBytes,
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
      for (const freeze of ["view", "copy"] as const) {
        const { source, target: _target, ...metrics } = closure(
          n,
          edges,
          mode,
          freeze,
        );
        console.log(
          JSON.stringify({
            graph,
            n,
            mode,
            facts: source.length,
            freeze,
            ...metrics,
          }),
        );
      }
    }
  }
}
