// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";
import { parseJsonBounded, verifyTags } from "../src/manifest.ts";
import { artifactPaths, graph } from "../src/workspaces.ts";

function rejects(action: () => unknown) {
  let failed = false;
  try {
    action();
  } catch {
    failed = true;
  }
  assert(failed);
}

Deno.test("duplicate JSON keys include escaped spellings", () => {
  rejects(() => parseJsonBounded('{"a":1,"a":2}'));
  rejects(() => parseJsonBounded('{"a":1,"\\u0061":2}'));
  assertEquals(parseJsonBounded('[{"a":1},{"a":2}]'), [{ a: 1 }, { a: 2 }]);
});

Deno.test("immutable revisions must match without querying a tag", async () => {
  const pkg = {
    inherited: false,
    name: "veil",
    url: "https://github.com/verse-lab/veil",
    inputRev: "a".repeat(40),
    rev: "a".repeat(40),
  };
  const manifest = { packages: [pkg] };
  const noTags = () => {
    throw new Error("unexpected tag lookup");
  };
  const good = await verifyTags(manifest, noTags);
  assertEquals(good.errors, []);
  assert(good.verified.has("veil"));
  pkg.rev = "b".repeat(40);
  const bad = await verifyTags(manifest, noTags);
  assert(!bad.verified.has("veil"));
  assert(bad.errors.length);
});

Deno.test("paths and inherited git pins are exact", () => {
  const path = new URL("../../../proofs/lake-manifest.json", import.meta.url);
  const manifest = JSON.parse(Deno.readTextFileSync(path));
  const run = () => graph(manifest, "K7PLProofs", { k7pl: ["..", false] });
  assert(run().has("veil"));
  const packages = manifest.packages as Record<string, unknown>[];
  const local = packages.find((p) => p.type === "path");
  const remote = packages.find((p) => p.type === "git");
  assert(local && remote);
  local.dir = "../outside";
  rejects(run);
  local.dir = "..";
  remote.inherited = false;
  rejects(run);
  remote.inherited = true;
  remote.rev = "abc";
  rejects(run);
  remote.rev = "a".repeat(40);
  remote.url = "https://example.com/owner/repo";
  rejects(run);
});

Deno.test("untrusted manifests must form one exact bundle", () => {
  const dir = Deno.makeTempDirSync();
  const pin = "a".repeat(40);
  const check = () => artifactPaths(dir, pin);
  try {
    rejects(check);
    Deno.writeTextFileSync(dir + "/blueprint-rev", pin + "\n");
    for (const name of ["root", "proofs", "formal-chain"]) {
      Deno.mkdirSync(dir + "/" + name);
      Deno.writeTextFileSync(dir + "/" + name + "/lake-manifest.json", "{}");
    }
    assertEquals(check().length, 3);
    rejects(() => artifactPaths(dir, "b".repeat(40)));
    const extra = dir + "/extra";
    Deno.writeTextFileSync(extra, "{}");
    rejects(check);
    Deno.removeSync(extra);
    const file = dir + "/root/lake-manifest.json";
    Deno.removeSync(file);
    Deno.mkdirSync(file);
    rejects(check);
    Deno.removeSync(file);
    Deno.symlinkSync(dir + "/blueprint-rev", file);
    rejects(check);
  } finally {
    Deno.removeSync(dir, { recursive: true });
  }
});
