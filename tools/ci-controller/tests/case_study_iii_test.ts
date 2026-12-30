// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { closure, type Edge } from "../../case-study-iii/reachability.ts";
import { assert, assertEquals } from "./assert.ts";

// Independent oracle. Start from edges alone, without a reflexive diagonal.
function warshall(n: number, edges: Edge[]) {
  const rows = Array.from({ length: n }, () => Array<boolean>(n).fill(false));
  for (const [x, y] of edges) rows[x][y] = true;
  for (let k = 0; k < n; k++) {
    for (let i = 0; i < n; i++) {
      for (let j = 0; j < n; j++) {
        rows[i][j] ||= rows[i][k] && rows[k][j];
      }
    }
  }
  return rows.flatMap((row, x) =>
    row.flatMap((yes, y) => yes ? [n * x + y] : [])
  );
}

function rounds(n: number, result: ReturnType<typeof closure>) {
  let offset = 0;
  return result.deltas.map((size) => {
    const ids = Array.from(
      { length: size },
      (_, i) => n * result.source[offset + i] + result.target[offset + i],
    );
    offset += size;
    return ids.sort((a, b) => a - b);
  });
}

Deno.test("C7: all 512 directed three-vertex graphs agree by round and with Warshall", () => {
  for (let mask = 0; mask < 512; mask++) {
    const edges: Edge[] = [];
    for (let i = 0; i < 9; i++) {
      if (mask & (1 << i)) edges.push([Math.floor(i / 3), i % 3]);
    }
    const naive = closure(3, edges, "naive"),
      delta = closure(3, edges, "delta");
    for (const mode of ["naive", "delta"] as const) {
      const view = mode === "naive" ? naive : delta;
      const copy = closure(3, edges, mode, "copy");
      assertEquals(rounds(3, copy), rounds(3, view));
      assertEquals([copy.adjacent, copy.sameRow, copy.scanned, copy.probes], [
        view.adjacent,
        view.sameRow,
        view.scanned,
        view.probes,
      ]);
      assertEquals([view.copiedBytes, view.peakCopyBytes], [0, 0]);
      assertEquals(copy.copiedBytes, 8 * view.scanned);
      assertEquals(
        copy.peakCopyBytes,
        8 * (mode === "naive" ? view.source.length : Math.max(...view.deltas)),
      );
    }
    const result = rounds(3, delta);
    assertEquals(result, rounds(3, naive));
    assertEquals(result.flat().sort((a, b) => a - b), warshall(3, edges));
    assertEquals(delta.deltas.at(-1), 0);
    assert(delta.deltas.length - 2 <= 9 - edges.length);
    assertEquals(delta.scanned, delta.source.length);
    assert(delta.probes <= naive.probes);
  }
});

Deno.test("C7: frozen deltas, duplicate seeds, empty domain and cycles", () => {
  const edges: Edge[] = [[0, 1], [0, 1], [1, 2], [2, 3]];
  for (const mode of ["naive", "delta"] as const) {
    assertEquals(closure(4, edges, mode).deltas, [3, 2, 1, 0]);
    assertEquals(closure(0, [], mode).deltas, [0, 0]);
    assertEquals(closure(2, [[0, 1], [1, 0]], mode).deltas, [2, 2, 0]);
  }
});

Deno.test("C7: index adjacency, row boundaries and duplicated inputs", () => {
  const row = closure(3, [[0, 0], [0, 1], [0, 1], [0, 2]], "delta", "copy");
  // Actual probe addresses: 0,1,1,2 then 0,1,2 from extending (0,0).
  assertEquals(
    [row.sameRow, row.adjacent, row.copiedBytes, row.peakCopyBytes],
    [6, 4, 24, 24],
  );
  const cross = closure(3, [[0, 2], [1, 0]], "delta");
  assertEquals([cross.sameRow, cross.adjacent], [1, 1]);
  const empty = closure(0, [], "naive", "copy");
  assertEquals([empty.adjacent, empty.sameRow, empty.peakCopyBytes], [0, 0, 0]);
});

Deno.test("C7: invalid graph inputs cannot alias a different cell", () => {
  for (
    const [n, edges] of [[-1, []], [1025, []], [2, [[0, 2]]], [2, [[-1, 0]]], [
      2,
      [[1.5, 1]],
    ]] as const
  ) {
    let rejected = false;
    try {
      closure(n, edges, "delta");
    } catch (error) {
      rejected = error instanceof RangeError;
    }
    assert(rejected);
  }
});
