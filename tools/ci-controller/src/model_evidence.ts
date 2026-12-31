// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { parseTlaProfiles } from "./tla_model_check.ts";
import {
  safetyFamilies,
  safetyInputs,
  safetyOutcomes,
  witness,
} from "./safety_profiles.ts";

export const pilots = [
  {
    module: "K7PLScheduler",
    lean: "TLA03Scheduler",
    positive: "TLA03-FairScheduler",
    negative: "TLA03-StarvationControl",
    property: "EventuallyEachServed",
    invariant: "NoStall",
    fairness: "weak per RunStep(f)",
    bounds: "FibreA=0, FibreB=1, PC0=0, PC1=1, Ready/Waiting/Terminated",
    typeOK: "typed fields, Fin 2 fibres, two program counters",
    constants: [
      "Fibres = {FibreA, FibreB}",
      "AllowSuspend = FALSE",
      "AllowTerminate = FALSE",
    ],
    switches: ["FairPerFibre", "AllowStarvation"],
    safety: ["TypeOK", "NoStall", "NoTerminatedFibreExecutes"],
  },
  {
    module: "K7PLReplicaConvergence",
    lean: "TLA15ReplicaConvergence",
    positive: "TLA15-ConnectedGSet",
    negative: "TLA15-OverwriteMergeControl",
    property: "EventuallyConverged",
    invariant: "AllIssuedUpdatesRetained",
    fairness: "weak for GossipAB, DeliverAB, GossipBA and DeliverBA",
    bounds: "UpdateA, UpdateB, four sets encoded as pairs of membership bits",
    typeOK: "each Boolean pair denotes a subset of Updates",
    constants: [
      "InitialA = {UpdateA}",
      "InitialB = {UpdateB}",
      "NetworkConnected = TRUE",
    ],
    switches: ["RequireFairDelivery", "UnsafeOverwriteMerge"],
    safety: ["TypeOK", "AllIssuedUpdatesRetained"],
  },
];

type Pilot = typeof pilots[number];

function check(ok: unknown, detail: string): asserts ok {
  if (!ok) throw new Error(detail);
}

function equal(a: unknown, b: unknown, name: string) {
  check(JSON.stringify(a) === JSON.stringify(b), name + " mismatch");
}

function count(text: string): number {
  const n = Number(text.replaceAll(",", ""));
  check(Number.isSafeInteger(n) && n > 0, "missing or invalid count");
  return n;
}

export function tlcResult(
  log: string,
  invariant?: string,
  temporal = true,
) {
  // Progress lines repeat the totals before TLC finishes temporal checks.
  const counts = /^([\d,]+) states generated, ([\d,]+) distinct states found/gm;
  const summaries = [...log.matchAll(counts)];
  equal(summaries.length, 1, "TLC final state summaries");
  const last = summaries[0];
  const distinct = count(last[2]);
  const generated = count(last[1]);
  check(generated >= distinct, "invalid state totals");
  const pass = "Model checking completed. No error has been found.";
  if (invariant) {
    const errors = [...log.matchAll(/^Error:.*$/gm)];
    equal(errors.map((m) => m[0]), [
      `Error: Invariant ${invariant} is violated.`,
      "Error: The behavior up to this point is:",
    ], "TLC counterexample");
    check(!log.includes(pass), "conflicting TLC verdicts");
    const steps = [...log.matchAll(/^State (\d+): <(\w+)/gm)];
    check(steps.length >= 2, "short trace");
    equal(steps[0][2], "Initial", "TLC initial state");
    check(
      errors[1].index < steps[0].index &&
        steps[steps.length - 1].index < last.index,
      "misplaced TLC trace",
    );
    steps.forEach((s, i) => equal(Number(s[1]), i + 1, "TLC state"));
    return {
      verdict: "expected_violation",
      violated_invariant: invariant,
      trace_states: steps.length,
      generated,
      distinct,
    };
  }
  const completed = log.indexOf(pass);
  check(
    !log.includes("Error:") && completed >= 0 && completed < last.index,
    "TLC failed",
  );
  if (!temporal) {
    return { verdict: "pass", generated, distinct };
  }
  const start = /Checking (?:([\d,]+) branches of )?temporal properties/;
  const match = start.exec(log);
  check(match, "missing TLC liveness start");
  const finish = log.indexOf(
    "Finished checking temporal properties",
    match.index,
  );
  check(finish >= 0, "unfinished TLC liveness");
  check(finish < completed, "TLC completed before liveness");
  return {
    verdict: "pass",
    liveness_branches: match[1] ? count(match[1]) : null,
    generated,
    distinct,
  };
}

