// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Original C4 profile. No input, failure or recovery steps within the batch.
// A journal witness is a list of occurrence/destination pairs, not payloads.
type Entry = readonly [id: number, actor: number];
type State = {
  steps: number[];
  live: number;
  suspended: number;
  queued: Entry[];
  transit: Entry[];
  handoff: Entry[];
};

function classify(s: State) {
  const residual = [...s.queued, ...s.transit];
  const quiet = s.steps.length === 0;
  const done = s.live === 0 && s.suspended === 0;
  const empty = residual.length === 0;
  const ids = new Set(residual.map(([id]) => id));
  const recorded = ids.size === residual.length &&
    s.handoff.length === residual.length &&
    residual.every(([id, a]) =>
      s.handoff.some(([i, b]) => i === id && a === b)
    );
  return {
    quiet,
    drain: quiet && done && empty,
    transfer: quiet && done && (empty || recorded),
  };
}

const end: State = {
  steps: [],
  live: 0,
  suspended: 0,
  queued: [],
  transit: [],
  handoff: [],
};

Deno.test("closed batch: distinguish complete handoff, unfinished work and stranded messages", () => {
  const batch: State = {
    ...end,
    queued: [[7, 0]],
    transit: [[8, 0]],
    handoff: [[8, 0], [7, 0]],
  };
  assertEquals(classify(batch), { quiet: true, drain: false, transfer: true });
  for (
    const change of [
      { suspended: 1 },
      { live: 1 },
      { steps: [0] },
      { handoff: [] },
      { handoff: [[7, 0]] },
      { handoff: [[7, 0], [7, 0]] },
      { handoff: [[8, 1], [7, 0]] },
      { transit: [[7, 0]] },
    ] satisfies Partial<State>[]
  ) {
    const result = classify({ ...batch, ...change });
    assert(!result.transfer && !result.drain);
  }
  assertEquals(classify(end), { quiet: true, drain: true, transfer: true });
  // Loss before recording: final state alone has forgotten both occurrences.
  const lost = { ...batch, queued: [], transit: [], handoff: [] };
  assertEquals(classify(lost), classify(end));
});

Deno.test("closed batch: one possible step everywhere does not guarantee a response", () => {
  // From 0, skip to 1 or serve and terminate at 2. From 1, return to 0.
  const graph: State[] = [[1, 2], [0], []].map((steps) => ({
    ...end,
    steps,
    live: steps.length ? 1 : 0,
  }));
  const states = graph.map((_, i) => i);
  const step = (s: number) => graph[s].steps;
  // Greatest fixed point for progress, least fixed point for inevitable service.
  function fixed(
    seed: number[],
    update: (s: number, previous: Set<number>) => boolean,
  ) {
    let current = new Set(seed);
    for (let i = 0; i <= states.length; i++) {
      const next = new Set(states.filter((s) => update(s, current)));
      if (states.every((s) => next.has(s) === current.has(s))) return [...next];
      current = next;
    }
    throw new Error("fixed point not reached");
  }
  assertEquals(
    fixed(states, (s, z) =>
      (classify(graph[s]).drain || step(s).length > 0) &&
      step(s).every((t) => z.has(t))),
    [0, 1, 2],
  );
  assertEquals(
    fixed(
      [],
      (s, z) =>
        s === 2 || (step(s).length > 0 && step(s).every((t) => z.has(t))),
    ),
    [2],
  );
  const loop = [0, 1];
  assert(loop.every((s, i) => step(s).includes(loop[(i + 1) % loop.length])));
  const enabled = loop.map((s) => step(s).includes(2));
  assert(enabled.some(Boolean) && !enabled.every(Boolean)); // weak, not strong, on this service
});
