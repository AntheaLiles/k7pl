// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import {
  EXPECTED_VALIDATOR_VERSION as version,
  installedTool,
  REPORT_SCHEMA,
  sha256File,
  type SpdxReport,
  validateSpdxMain,
} from "./validate_spdx.ts";

const src = "tools/ci-controller/src/";
const wrapper = src + "validate_spdx.ts";
const metrics = ["processWallMs", "wrapperElapsedMs", "validatorElapsedMs"];
const round = (x: number) => Math.round(x * 1000) / 1000;

function check(ok: unknown, detail: string): asserts ok {
  if (!ok) throw new Error(detail);
}

export function repetitions(n: number) {
  check(Number.isInteger(n) && n >= 2 && n <= 25, "expected 2–25 samples");
  return n;
}

export function summary(samples: Record<string, unknown>[]) {
  repetitions(samples.length);
  const out: Record<string, Record<string, number>> = {};
  for (const key of metrics) {
    const values = samples.map((s) => {
      const ms = s[key];
      check(typeof ms === "number" && Number.isFinite(ms) && ms >= 0, key);
      return ms;
    }).sort((a, b) => a - b);
    const mid = Math.floor(values.length / 2);
    const median = values.length % 2
      ? values[mid]
      : (values[mid - 1] + values[mid]) / 2;
    out[key] = {
      minMs: round(values[0]),
      medianMs: round(median),
      maxMs: round(values[values.length - 1]),
    };
  }
  return out;
}

async function invoke(name: string, args: string[]) {
  const cmd = new Deno.Command(name, { args });
  const result = await cmd.output();
  const text = new TextDecoder();
  return {
    returnCode: result.code,
    stdout: text.decode(result.stdout),
    stderr: text.decode(result.stderr),
    executionError: null,
  };
}

async function sample(path: string, digest: string, iteration: number) {
  const start = performance.now();
  const run = await invoke("deno", [
    "run",
    "--allow-read",
    "--allow-env",
    "--allow-run=pip,pyspdxtools",
    wrapper,
    path,
  ]);
  const processWallMs = round(performance.now() - start);
  const report: SpdxReport = JSON.parse(run.stdout);
  const validator = report.validator;
  check(run.returnCode === 0 && report.status === "PASS", run.stdout);
  check(report.schemaVersion === REPORT_SCHEMA, "unexpected report schema");
  check(validator.name === "spdx-tools" && validator.version === version, path);
  check(report.input.sha256 === digest, "changed input");
  check(report.diagnostics.length === 0, "unexpected diagnostics");
  check(typeof validator.elapsedMs === "number", "validator time");
  check(typeof report.elapsedMs === "number", "wrapper time");
  return {
    report,
    timing: {
      iteration,
      exitCode: run.returnCode,
      status: report.status,
      inputSha256: digest,
      processWallMs,
      wrapperElapsedMs: report.elapsedMs,
      validatorElapsedMs: validator.elapsedMs,
    },
  };
}

export async function toolInputs() {
  const sources = {
    negativeCorpusScriptSha256: src + "spdx_checks.ts",
    benchmarkScriptSha256: src + "spdx_checks.ts",
    sbomGeneratorSha256: src + "lake_to_spdx.ts",
    spdxValidatorWrapperSha256: wrapper,
    digestHelperSha256: src + "file_digest.ts",
    lakeManifestSha256: "lake-manifest.json",
    lakefileSha256: "lakefile.lean",
    leanToolchainSha256: "lean-toolchain",
    ciRequirementsLockSha256: "scripts/requirements-ci.txt",
    spdxValidatorRequirementsLockSha256:
      "scripts/requirements-spdx-validator.txt",
  };
  const hashes: Record<string, string> = {};
  for (const [k, file] of Object.entries(sources)) {
    hashes[k] = await sha256File(file);
  }
  return hashes;
}

type Fields = Record<string, unknown>;
interface Document extends Fields {
  packages: Fields[];
  relationships: Fields[];
}