export function veilResult(log: string, invariant: string) {
  const safety = /No violation \(explored ([\d,]+) states\)/g;
  const live =
    /No liveness violation \(checked 1 properties, explored ([\d,]+) product states\)/g;
  const s = [...log.matchAll(safety)];
  const l = [...log.matchAll(live)];
  const v = [...log.matchAll(/Violation: (.+)/g)];
  equal([s.length, l.length, v.length], [1, 1, 1], "Veil result counts");
  check(s[0].index < l[0].index && l[0].index < v[0].index, "Veil order");
  equal(v[0][1].trim(), `safety_failure (violates: ${invariant})`, "Veil");
  return {
    safety: "pass",
    safety_explored_states: count(s[0][1]),
    liveness: "pass",
    liveness_explored_product_states: count(l[0][1]),
    invariant_violation: invariant,
    transition_count: null,
  };
}

// Validate both traces independently. Symmetric gossip directions need
// not be selected identically by two different search implementations.
export function replay(log: string, veil: boolean, scheduler: boolean) {
  const pattern = veil
    ? /^\s*State (\d+) \(via (\w+)\):/gm
    : /^State (\d+): <(\w+)/gm;
  const rows = [...log.matchAll(pattern)];
  equal(rows.length, scheduler ? 2 : 3, "trace length");
  const actions = rows.slice(1).map((m) => m[2]);
  const ab = actions[0] === "GossipAB";
  const gossip = ab ? ["GossipAB", "DeliverAB"] : ["GossipBA", "DeliverBA"];
  equal(actions, scheduler ? ["StallScheduler"] : gossip, "actions");
  equal(rows[0][2], veil ? "init" : "Initial", "initial step");
  for (const [i, row] of rows.entries()) {
    equal(Number(row[1]), veil ? i : i + 1, "state index");
    const block = log.slice(row.index, rows[i + 1]?.index);
    const fields = new Map<string, string>();
    for (const line of block.split("\n")) {
      const field = /^(\w+) = (.+)$/.exec(line.trim().replace(/^\/\\ /, ""));
      if (!field) continue;
      check(!fields.has(field[1]), "duplicate field");
      fields.set(field[1], field[2]);
    }
    equal(fields.size, scheduler ? 5 : veil ? 8 : 4, "trace field count");
    if (scheduler) {
      const zero = veil ? "{0 ↦ PC0, 1 ↦ PC0}" : "(FibreA :> 0 @@ FibreB :> 0)";
      const ready = veil
        ? "{0 ↦ Ready, 1 ↦ Ready}"
        : '(FibreA :> "Ready" @@ FibreB :> "Ready")';
      equal(fields.get("fibreStatus"), ready, "fibreStatus");
      equal(fields.get("pc"), zero, "pc");
      equal(fields.get("terminatedAtPc"), zero, "terminatedAtPc");
      equal(fields.get("served"), "{}", "served");
      const flag = String(i === 1);
      equal(fields.get("stalled"), veil ? flag : flag.toUpperCase(), "stall");
    } else {
      const names = ["replicaA", "replicaB", "outAB", "outBA"];
      const bits = [["aa", "ab"], ["ba", "bb"], ["outABA", "outABB"], [
        "outBAA",
        "outBAB",
      ]];
      const expected = [
        !ab && i === 2 ? "B" : "A",
        ab && i === 2 ? "A" : "B",
        ab && i === 1 ? "A" : "",
        !ab && i === 1 ? "B" : "",
      ];
      for (const [j, value] of expected.entries()) {
        if (veil) {
          equal(fields.get(bits[j][0]), String(value === "A"), bits[j][0]);
          equal(fields.get(bits[j][1]), String(value === "B"), bits[j][1]);
        } else {
          equal(
            fields.get(names[j]),
            value ? `{Update${value}}` : "{}",
            names[j],
          );
        }
      }
    }
  }
  return actions;
}

