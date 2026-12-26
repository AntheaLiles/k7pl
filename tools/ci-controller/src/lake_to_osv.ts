// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

/**
 * Lake manifest -> OSV-Scanner custom lockfile, ported faithfully
 * from scripts/ci/lake_manifest_to_osv.py.
 *
 * This adapter emits repository identities and exact Git commit
 * hashes, not invented semantic versions or package-manager
 * identities. It is a vulnerability-query input, not an SPDX or
 * CycloneDX SBOM, and does not imply that OSV contains advisories
 * for every dependency.
 *
 * Manifest validation is imported from manifest.ts, the canonical
 * port of scripts/ci/check_manifest.py (offline checks only here:
 * structure, allow-list, lakefile/toolchain consistency; no
 * --check-tags / --check-upstream network checks). An earlier
 * version of this file carried its own copy of that validator;
 * it was removed when manifest.ts landed, so the two converters
 * and the manifest checker share exactly one validator. Only the
 * message helpers differ in name (pyStr/pyRepr here are aliases
 * of manifest.ts pythonStr/pythonRepr, kept so lake_to_spdx.ts
 * does not churn); the checked behaviour is the imported one.
 *
 * Behaviour notes (deliberate, matching the Python original):
 * - convertManifest() throws Error with the Python ValueError
 *   message text ("invalid Lake manifest:\n- ..." /
 *   "inconsistent Lake inputs:\n- ..."). The CLI runner turns
 *   that into the `lake_manifest_to_osv.py: <message>` stderr
 *   line and exit code 1, exactly as the Python main() does.
 * - Python repr() in messages is approximated by pyRepr():
 *   strings in single quotes, None for null/missing, True/False
 *   for booleans. Non-ASCII and control-character edge cases in
 *   repr() may differ in escaping, never in the checked prefix.
 * - Python JSON error text differs from the JavaScript parser's;
 *   loadManifest() preserves the "<path> is not valid JSON: ..."
 *   prefix and the exit code, not the parser's wording.
 * - The default and explicit --manifest modes select the root workspace. The CI-only --all-workspaces mode
 *   adds the validated root/proofs/formal-chain dependency union; the
 *   cross-workspace graph is checked before conversion.
 */

import {
  ALLOWED_PACKAGES,
  checkConsistency,
  checkManifest,
  LAKE_DIR,
  loadWorkspaceInputs,
  MANIFEST_FILE,
  manifestLabel,
  PACKAGE_KEYS,
  PACKAGES_DIR,
  pythonStr,
  ROOT_WORKSPACE,
  TOP_LEVEL_KEYS,
  validatedManifest,
  type Workspace,
  type WorkspaceInputs,
} from "./manifest.ts";

export {
  checkConsistency,
  checkManifest,
  loadWorkspaceInputs,
  MANIFEST_FILE,
  manifestLabel,
  ROOT_WORKSPACE,
  validatedManifest,
  type Workspace,
  type WorkspaceInputs,
};
export { pythonStr as pyStr };

export type LakePackage = Record<string, unknown>;
export type LakeManifest = Record<string, unknown>;

export interface OsvPackage {
  package: { name: string; commit: string };
}

export interface OsvLockfile {
  results: Array<{ packages: OsvPackage[] }>;
}

function isRecord(value: unknown): value is Record<string, unknown> {
  return typeof value === "object" && value !== null &&
    !Array.isArray(value);
}

export function joinPath(...parts: string[]): string {
  const joined = parts.filter((p) => p !== "").join("/");
  const absolute = joined.startsWith("/");
  const out: string[] = [];
  for (const segment of joined.split("/")) {
    if (segment === "" || segment === ".") continue;
    if (segment === "..") {
      if (out.length > 0 && out[out.length - 1] !== "..") out.pop();
      else if (!absolute) out.push("..");
      continue;
    }
    out.push(segment);
  }
  const result = (absolute ? "/" : "") + out.join("/");
  return result === "" ? "." : result;
}

