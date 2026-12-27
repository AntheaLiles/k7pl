// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals, assertStringIncludes } from "./assert.ts";

const root = new URL("../../../", import.meta.url);
const read = (file: string) => Deno.readTextFileSync(new URL(file, root));
const page = read("spec/Spec/CodeArtifacts.lean");
const ext = read("tools/SpecExt/CodeArtifacts.lean");
const main = read("tools/SpecMain.lean");
const workflow = read(".github/workflows/k7pl-semantics.yaml");
const make = read("src/k/Makefile");
const skip = new Set([".git", ".lake", "_out", ".build", "node_modules"]);

function* files(dir: string, suffix: string): Generator<string> {
  for (const entry of Deno.readDirSync(new URL(dir, root))) {
    const file = dir + entry.name;
    if (entry.isDirectory && !skip.has(entry.name)) {
      yield* files(file + "/", suffix);
    }
    if (entry.isFile && file.endsWith(suffix)) yield file;
  }
}

function contains(text: string, parts: string[]) {
  for (const part of parts) assertStringIncludes(text, part);
}

function before(text: string, first: string, second: string) {
  contains(text, [first, second]);
  assert(text.indexOf(first) < text.indexOf(second));
}

Deno.test("every K file is in lexicon and displayed exactly once", () => {
  const sources = [...files("", ".k")].sort();
  assert(sources.length > 0);
  assert(sources.every((name) => name.startsWith("lexicon/")));
  const shown = [];
  const pattern = /```K \(file := "([^"]+)"\)\n```/g;
  for (const file of files("spec/", ".lean")) {
    for (const m of read(file).matchAll(pattern)) shown.push(m[1]);
  }
  assertEquals(shown.sort(), sources);
  contains(ext, [
    "meta def K : CodeBlockExpanderOf LexiconFileConfig",
    "IO.FS.readFile file",
    "must stay empty",
    'path.startsWith "lexicon/" && path.endsWith ".k"',
    "displayed by no K block",
    "collectPart text",
    "code.getVersoCodeBlock",
    'component != ".."',
    'target == "src/k/.build/generated/example-results.json"',
  ]);
  assert(!/k7plK|k7osModel|code\.getString/.test(ext));
  contains(read("lakefile.lean"), ["input_dir lexicon", "needs := #[lexicon]"]);
});

Deno.test("Verso exports data before rendering and preserves scope", () => {
  contains(page.replace(/\s+/g, " "), [
    "Les blocs K de sémantique du sous-langage K7PL ci-dessous sont la source éditable normative",
    "Le modèle K7OS séparé est explicitement non normatif",
    "vérification et n'est pas normatif",
    'tag := "experimental-code-artifacts"',
    "import SpecExt.CodeArtifacts",
    "open SpecExt.CodeArtifacts",
    "# Définition K expérimentale",
    "# Résultats attendus des exemples",
    'file := "lexicon/models/native-boundary.k"',
  ]);
  assert(!page.includes("**"));
  const data = /```exampleResults [^\n]+\n([\s\S]*?)\n```/.exec(page);
  assert(data);
  assertEquals(JSON.parse(data[1]), { "add.k7": "6", "select.k7": "3" });
  contains(main, [
    'args.contains "--extract-code-only"',
    "SpecExt.CodeArtifacts.extractArtifacts sourceDoc",
  ]);
  before(main, "extractArtifacts sourceDoc", "manualMain");
  assert(read("Makefile").includes("lake exe spec --extract-code-only"));
});

