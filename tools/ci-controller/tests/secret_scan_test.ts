// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

/** Scope of the secret scan: every commit, and citation keys that need no declaration. */

import { assert, assertEquals } from "./assert.ts";

const REPO_ROOT = new URL("../../../", import.meta.url).pathname;

/** The pattern of the "Citation keys" allowlist of .gitleaks.toml. */
async function citationKeyPattern(): Promise<RegExp> {
  const config = await Deno.readTextFile(`${REPO_ROOT}.gitleaks.toml`);
  const section = config.split('description = "Citation keys')[1] ?? "";
  const pattern = section.match(/^regexes = \['''(.+)'''\]$/m);
  assert(pattern, ".gitleaks.toml has no citation key pattern");
  return new RegExp(pattern[1]);
}

Deno.test("the citation keys of the bibliography that carry a year are recognised", async () => {
  const pattern = await citationKeyPattern();
  const { entries } = JSON.parse(
    await Deno.readTextFile(`${REPO_ROOT}wiki/references.json`),
  );
  const keys = Object.keys(entries).filter((key) => /^[a-z].*\d{4}$/.test(key));
  assert(keys.length > 0, "no citation key found in wiki/references.json");
  assertEquals(keys.filter((key) => !pattern.test(`Key: ${key}.`)), []);
});

Deno.test("a random value, or a citation-like value that Key does not introduce, is reported", async () => {
  const pattern = await citationKeyPattern();
  for (
    const value of [
      "Key: zq8RtV2mLx94KpWn7BcD",
      "Key: tarskiLatticeFixpoint1955x9Q",
      "Key: tarski7Lattice2Fixpoint1955",
      "Key: 0123456789abcdef2024",
      "password: correcthorsebattery2024",
      "api_key: correcthorsebattery2024",
    ]
  ) assert(!pattern.test(value), `${value} is taken for a citation`);
});

Deno.test("the scan reads the whole history, including what merge commits introduce", async () => {
  const workflow = await Deno.readTextFile(
    `${REPO_ROOT}.github/workflows/security.yaml`,
  );
  const job = workflow.match(/^ {2}gitleaks:\n(?: {4}.*\n|\n)+/m)?.[0] ?? "";
  assert(job.includes("fetch-depth: 0"), "the checkout is shallow");
  assert(job.includes("--diff-merges=first-parent"), "merges are not read");
  assert(!job.includes("gitleaks/gitleaks-action"), "the action caps the scan");
});
