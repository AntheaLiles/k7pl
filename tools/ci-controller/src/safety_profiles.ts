// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

interface Family {
  historical?: string;
  common?: string[];
  lean: string;
  module: string;
  constants: string[];
  switches: string[];
  fields: string[];
  safety: string[];
  cases: [string, string, string][];
}

export const safetyFamilies: Family[] = [
  {
    historical: "d01",
    lean: "D01NativeBoundary",
    module: "D01NativeBoundary",
    constants: [],
    switches: ["BoundaryEnforced"],
    fields: ["enforced"],
    safety: ["ProtectedIntegrity"],
    cases: [
      ["D01-NativeBoundary", "1", ""],
      ["D01-NativeBoundary-Unconfined", "0", "ProtectedIntegrity"],
    ],
  },
  {
    historical: "r9",
    lean: "R9ActorCancellation",
    module: "R9ActorCancellation",
    constants: ["A = ActorA", "B = ActorB"],
    switches: [],
    fields: ["naiveClaim"],
    common: ["BudgetInRange", "CancelAckSound", "CommitStateConsistent"],
    safety: ["EffectAtMostOnce"],
    cases: [
      ["R9ActorCancellation", "0", ""],
      ["R9-NaiveCancelClaim", "1", "NoCommitAfterCancelRequest"],
    ],
  },
  {
    lean: "TLA07MemoryCapabilities",
    module: "K7PLMemoryCapabilities",
    constants: [
      'Slots = {"SlotA"}',
      "Generations = {0, 1}",
      "MaxGeneration = 1",
      'Capabilities = {"CapA", "CapB"}',
      'Cells = {"CellA", "CellB"}',
    ],
    switches: [
      "AllowGenerationWrap",
      "UnsafeStaleAccess",
      "UnsafeRestoreRevive",
    ],
    fields: ["wrap", "staleAccess", "revive"],
    safety: [
      "NoStaleEntityAlias",
      "ValidCapabilitiesMatchGeneration",
      "NoCapabilityRevival",
      "NoUnauthorizedAccess",
      "NoOverlappingWriteRights",
    ],
    cases: [
      ["TLA07-CapabilityLifetime", "000", ""],
      ["TLA07-GenerationWrapControl", "100", "NoStaleEntityAlias"],
      ["TLA07-StaleAccessControl", "010", "NoUnauthorizedAccess"],
      ["TLA07-RevocationRestoreControl", "001", "NoCapabilityRevival"],
    ],
  },
  {
    lean: "TLA12ReactivePipeline",
    module: "K7PLReactivePipeline",
    constants: [
      'Events = {"Event1", "Event2"}',
      'InitialEvents = {"Event1", "Event2"}',
      "FrameLimit = 2",
    ],
    switches: [
      "WriterCapabilityInitially",
      "AllowWriterRevocation",
      "UnsafeLayer2Write",
    ],
    fields: ["initialWriter", "canRevoke", "unsafeWrite"],
    safety: [
      "EventConservation",
      "StreamOrderPreserved",
      "DOMWriteRequiresCapability",
      "NoApplyAfterRevocation",
      "PatchVersionConsistent",
    ],
    cases: [
      ["TLA12-ReactivePipeline", "110", ""],
      [
        "TLA12-UnauthorizedDOMWriteControl",
        "001",
        "DOMWriteRequiresCapability",
      ],
      ["TLA12-ApplyAfterRevocationControl", "111", "NoApplyAfterRevocation"],
    ],
  },
];

function check(ok: unknown, detail: string): asserts ok {
  if (!ok) throw new Error(detail);
}

export function safetyInputs(f: Family, read: (path: string) => string) {
  const src = read(f.lean + ".lean");
  const opts = src.match(/^\s*set_option veil\.smt\.trust\b.*$/gm) ?? [];
  check(opts.length === 1 && opts[0].trim().endsWith("trust false"), f.lean);
  const cmd = /#model_check interpreted \{\}\s*\{([^}]+)\}/g;
  const runs = [...src.matchAll(cmd)];
  check(runs.length === f.cases.length, f.lean);
  return f.cases.map(([id, bits, invariant], i) => {
    const values = f.fields.map((_, j) => bits[j] === "1");
    const fields = f.fields.map((key, j) => key + " := " + values[j]);
    check(runs[i][1].trim() === fields.join(", "), id + " Veil options");
    const constants = f.switches.map((key, j) =>
      key + " = " + (values[j] ? "TRUE" : "FALSE")
    );
    const properties = [
      "TypeOK",
      ...(f.common ?? []),
      ...(invariant ? [invariant] : f.safety),
    ];
    const lines = [
      "CONSTANTS",
      ...f.constants,
      ...constants,
      "SPECIFICATION Spec",
      ...properties.map((key) => "INVARIANT " + key),
      "CHECK_DEADLOCK FALSE",
    ];
    const raw = read(id + ".cfg").split("\n").map((s) => s.trim());
    const cfg = raw.filter((s) => s && !s.startsWith("\\*"));
    check(cfg.sort().join("\n") === lines.sort().join("\n"), id);
    return {
      id,
      invariant,
      constants: [...f.constants, ...constants],
      properties,
    };
  });
}