/** Convert only a structurally valid manifest consistent with Lake's declared pins. */
export function convertManifest(
  manifest: unknown,
  lakefile: string,
  toolchain: string,
  workspace: Workspace = ROOT_WORKSPACE,
): OsvLockfile {
  const valid = validatedManifest(manifest, lakefile, toolchain, workspace);
  const packages = valid["packages"] as LakePackage[];
  const sorted = [...packages].sort((a, b) => {
    const urlA = String(a["url"]);
    const urlB = String(b["url"]);
    if (urlA !== urlB) return urlA < urlB ? -1 : 1;
    const revA = String(a["rev"]);
    const revB = String(b["rev"]);
    return revA < revB ? -1 : revA > revB ? 1 : 0;
  });
  const dependencies: OsvPackage[] = sorted.map((item) => {
    const url = String(item["url"]);
    const repository =
      (url.startsWith("https://") ? url.slice("https://".length) : url).replace(
        /\.git$/,
        "",
      );
    return { package: { name: repository, commit: String(item["rev"]) } };
  });
  return { results: [{ packages: dependencies }] };
}

/**
 * Python json.dumps(..., sort_keys=True): keys sorted, compact
 * separators when indent is null, indent-2 layout otherwise.
 * (Python escapes and JavaScript JSON.stringify agree on the
 * characters that occur in these documents.)
 */
export function sortedJson(
  value: unknown,
  indent: number | null,
  // Compact separators, as Python's separators=(item, key):
  // (", ", ": ") for Python's default dumps(), (",", ":") for
  // dumps(..., separators=(",", ":")) as used by the SPDX
  // canonical manifest (the inventory hash depends on both).
  compactItemSep = ", ",
  compactKeySep = ": ",
): string {
  if (
    value === null || typeof value === "boolean" || typeof value === "number"
  ) {
    return JSON.stringify(value) ?? "null";
  }
  if (typeof value === "string") return JSON.stringify(value);
  if (Array.isArray(value)) {
    if (value.length === 0) return "[]";
    if (indent === null) {
      return `[${
        value.map((item) =>
          sortedJson(item, null, compactItemSep, compactKeySep)
        ).join(compactItemSep)
      }]`;
    }
    const pad = " ".repeat(indent);
    const inner = value.map((item) => pad + sortedJsonIndented(item, indent, 1))
      .join(",\n");
    return `[\n${inner}\n]`;
  }
  if (isRecord(value)) {
    const keys = Object.keys(value).sort();
    if (keys.length === 0) return "{}";
    if (indent === null) {
      return `{${
        keys.map((k) =>
          `${JSON.stringify(k)}${compactKeySep}${
            sortedJson(value[k], null, compactItemSep, compactKeySep)
          }`
        )
          .join(compactItemSep)
      }}`;
    }
    const pad = " ".repeat(indent);
    const inner = keys.map((k) =>
      `${pad}${JSON.stringify(k)}: ${sortedJsonIndented(value[k], indent, 1)}`
    ).join(",\n");
    return `{\n${inner}\n}`;
  }
  return JSON.stringify(value) ?? "null";
}

function sortedJsonIndented(
  value: unknown,
  indent: number,
  level: number,
): string {
  if (
    value === null || typeof value === "boolean" || typeof value === "number"
  ) {
    return JSON.stringify(value) ?? "null";
  }
  if (typeof value === "string") return JSON.stringify(value);
  const pad = " ".repeat(indent * level);
  const childPad = " ".repeat(indent * (level + 1));
  if (Array.isArray(value)) {
    if (value.length === 0) return "[]";
    const inner = value.map((item) =>
      childPad + sortedJsonIndented(item, indent, level + 1)
    ).join(",\n");
    return `[\n${inner}\n${pad}]`;
  }
  if (isRecord(value)) {
    const keys = Object.keys(value).sort();
    if (keys.length === 0) return "{}";
    const inner = keys.map((k) =>
      `${childPad}${JSON.stringify(k)}: ${
        sortedJsonIndented(value[k], indent, level + 1)
      }`
    ).join(",\n");
    return `{\n${inner}\n${pad}}`;
  }
  return JSON.stringify(value) ?? "null";
}

/** The OSV lockfile text, as the Python CLI writes it (indent 2, sorted keys). */
export function osvJson(result: OsvLockfile): string {
  return sortedJson(result, 2) + "\n";
}

export function osvSuccessMessage(count: number, output: string): string {
  return `Generated OSV-Scanner custom lockfile with ${count} pinned Lake Git dependencies: ${output}`;
}

export interface CliResult {
  exitCode: number;
  stdout: string;
  stderr: string;
}

interface OsvArgs {
  manifest: string | null;
  output: string | null;
  allWorkspaces: boolean;
  error: string | null;
}

