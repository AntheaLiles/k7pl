// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";
import { findings } from "../src/zizmor.ts";

Deno.test("SARIF requires a run and a result array in every run", () => {
  for (const doc of [null, {}, { runs: [] }, { runs: [{}] }]) {
    let bad = false;
    try {
      findings(doc);
    } catch {
      bad = true;
    }
    assert(bad);
  }
  const clean = { results: [] };
  assertEquals(findings({ runs: [clean] }), []);
  const hit = { results: [{ ruleId: "x\n::warning::" }] };
  const rows = findings({ runs: [clean, hit] });
  assertEquals(rows, ['["x\\n::warning::","?","?"]']);
});
