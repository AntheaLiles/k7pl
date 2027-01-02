// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Principal RL/RR rules of Caires–Pfenning vs an original bounded FIFO profile.
// Null is unit. A bit picks one of the two branches of the client offer.
type Tree = null | [Tree, Tree];
type Bit = 0 | 1;
function trees(height: number): Tree[] {
  if (!height) return [null];
  const smaller = trees(height - 1);
  return [null, ...smaller.flatMap((l) => smaller.map((r): Tree => [l, r]))];
}
function providers(t: Tree): Bit[][] {
  if (!t) return [[]];
  return ([0, 1] as const).flatMap((b) =>
    providers(t[b]).map((path) => [b, ...path])
  );
}
function sync(p: Bit[], q: Tree) {
  if (!p.length || !q) return null;
  return { p: p.slice(1), q: q[p[0]] };
}
type State = { pending: Bit[]; queue: Bit[]; offer: Tree };
const view = (s: State) => ({ p: [...s.queue, ...s.pending], q: s.offer });
function edges(s: State, cap: number) {
  const out: State[] = [];
  if (s.pending.length && s.queue.length < cap) {
    out.push({
      ...s,
      pending: s.pending.slice(1),
      queue: [...s.queue, s.pending[0]],
    });
  }
  if (s.queue.length && s.offer) {
    out.push({ ...s, queue: s.queue.slice(1), offer: s.offer[s.queue[0]] });
  }
  return out;
}
function explore(initial: State, cap: number) {
  const todo = [initial], seen = new Set<string>();
  const waits = new Set<string>();
  while (todo.length) {
    const s = todo.pop()!;
    const key = JSON.stringify(s);
    if (seen.has(key)) continue;
    seen.add(key);
    const { p, q } = view(s);
    assert(providers(q).some((path) => path.join("") === p.join("")));
    const next = edges(s, cap);
    const red = sync(p, q);
    if (s.offer && !s.queue.length) waits.add("client-provider");
    if (s.pending.length && s.queue.length === cap) {
      waits.add("provider-client");
    }
    if (!red) {
      assertEquals([s.pending, s.queue, s.offer], [[], [], null]);
      assertEquals(next, []);
      continue;
    }
    // Each FIFO step either stutters or takes the single principal reduction.
    for (const t of next) {
      assertEquals(view(t), t.queue.length > s.queue.length ? view(s) : red);
      assert(
        2 * t.pending.length + t.queue.length <
          2 * s.pending.length + s.queue.length,
      );
    }
    // Every abstract step lifts, including from an empty queue.
    const paths = next.flatMap((t) => [t, ...edges(t, cap)]);
    assert(paths.some((t) => JSON.stringify(view(t)) === JSON.stringify(red)));
    todo.push(...next);
  }
  return { states: seen.size, waits };
}
Deno.test("binary cut: both directions on every tree through height two", () => {
  const counts = [];
  for (const cap of [1, 2]) {
    let paths = 0, states = 0;
    for (const offer of trees(2)) {
      for (const pending of providers(offer)) {
        paths++;
        states += explore({ pending, offer, queue: [] }, cap).states;
      }
    }
    counts.push([paths, states]);
  }
  assertEquals(counts, [[13, 53], [13, 61]]);
});

Deno.test("binary cut: a static cycle can combine waits from different phases", () => {
  const s: State = { pending: [1, 0], queue: [], offer: [null, [null, null]] };
  assertEquals([...explore(s, 1).waits], [
    "client-provider",
    "provider-client",
  ]);
  assertEquals([...explore(s, 2).waits], ["client-provider"]);
  // Removing the positive-capacity premise destroys lifting from the initial state.
  assert(sync(s.pending, s.offer) !== null);
  assertEquals(edges(s, 0), []);
});

type Wait = { needed: string[]; ready: string[]; expires: boolean };
function blocked(w: Wait) {
  return w.expires ? [] : w.needed.filter((x) => !w.ready.includes(x));
}
Deno.test("C3: mutual wait, external suspension and enabled expiry are distinct", () => {
  const nodes = ["A", "B", "C"];
  // Each party receives from its successor before sending to its predecessor.
  const scripts = nodes.map((actor, i) => ({
    actor,
    from: nodes[(i + 1) % 3],
    to: nodes[(i + 2) % 3],
  }));
  for (const s of scripts) {
    assert(scripts.find((t) => t.actor === s.from)?.to === s.actor);
  }
  const waits = scripts.map((s) =>
    blocked({ needed: [s.from], ready: [], expires: false })
  );
  assertEquals(waits, [["B"], ["C"], ["A"]]);
  const join = { needed: ["B", "external"], ready: ["B"], expires: false };
  assertEquals(blocked(join), ["external"]);
  assertEquals(blocked({ ...join, expires: true }), []);
  assertEquals(blocked({ ...join, ready: ["B", "external"] }), []);
});
