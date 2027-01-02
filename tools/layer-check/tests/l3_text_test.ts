// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";
import { judge } from "../src/check.ts";
import { l3TextProblem } from "../src/l3_text.ts";
import { collectUnits } from "../src/units.ts";

Deno.test("L3 checks text data independently of delimiter matching", () => {
  for (
    const code of [
      "[g [f x]]",
      "[f (g x)]",
      '[f "\\(a\\)"]',
      '[f ""a%28b%29""]',
      '[f "q\\";;\\("]',
      '[a "[]" ;; )\n "ok"]',
      '(f "()")',
      '[x] {t "(a)"}',
      '[f ""] (g "()")',
    ]
  ) {
    assertEquals(l3TextProblem(code), undefined, code);
  }
  for (
    const code of [
      '[f "("]',
      '[f ")"]',
      '[[f "a(b)"]]',
      '[f "\\\\("]',
      '[x ""a\\(""]',
      '[f "]("]',
      '[f "\n("]',
      '[f ";;("]',
      '[f """a(b)"""]',
      '[x ;; ]\r\n "y)"]',
    ]
  ) {
    assert(l3TextProblem(code) !== undefined, code);
  }
});

Deno.test("agreement of the two readers cannot waive the text rule", () => {
  const read = { kind: "read" as const, refusals: [] };
  const unit = { file: "text.k7", line: 1, label: "text", code: '[r\n "(a)"]' };
  const v = judge(unit, read, read, new Set(), new Map());
  assert(!v.ok);
  assertEquals(v.refusals, []);
  assertEquals(v.reason, "unescaped parenthesis in L3 text at line 2");
});

Deno.test("all collected listings and K7PL examples respect L3 text escaping", async () => {
  const root = await Deno.realPath(new URL("../../../", import.meta.url));
  const units = await collectUnits(root);
  assert(units.some((u) => u.file === "tests/layers/well-layered.k7"));
  assert(units.some((u) => u.label === "lst:fonction-pure"));
  for (const unit of units) {
    assertEquals(l3TextProblem(unit.code), undefined, unit.file + " " + unit.label);
  }
});