function parseOsvArgs(argv: string[]): OsvArgs {
  let manifest: string | null = null;
  let output: string | null = null;
  let allWorkspaces = false;
  for (let i = 0; i < argv.length; i++) {
    const arg = argv[i];
    const eq = arg.indexOf("=");
    const flag = eq >= 0 ? arg.slice(0, eq) : arg;
    const inline = eq >= 0 ? arg.slice(eq + 1) : null;
    if (flag === "--all-workspaces") {
      if (inline !== null) {
        return {
          manifest,
          output,
          allWorkspaces,
          error: "argument --all-workspaces does not take a value",
        };
      }
      allWorkspaces = true;
    } else if (flag === "--manifest" || flag === "--output") {
      const value = inline ?? argv[++i];
      if (value === undefined) {
        return {
          manifest,
          output,
          allWorkspaces,
          error: "argument " + flag + ": expected one argument",
        };
      }
      if (flag === "--manifest") manifest = value;
      else output = value;
    } else {
      return {
        manifest,
        output,
        allWorkspaces,
        error: "unrecognized arguments: " + arg,
      };
    }
  }
  return { manifest, output, allWorkspaces, error: null };
}

const FORMAL_CHAIN_ALLOWED_PACKAGES: Readonly<Record<string, string>> = {
  ...ALLOWED_PACKAGES,
  VersoBlueprint: "leanprover/verso-blueprint",
  lean_vir: "ejgallego/lean-vir",
  "«verso-slides»": "leanprover/verso-slides",
};

interface SupplementalGitPackage {
  name: string;
  url: string;
  rev: string;
  inputRev: string;
  inherited: boolean;
}

const FULL_SHA_RE = /^[0-9a-f]{40}$/;
const SAFE_NAME_RE = /^[^\s/\\]+$/u;
const SAFE_INPUT_REV_RE = /^[A-Za-z0-9][A-Za-z0-9._/-]*$/;
const SAFE_PATH_RE = /^[A-Za-z0-9._/-]*$/;

