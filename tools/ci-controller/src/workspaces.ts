// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import {
  CONFIG_FILES,
  fetchUpstreamManifest,
  loadManifest,
  MANIFEST_FILE,
  PACKAGE_KEYS,
  parseJsonBounded,
  runCheckManifest,
  TOP_LEVEL_KEYS,
  upstreamManifestUrl,
} from "./manifest.ts";

const blueprint = "https://github.com/leanprover/verso-blueprint";
const pathKeys = new Set([
  "type",
  "scope",
  "name",
  "manifestFile",
  "inherited",
  "dir",
  "configFile",
]);

type Dict = Record<string, unknown>;
type Local = Record<string, [string, boolean]>;

function check(ok: unknown, detail: string): asserts ok {
  if (!ok) throw new Error(detail);
}

function object(x: unknown, keys: ReadonlySet<string>): asserts x is Dict {
  check(x && typeof x === "object" && !Array.isArray(x), "expected object");
  for (const k of Object.keys(x)) check(keys.has(k), "unknown key " + k);
}

function plain(x: unknown): x is string {
  return typeof x === "string" && /^[\w./-]*$/.test(x) &&
    !x.includes("..") && !x.startsWith("/");
}

export function graph(
  doc: unknown,
  name: string,
  local: Local = {},
  pin?: string,
) {
  object(doc, TOP_LEVEL_KEYS);
  check(doc.name === name, "wrong workspace " + name);
  check(doc.packagesDir === ".lake/packages", name);
  check(doc.lakeDir === ".lake", name);
  check(Array.isArray(doc.packages) && doc.packages.length, name);
  const seen = new Set<string>();
  const git = new Map<string, string>();
  for (const p of doc.packages as unknown[]) {
    object(p, allKeys);
    const n = p.name;
    check(typeof n === "string" && /^[^\s/\\]+$/.test(n), "package name");
    check(!seen.has(n), "duplicate package " + n);
    seen.add(n);
    check(typeof p.inherited === "boolean", n);
    check(p.manifestFile === MANIFEST_FILE, n);
    check(
      typeof p.configFile === "string" && CONFIG_FILES.has(p.configFile),
      n,
    );
    if (p.type === "path") {
      object(p, pathKeys);
      check(Object.hasOwn(local, n), "unexpected path " + n);
      const [dir, inherited] = local[n];
      check(p.dir === dir && p.inherited === inherited, n);
      continue;
    }
    object(p, PACKAGE_KEYS);
    check(p.type === "git" && !Object.hasOwn(local, n), n);
    const url = /^https:\/\/github\.com\/[\w.-]+\/[\w.-]+$/;
    check(typeof p.url === "string" && url.test(p.url), n);
    check(typeof p.rev === "string" && /^[a-f0-9]{40}$/.test(p.rev), n);
    check(plain(p.inputRev) && /^[a-zA-Z0-9]/.test(p.inputRev), n);
    check(!p.inputRev.startsWith("refs/"), n);
    check(plain(p.scope) && (p.subDir == null || plain(p.subDir)), n);
    if (name === "K7PLProofs") check(p.inherited, n);
    if (name === "BlueprintK7PL") {
      if (n === "VersoBlueprint") {
        check(!p.inherited && p.url === blueprint, n);
        check(p.rev === pin && p.inputRev === pin, n);
      } else check(p.inherited, n);
    }
    git.set(n, p.url + "@" + p.rev);
  }
  for (const n of Object.keys(local)) check(seen.has(n), "missing " + n);
  return git;
}

const allKeys = new Set([...pathKeys, ...PACKAGE_KEYS]);

function same(a: Map<string, string>, b: Map<string, string>) {
  check(a.size === b.size, "different dependency counts");
  for (const [k, v] of a) check(b.get(k) === v, "dependency mismatch " + k);
}

const paths = ["", "proofs/", "spec/formal-chain/"];

export function artifactPaths(dir: string, pin: string) {
  const files = ["root", "proofs", "formal-chain"];
  const expected = new Set([...files, "blueprint-rev"]);
  for (const entry of Deno.readDirSync(dir)) {
    check(expected.delete(entry.name), "unexpected file " + entry.name);
    if (entry.name === "blueprint-rev") {
      check(entry.isFile, entry.name);
      const text = Deno.readTextFileSync(dir + "/blueprint-rev");
      check(text === pin || text === pin + "\n", "Blueprint pin mismatch");
    } else {
      check(entry.isDirectory, entry.name);
      const items = [...Deno.readDirSync(dir + "/" + entry.name)];
      check(items.length === 1 && items[0].isFile, entry.name);
      check(items[0].name === MANIFEST_FILE, entry.name);
    }
  }
  check(!expected.size, "missing files in manifest artifact");
  return files.map((name) => dir + "/" + name + "/" + MANIFEST_FILE);
}

export async function validate(
  dir?: string,
  fetchManifest = fetchUpstreamManifest,
) {
  const read = Deno.readTextFileSync;
  const versions = paths.map((p) => read(p + "lean-toolchain").trim());
  check(new Set(versions).size === 1, "divergent toolchains");
  check(/^leanprover\/lean4:v\d+\.\d+\.\d+$/.test(versions[0]), "toolchain");
  const source = read("spec/formal-chain/lakefile.lean");
  const pattern =
    /^require VersoBlueprint from git "([^"]+)"@"([a-f0-9]{40})"$/gm;
  const matches = [...source.matchAll(pattern)];
  check(matches.length === 1 && matches[0][1] === blueprint, "Blueprint");
  const pin = matches[0][2];
  const targets = paths.map((p) => p + MANIFEST_FILE);
  const inputs = dir ? artifactPaths(dir, pin) : targets;
  const [base, proofs, formal] = inputs.map(loadManifest);
  const root = graph(base, "k7pl");
  same(root, graph(proofs, "K7PLProofs", { k7pl: ["..", false] }));
  const locals: Local = {
    K7PLProofs: ["../../proofs", false],
    k7pl: ["../../proofs/..", true],
  };
  const chain = graph(formal, "BlueprintK7PL", locals, pin);
  const errors = await runCheckManifest(".", inputs[0], {
    tags: !!dir,
    upstream: !!dir,
  });
  check(!errors.length, errors.join("\n"));
  const bytes = await fetchManifest(upstreamManifestUrl(blueprint, pin));
  const text = new TextDecoder("utf-8", { fatal: true }).decode(bytes);
  const extra = graph(parseJsonBounded(text), "VersoBlueprint");
  for (const [n, pair] of extra) {
    check(!root.has(n) || root.get(n) === pair, "Blueprint conflict " + n);
    root.set(n, pair);
  }
  root.set("VersoBlueprint", blueprint + "@" + pin);
  same(root, chain);
  if (dir) inputs.forEach((f, i) => Deno.copyFileSync(f, targets[i]));
  console.log(versions[0] + " workspace graphs validated at " + pin);
}

if (import.meta.main) {
  if (Deno.args.length > 1) throw new Error("expected [artifact directory]");
  await validate(Deno.args[0]);
}
