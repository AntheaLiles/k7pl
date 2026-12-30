// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";
import { mutations, repetitions, summary } from "../src/spdx_checks.ts";

function rejects(action: () => unknown) {
  let failed = false;
  try {
    action();
  } catch {
    failed = true;
  }
  assert(failed);
}

Deno.test("SPDX timing samples have finite measurements and bounds", () => {
  for (const n of [1, 26, 2.1, NaN]) rejects(() => repetitions(n));
  assertEquals(repetitions(2), 2);
  assertEquals(repetitions(25), 25);
  const rows = [4, 1, 2, 8].map((n) => ({
    processWallMs: n,
    wrapperElapsedMs: n / 2,
    validatorElapsedMs: n / 4,
  }));
  assertEquals(summary(rows).processWallMs, {
    minMs: 1,
    medianMs: 3,
    maxMs: 8,
  });
  assertEquals(summary(rows.slice(1)).wrapperElapsedMs.medianMs, 1);
  rejects(() => summary([rows[0], {}]));
  rejects(() => summary([{ ...rows[0], processWallMs: NaN }, rows[1]]));
  rejects(() => summary([rows[0]]));
});

Deno.test("SPDX probes mutate independent copies of one inventory", () => {
  const doc = {
    spdxVersion: "SPDX-2.3",
    name: "doc",
    documentNamespace: "project",
    packages: [
      {
        name: "one",
        downloadLocation: "NOASSERTION",
        SPDXID: "one",
        licenseDeclared: "NOASSERTION",
      },
      { SPDXID: "two" },
    ],
    relationships: [{ spdxElementId: "doc", relatedSpdxElement: "one" }],
  };
  const original = JSON.stringify(doc);
  const cases = mutations(doc);
  assertEquals(JSON.stringify(doc), original);
  assertEquals(new Set(cases.map((c) => c.name)).size, 18);
  assertEquals(new Set(cases.map((c) => c.raw)).size, 18);
  const test = cases.find((c) => c.name === "unsupported-license-assertion");
  assert(test?.probeHypothesis.includes("MIT"));
  assertEquals(JSON.parse(test!.raw).packages[0].licenseDeclared, "MIT");
});

Deno.test("reports bind SPDX sources and locks", async () => {
  const { toolInputs } = await import("../src/spdx_checks.ts");
  const { sha256File } = await import("../src/file_digest.ts");
  const base = new URL("../../../", import.meta.url);
  const original = Deno.cwd();
  try {
    Deno.chdir(base);
    const hashes = await toolInputs();
    assertEquals(Object.keys(hashes).length, 10);
    for (const hash of Object.values(hashes)) {
      assert(/^[a-f0-9]{64}$/.test(hash));
    }
    const src = "tools/ci-controller/src/";
    assertEquals(
      hashes.sbomGeneratorSha256,
      await sha256File(src + "lake_to_spdx.ts"),
    );
    assertEquals(
      hashes.digestHelperSha256,
      await sha256File(src + "file_digest.ts"),
    );
    assertEquals(
      hashes.spdxValidatorWrapperSha256,
      await sha256File(src + "validate_spdx.ts"),
    );
  } finally {
    Deno.chdir(original);
  }
});
