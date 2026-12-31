// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { checkResult, compare, reports } from "../src/differential.ts";
import { computation } from "../src/kast.ts";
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

Deno.test("only a literal can be a value, and stuck operands must match directly", () => {
  const one = { node: "KToken", sort: { name: "Int" }, token: "1" };
  const flag = { node: "KToken", sort: { name: "Bool" }, token: "true" };
  const wrapper = { node: "KApply", label: { name: "wrapper" }, args: [one] };
  checkResult("value", one, "1");
  rejects(() => checkResult("nested value", wrapper, "1"));
  const add = { node: "KApply", label: { name: "k7Add" }, args: [flag, one] };
  const expected = { label: "k7Add", operands: ["true", "1"] };
  checkResult("stuck", add, expected);
  rejects(() => checkResult("wrong root", add, { ...expected, label: "k7Lt" }));
  rejects(() => checkResult("nested", { ...add, args: [flag, wrapper] }, expected));
  const wrongSort = { ...flag, sort: { name: "Int" } };
  rejects(() => checkResult("sort", { ...add, args: [wrongSort, one] }, expected));
});

Deno.test("the generated counter cannot be mistaken for an example result", () => {
  const file = new URL("fixtures/accepted.json", import.meta.url);
  const doc = JSON.parse(Deno.readTextFileSync(file));
  const [k, counter] = doc.term.args;
  const six = { node: "KToken", sort: { name: "Int" }, token: "6" };
  k.args[0].items = [six];
  doc.term.args = [counter, k];
  assertEquals(computation(doc), six);
  doc.term.args = [counter];
  rejects(() => computation(doc));
  doc.term.args = [counter, k, k];
  rejects(() => computation(doc));
  doc.term.args = [k];
  k.args[0].items.push(six);
  rejects(() => computation(doc));
});