export function config(p: Pilot, raw: string, positive: boolean) {
  const lines = raw.split("\n").map((l) => l.trim()).filter((l) =>
    l && !l.startsWith("\\*")
  );
  const constants = [
    ...p.constants,
    p.switches[0] + (positive ? " = TRUE" : " = FALSE"),
    p.switches[1] + (positive ? " = FALSE" : " = TRUE"),
  ];
  const safety = positive ? p.safety : ["TypeOK", p.invariant];
  const expected = [
    "CONSTANTS",
    ...constants,
    "SPECIFICATION Spec",
    ...safety.map((s) => "INVARIANT " + s),
    ...(positive ? ["PROPERTY " + p.property] : []),
    "CHECK_DEADLOCK FALSE",
  ];
  equal(lines.sort(), expected.sort(), p.lean + " configuration");
  return { constants, safety, deadlock_check: false };
}

const read = (file: string) => Deno.readTextFileSync(file);

async function digest(file: string) {
  const bytes = await Deno.readFile(file);
  const sum = await crypto.subtle.digest("SHA-256", bytes);
  return new Uint8Array(sum).toHex();
}

function version(name: string) {
  const cmd = new Deno.Command(name, { args: ["--version"] });
  const result = cmd.outputSync();
  check(result.success, name);
  return new TextDecoder().decode(result.stdout).trim();
}

function revision(name: string) {
  const manifest = JSON.parse(read("lake-manifest.json"));
  const packages = manifest.packages as { name: string; rev: string }[];
  const items = packages.filter((p) => p.name === name);
  check(items.length === 1 && /^[a-f0-9]{40}$/.test(items[0].rev), name);
  return items[0].rev;
}

function sourceFiles() {
  const files = ["lake-manifest.json", "lean-toolchain"];
  for (const p of pilots) {
    files.push(
      "models/veil/" + p.lean + ".lean",
      "models/" + p.module + ".tla",
      "models/" + p.positive + ".cfg",
      "models/" + p.negative + ".cfg",
    );
  }
  for (const f of safetyFamilies) {
    files.push("models/veil/" + f.lean + ".lean");
    files.push("models/" + f.module + ".tla");
    for (const [id] of f.cases) files.push("models/" + id + ".cfg");
  }
  return files;
}

function verifySource(p: Pilot) {
  const src = read("models/veil/" + p.lean + ".lean");
  const opts = src.match(/^\s*set_option veil\.smt\.trust\b.*$/gm) ?? [];
  equal(opts.map((s) => s.trim()), ["set_option veil.smt.trust false"], p.lean);
  check(src.includes("[" + p.property + "]"), p.property);
  check(src.includes("[" + p.invariant + "]"), p.invariant);
  if (p.lean === "TLA03Scheduler") {
    const tla = read("models/K7PLScheduler.tla");
    check(tla.includes("pc = [f \\in Fibres |-> 0]"), "initial pc");
    check(tla.includes("pc \\in [Fibres -> {0, 1}]"), "pc type");
    check(src.includes("enum ProgramCounter = {PC0, PC1}"), "pc enum");
    check(
      src.includes("enum FibreStatus = {Ready, Waiting, Terminated}"),
      "status",
    );
    check(src.includes("fibre := Fin 2"), "fibre bound");
  }
}

function identity() {
  const env = (key: string) => Deno.env.get(key);
  return {
    id: env("GITHUB_RUN_ID") ?? "local",
    source_commit: env("K7PL_HEAD_SHA") ?? env("GITHUB_SHA") ?? "local",
    verification_merge_commit: env("GITHUB_SHA") ?? "local",
    base_commit: env("K7PL_BASE_SHA") ?? "unknown",
  };
}

async function observations(dir: string, p: Pilot) {
  const path = dir + "/" + p.lean + ".log";
  const log = read(path);
  const verdict = veilResult(log, p.invariant);
  const actions = replay(log, true, p.lean === "TLA03Scheduler");
  return {
    ...p,
    positiveConfig: config(p, read(dir + "/" + p.positive + ".cfg"), true),
    negativeConfig: config(p, read(dir + "/" + p.negative + ".cfg"), false),
    verdict,
    actions,
    log_sha256: await digest(path),
  };
}

const nameOf = (path: string) => path.split("/").at(-1) as string;
const native = "native-cvc5-artifacts.sha256";

type Family = typeof safetyFamilies[number];

