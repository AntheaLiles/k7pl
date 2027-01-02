// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

/** C7 experiment: positive transitive closure by right extension.
 * One append-only table. [start,end) is the most recent delta. */
export type Edge = readonly [number, number];

// C3/C7 experiment only. For the paired columns the write domain is the complement
// of one borrowed interval. A token can be shared until its scope ends.
// Revocation invalidates every alias, including across identical intervals.
export type Encoding = "range" | "rows";
type ReadCap = { readonly grade: "cartesian"; check(index: number): void };

export class Permissions {
  #tags: Uint8Array;
  #bounds = new Uint32Array(2);
  #active?: ReadCap;
  #changes = 0;
  #reads = 0;
  #writes = 0;
  constructor(readonly capacity: number, readonly encoding: Encoding) {
    if (!Number.isSafeInteger(capacity) || capacity < 0 || capacity > 2 ** 20) {
      throw new RangeError("capacity");
    }
    this.#tags = new Uint8Array(encoding === "rows" ? capacity : 0);
  }
  #inside(i: number) {
    if (!Number.isInteger(i) || i < 0 || i >= this.capacity) {
      throw new RangeError("row");
    }
    return this.encoding === "rows"
      ? this.#tags[i] === 1
      : this.#bounds[0] <= i && i < this.#bounds[1];
  }
  write(i: number) {
    if (this.#inside(i)) throw new Error("borrowed");
    this.#writes++;
  }
  #convert(begin: number, end: number, read: boolean) {
    if (this.encoding === "rows") {
      this.#tags.fill(Number(read), begin, end);
      this.#changes += end - begin;
    }
    this.#bounds[0] = read ? begin : 0;
    this.#bounds[1] = read ? end : 0;
    this.#changes += 8;
  }
  freeze(begin: number, end: number): ReadCap {
    if (this.#active) throw new Error("live loan");
    if (
      !Number.isInteger(begin) || !Number.isInteger(end) || begin < 0 ||
      end > this.capacity || begin >= end
    ) throw new RangeError("window");
    const cap: ReadCap = Object.freeze({
      grade: "cartesian",
      check: (i: number) => {
        if (this.#active !== cap || !this.#inside(i)) {
          throw new Error("invalid read");
        }
        this.#reads++;
      },
    });
    this.#convert(begin, end, true);
    this.#active = cap;
    return cap;
  }
  release(cap: ReadCap) {
    if (!this.#active || this.#active !== cap) throw new Error("wrong loan");
    const [begin, end] = this.#bounds;
    this.#active = undefined;
    this.#convert(begin, end, false);
  }
  report() {
    if (this.#active) throw new Error("unreleased loan");
    return {
      readChecks: this.#reads,
      writeChecks: this.#writes,
      conversionBytes: this.#changes,
      reservedBytes: this.#bounds.byteLength + this.#tags.byteLength,
    };
  }
}

export function closure(
  n: number,
  edges: readonly Edge[],
  mode: "naive" | "delta",
  freeze: "view" | "copy" = "view",
  permissions?: Encoding,
) {
  // Limit allocations in this small reference implementation.
  if (!Number.isInteger(n) || n < 0 || n > 1024) {
    throw new RangeError("vertex count");
  }
  const guards = permissions ? new Permissions(n * n, permissions) : undefined;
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
    guards?.write(count);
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
    const cap = begin < end ? guards?.freeze(begin, end) : undefined;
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
      cap?.check(begin + i);
      scanned++;
      const x = from[i];
      for (const z of outgoing[to[i]]) {
        probes++;
        insert(x, z);
      }
    }
    if (cap) guards!.release(cap);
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
    permissions: guards?.report(),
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
