// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Original contrast: a toy expander on a fixed compiler and source.
// The read log belongs to expansion, not to the generated program.
type Source = "constant" | "load";
type Profile = { mode: "closed" } | { mode: "snapshot"; value: string };
function expand(source: Source, p: Profile) {
  if (source === "load" && p.mode === "closed") return undefined;
  const external = source === "load" && p.mode === "snapshot";
  const value = external ? p.value : "local";
  return { reads: external ? [value] : [], code: { op: "emit", value } };
}
Deno.test("closed inputs and snapshot replay separate two effects", () => {
  assertEquals(expand("load", { mode: "closed" }), undefined);
  assertEquals(expand("constant", { mode: "closed" }), {
    reads: [],
    code: { op: "emit", value: "local" },
  });
  const run = expand("load", { mode: "snapshot", value: "a" });
  assert(run);
  assertEquals(run.reads, ["a"]);
  assertEquals(expand("load", { mode: "snapshot", value: run.reads[0] }), run);
});
Deno.test("changing a tracked input distinguishes a source-only cache from full expansion", () => {
  for (const track of [false, true]) {
    const cache = new Map<string, ReturnType<typeof expand>>();
    for (const value of ["a", "b"]) {
      const key = JSON.stringify(track ? ["load", value] : ["load"]);
      const fresh = expand("load", { mode: "snapshot", value });
      if (!cache.has(key)) cache.set(key, fresh);
      const old = cache.get(key);
      assert(old && fresh);
      assertEquals(old.code.value === fresh.code.value, track || value === "a");
    }
  }
});
