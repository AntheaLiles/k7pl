// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { assert } from "./assert.ts";

const ROOT = new URL("../../../", import.meta.url).pathname;
const source = (path: string): string => Deno.readTextFileSync(ROOT + path);
const isFile = (path: string): boolean => {
  try {
    return Deno.statSync(ROOT + path).isFile;
  } catch {
    return false;
  }
};

const syntaxSources = [
  "lexicon/syntax/layers.k",
  "lexicon/syntax/crossings.k",
  "lexicon/syntax/reader.k",
  "lexicon/syntax/tokens.k",
  "lexicon/syntax/stream.k",
  "lexicon/syntax/balance.k",
  "lexicon/syntax/refusals.k",
  "lexicon/syntax/codes.k",
];

Deno.test("the original lexicon directory hierarchy and K sources are retained", () => {
  for (const path of [
    "lexicon/lexicon.k",
    ...syntaxSources,
    "lexicon/lexemes/literals.k",
    "lexicon/lexemes/add.k",
    "lexicon/lexemes/lt.k",
    "lexicon/lexemes/select.k",
    "lexicon/models/native-boundary.k",
  ]) {
    assert(isFile(path), path);
  }
  const inventory = source("lexicon/INVENTORY.md");
  for (const path of syntaxSources) assert(inventory.includes(path), path);
});

Deno.test("the existing Lean reader exposes both K reader algorithms", () => {
  const lean = source("src/K7pl/Frontend/LayeredText.lean");
  for (const marker of [
    "def tokenizeTree",
    "def tokenizeStream",
    "def readTree",
    "def readTreeStructure",
    "def readStream",
    "def nestingCode",
    "def diagnosticCodes",
  ]) {
    assert(lean.includes(marker), marker);
  }
});

Deno.test("K refusal identifiers and messages are represented by the Lean reader", () => {
  const k = source("lexicon/syntax/codes.k");
  const lean = source("src/K7pl/Frontend/LayeredText.lean");
  for (const code of [
    "ERR-TOP-001",
    "ERR-TOP-002",
    "ERR-TOP-003",
    "ERR-DLM-001",
    "ERR-DLM-002",
    "ERR-DLM-003",
    "ERR-DLM-004",
  ]) {
    assert(k.includes(code), `K source is missing ${code}`);
    assert(lean.includes(code), `Lean reader is missing ${code}`);
  }
});

Deno.test("the Lean lexical pass covers the source-defined token families", () => {
  const k = source("lexicon/syntax/tokens.k");
  const lean = source("src/K7pl/Frontend/LayeredText.lean");
  for (const token of ["Symbol", "Train", "Number", "String"]) {
    assert(k.includes(token), `K token source is missing ${token}`);
  }
  for (const marker of [
    "trainGlyphs",
    "isNumber",
    "scanString",
    "scanAtomEnd",
    "semicolonContinuation",
    "tokenizeTree",
    "tokenizeStream",
  ]) {
    assert(lean.includes(marker), marker);
  }
});

Deno.test("the existing K syntax fixture corpora remain available", () => {
  assert(isFile("tests/lexical/classes.k7"));
  const layerFixtures = [...Deno.readDirSync(ROOT + "tests/layers")]
    .filter((entry) => entry.isFile && entry.name.endsWith(".k7"));
  assert(layerFixtures.length > 0, "tests/layers must contain K reader fixtures");
});
