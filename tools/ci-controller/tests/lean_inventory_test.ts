// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

const ROOT = new URL("../../../", import.meta.url).pathname;
const json = (path: string): Record<string, unknown> =>
  JSON.parse(Deno.readTextFileSync(ROOT + path));
const source = (path: string): string => Deno.readTextFileSync(ROOT + path);

Deno.test("surface inventory remains explicitly bounded", () => {
  const x = json("tests/surface-form-inventory.json");
  const claim = String(x.claim_scope).toLowerCase();
  assertEquals(x.schema_version, 1);
  assert(claim.includes("bounded") && claim.includes("not a complete grammar") &&
    claim.includes("parser specification"));
});

Deno.test("surface entries have unique IDs, supported states, sources and obligations", () => {
  const x = json("tests/surface-form-inventory.json");
  const rows = x.entries as Record<string, unknown>[];
  const ids = rows.map((r) => String(r.id));
  assertEquals(new Set(ids).size, ids.length);
  const states = new Set([
    "structural-reader-implemented", "position-model-implemented",
    "unresolved-normative-conflict", "interface-specified",
    "lexical-recognition-only", "concept-only", "surface-semantics-partial",
    "surface-example-only", "mentioned-without-complete-grammar",
    "grammar-specified", "surface-outer-form-parser-implemented",
  ]);
  for (const row of rows) {
    const id = String(row.id);
    assert(states.has(String(row.status)), id);
    assert(Array.isArray(row.sources) && row.sources.length > 0, id);
    assert(Array.isArray(row.open_obligations) && row.open_obligations.length > 0, id);
    for (const path of row.sources as string[]) assert(Deno.statSync(ROOT + path).isFile, path);
    for (const path of (row.implemented_by ?? []) as string[]) assert(Deno.statSync(ROOT + path).isFile, path);
  }
});

Deno.test("all elaboration and specialised notation families remain distinct", () => {
  const rows = json("tests/surface-form-inventory.json").entries as Record<string, unknown>[];
  const elaborations = rows.filter((r) => r.kind === "elaboration-family").map((r) => r.id).sort();
  assertEquals(elaborations, [
    "actor-on-clause", "glyph-alias", "ordinary-macro",
    "point-free-notation", "r-x-expressions", "sugared-form",
  ]);
  const byId = new Map(rows.map((r) => [String(r.id), r]));
  for (const id of ["tacit-trains", "structured-patterns", "compiler-introspection"]) {
    assertEquals(byId.get(id)?.kind, "specialised-notation");
  }
  assertEquals(byId.get("tacit-trains")?.status, "surface-example-only");
  assertEquals(byId.get("structured-patterns")?.status, "mentioned-without-complete-grammar");
  assertEquals(byId.get("compiler-introspection")?.status, "mentioned-without-complete-grammar");
});

Deno.test("ERR-TOP-001 remains unresolved and sourced", () => {
  const x = json("tests/surface-form-inventory.json");
  const rows = x.normative_conflicts as Record<string, unknown>[];
  const c = rows.find((r) => r.id === "ERR-TOP-001-parentheses-inside-square-forms");
  assert(c !== undefined);
  assertEquals(c.status, "unresolved");
  assertEquals([...(c.sources as string[])].sort(), [
    "spec/Spec/C5/InPractice.lean",
    "spec/Spec/C5/UniversalSExpressions.lean",
  ]);
});

Deno.test("elaboration theorem remains a proof sketch under review", () => {
  const x = json("tests/surface-form-inventory.json");
  const t = x.elaboration_theorem as Record<string, unknown>;
  assertEquals(t.state, "under-review");
  assertEquals(t.evidence, "proofsketch");
  const s = source(String(t.source));
  assert(s.includes('state := "under-review"') && s.includes('evidence := "proofsketch"'));
});

Deno.test("surface reader inventory markers match Lean sources", () => {
  const s = source("src/K7pl/Frontend/Surface.lean");
  const l = source("src/K7pl/Frontend/LayeredText.lean");
  for (const marker of ["readSurfaceStructure", "SyntacticPosition", "delimiterMeaning",
    "| atom (atomClass : AtomClass)"]) assert(s.includes(marker), marker);
  assert(l.includes("trainGlyphs") && l.includes("classifyAtom"));
});

Deno.test("term inventory counts all 50 productions and retains C2/C3 provenance", () => {
  const x = json("tests/term-constructor-inventory.json");
  const rows = x.constructors as Record<string, unknown>[];
  assertEquals(x.scope, "canonical-core-term-grammar");
  assertEquals(x.counts, { values: 13, computations: 37, c3_governed: 49, c2_governed: 1, total: 50 });
  assertEquals(rows.length, 50);
  assertEquals(rows.filter((r) => r.category === "value").length, 13);
  assertEquals(rows.filter((r) => r.category === "computation").length, 37);
  assertEquals(new Set(rows.map((r) => r.tag)).size, 50);
  assertEquals(new Set(rows.map((r) => r.lean_constructor)).size, 50);
  assertEquals(rows.filter((r) => r.rule_source === "C3").length, 49);
  assertEquals(rows.filter((r) => r.rule_source === "C2").length, 1);
  const fix = rows.find((r) => r.tag === "fix");
  assert(fix !== undefined);
  assertEquals([fix.category, fix.tag, fix.lean_constructor, fix.production, fix.rule_source],
    ["computation", "fix", "fixPoint", "fix v", "C2"]);
});

Deno.test("all 50 constructors retain explicit unknown surface and elaboration mappings", () => {
  const x = json("tests/term-constructor-inventory.json");
  const c = x.surface_mapping_contract as Record<string, unknown>;
  assertEquals(c.status, "not-specified-for-all-core-productions");
  assert(typeof c.completion_rule === "string");
  assertEquals(c.allowed_evidence_level, ["none", "documentary", "tested", "proved"]);
  const rows = x.constructors as Record<string, unknown>[];
  assertEquals(rows.length, 50);
  for (const r of rows) {
    assertEquals(r.surface_status, "not-specified", String(r.tag));
    assertEquals(r.surface_production, null, String(r.tag));
    assertEquals(r.surface_source, null, String(r.tag));
    assertEquals(r.elaboration_status, "not-specified", String(r.tag));
    assertEquals(r.elaboration_rule, null, String(r.tag));
    assertEquals(r.evidence_level, "none", String(r.tag));
  }
  const s = source("src/K7pl/Language/Syntax.lean");
  const constructorInventory = s.split("inductive TermConstructor where", 2)[1]?.split("deriving", 2)[0] ?? "";
  const values = s.split("inductive Value where", 2)[1]?.split("/-- The thirty-seven computation forms", 2)[0] ?? "";
  const computations = s.split("inductive Computation where", 2)[1] ?? "";
  for (const r of rows) {
    const tag = String(r.tag), ctor = String(r.lean_constructor);
    assert(constructorInventory.includes(`| ${tag}`) || constructorInventory.includes(` ${tag}`), tag);
    const block = r.category === "value" ? values : computations;
    assert(block.includes(`| ${ctor} `) || block.includes(`| ${ctor}`), ctor);
  }
});