export function mutations(base: Document) {
  const cases: { name: string; probeHypothesis: string; raw: string }[] = [];
  function add(name: string, field: string, value?: unknown) {
    const doc = structuredClone(base);
    const [where, key] = field.split(".");
    const target = where === "package"
      ? doc.packages[0]
      : where === "edge"
      ? doc.relationships[0]
      : doc;
    if (name === "duplicate-relationship") {
      doc.relationships.push(structuredClone(doc.relationships[0]));
    } else if (name === "duplicate-package-spdxid") {
      doc.packages[1].SPDXID = doc.packages[0].SPDXID;
    } else if (value === undefined) delete target[key];
    else target[key] = value;
    const probeHypothesis = name === "unsupported-license-assertion"
      ? "Syntactic validity cannot substantiate the MIT assertion."
      : "Compare raw and wrapped diagnostics for " + name;
    const raw = JSON.stringify(doc, null, 2) + "\n";
    check(raw !== JSON.stringify(base, null, 2) + "\n", "no change " + name);
    cases.push({ name, probeHypothesis, raw });
  }
  add("missing-document-namespace", "doc.documentNamespace");
  add("missing-spdx-version", "doc.spdxVersion");
  add("unsupported-spdx-version", "doc.spdxVersion", "SPDX-9.9");
  add("unknown-top-level-field", "doc.k7plProbeUnknownProperty", "probe-only");
  add("spdx-2.2-version-in-2.3-run", "doc.spdxVersion", "SPDX-2.2");
  add("missing-document-name", "doc.name");
  add("empty-document-name", "doc.name", "");
  add("missing-package-name", "package.name");
  add("null-package-name", "package.name", null);
  add("missing-package-download-location", "package.downloadLocation");
  add("empty-package-download-location", "package.downloadLocation", "");
  add("invalid-license-expression", "package.licenseDeclared", "GPL-2.0 AND (");
  add("unsupported-license-assertion", "package.licenseDeclared", "MIT");
  const missing = "SPDXRef-Probe-Does-Not-Exist";
  add("dangling-relationship-reference", "edge.relatedSpdxElement", missing);
  const other = "SPDXRef-Probe-Undeclared-Source";
  add("inconsistent-relationship-source", "edge.spdxElementId", other);
  add("duplicate-package-spdxid", "package.SPDXID");
  add("duplicate-relationship", "edge.relatedSpdxElement");
  add("empty-package-name-upstream-885", "package.name", "");
  return cases;
}

async function wrapped(path: string, isolate = false) {
  const tool = installedTool(isolate ? { PATH: "" } : undefined);
  const argv = [wrapper, path];
  const { report, exitCode } = await validateSpdxMain(argv, { tool });
  return {
    returnCode: exitCode,
    executionError: null,
    status: report.status,
    diagnosticRuleIds: report.diagnostics.map((d) => d.ruleId),
    diagnosticMessages: report.diagnostics.map((d) => d.message),
  };
}

async function probes(input: string) {
  const dir = await Deno.makeTempDir();
  try {
    async function observe(name: string, probeHypothesis: string, raw: string) {
      const path = dir + "/" + name + ".spdx.json";
      await Deno.writeTextFile(path, raw);
      const args = ["--infile", path, "--version", "SPDX-2.3"];
      const externalValidator = await invoke("pyspdxtools", args);
      return {
        name,
        probeHypothesis,
        inputSha256: await sha256File(path),
        externalValidator,
        wrapper: await wrapped(path),
      };
    }
    const raw = await Deno.readTextFile(input);
    const positiveControl = await observe("positive-control", "Original", raw);
    const cases = [];
    for (const c of mutations(JSON.parse(raw))) {
      cases.push(await observe(c.name, c.probeHypothesis, c.raw));
    }
    const rawCases = [
      await observe("malformed-json", "Incomplete JSON", '{"packages": ['),
      await observe("json-root-array", "Array root", "[]"),
    ];
    const statuses: Record<string, number> = {};
    const codes: Record<string, number> = {};
    const ids = new Set<string>();
    for (const row of [positiveControl, ...cases, ...rawCases]) {
      const key = row.wrapper.status;
      statuses[key] = (statuses[key] ?? 0) + 1;
      const code = row.externalValidator.returnCode;
      codes[code] = (codes[code] ?? 0) + 1;
      for (const id of row.wrapper.diagnosticRuleIds) ids.add(id);
    }
    let missing = "";
    try {
      await invoke(dir + "/missing-validator", [input]);
    } catch (error) {
      missing = String(error);
    }
    const isolated = await wrapped(input, true);
    check(missing && isolated.status === "ERROR", "missing-tool check");
    return {
      schemaVersion: "k7pl.spdx-negative-probe/v3",
      status: "OBSERVED",
      probeOnly: true,
      blockingControl: false,
      positiveControl,
      cases,
      rawCases,
      toolErrorControls: {
        directCommandMissing: { executionError: missing },
        wrapperWithValidatorAbsentFromPath: isolated,
      },
      diagnosticCoverageSummary: {
        mutationCases: cases.length,
        rawInputCases: rawCases.length,
        wrapperStatusCounts: statuses,
        wrapperDiagnosticRuleIdsObserved: [...ids].sort(),
        externalValidatorReturnCodeCounts: codes,
        notASchemaCoverageClaim: true,
      },
    };
  } finally {
    await Deno.remove(dir, { recursive: true });
  }
}