async function safetyRecord(dir: string, f: Family) {
  const local = (file: string) => read(dir + "/" + file);
  const configs = safetyInputs(f, local);
  const file = f.lean + ".log";
  return {
    lean: f.lean,
    module: f.module,
    configs,
    fairness: "none",
    deadlock_check: false,
    outcomes: safetyOutcomes(f, local(file)),
    log_sha256: await digest(dir + "/" + file),
  };
}

async function record(dir: string) {
  await Deno.mkdir(dir, { recursive: true });
  const dirName = ".lake/packages/cvc5/cvc5-Linux-x86_64-static";
  const inventory: string[] = [];
  async function collect(path: string) {
    for await (const child of Deno.readDir(path)) {
      const file = path + "/" + child.name;
      if (child.isDirectory) await collect(file);
      if (child.isFile) inventory.push(await digest(file) + "  " + file);
    }
  }
  await collect(dirName);
  check(inventory.some((s) => s.includes("libcvc5")), "CVC5 archive");
  const sumsFile = inventory.sort().join("\n") + "\n";
  await Deno.writeTextFile(dir + "/" + native, sumsFile);
  const names = [native, "metadata.json"];
  for (const file of sourceFiles()) {
    names.push(nameOf(file));
    await Deno.copyFile(file, dir + "/" + nameOf(file));
  }
  const files = [...Deno.readDirSync("models/veil")];
  const lean = files.map((f) => f.name).filter((f) => f.endsWith(".lean"));
  const all = [...pilots, ...safetyFamilies];
  const expected = all.map((p) => p.lean + ".lean");
  equal(lean.sort(), expected.sort(), "registered Veil models");
  const models = [];
  for (const p of all) {
    if ("property" in p) verifySource(p);
    const file = p.lean + ".log";
    names.push(file);
    const args = ["env", "lean", "models/veil/" + p.lean + ".lean"];
    const cmd = new Deno.Command("lake", { args, stderr: "inherit" });
    const output = await cmd.output();
    await Deno.writeFile(dir + "/" + file, output.stdout);
    console.log(read(dir + "/" + file));
    check(output.success, p.lean);
    if ("property" in p) models.push(await observations(dir, p));
    else models.push(await safetyRecord(dir, p));
  }
  const meta = {
    schema_version: 3,
    run: identity(),
    attempt: Deno.env.get("GITHUB_RUN_ATTEMPT") ?? "1",
    lean: version("lean"),
    lake: version("lake"),
    veil: revision("veil"),
    cvc5: revision("cvc5"),
    solver: JSON.parse(read("scripts/ci/cvc5-provenance.json")),
    models,
  };
  await Deno.writeTextFile(
    dir + "/metadata.json",
    JSON.stringify(meta, null, 2),
  );
  const sums = [];
  for (const name of names) {
    sums.push(await digest(dir + "/" + name) + "  " + name);
  }
  await Deno.writeTextFile(dir + "/SHA256SUMS", sums.join("\n") + "\n");
}

async function verify(dir: string) {
  const files = new Set<string>();
  for (const line of read(dir + "/SHA256SUMS").trimEnd().split("\n")) {
    const m = /^([a-f0-9]{64}) {2}(?:\.\/)?([\w./-]+)$/.exec(line);
    check(m && !m[2].includes("..") && !m[2].startsWith("/"), line);
    check(!files.has(m[2]), "duplicate checksum");
    equal(await digest(dir + "/" + m[2]), m[1], m[2]);
    files.add(m[2]);
  }
  return (name: string) => {
    check(files.has(name), "unchecked file " + name);
    return dir + "/" + name;
  };
}