type Bits = Record<string, boolean>;

// Check every state of the shortest registered controls. A different
// witness shape needs review even when the final invariant agrees.
function memory(
  actions: string[],
  i: number,
  violation: string,
  veil: boolean,
) {
  const wrap = violation === "NoStaleEntityAlias";
  const restore = violation === "NoCapabilityRevival";
  const op = restore ? "RestoreRevokedCapability" : "StaleAccess";
  const c = veil ? actions[1].slice(-1) : "";
  const destroy = actions[2] === "Destroy";
  const expected = wrap
    ? ["Allocate", "Destroy", "ReuseSlot", "ReuseSlot", "Allocate"]
    : [
      "Allocate",
      "GrantCapability" + c,
      destroy ? "Destroy" : "RevokeCapability" + c,
      op + c,
    ];
  check(actions.join() === expected.join(), violation + " actions");
  if (veil && !wrap) check(c === "A" || c === "B", "unknown capability");
  const active = wrap ? i === 1 || i === 5 : i >= 1 && (i < 3 || !destroy);
  const stale = wrap ? i >= 2 : destroy && i >= 3;
  const valid = !wrap && (i === 2 || (i === 4 && restore));
  const revoked = !wrap && i >= 3 && !valid;
  const ever = !wrap && i >= 3;
  const unauthorized = !wrap && !restore && i === 4;
  const generation = wrap && i === 3;
  const unsafeReuse = wrap && i === 4;
  const bits: Bits = {
    generation,
    active,
    staleZero: stale,
    staleOne: false,
    unsafeReuse,
    unauthorized,
  };
  for (const suffix of ["A", "B"]) {
    bits["valid" + suffix] = valid && suffix === c;
    bits["revoked" + suffix] = revoked && suffix === c;
    bits["ever" + suffix] = ever && suffix === c;
    bits["gen" + suffix] = false;
    bits["owner" + suffix] = suffix === "B";
    bits["wroteAsA" + suffix] = false;
    bits["wroteAsB" + suffix] = false;
  }
  const slots = (b: boolean) => b ? '{"SlotA"}' : "{}";
  const caps = (b: boolean) => b ? '{"CapX"}' : "{}";
  const tla = {
    generation: "[SlotA |-> " + Number(generation) + "]",
    activeSlots: slots(active),
    staleGenerations: stale ? "[SlotA |-> {0}]" : "[SlotA |-> {}]",
    unsafeReuseSlots: slots(unsafeReuse),
    owners: '[CapA |-> "FibreA", CapB |-> "FibreB"]',
    capabilityGeneration: "[CapA |-> 0, CapB |-> 0]",
    validCapabilities: caps(valid),
    revokedCapabilities: caps(revoked),
    everRevokedCapabilities: caps(ever),
    writtenCells: "{}",
    unauthorizedAccesses: String(Number(unauthorized)),
  };
  return { bits, tla };
}

function pipeline(
  actions: string[],
  i: number,
  violation: string,
  veil: boolean,
) {
  const revoke = violation === "NoApplyAfterRevocation";
  const expected = [
    veil ? "HandleEvent1" : "HandleEvent",
    ...(revoke ? ["RevokeWriterCapability"] : []),
    "ApplyPatch",
  ];
  check(actions.join() === expected.join(), violation + " actions");
  const applied = i === expected.length;
  const handled = i > 0;
  const revoked = revoke && i >= 2;
  const bits: Bits = {
    pendingOne: !handled,
    pendingTwo: true,
    handledOne: handled,
    handledTwo: false,
    outOfOrder: false,
    domOne: applied,
    domTwo: false,
    patchReady: handled && !applied,
    baseOne: false,
    baseTwo: false,
    targetOne: handled,
    targetTwo: false,
    writer: revoke && !revoked,
    revoked,
    appliedRevoked: applied && revoked,
    unauthorized: applied,
    secondUnauthorized: false,
    frameOne: false,
    frameTwo: false,
    overrun: false,
  };
  const events = '{"Event1", "Event2"}';
  const bool = (b: boolean) => b ? "TRUE" : "FALSE";
  const tla = {
    delivered: events,
    pending: handled ? '{"Event2"}' : events,
    handled: handled ? '{"Event1"}' : "{}",
    handledOrder: handled ? '<<"Event1">>' : "<<>>",
    logicalVersion: String(Number(handled)),
    domVersion: String(Number(applied)),
    patchReady: bool(bits.patchReady),
    patchBase: "0",
    patchTarget: String(Number(handled)),
    appliedTargets: applied ? "{1}" : "{}",
    writerCapability: bool(bits.writer),
    writerRevoked: bool(revoked),
    appliedAfterRevocation: bool(bits.appliedRevoked),
    unauthorizedWrites: String(Number(applied)),
    frame: "0",
    frameOverrun: "FALSE",
  };
  return { bits, tla };
}