async function run(mode: string, input: string, count: string) {
  const sha256 = await sha256File(input);
  const first = await sample(input, sha256, 1);
  const { report } = first;
  if (mode === "validate") return report;
  const get = Deno.env.get;
  const context = {
    measuredAt: new Date().toISOString(),
    workflow: report.workflow,
    environment: {
      denoVersion: Deno.version.deno,
      runnerOS: get("RUNNER_OS"),
      runnerArchitecture: get("RUNNER_ARCH"),
      runnerImageOS: get("ImageOS"),
      runnerImageVersion: get("ImageVersion"),
      validatorVersion: version,
      validatorExecutable: await installedTool().findExecutable(),
    },
    toolInputs: await toolInputs(),
  };
  if (mode === "probe") {
    const results = await probes(input);
    check(await sha256File(input) === sha256, "probe input changed");
    return { ...context, positiveInput: report.input, ...results };
  }
  check(mode === "benchmark", "expected validate, benchmark or probe");
  const n = repetitions(Number(count));
  const samples = [first.timing];
  for (let i = 2; i <= n; i++) {
    samples.push((await sample(input, sha256, i)).timing);
  }
  check(await sha256File(input) === sha256, "benchmark input changed");
  const cache = await invoke("pip", ["cache", "info"]);
  return {
    ...context,
    schemaVersion: "k7pl.spdx-validation-benchmark/v2",
    method: {
      repetitions: n,
      design: "Separate Deno processes with one runner and shared caches.",
    },
    input: { ...report.input, unchangedAcrossSamples: true },
    validator: { name: "spdx-tools", version },
    cacheObservation: {
      actionsCacheHit: get("K7PL_SPDX_CACHE_HIT") ?? "not-exposed",
      pipCacheInfo: (cache.stdout || cache.stderr).slice(-2000),
      pipCacheInfoReturnCode: cache.returnCode,
      pipCacheInventoryIsNotAHitMissSignal: true,
    },
    samples,
    summary: summary(samples),
    limitations: [
      "Wall time includes Deno startup and permission checks.",
      "Only the validator metric isolates pyspdxtools execution.",
      "These measurements apply to a single runner.",
    ],
  };
}

if (import.meta.main) {
  const [mode, input, output, count] = Deno.args;
  const report = await run(mode, input, count);
  await Deno.writeTextFile(output, JSON.stringify(report, null, 2) + "\n");
  const path = Deno.env.get("GITHUB_STEP_SUMMARY");
  if (path) {
    const title = "### SPDX 2.3 · " + mode + " · spdx-tools " + version;
    const digest = "Input SHA-256 `" + await sha256File(input) + "`";
    const lines = [title, digest];
    if ("summary" in report) {
      for (const [metric, values] of Object.entries(report.summary)) {
        const { minMs, medianMs, maxMs } = values;
        lines.push(`- ${metric} min/med/max ${minMs}/${medianMs}/${maxMs} ms`);
      }
    } else if ("cases" in report) {
      const n = report.cases.length + report.rawCases.length;
      lines.push(`${n} exploratory cases. See the diagnostic report.`);
    } else {
      lines.push("PASS · time " + report.validator.elapsedMs + " ms");
    }
    await Deno.writeTextFile(path, lines.join("\n") + "\n", { append: true });
  }
}
