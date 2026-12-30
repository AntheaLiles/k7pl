// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Independent explicit-state reading of the asynchronous reference model:
// https://www.prismmodelchecker.org/casestudies/asynchronous_leader/
// Itai–Rodeh variant, process1 and cyclic renamings. No scheduler fairness
// restriction in the check below. Sender and receiver use the SAME old state.
type Site = {
  phase: "draw" | "waiting" | "active" | "relay" | "leader";
  bit: number;
  count: number;
  sent: number;
  received: number;
};
type Ring = Site[];
const fresh = (phase: Site["phase"] = "draw"): Site => ({
  phase,
  bit: 0,
  count: 0,
  sent: 0,
  received: 0,
});
function groups(r: Ring): Ring[][] {
  const next: Ring[][] = [];
  const n = r.length;
  if (r.every((s) => s.phase === "relay" || s.phase === "leader")) {
    next.push([r]);
  }
  for (const [i, s] of r.entries()) {
    const j = (i + 1) % n, t = r[j];
    if (s.phase === "draw") {
      next.push(
        [0, 1].map((bit) => r.with(i, { ...s, phase: "waiting", bit })),
      );
    }
    if (
      s.sent === 0 && (s.phase === "waiting" || s.phase === "active" ||
        (s.phase === "relay" && s.received > 0)) &&
      t.received === 0 &&
      (t.phase === "waiting" || t.phase === "relay")
    ) {
      const send = { ...s, sent: 1, bit: s.phase === "waiting" ? s.bit : 0 };
      const receive: Site = t.phase === "relay"
        ? { ...t, received: 1, bit: s.bit }
        : { ...t, received: 1, phase: !t.bit && s.bit ? "relay" : "active" };
      next.push([r.with(i, send).with(j, receive)]);
    }
    if (s.sent !== 1 || t.received !== 1) continue;
    if (s.phase !== "active" && !(s.phase === "relay" && s.received === 2)) {
      continue;
    }
    const send = s.received === 2
      ? fresh(s.phase === "active" ? "draw" : "relay")
      : { ...s, sent: 2 };
    if (t.phase === "active") {
      const receive = t.sent === 2
        ? fresh(s.count === n - 1 ? "leader" : "draw")
        : { ...t, received: 2 };
      next.push([r.with(i, send).with(j, receive)]);
    }
    if (t.phase === "relay" && s.count < n - 1) {
      next.push([
        r.with(i, send).with(j, { ...t, count: s.count + 1, received: 2 }),
      ]);
    }
  }
  return next;
}
const code = (r: Ring) =>
  r.map((s) => s.phase + s.bit + s.sent + s.received + ":" + s.count).join("/");
function enumerate(n: number) {
  const states: Ring[] = [];
  const ids = new Map<string, number>();
  const edges: number[][][] = [];
  const goal = new Set<number>();
  function intern(r: Ring) {
    const key = code(r);
    if (!ids.has(key)) {
      ids.set(key, states.length);
      states.push(r);
    }
    return ids.get(key)!;
  }
  intern(Array.from({ length: n }, () => fresh()));
  let transitions = 0;
  for (const [i, r] of states.entries()) {
    const leaders = r.filter((s) => s.phase === "leader").length;
    assert(leaders <= 1);
    if (leaders) goal.add(i);
    const actions = groups(r);
    assert(actions.length > 0);
    edges.push(actions.map((a) => {
      transitions += a.length;
      return a.map(intern);
    }));
  }
  return { edges, goal, transitions };
}

// Backward layers, with an independent, local certificate check. A scheduler
// picks a group using past history. It cannot suppress a positive successor.
function ranks(edges: number[][][], goal: Set<number>) {
  const rank: number[] = edges.map((_, i) => goal.has(i) ? 0 : -1);
  let layer = 0;
  for (;;) {
    const before = rank.slice();
    let grew = false;
    for (const [i, gs] of edges.entries()) {
      if (before[i] !== -1) continue;
      if (gs.length && gs.every((g) => g.some((j) => before[j] >= 0))) {
        rank[i] = layer + 1;
        grew = true;
      }
    }
    if (!grew) break;
    layer++;
  }
  for (const [i, gs] of edges.entries()) {
    assert(gs.length > 0);
    if (rank[i] === 0) {
      assert(goal.has(i));
      assert(gs.every((g) => g.every((j) => goal.has(j))));
    } else if (rank[i] < 0) {
      assert(gs.some((g) => g.every((j) => rank[j] < 0)));
    } else {
      for (const g of gs) {
        assert(g.length === 1 || g.length === 2);
        assert(g.some((j) => 0 <= rank[j] && rank[j] < rank[i]));
      }
    }
  }
  return { layer, missing: rank.filter((k) => k === -1).length };
}
Deno.test("election: all enabled groups, asynchronous reference rings without a fairness filter", () => {
  for (
    const [n, size, arcs, layer] of [[3, 364, 654, 23], [4, 3172, 7144, 32], [
      5,
      27299,
      74365,
      50,
    ]]
  ) {
    const { edges, goal, transitions } = enumerate(n);
    assertEquals(goal.size, n);
    assertEquals([edges.length, transitions], [size, arcs]);
    assertEquals(ranks(edges, goal), { layer, missing: 0 });
    // An infinite execution with no election: everyone draws zero and
    // sends preferences, then counters, in cyclic order. Repeat.
    let r = Array.from({ length: n }, () => fresh());
    const initial = code(r);
    for (let i = 0; i < n; i++) {
      const move = groups(r).find((g) =>
        g.length === 2 && g[0][i].phase === "waiting" && r[i].phase === "draw"
      );
      assert(move);
      r = move[0];
    }
    for (const sent of [0, 1]) {
      for (let i = 0; i < n; i++) {
        const move = groups(r).find((g) =>
          g.length === 1 && r[i].sent === sent && g[0][i].sent !== sent
        );
        assert(move);
        r = move[0];
        assert(!r.some((s) => s.phase === "leader"));
      }
    }
    assertEquals(code(r), initial);
    // Negative control: permitting a scheduler to idle forever destroys the result.
    edges[0].push([0]);
    assert(ranks(edges, goal).missing > 0);
  }
});