Deno.test("the native-boundary counterexample has one shared vector", () => {
  const file = "models/D01-NativeBoundary-ExpectedCounterexample.json";
  const v = JSON.parse(read(file));
  assertEquals(v.id, "D01-CE-NATIVE-WRITE-UNCONFINED-01");
  assertEquals(v.initial, {
    protectedValue: 0,
    serviceValue: 0,
    lastEvent: "Init",
  });
  assertEquals(v.actions, [{ name: "NativeWrite", argument: 1 }]);
  assertEquals(v.final, {
    protectedValue: 1,
    serviceValue: 0,
    lastEvent: "NativeWriteBypass",
  });
  assertEquals(v.violatedInvariant, "ProtectedIntegrity");
  contains(read("models/D01NativeBoundary.tla"), ["Values == {0, 1}"]);
  const cfg = read("models/D01-NativeBoundary-Unconfined.cfg");
  contains(cfg, ["BoundaryEnforced = FALSE"]);
  assertEquals(read(v.kExample).trim(), "nativeWrite(false, 1)");
  const model = read("src/K7pl/Runtime/NativeBoundary.lean");
  contains(model, [
    "theorem project_start",
    "theorem project_step",
    "theorem project_trace",
    "theorem protected_integrity",
    "execute initial (.nativeWrite false 1) = ⟨1, 0⟩",
  ]);
  const examples = "tests/examples/native-boundary/";
  const call = read(examples + "conforming-call.k7");
  assertEquals(call.trim(), "conformingCall(1)");
  const confined = read(examples + "native-write-confined.k7");
  assertEquals(confined.trim(), "nativeWrite(true, 1)");
  contains(read("proofs/archive/KLean/NativeBoundary.lean"), [
    "Steps .sharedUnconfined initial [.nativeWrite 1] ⟨1, 0⟩",
  ]);
  const chapter = "spec/formal-chain/BlueprintK7PL/Chapters/Semantics.lean";
  contains(read(chapter), [
    'lean := "K7PL.NativeBoundary.unconfined_native_write_trace_replay"',
  ]);
});

Deno.test("the K container uses the compiled controllers", () => {
  contains(make, [
    "K_SOURCE := $(LEXICON)/lexicon.k",
    "--main-module LEXICON --syntax-module LEXICON",
    "--main-module NATIVE-BOUNDARY",
    "boundary-check",
    "tools/ci-controller/src/os_boundary_check.ts",
    "LAYERS_SOURCE := $(LEXICON)/syntax/refusals.k",
    "BALANCE_SOURCE := $(LEXICON)/syntax/balance.k",
    "--main-module REFUSALS --syntax-module TOKENS --gen-bison-parser",
    "--main-module BALANCE --syntax-module SCANNER --gen-bison-parser",
    "$(LAYER_CHECK) check",
    "$(LAYER_CHECK) examples",
    '--balance "src/k/$(BALANCE_DEFINITION)"',
    '--kast "$(KAST)"',
  ]);
  const k = workflow.split("  k-smoke:")[1].split("  refresh-main-status:")[0];
  assert(!/setup-deno|apt-get|deno run|rev-parse|python3/.test(k));
  contains(k, [
    "needs: [d01-tlc, controller-binary]",
    "name: k7pl-ci-controller",
    "sha256sum -c k7pl-ci.sha256",
    "k7pl-ci axiom-report",
    '--source-commit "$GITHUB_SHA"',
    'make -C src/k layers-check LAYER_CHECK="k7pl-layer-check"',
    'make -C src/k check LAYER_CHECK="k7pl-layer-check"',
    "working-directory: proofs\n        run: lake exe cache get",
    "k7pl-ci package-evidence",
  ]);
  const install = "Install the repository-pinned Lean toolchain";
  before(k, install, "Compile K definition");
  const cache = "Fetch the Mathlib cache for the proof project";
  before(k, cache, "k7pl-ci build-proofs");
  contains(workflow, [
    "workflow_call",
    "workflow_dispatch",
    "k_compile",
    "k_examples",
    "klean_export",
    "tla_model_check",
    "axiom_audit",
    "(cd ../layer-check && deno task compile)",
    "tools/ci-controller/dist/k7pl-layer-check",
    "working-directory: tools/layer-check",
  ]);
  assert(!/pull_request:|push:|extract_verso_code.py/.test(workflow));
  contains(read("tools/layer-check/deno.json"), [
    "--output dist/k7pl-layer-check src/main.ts",
  ]);
  contains(read("tools/ci-controller/src/package_evidence.ts"), [
    'copyItem(ws("lexicon"), art("lexicon"))',
    ".build/generated/example-results.json",
  ]);
  contains(read("tools/ci-controller/src/cli.ts"), [
    '"package-evidence": {',
    'from "./package_evidence.ts"',
  ]);
  const components = read(".github/ci/components.yaml");
  const tail = components.split("  - id: specification")[1];
  const spec = tail.split("\n  - id: ")[0];
  contains(spec, ["- path: lexicon/"]);
  contains(read("proofs/lakefile.lean"), ['require k7pl from ".."']);
  const chain = JSON.parse(read("spec/formal-chain/lake-manifest.json"));
  const names = new Set(chain.packages.map((p: { name: string }) => p.name));
  assert(names.has("k7pl"));
  for (const pkg of JSON.parse(read("lake-manifest.json")).packages) {
    assert(names.has(pkg.name));
  }
});
