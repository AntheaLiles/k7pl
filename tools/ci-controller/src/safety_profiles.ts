// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

interface Family {
  historical?: string;
  configure?: (values: boolean[]) => string[];
  properties?: (invariant: string) => string[];
  common?: string[];
  lean: string;
  module: string;
  constants: string[];
  switches: string[];
  fields: string[];
  safety: string[];
  cases: [string, string, string][];
}

function network([ring, gap, delivery, timer]: boolean[]) {
  const edges = gap ? '{"A>B", "B>C"}' : '{"A>B", "B>C", "C>A"}';
  const nominal = !ring && !delivery && !timer;
  const receiveA = nominal ? "NoActorValue" : "ExternalSource";
  const sendA = nominal ? "ActorB" : "NoActorValue";
  const deps = nominal ? '{"B>A"}' : "{}";
  return [
    "Actors = " + (ring ? "{ActorA, ActorB, ActorC}" : "{ActorA, ActorB}"),
    "StaticDependencies = " + (ring ? edges : deps),
    "ReceiveFromA = " + (ring ? "ActorB" : receiveA),
    "ReceiveFromB = " + (ring ? "ActorC" : nominal ? "ActorA" : "NoActorValue"),
    "ReceiveFromC = " + (ring ? "ActorA" : "NoActorValue"),
    "SendToA = " + (ring ? "ActorC" : sendA),
    "SendToB = " + (ring ? "ActorA" : "NoActorValue"),
    "SendToC = " + (ring ? "ActorB" : "NoActorValue"),
    "InitialResidualA = " + (nominal ? '"Send"' : '"Recv"'),
    "InitialResidualB = " + (ring || nominal ? '"Recv"' : '"End"'),
    "InitialResidualC = " + (ring ? '"Recv"' : '"End"'),
    "TimeoutsEnabled = " + tf(timer),
    "ExternalDeliveryEnabled = " + tf(delivery),
  ];
}

const messageChecks = [
  "MessageConservation",
  "MailboxOwnership",
  "StateConsistency",
];