async function compare(tlc: string, veil: string, out: string) {
  const t = await verify(tlc);
  const v = await verify(veil);
  const meta = JSON.parse(read(v("metadata.json")));
  equal(meta.schema_version, 3, "schema");
  equal(meta.run, identity(), "CI run and commits");
  equal(meta.veil, revision("veil"), "Veil");
  equal(meta.cvc5, revision("cvc5"), "CVC5 wrapper");
  equal(
    meta.solver,
    JSON.parse(read("scripts/ci/cvc5-provenance.json")),
    native,
  );
  check(read(v(native)).includes("libcvc5"), "missing native CVC5 archive");
  const inventory = t("TLC-PROFILES.json");
  equal(read(inventory), read("models/TLC-PROFILES.json"), "registry");
  const registry = parseTlaProfiles(JSON.parse(read(inventory)));
  for (const file of sourceFiles()) {
    const name = nameOf(file);
    equal(await digest(v(name)), await digest(file), name);
    if (/\.(cfg|tla)$/.test(file)) {
      const key = name.startsWith("D01")
        ? "d01/" + name
        : name.startsWith("R9")
        ? "r9/" + name
        : name;
      equal(await digest(t(key)), await digest(file), name);
    }
  }
  const profiles = [];
  const size = pilots.length + safetyFamilies.length;
  equal(meta.models.length, size, "pilot count");
  for (const [i, p] of pilots.entries()) {
    verifySource(p);
    v(p.lean + ".log");
    const model = await observations(veil, p);
    equal(model, meta.models[i], "recorded model");
    for (const id of [p.positive, p.negative]) {
      const positive = id === p.positive;
      const rows = registry.filter((r) => r.config === id + ".cfg");
      check(rows.length === 1 && rows[0].module === p.module, id);
      const row = rows[0];
      equal(row.kind, positive ? "positive" : "negative", id);
      if (row.kind === "negative") {
        equal(row.expectedInvariant, p.invariant, id);
      }
      const file = t(row.label + ".log");
      const log = read(file);
      const result = tlcResult(log, positive ? undefined : p.invariant);
      if (positive) {
        equal(result.distinct, model.verdict.safety_explored_states, id);
      } else {
        replay(log, false, p.lean === "TLA03Scheduler");
      }
      profiles.push({
        id,
        tlc: result,
        log_sha256: await digest(file),
        veil: positive
          ? model.verdict
          : { actions: model.actions, invariant: p.invariant },
        verdicts_match: true,
      });
    }
  }
  for (const [index, f] of safetyFamilies.entries()) {
    v(f.lean + ".log");
    const model = await safetyRecord(veil, f);
    equal(model, meta.models[pilots.length + index], f.lean);
    for (const [i, cfg] of model.configs.entries()) {
      const { id, invariant } = cfg;
      const kind = invariant ? "negative" : "positive";
      const prefix = f.historical;
      let file: string;
      if (prefix) {
        file = t(prefix + "/" + prefix + "-" + kind + "-tlc.log");
      } else {
        const rows = registry.filter((r) => r.config === id + ".cfg");
        check(rows.length === 1 && rows[0].module === f.module, id);
        const row = rows[0];
        equal(row.kind, kind, id);
        if (row.kind === "negative") {
          equal(row.expectedInvariant, invariant, id);
        }
        file = t(row.label + ".log");
      }
      const log = read(file);
      const result = tlcResult(log, invariant, false);
      const outcome = model.outcomes[i];
      if (!invariant) equal(result.distinct, outcome.distinct, id);
      profiles.push({
        id,
        tlc: result,
        historical: !!prefix,
        tlc_actions: invariant ? witness(log, false, invariant) : [],
        log_sha256: await digest(file),
        veil: outcome,
        verdicts_match: true,
      });
    }
  }
  const historicalCount =
    profiles.filter((p) => "historical" in p && p.historical).length;
  const registered = profiles.filter((p) =>
    !("historical" in p && p.historical)
  );
  const ids = registered.map((p) => p.id + ".cfg");
  equal(ids.sort(), registry.map((r) => r.config).sort(), "profile coverage");
  equal(historicalCount, 4, "D01 and R9 coverage");
  const report = {
    ...meta,
    registered_count: profiles.length - historicalCount,
    historical_count: historicalCount,
    profiles,
    tlc_profiles_manifest_sha256: await digest(inventory),
    tlc_tool_sha256: read(t("tla2tools.jar.sha256")).trim(),
    overall_match: true,
    scope:
      "Finite verdicts and replayed witnesses only. No bisimulation claim.",
  };
  await Deno.mkdir(out, { recursive: true });
  await Deno.writeTextFile(
    out + "/comparison.json",
    JSON.stringify(report, null, 2),
  );
  console.log("TLC and Veil agree on " + profiles.length + " profiles");
}

if (import.meta.main) {
  const [mode, dir, veil, out] = Deno.args;
  if (mode === "record" && dir) await record(dir);
  else if (mode === "compare" && dir && veil && out) {
    await compare(dir, veil, out);
  } else throw new Error("record DIR | compare TLC_DIR VEIL_DIR OUTPUT_DIR");
}
