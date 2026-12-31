// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";
import {
  config,
  pilots,
  replay,
  tlcResult,
  veilResult,
} from "../src/model_evidence.ts";
import { failures } from "../src/verification.ts";

const root = new URL("../../../", import.meta.url);
const read = (file: string) => Deno.readTextFileSync(new URL(file, root));

function rejects(action: () => unknown) {
  let failed = false;
  try {
    action();
  } catch {
    failed = true;
  }
  assert(failed);
}

Deno.test("TLC must finish a nonempty temporal check", () => {
  const start = "Checking 2 branches of temporal properties";
  const end = "Finished checking temporal properties";
  const pass = "Model checking completed. No error has been found.";
  const stats = "12 states generated, 6 distinct states found";
  const log = [start, end, pass, stats].join("\n");
  assertEquals(tlcResult(log).liveness_branches, 2);
  assertEquals(tlcResult(log).distinct, 6);
  for (const part of [start, end, pass, stats]) {
    rejects(() => tlcResult(log.replace(part, "")));
  }
  rejects(() => tlcResult(log.replace("2 branches", "0 branches")));
  rejects(() => tlcResult([end, start, pass, stats].join("\n")));
  rejects(() => tlcResult(log.replace(stats, "Progress(5): " + stats)));
  rejects(() => tlcResult(log + "\n" + log));
});

Deno.test("a violation must name the invariant and provide a trace", () => {
  const log = [
    "Error: Invariant NoStall is violated.",
    "Error: The behavior up to this point is:",
    "State 1: <Initial predicate>",
    "State 2: <StallScheduler>",
    "4 states generated, 3 distinct states found",
  ].join("\n");
  assertEquals(tlcResult(log, "NoStall").trace_states, 2);
  rejects(() => tlcResult(log, "TypeOK"));
  rejects(() => tlcResult(log.replace("State 2:", ""), "NoStall"));
  rejects(() => tlcResult(log + "\nError: unrelated failure", "NoStall"));
  rejects(() =>
    tlcResult(
      log + "\nModel checking completed. No error has been found.",
      "NoStall",
    )
  );
  rejects(() =>
    tlcResult(log.replace("Initial predicate", "RunStep"), "NoStall")
  );
  rejects(() => tlcResult(log.split("\n").reverse().join("\n"), "NoStall"));
  rejects(() => replay(log, false, true));
});

Deno.test("Veil must report exactly the ordered three outcomes", () => {
  const log = [
    "No violation (explored 9 states)",
    "No liveness violation (checked 1 properties, explored 12 product states)",
    "Violation: safety_failure (violates: NoStall)",
  ].join("\n");
  assertEquals(veilResult(log, "NoStall").safety_explored_states, 9);
  rejects(() => veilResult(log, "TypeOK"));
  rejects(() => veilResult(log + "\n" + log, "NoStall"));
});

Deno.test("replay rejects changed fields even with the right action", () => {
  const frame = [
    "pc = {0 ↦ PC0, 1 ↦ PC0}",
    "terminatedAtPc = {0 ↦ PC0, 1 ↦ PC0}",
    "fibreStatus = {0 ↦ Ready, 1 ↦ Ready}",
    "served = {}",
  ].join("\n");
  const log = [
    "State 0 (via init):",
    frame,
    "stalled = false",
    "State 1 (via StallScheduler):",
    frame,
    "stalled = true",
  ].join("\n");
  assertEquals(replay(log, true, true), ["StallScheduler"]);
  rejects(() => replay(log.replace("true", "false"), true, true));
  rejects(() => replay(log.replace("PC0", "PC1"), true, true));
  rejects(() => replay(log + "\nunexpected = false", true, true));
});

Deno.test("profile constants and safety properties must match", () => {
  for (const p of pilots) {
    for (const positive of [true, false]) {
      const file = positive ? p.positive : p.negative;
      const text = read("models/" + file + ".cfg");
      config(p, text, positive);
      rejects(() => config(p, text.replace("TypeOK", "X"), positive));
      rejects(() => config(p, text, !positive));
    }
  }
});

Deno.test("Veil revisions and CI contract across all workspaces", () => {
  const workspaces = ["", "proofs/", "spec/formal-chain/"];
  const names = [
    "veil",
    "lentil",
    "Lasso",
    "VerifiedHAMT",
    "Loom",
    "smt",
    "cvc5",
    "auto",
  ];
  const pins = new Map<string, string>();
  for (const path of workspaces) {
    const { packages } = JSON.parse(read(path + "lake-manifest.json"));
    for (const name of names) {
      const pkg = packages.find((p: { name: string }) => p.name === name);
      assert(pkg && pkg.type === "git" && /^[a-f0-9]{40}$/.test(pkg.rev));
      if (path) {
        assert(pkg.inherited);
        assertEquals(pkg.rev, pins.get(name));
      } else {
        pins.set(name, pkg.rev);
        if (name === "veil") assert(!pkg.inherited);
      }
    }
  }
  assertEquals(pins.get("veil"), "d7f140a3ceb4e979b7be5f22edca87b5e861e5cc");
  assert(read("lakefile.lean").includes('"veil/veilModelCheckBuild"'));
  const ci = read(".github/workflows/ci.yaml");
  const verify = read(".github/workflows/verify.yaml");
  assert(ci.includes("model_evidence.ts compare"));
  assert(verify.includes("model_evidence.ts record"));
  assert(verify.includes("lake build Veil.DSL"));
  assert(verify.includes("inputs.full || inputs.veil_models"));
  assert(verify.includes("spec-pdf, veil-models]"));
  assert(ci.includes("r9-tlc, semantics, model-differential]"));
  assert(ci.includes('[ "$MODEL_DIFFERENTIAL_RESULT" = success ]'));
  assert(ci.includes('[ "$SEMANTICS_RESULT" = success ]'));
  for (const p of pilots) {
    const src = read("models/veil/" + p.lean + ".lean");
    assert(/^set_option veil\.smt\.trust false$/m.test(src));
    assert(!src.includes("veil.smt.trust true"));
    assert(src.includes("#temporal_check"));
    assert(src.includes("set_option veil.violationIsError false in"));
  }
});

Deno.test("only unselected jobs may skip verification", () => {
  const flags = {
    full: false,
    lean_build: false,
    spec_build: false,
    axiom_audit: false,
    docs_links: false,
    tracking_views: false,
    spec_check: false,
    python_tests: false,
    veil_models: false,
  };
  const names = [
    "quick",
    "impl",
    "lake-check",
    "proofs-workspace",
    "python-tests",
    "tikz-assets",
    "spec",
    "spec-pdf",
    "veil-models",
  ];
  const jobs = Object.fromEntries(names.map((n) => [n, { result: "skipped" }]));
  assertEquals(failures(flags, jobs), []);
  assertEquals(failures({ ...flags, full: true }, jobs).length, names.length);
  assertEquals(failures({ ...flags, veil_models: true }, jobs).length, 1);
  assertEquals(failures({ ...flags, spec_build: true }, jobs).length, 4);
  assert(failures({}, jobs).length);
  assert(failures(flags, {}).length);
  for (const result of ["failure", "cancelled", "unknown"]) {
    assert(failures(flags, { ...jobs, impl: { result } }).length);
  }
});