export const safetyFamilies: Family[] = [
  {
    lean: "TLA01SessionNetwork",
    module: "TLA01SessionNetwork",
    constants: [
      "ActorIdA = ActorA",
      "ActorIdB = ActorB",
      "ActorIdC = ActorC",
      "External = ExternalSource",
      "NoActor = NoActorValue",
    ],
    configure: network,
    switches: [],
    fields: ["ring", "missingEdge", "delivery", "timer"],
    common: ["SessionEndpointDuality"],
    safety: [
      "StaticAcyclic",
      "Simulation",
      ...messageChecks,
      "NoMutualWaitDeadlock",
    ],
    properties: (inv) =>
      inv === "Simulation" ? ["StaticAcyclic", inv] : [...messageChecks, inv],
    cases: [
      ["TLA01-AcyclicNominal", "0000", ""],
      ["TLA01-ExternalWait", "0010", ""],
      ["TLA01-Timeout", "0001", ""],
      ["TLA01-CircularWait", "1000", "NoMutualWaitDeadlock"],
      ["TLA01-SimulationGap", "1100", "Simulation"],
    ],
  },
  {
    lean: "TLA09ResourceAccounting",
    module: "K7PLResourceAccounting",
    constants: [
      'Bindings = {"Lin", "Aff", "Unr"}',
      'Fibres = {"FibreA", "FibreB"}',
      'LinearBindings = {"Lin"}',
      'SharedBindings = {"Unr"}',
    ],
    configure: ([, overdraw]) => ["InitialBudget = " + (overdraw ? 2 : 4)],
    switches: ["UnsafeGradeOveruse", "UnsafeBudgetOverdraw"],
    fields: ["overuse", "overdraw"],
    safety: [
      "UsageWithinGrade",
      "BudgetNonNegative",
      "BudgetAccounting",
      "LinearBindingsConsumedAtFinish",
    ],
    cases: [
      ["TLA09-ResourceBudget", "00", ""],
      ["TLA09-GradeOveruseControl", "10", "UsageWithinGrade"],
      ["TLA09-BudgetOverdrawControl", "01", "BudgetNonNegative"],
    ],
  },
  {
    lean: "TLA04ActorLifecycle",
    module: "K7PLActorLifecycle",
    constants: [
      'Events = {"EventA", "EventB"}',
      'InitialMailbox = {"EventA", "EventB"}',
    ],
    switches: ["UnsafePublishEarly"],
    fields: ["earlyPublish"],
    safety: [
      "NoMessageLoss",
      "PublishedSnapshotDurable",
      "ReplayCursorBounded",
    ],
    cases: [
      ["TLA04-ConsistentLifecycle", "0", ""],
      [
        "TLA04-EarlyPublishControl",
        "1",
        "PublishedSnapshotDurable",
      ],
    ],
  },
  {
    lean: "TLA05Cancellation",
    module: "K7PLCancellation",
    constants: [],
    switches: ["UnsafePostAckCommit"],
    fields: ["postAck"],
    safety: [
      "EffectAtMostOnce",
      "AcknowledgedCancellationMeansNoCommit",
      "CommittedNotCancelled",
      "TimeoutIsNotAcknowledgement",
    ],
    cases: [
      ["TLA05-CancelCommitRace", "0", ""],
      [
        "TLA05-PostAckCommitControl",
        "1",
        "AcknowledgedCancellationMeansNoCommit",
      ],
    ],
  },
  {
    lean: "TLA06ForeignBoundary",
    module: "K7PLForeignBoundary",
    constants: [],
    switches: ["RetainCallerAlias", "UnsafeStaleAccess"],
    fields: ["retainAlias", "allowStale"],
    safety: [
      "NoCallerUseDuringExclusiveCall",
      "NoForeignUseAfterAcknowledgement",
      "RevokedCapabilityNotOwned",
    ],
    cases: [
      ["TLA06-RevocationProtocol", "00", ""],
      [
        "TLA06-CallerAliasControl",
        "10",
        "NoCallerUseDuringExclusiveCall",
      ],
      [
        "TLA06-StaleAliasControl",
        "01",
        "NoForeignUseAfterAcknowledgement",
      ],
    ],
  },
  {
    lean: "TLA10TemporalScheduling",
    module: "K7PLTemporalScheduling",
    constants: ["Deadline = 2", "InitialBudget = 2"],
    switches: ["UnsafeChargeWait"],
    fields: ["chargeWait"],
    safety: [
      "WhenOnlyAfterTrigger",
      "BudgetAccounting",
      "ExecutionCostBounded",
    ],
    cases: [
      ["TLA10-SeparateWaitAndCost", "0", ""],
      ["TLA10-ChargeWaitControl", "1", "BudgetAccounting"],
    ],
  },
  {
    lean: "TLA14NoiseSession",
    module: "K7PLNoiseSession",
    constants: [],
    switches: ["UnsafeSkipMessage"],
    fields: ["skipMessage"],
    safety: [
      "NoPhaseSkip",
      "MessagesAcceptedWereSent",
      "ClosedHandshakeComplete",
    ],
    cases: [
      ["TLA14-NoiseHandshake", "0", ""],
      [
        "TLA14-SkippedMessageControl",
        "1",
        "MessagesAcceptedWereSent",
      ],
    ],
  },
  {
    lean: "TLA02JoinPatterns",
    module: "K7PLJoinPatterns",
    constants: [
      'Messages = {"L1", "L2", "R1", "R2"}',
      'LeftMessages = {"L1", "L2"}',
      'RightMessages = {"R1", "R2"}',
      'InitiallyAvailable = {"L1", "L2", "R1", "R2"}',
    ],
    switches: ["AllowPartialConsume"],
    fields: ["allowPartial"],
    safety: [
      "Conservation",
      "NoReconsumption",
      "BalancedConsumption",
      "JoinedPairsConsumed",
    ],
    cases: [
      ["TLA02-AtomicJoin", "0", ""],
      ["TLA02-PartialConsume", "1", "BalancedConsumption"],
    ],
  },
  {
    lean: "TLA08ParallelExecution",
    module: "K7PLParallelExecution",
    constants: [
      'Branches = {"Left", "Right"}',
      'Events = {"L1", "L2", "R1", "R2"}',
    ],
    switches: ["UnsafeEarlyJoin"],
    fields: ["earlyJoin"],
    safety: [
      "CausalPredecessorsEmitted",
      "JoinRequiresAllBranches",
      "PublishedResultsComplete",
    ],
    cases: [
      ["TLA08-PartialOrderJoin", "0", ""],
      ["TLA08-EarlyJoinControl", "1", "JoinRequiresAllBranches"],
    ],
  },
  {
    lean: "TLA11TraceNoninterference",
    module: "K7PLTraceNoninterference",
    constants: ["LowInput = 0", "HighLeft = 0", "HighRight = 1"],
    switches: ["HighInfluence"],
    fields: ["highInfluence"],
    safety: ["LowObservationEquality"],
    cases: [
      ["TLA11-PairedLowObservation", "0", ""],
      ["TLA11-HighInfluenceControl", "1", "LowObservationEquality"],
    ],
  },
  {
    lean: "TLA13DeductiveJob",
    module: "K7PLDeductiveJob",
    constants: [
      'Facts = {"F0", "F1", "F2"}',
      'InitialFacts = {"F0"}',
      "InitialBudget = 3",
    ],
    switches: ["UnsafePublishEarly"],
    fields: ["earlyPublish"],
    safety: [
      "PublishedImpliesSaturated",
      "PublishedResultIsKnown",
      "SaturatedMeansClosed",
      "CancelledNotPublished",
      "FailedNotPublished",
    ],
    cases: [
      ["TLA13-DeductiveSaturation", "0", ""],
      [
        "TLA13-EarlyPublishControl",
        "1",
        "PublishedImpliesSaturated",
      ],
    ],
  },
  {
    lean: "TLA16SPSCQueue",
    module: "K7PLSPSCQueue",
    constants: [
      'Slots = {"Slot0", "Slot1"}',
      "Messages = {Message1, Message2, Message3}",
      "Empty = EmptySlot",
    ],
    switches: ["UnsafeOverwriteUnread"],
    fields: ["allowOverwrite"],
    safety: ["MessageConservation", "NoOverwriteUnread"],
    cases: [
      ["TLA16-SPSCQueue", "0", ""],
      ["TLA16-OverwriteUnreadControl", "1", "MessageConservation"],
    ],
  },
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
    if (f.configure) constants.push(...f.configure(values));
    const negative = f.properties?.(invariant) ?? [invariant];
    const properties = [
      "TypeOK",
      ...(f.common ?? []),
      ...(invariant ? negative : f.safety),
    ];
    const lines = [
      "CONSTANTS",
      ...f.constants,
      ...constants,
      "SPECIFICATION Spec",
      ...properties.map((key) => "INVARIANT " + key),
      "CHECK_DEADLOCK FALSE",
    ];
    const source = read(id + ".cfg").replace(/^CONSTANTS +/m, "CONSTANTS\n");
    const raw = source.split("\n").map((s) => s.trim());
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

type Projection = (
  actions: string[],
  i: number,
  violation: string,
  veil: boolean,
) => { bits: Bits; tla: Record<string, string> };

const joins: Projection = (actions, i) => {
  check(actions.join() === "PartialConsumeLeft", "partial consumption");
  const loss = i === 1;
  const full = '{"L1", "L2", "R1", "R2"}';
  return {
    bits: {
      l1: !loss,
      l2: true,
      r1: true,
      r2: true,
      cl1: loss,
      cl2: false,
      cr1: false,
      cr2: false,
      pair1: false,
      pair2: false,
    },
    tla: {
      joinedPairs: "{}",
      available: loss ? '{"L2", "R1", "R2"}' : full,
      consumedRight: "{}",
      selected: '<<"NoPairValue", "NoPairValue">>',
      consumedLeft: loss ? '{"L1"}' : "{}",
      enqueued: full,
    },
  };
};

const parallel: Projection = (actions, i) => {
  check(actions.join() === "JoinBranches", "early join");
  const joined = i === 1;
  return {
    bits: {
      left1: false,
      left2: false,
      right1: false,
      right2: false,
      joined,
      resultL: joined,
      resultR: joined,
      published: false,
    },
    tla: {
      joined: joined ? "TRUE" : "FALSE",
      results: joined ? '{"Left", "Right"}' : "{}",
      stepCount: "[Left |-> 0, Right |-> 0]",
      emitted: "{}",
      published: "FALSE",
    },
  };
};

const paired: Projection = (actions, i) => {
  check(actions.join() === "RunPairedObservation", "paired observation");
  const done = i === 1;
  return {
    bits: {
      lowLeft: false,
      lowRight: done,
      highLeftSeen: done,
      highRightSeen: done,
      completed: done,
    },
    tla: {
      lowTraceLeft: done ? "<<0>>" : "<<>>",
      lowTraceRight: done ? "<<1>>" : "<<>>",
      completed: done ? "TRUE" : "FALSE",
      highTraceRight: done ? '{"HighRightEvent"}' : "{}",
      highTraceLeft: done ? '{"HighLeftEvent"}' : "{}",
    },
  };
};

const deductive: Projection = (actions, i) => {
  check(actions.join() === "StartJob,PublishResult", "early publication");
  const running = i > 0;
  const published = i === 2;
  return {
    bits: {
      ready: !running,
      running,
      saturated: false,
      cancelled: false,
      failed: false,
      f1: false,
      f2: false,
      delta1: running,
      delta2: false,
      published,
      pub1: false,
      pub2: false,
    },
    tla: {
      publishedFacts: published ? '{"F0"}' : "{}",
      iterations: "0",
      published: published ? "TRUE" : "FALSE",
      status: running ? '"Running"' : '"Ready"',
      known: '{"F0"}',
      budgetRemaining: "3",
      delta: running ? '{"F1"}' : "{}",
    },
  };
};

const queue: Projection = (actions, i, _, veil) => {
  check(actions.length === 3, "three publishes required");
  const order = actions.map((name, j) => {
    if (!veil) {
      check(name === "Publish", name);
      return j + 1;
    }
    const match = /^Publish([123])At([01])$/.exec(name);
    check(match && Number(match[2]) === j % 2, name);
    return Number(match[1]);
  });
  check(new Set(order).size === 3, "duplicate publish");
  const issued = order.slice(0, i);
  const a = i === 3 ? issued[2] : issued[0];
  const b = issued[1];
  const bits: Bits = {
    producer: i % 2 === 1,
    consumer: false,
    overwritten: i === 3,
  };
  for (const n of [1, 2, 3]) {
    bits["issued" + n] = issued.includes(n);
    bits["taken" + n] = false;
    bits["slot0M" + n] = a === n;
    bits["slot1M" + n] = b === n;
  }
  const msg = (n: number) => n ? "Message" + n : "EmptySlot";
  const buffer = "[Slot0 |-> " + msg(a) + ", Slot1 |-> " + msg(b) + "]";
  return {
    bits,
    tla: {
      buffer,
      overwritten: i === 3 ? "1" : "0",
      consumed: "{}",
      published: "{" + issued.map(msg).join(", ") + "}",
      consumerIndex: '"Slot0"',
      producerIndex: i % 2 === 1 ? '"Slot1"' : '"Slot0"',
    },
  };
};

const tf = (b: boolean) => b ? "TRUE" : "FALSE";

const lifecycle: Projection = (actions, i) => {
  check(actions.join() === "Freeze,PublishSnapshot", "snapshot witness");
  return {
    bits: {
      running: i === 0,
      frozen: i > 0,
      failed: false,
      restoring: false,
      mailA: true,
      mailB: true,
      doneA: false,
      doneB: false,
      firstB: false,
      durable: false,
      published: i === 2,
      snapshotOne: false,
      replayOne: false,
      replayTwo: false,
    },
    tla: {
      phase: i ? '"Frozen"' : '"Running"',
      mailbox: '{"EventA", "EventB"}',
      processed: "{}",
      journal: "<<>>",
      logicalState: "0",
      snapshotDurable: "FALSE",
      snapshotPublished: tf(i === 2),
      snapshotCursor: "0",
      snapshotState: "0",
      replayCursor: "0",
      replayState: "0",
    },
  };
};

const postAck: Projection = (actions, i) => {
  const race = [
    "SendRequest",
    "AcceptRequest",
    "RequestCancellation",
    "AcknowledgeCancellation",
    "CommitEffect",
  ];
  check(actions.join() === race.join(), "post-acknowledgement commit");
  const last = i === 4 ? "Cancelled" : "Committed";
  const phase = i < 2 ? "Idle" : i < 4 ? "Accepted" : last;
  return {
    bits: {
      sent: i > 0,
      accepted: i >= 2,
      requested: i >= 3,
      acknowledged: i >= 4,
      committed: i === 5,
      timeout: false,
      handling: i === 2 || i === 3,
      cancelled: i === 4,
      completed: i === 5,
      failed: false,
      countOne: i === 5,
      retry: false,
    },
    tla: {
      requestSent: tf(i > 0),
      accepted: tf(i >= 2),
      cancelRequested: tf(i >= 3),
      cancelAcknowledged: tf(i >= 4),
      committed: tf(i === 5),
      timedOut: "FALSE",
      serviceState: JSON.stringify(phase),
      commitCount: String(Number(i === 5)),
      retrySeen: "FALSE",
    },
  };
};

const foreign: Projection = (actions, i, violation) => {
  const caller = violation === "NoCallerUseDuringExclusiveCall";
  const failed = actions[1] === "FailForeignCall";
  const stale = [
    "TransferCapability",
    failed ? "FailForeignCall" : "ReturnFromForeign",
    "RevokeCapability",
    "AcknowledgeRevocation",
    "StaleForeignUse",
  ];
  const expected = caller ? ["TransferCapability", "CallerUse"] : stale;
  check(actions.join() === expected.join(), violation);
  const mid = failed ? "Failed" : "Returned";
  const stages = ["Idle", "InCall", mid, "Revoked", "Acked", "Acked"];
  const phase = caller && i === 2 ? "InCall" : stages[i];
  const cap = i === 0 ? "CallerOwned" : i < 3 ? "ForeignOwned" : "Revoked";
  return {
    bits: {
      idle: i === 0,
      inCall: phase === "InCall",
      returned: phase === "Returned",
      failed: phase === "Failed",
      revoked: i === 3,
      acked: i >= 4,
      callerOwned: i === 0,
      foreignOwned: i > 0 && i < 3,
      capRevoked: i >= 3,
      callerAlias: caller || i === 0,
      foreignAlias: i > 0,
      accessed: caller && i === 2,
      written: false,
      stale: i === 5,
    },
    tla: {
      callPhase: JSON.stringify(phase),
      capStatus: JSON.stringify(cap),
      callerAlias: tf(caller || i === 0),
      foreignAlias: tf(i > 0),
      callerAccessed: tf(caller && i === 2),
      foreignWriteOccurred: "FALSE",
      postAckWriteOccurred: tf(i === 5),
    },
  };
};

const scheduling: Projection = (actions, i) => {
  check(actions.join() === "AdvanceWait", "charged wait");
  return {
    bits: {
      waiting: true,
      active: false,
      completed: false,
      timedOut: false,
      cancelled: false,
      time1: i === 1,
      time2: false,
      triggered: false,
      activated: false,
      cost1: false,
      cost2: false,
      charged: i === 1,
    },
    tla: {
      phase: '"Waiting"',
      logicalTime: String(i),
      triggerReceived: "FALSE",
      activated: "FALSE",
      executionCost: "0",
      remainingBudget: String(2 - i),
      timeoutExpired: "FALSE",
    },
  };
};

const session: Projection = (actions, i) => {
  const expected = [
    "SendClientHello",
    "AcceptClientHello",
    "SendServerHello",
    "UnsafeSkipAccept",
  ];
  check(actions.join() === expected.join(), "message ordering witness");
  const invalid = '{"ClientHello", "ClientFinish"}';
  const hello = '{"ClientHello"}';
  return {
    bits: {
      sentCH: i > 0,
      acceptedCH: i >= 2,
      sentSH: i >= 3,
      acceptedSH: false,
      sentCF: false,
      acceptedCF: i === 4,
      sentSF: false,
      acceptedSF: false,
      closed: false,
      failed: false,
    },
    tla: {
      clientPhase: i ? "1" : "0",
      serverPhase: String(Math.max(0, i - 1)),
      sent: i >= 3 ? '{"ClientHello", "ServerHello"}' : i ? hello : "{}",
      accepted: i === 4 ? invalid : i >= 2 ? hello : "{}",
      closed: "FALSE",
      failed: "FALSE",
    },
  };
};

const networkTrace: Projection = (actions, i, violation, veil) => {
  const gap = violation === "Simulation";
  const order = veil
    ? actions.map((a) => a.replace(/^Block/, ""))
    : gap
    ? ["C"]
    : ["A", "B", "C"];
  check(order.slice().sort().join() === (gap ? "C" : "A,B,C"), violation);
  const ops = order.map((k) => veil ? "Block" + k : "Block");
  check(actions.join() === ops.join(), violation);
  const none = "NoActorValue";
  const waiting = (k: string) => order.slice(0, i).includes(k);
  const map = (f: (k: string, j: number) => string) => {
    const rows = [..."ABC"].map((k, j) => "Actor" + k + " :> " + f(k, j));
    return "(" + rows.join(" @@ ") + ")";
  };
  return {
    bits: {
      waitA: waiting("A"),
      waitB: waiting("B"),
      waitC: waiting("C"),
      sent: false,
      pendingA: false,
      pendingB: false,
      consumed: false,
      aborted: false,
    },
    tla: {
      actorStatus: map((k) => waiting(k) ? '"Waiting"' : '"Runnable"'),
      consumed: "{}",
      waitTarget: map((k, j) => waiting(k) ? "Actor" + "BCA"[j] : none),
      sent: "{}",
      timeoutStatus: map(() => '"Disabled"'),
      residual: map(() => '"Recv"'),
      mailboxes: map(() => "{}"),
    },
  };
};

const resources: Projection = (actions, i, violation, veil) => {
  const grade = violation === "UsageWithinGrade";
  const uses = veil
    ? actions.map((a) => a.replace(/^Use/, ""))
    : grade
    ? ["Lin", "Lin"]
    : ["Lin", "Aff", "UnrA"];
  const ops = uses.map((k) => veil ? "Use" + k : "Use");
  check(actions.join() === ops.join(), violation);
  const valid = ["Lin", "Aff", "UnrA", "UnrB"];
  check(uses.every((u) => valid.includes(u)), violation);
  const count = (k: string, n: number) =>
    uses.slice(0, n).filter((u) => u.startsWith(k)).length;
  const exceeds = (n: number) =>
    count("Lin", n) > 1 || count("Aff", n) > 1 || count("Unr", n) > 2;
  check(uses.length === (grade ? 2 : 3), violation);
  check(exceeds(uses.length) === grade, violation);
  const bits: Bits = { finished: false };
  for (const k of [...valid, "Unr", "Cost", "Paid"]) {
    const amount = k === "Cost" || k === "Paid" ? i : count(k, i);
    for (let n = 1; n <= 4; n++) {
      bits[k[0].toLowerCase() + k.slice(1) + n] = amount >= n;
    }
  }
  const lin = count("Lin", i);
  const aff = count("Aff", i);
  const record = (l: number, a: number, u: number) =>
    "[Lin |-> " + l + ", Aff |-> " + a + ", Unr |-> " + u + "]";
  const a = record(lin, aff, count("UnrA", i));
  const b = record(0, 0, count("UnrB", i));
  return {
    bits,
    tla: {
      usesByFibre: "[ FibreA |-> " + a + ", FibreB |-> " + b + " ]",
      uses: record(lin, aff, count("Unr", i)),
      totalCost: String(i),
      remainingBudget: String((grade ? 4 : 2) - i),
      finished: "FALSE",
    },
  };
};

const projections = new Map<string, Projection>([
  ["Simulation", networkTrace],
  ["NoMutualWaitDeadlock", networkTrace],
  ["UsageWithinGrade", resources],
  ["BudgetNonNegative", resources],
  ["PublishedSnapshotDurable", lifecycle],
  ["AcknowledgedCancellationMeansNoCommit", postAck],
  ["NoCallerUseDuringExclusiveCall", foreign],
  ["NoForeignUseAfterAcknowledgement", foreign],
  ["BudgetAccounting", scheduling],
  ["MessagesAcceptedWereSent", session],
  ["NoStaleEntityAlias", memory],
  ["NoUnauthorizedAccess", memory],
  ["NoCapabilityRevival", memory],
  ["DOMWriteRequiresCapability", pipeline],
  ["NoApplyAfterRevocation", pipeline],
  ["ProtectedIntegrity", boundary],
  ["NoCommitAfterCancelRequest", cancellation],
  ["BalancedConsumption", joins],
  ["JoinRequiresAllBranches", parallel],
  ["LowObservationEquality", paired],
  ["PublishedImpliesSaturated", deductive],
  ["MessageConservation", queue],
]);

export function witness(log: string, veil: boolean, violation: string) {
  const pattern = veil
    ? /^ +State (\d+) \(via (\w+)\):/gm
    : /^State (\d+): <(\w+)/gm;
  const rows = [...log.matchAll(pattern)];
  check(rows.length >= 2, "missing trace");
  check(rows[0][2] === (veil ? "init" : "Initial"), "missing Init");
  const actions = rows.slice(1).map((m) => m[2]);
  const project = projections.get(violation);
  check(project, "unregistered trace " + violation);
  const cap = log.match(/validCapabilities = \{"Cap([AB])"\}/)?.[1];
  for (const [i, row] of rows.entries()) {
    check(Number(row[1]) === i + Number(!veil), "state index");
    const { bits, tla } = project(actions, i, violation, veil);
    const raw = log.slice(row.index, rows[i + 1]?.index);
    const field = veil ? /^ +(\w+) = (.+)$/gm : /^\/\\ (\w+) = (.+)$/gm;
    const flat = veil ? raw : raw.replace(/,\n +FibreB /g, ", FibreB ");
    const pairs = [...flat.matchAll(field)];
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
  const n = f.cases.filter(([, , inv]) => !inv).length;
  check(pass.length === n, f.lean);
  check(controls.length === f.cases.length - n + 1, f.lean);
  check(pass.every((m) => m.index < controls[0].length), "positive order");
  return f.cases.map(([id, , invariant], index) => {
    if (index < n) {
      check(!invariant, id);
      return { id, distinct: Number(pass[index][1]), actions: [] };
    }
    const i = index - n + 1;
    const failure = "safety_failure (violates: " + invariant + ")";
    check(controls[i].split("\n")[0].trim() === failure, id);
    return { id, invariant, actions: witness(controls[i], true, invariant) };
  });
}