function boundary(actions: string[], i: number, _: string, veil: boolean) {
  check(actions.join() === (veil ? "NativeWrite1" : "NativeWrite"), "D01");
  const bypass = i === 1;
  return {
    bits: {
      protectedValue: bypass,
      serviceValue: false,
      nativeEvent: bypass,
      eventDetail: bypass,
    },
    tla: {
      protectedValue: String(i),
      serviceValue: "0",
      lastEvent: bypass ? '"NativeWriteBypass"' : '"Init"',
    },
  };
}

function cancellation(actions: string[], i: number) {
  const race = ["Send", "Accept", "RequestCancellation", "Commit"];
  check(actions.join() === race.join(), "R9 cancellation race");
  const events = ["Send", "Accept", "CancelRequest", "EffectCommit"];
  const trace = events.slice(0, i).map((e) => JSON.stringify(e)).join(", ");
  const a = ["Ready", "Waiting", "Waiting", "CancelRequested", "Completed"];
  const b = ["Idle", "Idle", "Handling", "Handling", "Done"];
  const req = ["None", "Pending", "Accepted", "Accepted", "Committed"];
  const left = [2, 1, 1, 0, 0][i];
  const right = [2, 2, 1, 1, 0][i];
  return {
    bits: {
      sent: i >= 1,
      accepted: i >= 2,
      requested: i >= 3,
      acknowledged: false,
      committed: i === 4,
    },
    tla: {
      cancelRequested: i >= 3 ? "TRUE" : "FALSE",
      budget: "(ActorA :> " + left + " @@ ActorB :> " + right + ")",
      cancelAck: "FALSE",
      trace: "<<" + trace + ">>",
      requestState: JSON.stringify(req[i]),
      effectCount: String(Number(i === 4)),
      aState: JSON.stringify(a[i]),
      bState: JSON.stringify(b[i]),
    },
  };
}

export function witness(log: string, veil: boolean, violation: string) {
  const pattern = veil
    ? /^ +State (\d+) \(via (\w+)\):/gm
    : /^State (\d+): <(\w+)/gm;
  const rows = [...log.matchAll(pattern)];
  check(rows.length >= 2, "missing trace");
  check(rows[0][2] === (veil ? "init" : "Initial"), "missing Init");
  const actions = rows.slice(1).map((m) => m[2]);
  const dom = ["DOMWriteRequiresCapability", "NoApplyAfterRevocation"];
  const project = violation === "ProtectedIntegrity"
    ? boundary
    : violation === "NoCommitAfterCancelRequest"
    ? cancellation
    : dom.includes(violation)
    ? pipeline
    : memory;
  const cap = log.match(/validCapabilities = \{"Cap([AB])"\}/)?.[1];
  for (const [i, row] of rows.entries()) {
    check(Number(row[1]) === i + Number(!veil), "state index");
    const { bits, tla } = project(actions, i, violation, veil);
    const raw = log.slice(row.index, rows[i + 1]?.index);
    const field = veil ? /^ +(\w+) = (.+)$/gm : /^\/\\ (\w+) = (.+)$/gm;
    const pairs = [...raw.matchAll(field)];
    const expected = Object.entries(veil ? bits : tla);
    check(pairs.length === expected.length, "field count in state " + i);
    for (const [key, value] of expected) {
      const actual = pairs.find((m) => m[1] === key)?.[2];
      const target = String(value).replace("CapX", "Cap" + cap);
      check(actual === target, violation + " state " + i + " " + key);
    }
  }
  return actions;
}

export function safetyOutcomes(f: Family, log: string) {
  const pass = [...log.matchAll(/No violation \(explored (\d+) states\)/g)];
  const controls = log.split("Violation: ");
  check(pass.length === 1 && controls.length === f.cases.length, f.lean);
  check(controls[0].includes(pass[0][0]), "positive case must run first");
  return f.cases.map(([id, , invariant], i) => {
    if (!i) return { id, distinct: Number(pass[0][1]), actions: [] };
    const failure = "safety_failure (violates: " + invariant + ")";
    check(controls[i].split("\n")[0].trim() === failure, id);
    return { id, invariant, actions: witness(controls[i], true, invariant) };
  });
}
