// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";
import { pins } from "../src/bump_lean.ts";

Deno.test("validate every Lean pin before writing any file", () => {
  const root = new URL("../../../", import.meta.url);
  const read = (file: string) => Deno.readTextFileSync(new URL(file, root));
  const main = read("lakefile.lean");
  const formal = read("spec/formal-chain/lakefile.lean");
  const revision = "f".repeat(40);
  const next = pins(main, formal, "v99.1.2", revision);
  assertEquals(next.root.split('@ "v99.1.2"').length, 4);
  assert(next.formal.includes('@"' + revision + '"'));
  for (const [a, b] of [[main + main, formal], [main, ""], ["", formal]]) {
    let bad = false;
    try {
      pins(a, b, "v99.1.2", revision);
    } catch {
      bad = true;
    }
    assert(bad);
  }
});
