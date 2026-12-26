// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { compare, reports } from "../src/differential.ts";
import { assert, assertEquals } from "./assert.ts";

function rejects(action: () => unknown): void {
  let failed = false;
  try {
    action();
  } catch {
    failed = true;
  }
  assert(failed);
}

Deno.test("only a tree syntax error can match Lean parse failure", () => {
  const kind = "unreadable";
  const detail = "failure";
  assertEquals(reports({ kind, failure: "parse", detail }, false), null);
  rejects(() => reports({ kind, failure: "parse", detail }, true));
  rejects(() => reports({ kind, failure: "execution", detail }, false));
  rejects(() => compare("parse", null, []));
});

Deno.test("ordered observations retain messages and both source sites", () => {
  const first = { code: "A", message: "é", site: "one" };
  const last = { code: "B", message: "b", site: "two" };
  const rows = reports({ kind: "read", refusals: [first, last] }, true);
  assertEquals(rows, [["A", "é", "one"], ["B", "b", "two"]]);
  rejects(() => compare("order", rows, [...(rows ?? [])].reverse()));
  rejects(() => compare("message", rows, [["A", "e", "one"], ["B", "b", "two"]]));
  rejects(() => compare("site", rows, [["A", "é", "one"], ["B", "b", "one"]]));
});
