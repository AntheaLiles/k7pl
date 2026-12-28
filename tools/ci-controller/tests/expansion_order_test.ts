// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Original probes for Expand. Free words distinguish events, numeric cost forgets order.
type Slot = "a" | "b" | 0 | 1;
const arg = ["x", "y"] as const;
function inline(t: Slot[]): string {
  return t.map((s) => typeof s === "number" ? arg[s] : s).join("");
}
function prefix(t: Slot[]): string {
  return t.filter((s) => typeof s === "string").join("") +
    t.flatMap((s) => typeof s === "number" ? [arg[s]] : []).join("");
}
function templates(n: number): Slot[][] {
  if (!n) return [[]];
  const shorter = templates(n - 1);
  return [
    [],
    ...(["a", "b", 0, 1] as const).flatMap((s) =>
      shorter.map((t) => [s, ...t])
    ),
  ];
}
Deno.test("prefix and interleaving have identical unit cost but differ exactly at inversions", () => {
  const domain = templates(5);
  assertEquals(domain.length, 1365);
  for (const t of domain) {
    const inverted = t.some((s, i) =>
      typeof s === "string" && t.slice(0, i).some((u) => typeof u === "number")
    );
    assertEquals(prefix(t) === inline(t), !inverted);
    assertEquals(prefix(t).length, inline(t).length);
  }
  assertEquals(inline(["a", 0, "b"]), "axb");
  assertEquals(prefix(["a", 0, "b"]), "abx");
  assertEquals(inline([0, 1, 0]), "xyx");
  assert(inline([0, 1, 0]) !== "xxy");
});

Deno.test("exclusive paths, sequential duplication and a shared argument give different demands", () => {
  const branches: Slot[][] = [["a", 0], [0, "b"]];
  const count = (t: Slot[]) => t.filter((s) => s === 0).length;
  assertEquals(count(branches.flat()), 2);
  assertEquals(Math.max(...branches.map(count)), 1);
  assertEquals(branches.map(inline), ["ax", "xb"]);
  assertEquals(inline([0, 0]), "xx");
  function observe(n: number, policy: "name" | "value" | "need") {
    let trace = "";
    const emit = () => {
      trace += "x";
      return 1;
    };
    let cell = policy === "value" ? emit() : undefined;
    const demand = () => policy === "name" ? emit() : (cell ??= emit());
    let total = 0;
    for (let i = 0; i < n; i++) total += demand();
    assertEquals(total, n);
    return trace;
  }
  for (const n of [0, 1, 2]) {
    const byName = observe(n, "name"),
      eager = observe(n, "value"),
      shared = observe(n, "need");
    assertEquals(
      [byName, eager, shared],
      [["", "x", ""], ["x", "x", "x"], ["xx", "x", "x"]][n],
    );
  }
});