function readSupplementalManifest(
  repoRoot: string,
  relativePath: string,
  expectedName: string,
  expectedPaths: Readonly<Record<string, { dir: string; inherited: boolean }>>,
  allowedPackages: Readonly<Record<string, string>>,
): Map<string, SupplementalGitPackage> {
  const path = joinPath(repoRoot, relativePath);
  const info = Deno.lstatSync(path);
  if (!info.isFile || info.isSymlink) {
    throw new Error(path + " is not a regular file");
  }
  if (info.size > (1 << 20)) {
    throw new Error(path + " is larger than 1048576 bytes");
  }
  const parsed: unknown = JSON.parse(Deno.readTextFileSync(path));
  if (!isRecord(parsed)) throw new Error(path + ": manifest is not an object");
  const unknownTop = Object.keys(parsed).filter((key) =>
    !TOP_LEVEL_KEYS.has(key)
  ).sort();
  if (unknownTop.length > 0) {
    throw new Error(path + ": unknown top-level keys " + unknownTop.join(", "));
  }
  if (parsed["name"] !== expectedName) {
    throw new Error(path + ": expected package " + expectedName);
  }
  if (
    parsed["packagesDir"] !== PACKAGES_DIR || parsed["lakeDir"] !== LAKE_DIR
  ) {
    throw new Error(path + ": unexpected Lake directories");
  }
  const entries = parsed["packages"];
  if (!Array.isArray(entries) || entries.length === 0) {
    throw new Error(path + ": missing, empty or not a list of packages");
  }

  const git = new Map<string, SupplementalGitPackage>();
  const paths = new Map<string, { dir: string; inherited: boolean }>();
  const seen = new Set<string>();
  for (const [index, raw] of entries.entries()) {
    if (!isRecord(raw)) {
      throw new Error(path + ": packages[" + index + "] is not an object");
    }
    const name = raw["name"];
    if (
      typeof name !== "string" || !SAFE_NAME_RE.test(name) || seen.has(name)
    ) {
      throw new Error(
        path + ": invalid or duplicate package name at packages[" + index + "]",
      );
    }
    seen.add(name);
    const type = raw["type"];
    if (type === "path") {
      const allowedKeys = new Set([...PACKAGE_KEYS, "dir"]);
      const unknown = Object.keys(raw).filter((key) => !allowedKeys.has(key));
      const expected = expectedPaths[name];
      if (
        unknown.length > 0 || expected === undefined ||
        raw["dir"] !== expected.dir ||
        raw["inherited"] !== expected.inherited ||
        raw["configFile"] !== "lakefile.lean" ||
        raw["manifestFile"] !== MANIFEST_FILE ||
        typeof raw["scope"] !== "string" || !SAFE_PATH_RE.test(raw["scope"]) ||
        raw["scope"].includes("..") ||
        raw["url"] !== undefined || raw["rev"] !== undefined ||
        raw["inputRev"] !== undefined ||
        raw["subDir"] !== undefined
      ) {
        throw new Error(path + ": unexpected local path dependency " + name);
      }
      paths.set(name, { dir: expected.dir, inherited: expected.inherited });
      continue;
    }
    if (type !== "git") {
      throw new Error(path + ": unsupported dependency type for " + name);
    }
    const unknown = Object.keys(raw).filter((key) => !PACKAGE_KEYS.has(key));
    const repository = allowedPackages[name];
    const expectedUrl = repository === undefined
      ? undefined
      : "https://github.com/" + repository;
    const inputRev = raw["inputRev"];
    const subDir = raw["subDir"];
    const scope = raw["scope"];
    if (
      unknown.length > 0 || expectedUrl === undefined ||
      raw["url"] !== expectedUrl ||
      typeof raw["rev"] !== "string" || !FULL_SHA_RE.test(raw["rev"]) ||
      typeof inputRev !== "string" || !SAFE_INPUT_REV_RE.test(inputRev) ||
      inputRev.startsWith("refs/") || inputRev.includes("..") ||
      typeof raw["inherited"] !== "boolean" ||
      (raw["configFile"] !== "lakefile.lean" &&
        raw["configFile"] !== "lakefile.toml") ||
      raw["manifestFile"] !== MANIFEST_FILE ||
      typeof scope !== "string" || !SAFE_PATH_RE.test(scope) ||
      scope.startsWith("/") || scope.includes("..") ||
      (subDir !== null && subDir !== undefined && (
        typeof subDir !== "string" || !SAFE_PATH_RE.test(subDir) ||
        subDir.startsWith("/") || subDir.includes("..")
      ))
    ) {
      throw new Error(path + ": invalid or untrusted Git dependency " + name);
    }
    git.set(name, {
      name,
      url: expectedUrl,
      rev: raw["rev"],
      inputRev,
      inherited: raw["inherited"],
    });
  }
  const actualPaths = Object.fromEntries(paths);
  if (
    JSON.stringify(Object.entries(actualPaths).sort()) !==
      JSON.stringify(Object.entries(expectedPaths).sort())
  ) {
    throw new Error(
      path +
        ": local path dependency set differs from the expected workspace graph",
    );
  }
  return git;
}

function repositoryRevisionMap(
  packages: ReadonlyMap<string, SupplementalGitPackage>,
): Map<string, string> {
  return new Map(
    [...packages.values()].map((
      item,
    ) => [item.url.slice("https://".length).replace(/\.git$/, ""), item.rev]),
  );
}

function sameStringMap(
  left: Map<string, string>,
  right: Map<string, string>,
): boolean {
  if (left.size !== right.size) return false;
  for (const [key, value] of left) if (right.get(key) !== value) return false;
  return true;
}

