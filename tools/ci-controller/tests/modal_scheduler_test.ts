// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { check, graph, replay } from "../../modal/scheduler.ts";
import { assert, assertEquals } from "./assert.ts";

Deno.test("TLA-03 each missing fairness assumption exposes exactly its own fibre", () => {
  for (
    const obligations of [[], ["A"], ["B"], ["A", "B"], ["B", "A"]] as const
  ) {
    const required: readonly string[] = obligations;
    assertEquals(check(graph, obligations), {
      feasible: true,
      avoidsA: !required.includes("A"),
      avoidsB: !required.includes("B"),
      eventuallyEachServed: obligations.length === 2,
    });
  }
});

Deno.test("TLA-03 the same pc need not mean the same service history", () => {
  const once = graph[0].A, twice = graph[once].A;
  assert(twice !== 0 && twice !== once);
  assertEquals(graph[twice].A, once);
  assertEquals(graph[twice].stay, twice);
  assertEquals(graph[once].B, graph[graph[0].B].A);
});

Deno.test("TLA-03 reject incomplete dumps and unknown action names", () => {
  for (
    const bad of [
      "strict digraph DiskGraph {}",
      '1 -> 2 [label="Wake",color="black"];',
    ]
  ) {
    let rejected = false;
    try {
      replay(bad);
    } catch (e) {
      rejected = e instanceof Error && /Incomplete|Unexpected/.test(e.message);
    }
    assert(rejected);
  }
});
