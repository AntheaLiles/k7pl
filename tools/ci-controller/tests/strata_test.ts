// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";
import {
  cycle,
  dependencies,
  type Dependency,
  products,
  query,
  solve,
} from "../../case-study-iii/strata.ts";
import type { Edge } from "../../case-study-iii/reachability.ts";

const diamond: Edge[] = [[0, 1], [0, 2], [1, 3], [2, 3]];

Deno.test("declared vertices survive negation, alternate proofs survive deletion", () => {
  const inserted: Edge[] = [...diamond, [3, 4]];
  const removed = inserted.filter(([x]) => x !== 1);
  for (const mode of ["naive", "delta"] as const) {
    const r = query(5, diamond, 2, mode);
    assertEquals(r.certificate, {
      status: "sat",
      spent: 2,
      levels: [0, 0, 0, 1],
    });
    assertEquals(r.missing, [0, 4]);
    assertEquals(r.table?.deltas, [4, 1, 0]);
    assertEquals(
      [r.table?.scanned, r.table?.probes],
      mode === "delta" ? [5, 2] : [9, 4],
    );
    assertEquals(query(4, diamond, 2, mode).missing, [0]);
    assertEquals(query(5, inserted, 2, mode).missing, [0]);
    assertEquals(query(5, removed, 2, mode).missing, [0]);
  }
  assertEquals(products(diamond, 4, 3), [["0->1", "1->3"], ["0->2", "2->3"]]);
  assertEquals(products(removed, 4, 3).length, 1);
  assertEquals(products([...diamond, diamond[0]], 4, 3).length, 2);
  assertEquals(query(5, diamond, 1, "delta"), {
    certificate: { status: "unknown", spent: 1 },
  });
  assertEquals(solve(4, dependencies, 0).status, "unknown");
});

Deno.test("later derivations, cyclic growth and Boolean saturation are distinct", () => {
  const loop: Edge[] = [[0, 0]];
  assertEquals(query(1, loop, 2, "delta").table?.deltas, [1, 0]);
  for (let i = 1; i <= 8; i++) assertEquals(products(loop, i, 0).length, i);
  const direct: Edge[] = [...diamond, [0, 3]];
  assertEquals(query(5, direct, 2, "delta").table?.deltas, [5, 0]);
  assertEquals(products(direct, 4, 3).length, 3);
  assertEquals(query(5, direct, 2, "delta").certificate.spent, 2);
});

Deno.test("negative cycle certificates agree with all 256 signed graphs on two predicates", () => {
  const bad: Dependency[] = [[0, 0, true]];
  assertEquals(cycle(bad), bad);
  assertEquals(solve(1, bad, 1).status, "unsat");
  assertEquals(cycle(dependencies), undefined);
  for (let mask = 0; mask < 256; mask++) {
    const deps: Dependency[] = [];
    for (let i = 0; i < 8; i++) {
      if (mask & (1 << i)) deps.push([i >> 2, (i >> 1) & 1, !!(i & 1)]);
    }
    const witness = cycle(deps);
    const result = solve(2, deps, 4);
    assertEquals(result.status, witness ? "unsat" : "sat");
    if (witness) {
      assert(witness[0][2]);
      witness.forEach((edge, i) => {
        assert(deps.includes(edge));
        assertEquals(edge[1], witness[(i + 1) % witness.length][0]);
      });
    }
  }
});