/** Build one OSV lockfile from the validated root/proofs/formal-chain dependency union. */
export function convertAllMaintainedWorkspaces(
  repoRoot: string,
  rootLockfile: OsvLockfile,
): OsvLockfile {
  const proofs = readSupplementalManifest(
    repoRoot,
    "proofs/lake-manifest.json",
    "K7PLProofs",
    { k7pl: { dir: "..", inherited: false } },
    ALLOWED_PACKAGES,
  );
  const formal = readSupplementalManifest(
    repoRoot,
    "spec/formal-chain/lake-manifest.json",
    "BlueprintK7PL",
    {
      K7PLProofs: { dir: "../../proofs", inherited: false },
      k7pl: { dir: "../../proofs/..", inherited: true },
    },
    FORMAL_CHAIN_ALLOWED_PACKAGES,
  );

  const rootMap = new Map(rootLockfile.results[0].packages.map((item) => [
    item.package.name,
    item.package.commit,
  ]));
  const proofsMap = repositoryRevisionMap(proofs);
  if (
    !sameStringMap(rootMap, proofsMap) ||
    [...proofs.values()].some((item) => !item.inherited)
  ) {
    throw new Error(
      "proofs workspace Git dependencies do not exactly match the inherited root lockfile",
    );
  }

  const formalMap = repositoryRevisionMap(formal);
  for (const [repository, revision] of rootMap) {
    if (formalMap.get(repository) !== revision) {
      throw new Error(
        "formal-chain workspace is missing or changes root dependency " +
          repository,
      );
    }
  }
  const rootPackageNames = new Set(
    Object.entries(ALLOWED_PACKAGES)
      .filter(([, repository]) =>
        rootMap.has("github.com/" + repository.replace(/\\.git$/, ""))
      )
      .map(([name]) => name),
  );
  const formalExtra = [...formal.keys()].filter((name) =>
    !rootPackageNames.has(name)
  ).sort();
  const expectedExtra = ["VersoBlueprint", "lean_vir", "«verso-slides»"].sort();
  if (JSON.stringify(formalExtra) !== JSON.stringify(expectedExtra)) {
    throw new Error(
      "formal-chain extra dependency set differs: " + formalExtra.join(", "),
    );
  }

  const lakefile = Deno.readTextFileSync(
    joinPath(repoRoot, "spec/formal-chain/lakefile.lean"),
  );
  const pin =
    /^require\s+VersoBlueprint\s+from\s+git\s+"https:\/\/github\.com\/leanprover\/verso-blueprint"@"([0-9a-f]{40})"$/m
      .exec(lakefile)?.[1];
  const blueprint = formal.get("VersoBlueprint");
  const directGit = [...formal.values()].filter((item) => !item.inherited).map((
    item,
  ) => item.name);
  if (
    pin === undefined || blueprint === undefined || blueprint.rev !== pin ||
    blueprint.inputRev !== pin || directGit.length !== 1 ||
    directGit[0] !== "VersoBlueprint"
  ) {
    throw new Error(
      "formal-chain VersoBlueprint dependency does not match its immutable lakefile pin",
    );
  }

  const packages = [...formal.values()].map((item) => ({
    package: {
      name: item.url.slice("https://".length).replace(/\.git$/, ""),
      commit: item.rev,
    },
  })).sort((left, right) => {
    if (left.package.name !== right.package.name) {
      return left.package.name < right.package.name ? -1 : 1;
    }
    return left.package.commit < right.package.commit
      ? -1
      : left.package.commit > right.package.commit
      ? 1
      : 0;
  });
  return { results: [{ packages }] };
}

/**
 * The Python CLI (lake_manifest_to_osv.py main()), as a pure
 * result: exit code, stdout and stderr strings. The caller prints
 * them. Defaults are the files of the repository root given.
 */
export function runLakeToOsv(argv: string[], repoRoot = "."): CliResult {
  const args = parseOsvArgs(argv);
  if (args.error !== null) {
    return {
      exitCode: 2,
      stdout: "",
      stderr: `lake_manifest_to_osv.py: ${args.error}\n`,
    };
  }
  try {
    if (args.allWorkspaces && args.manifest !== null) {
      return {
        exitCode: 2,
        stdout: "",
        stderr:
          "lake_manifest_to_osv.py: --all-workspaces cannot be combined with --manifest\n",
      };
    }
    const inputs = loadWorkspaceInputs(repoRoot, args.manifest);
    const rootResult = convertManifest(
      inputs.manifest,
      inputs.lakefile,
      inputs.toolchain,
      inputs.workspace,
    );
    const result = args.allWorkspaces
      ? convertAllMaintainedWorkspaces(repoRoot, rootResult)
      : rootResult;
    const encoded = osvJson(result);
    const output = args.output ?? joinPath(repoRoot, "lake-osv-scanner.json");
    Deno.writeTextFileSync(output, encoded);
    const count = result.results[0].packages.length;
    return {
      exitCode: 0,
      stdout: osvSuccessMessage(count, output) + "\n",
      stderr: "",
    };
  } catch (error) {
    const message = error instanceof Error ? error.message : String(error);
    return {
      exitCode: 1,
      stdout: "",
      stderr: `lake_manifest_to_osv.py: ${message}\n`,
    };
  }
}

/** Direct CLI entry point, preserving the Python adapter's exit status. */
if (import.meta.main) {
  const result = runLakeToOsv(Deno.args);
  if (result.stdout !== "") {
    await Deno.stdout.write(new TextEncoder().encode(result.stdout));
  }
  if (result.stderr !== "") {
    await Deno.stderr.write(new TextEncoder().encode(result.stderr));
  }
  Deno.exit(result.exitCode);
}
