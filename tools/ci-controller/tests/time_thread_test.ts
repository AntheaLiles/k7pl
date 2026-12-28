// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// C4 eq:traduction-fils. A right-nested sequence uses let with discarded
// unit results. Names are pairs (level, port). Port 0 is ambient, positive
// ports are links. The last port is free. Tick positions are occurrence
// identifiers for the oracle, never additional payloads visible to a client.
type Atom = "return" | 0 | 1;
type Reading = "cut" | "relay" | "strict-only";
type Edge = { next: number; tick?: number };
type Thread = {
  head: number;
  wire: (Edge | null)[];
  journal: number[];
};
type State = { active: number; threads: Thread[] };

function expose(s: State, term: Atom[]) {
  const i = s.active;
  s.threads.forEach(({ wire }, k) => {
    wire[i] = term[i] === k ? { next: i + 1, tick: i } : { next: i + 1 };
  });
}

function* moves(s: State, term: Atom[], reading: Reading, listen: boolean) {
  // The final result is received on z. All preceding results go to
  // private continuations. None waits for the event to be recorded.
  if (s.active < term.length) {
    const t = structuredClone(s);
    if (++t.active < term.length) expose(t, term);
    yield { t, label: t.active === term.length ? "z" : "" };
  }
  for (const [k, { wire, head }] of s.threads.entries()) {
    const msg = wire[head];
    if (listen && msg?.tick !== undefined) {
      const t = structuredClone(s);
      t.threads[k].journal.push(msg.tick);
      t.threads[k].head = msg.next;
      t.threads[k].wire[head] = null;
      yield { t, label: String(k) };
    }
    for (const [port, link] of wire.entries()) {
      if (!link || link.tick !== undefined) continue;
      const right = wire[link.next];
      if (!right) continue; // includes a free final endpoint
      // Candidate cut: fuse adjacent edges under a restriction. The strict
      // control allows only equal sorts. Candidate relay: receive an actual
      // event on the right and re-emit the unchanged pair on the left.
      if (reading === "strict-only" && port === 0) continue;
      if (reading === "relay" && right.tick === undefined) continue;
      const t = structuredClone(s);
      t.threads[k].wire[port] = right;
      t.threads[k].wire[link.next] = null;
      yield { t, label: "" };
    }
  }
}

function explore(term: Atom[], reading: Reading, listen = true) {
  const start: State = {
    active: 0,
    threads: [0, 1].map(() => ({ head: 0, wire: [], journal: [] })),
  };
  expose(start, term);
  const traces = new Set<string>();
  const ends = new Set<string>();
  const seen = new Set<string>();
  const expected = [0, 1].map((k) =>
    term.flatMap((op, i) => op === k ? [i] : [])
  );
  let residual = false;
  function visit(s: State, trace: string) {
    const key = JSON.stringify([s, trace]);
    if (seen.has(key)) return;
    seen.add(key);
    traces.add(trace);
    // Compare every reachable prefix with an independent source projection.
    for (const [k, thread] of s.threads.entries()) {
      assertEquals(thread.journal, expected[k].slice(0, thread.journal.length));
    }
    const next = [...moves(s, term, reading, listen)];
    if (!next.length) {
      assertEquals(s.active, term.length);
      ends.add(trace);
      residual ||= s.threads.some((t) =>
        t.wire.some((e) => e?.tick !== undefined)
      );
      if (listen && reading !== "strict-only") {
        assertEquals(s.threads.map((t) => t.journal), expected);
      }
    }
    for (const { t, label } of next) visit(t, trace + label);
  }
  visit(start, "");
  return { prefixes: [...traces].sort(), ends: [...ends].sort(), residual };
}

Deno.test("C4 result and recording can occur in either order", () => {
  for (const mode of ["cut", "relay"] as const) {
    const run = explore([0], mode);
    assertEquals(run.prefixes, ["", "0", "0z", "z", "z0"]);
    assertEquals(run.ends, ["0z", "z0"]);
    assert(!run.residual);
    const deaf = explore([0], mode, false);
    assertEquals(deaf.ends, ["z"]);
    assert(deaf.residual);
  }
});

Deno.test("C4 bypassing a pure return needs a transfer across sorts", () => {
  const blocked = explore(["return", 0], "strict-only");
  assertEquals(blocked.ends, ["z"]);
  assert(blocked.residual);
  for (const mode of ["cut", "relay"] as const) {
    assertEquals(explore(["return", 0], mode).ends, ["0z", "z0"]);
  }
});

Deno.test("C4 per-level order does not impose global reception order", () => {
  for (const mode of ["cut", "relay"] as const) {
    const run = explore([0, 1], mode);
    assert(run.ends.includes("10z") && run.ends.includes("01z"));
    assert(run.ends.includes("z10") && run.ends.includes("z01"));
  }
});

Deno.test("C4 compare all result and level traces through three atoms", () => {
  function check(prefix: Atom[]) {
    if (prefix.length) {
      const cut = explore(prefix, "cut");
      assert(!cut.residual && cut.ends.length > 0);
      assertEquals(explore(prefix, "relay"), cut);
    }
    if (prefix.length < 3) {
      for (const atom of ["return", 0, 1] as const) check([...prefix, atom]);
    }
  }
  check([]);
});

Deno.test("C4 cut can compose idle transfers but relay waits for data", () => {
  const returns: Atom[] = ["return", "return"];
  const state: State = {
    active: 2,
    threads: [{ head: 0, wire: [{ next: 1 }, { next: 2 }], journal: [] }],
  };
  const cuts = [...moves(state, returns, "cut", true)];
  assertEquals(cuts.length, 1);
  assertEquals(cuts[0].t.threads[0].wire, [{ next: 2 }, null]);
  assertEquals([...moves(state, returns, "relay", true)], []);
  assertEquals([...moves(state, returns, "strict-only", true)], []);
  // No elimination for the remaining free link in this experiment.
  assertEquals([...moves(cuts[0].t, returns, "cut", true)], []);
});
