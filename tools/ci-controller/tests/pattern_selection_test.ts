// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Original two-channel model. Occurrence identity differs from request identity.
// One immutable, closed snapshot. No lock-free implementation is assumed.
type Msg = {
  id: number;
  request: number;
  tag: "result" | "tick";
  payload: boolean;
};
type Clause = { ok: boolean; expired?: boolean };
type Hit = {
  ids: [number, number];
  binding: { answer: Msg; key: number; late: boolean };
};
function join(c: Clause, r: Msg, t: Msg): Hit | undefined {
  if (r.id === t.id || r.tag !== "result" || t.tag !== "tick") return;
  if (r.request !== t.request || r.payload !== c.ok) return;
  if (c.expired !== undefined && c.expired !== t.payload) return;
  // Retain a view of the whole result, not a second mailbox occurrence.
  return {
    ids: [r.id, t.id],
    binding: { answer: r, key: r.request, late: t.payload },
  };
}
function candidates(box: Msg[], clauses: Clause[]) {
  const hits: Hit[] = [];
  for (const c of clauses) {
    for (const r of box) {
      for (const t of box) {
        const hit = join(c, r, t);
        if (hit) hits.push(hit);
      }
    }
  }
  return hits;
}
function take(
  box: Msg[],
  hit: Hit,
  work?: { validation: number; filter: number },
) {
  if (
    !hit.ids.every((id) =>
      box.some((m) => {
        if (work) work.validation++;
        return m.id === id;
      })
    )
  ) return undefined;
  return box.filter((m) => {
    if (work) work.filter++;
    return !hit.ids.includes(m.id);
  });
}
const result = (id: number, request: number, payload = true): Msg => ({
  id,
  request,
  tag: "result",
  payload,
});
const tick = (id: number, request: number, payload = false): Msg => ({
  id,
  request,
  tag: "tick",
  payload,
});
const partition: Clause[] = [{ ok: true }, { ok: false }];

Deno.test("partition has exactly one substitution per eligible tuple; gaps and overlap differ", () => {
  let count = 0;
  for (const a of [0, 1]) {
    for (const b of [0, 1]) {
      for (const ok of [true, false]) {
        for (const late of [true, false]) {
          const r = result(0, a, ok), t = tick(1, b, late);
          const box = [r, t];
          const hits = candidates(box, partition);
          assertEquals(hits.length, a === b ? 1 : 0);
          assertEquals(candidates(box, partition.toReversed()), hits);
          assertEquals(
            candidates(box, [{ ok: true }]).length,
            a === b && ok ? 1 : 0,
          );
          assertEquals(
            candidates(box, [...partition, { ok: true, expired: false }])
              .length,
            Number(a === b) + Number(a === b && ok && !late),
          );
          if (a !== b) continue;
          count++;
          const h = hits[0];
          assert(h.binding.answer === r);
          assertEquals(h.binding, { answer: r, key: a, late });
          assertEquals(take(box, h), []);
          assertEquals(join({ ok }, r, tick(0, b, late)), undefined);
        }
      }
    }
  }
  assertEquals(count, 8);
});

Deno.test("exhaustive payloads still allow an overlapping pair; the loser cannot consume twice", () => {
  const box = [result(2, 0), result(1, 0), tick(3, 0)];
  const hits = candidates(box, partition);
  assertEquals(hits.length, 2);
  const residuals = hits.map((h) => take(box, h)!);
  assertEquals(residuals.map((r) => r.map((m) => m.id)), [[1], [2]]);
  for (const r of residuals) {
    assertEquals(candidates(r, partition), []);
    for (const h of hits) assertEquals(take(r, h), undefined);
  }
  const pick = (b: Msg[]) =>
    candidates(b, partition).sort((a, b) =>
      a.ids[0] - b.ids[0] || a.ids[1] - b.ids[1]
    )[0];
  assertEquals(pick(box), pick(box.toReversed()));
  assertEquals(pick(box).ids, [1, 3]);
  assertEquals(hits[0].ids, [2, 3]);
  assertEquals(candidates(box.toReversed(), partition)[0].ids, [1, 3]);
});

Deno.test("independent removals commute on the mailbox but not on an ordered journal", () => {
  const box = [result(0, 0), tick(1, 0), result(2, 1), tick(3, 1)];
  const hits = candidates(box, partition);
  assertEquals(hits.length, 2);
  const run = (order: Hit[]) => {
    let rest = box;
    const events: number[] = [];
    for (const h of order) {
      const next = take(rest, h);
      assert(next);
      rest = next;
      events.push(h.binding.key);
    }
    return { rest, events };
  };
  assertEquals(run(hits), { rest: [], events: [0, 1] });
  assertEquals(run(hits.toReversed()), { rest: [], events: [1, 0] });
});

// Count calls to the existing predicate, not instructions or elapsed time.
// Both strategies use clause-major traversal on the same immutable snapshot.
function selectPair(box: Msg[], strategy: "first" | "minimum") {
  let probes = 0, comparisons = 0;
  let chosen: Hit | undefined;
  search: for (const c of partition) {
    for (const r of box) {
      for (const t of box) {
        probes++;
        const h = join(c, r, t);
        if (!h) continue;
        if (strategy === "first") {
          chosen = h;
          break search;
        }
        if (chosen) {
          comparisons++;
          if (
            h.ids[0] > chosen.ids[0] ||
            (h.ids[0] === chosen.ids[0] && h.ids[1] >= chosen.ids[1])
          ) continue;
        }
        chosen = h;
      }
    }
  }
  return { chosen, probes, comparisons };
}

// Same two clauses and stable occurrence order as selectPair. Both clauses
// accept either tick payload. This index would be unsound for expiry guards.
// Rebuild at every selection, counting touches independently of hash cost.
function indexedMinimum(box: Msg[]) {
  const ticks = new Map<number, Msg>();
  const seen = new Set<number>();
  let probes = 0, lookups = 0, replacements = 0;
  let chosen: Hit | undefined;
  for (const t of box) {
    if (seen.has(t.id)) throw new Error("duplicate occurrence");
    seen.add(t.id);
    if (t.tag !== "tick") continue;
    const prev = ticks.get(t.request);
    lookups++;
    if (!prev || t.id < prev.id) {
      ticks.set(t.request, t);
      replacements++;
    }
  }
  for (const r of box) {
    if (r.tag !== "result") continue;
    lookups++;
    const t = ticks.get(r.request);
    if (!t) continue;
    probes++;
    const hit = join(partition[r.payload ? 0 : 1], r, t);
    if (!hit) throw new Error("partition drift");
    if (!chosen || r.id < chosen.ids[0]) chosen = hit;
  }
  return {
    chosen,
    probes,
    lookups,
    replacements,
    visits: 2 * box.length,
    keys: ticks.size,
    identities: seen.size,
  };
}

Deno.test("C4: cold index charges on misses, skew, late hits and crossed keys", () => {
  for (const n of [1, 8, 32, 128]) {
    const ids = Array.from({ length: n }, (_, i) => i);
    for (const kind of ["miss", "hot", "last", "crossed"]) {
      const box = [
        ...ids.map((i) =>
          result(n - 1 - i, kind === "hot" ? 0 : i, i === n - 1)
        ),
        ...ids.map((i) =>
          tick(
            2 * n - 1 - i,
            kind === "hot"
              ? 0
              : kind === "crossed"
              ? n - 1 - i
              : kind === "last" && i === n - 1
              ? i
              : n + i,
          )
        ),
      ];
      const first = selectPair(box, "first");
      const full = selectPair(box, "minimum");
      const index = indexedMinimum(box);
      assertEquals(index.chosen, full.chosen);
      assertEquals(indexedMinimum(box.toReversed()).chosen, full.chosen);
      assertEquals(full.probes, 8 * n * n);
      assertEquals([
        index.visits,
        index.lookups,
        index.replacements,
        index.keys,
        index.identities,
      ], [4 * n, 2 * n, n, kind === "hot" ? 1 : n, 2 * n]);
      assertEquals(index.probes, kind === "miss" ? 0 : kind === "last" ? 1 : n);
      assertEquals(
        first.probes,
        kind === "miss"
          ? 8 * n * n
          : kind === "last"
          ? 2 * n * n
          : (n - 1) * 2 * n + n + 1,
      );
      if (index.chosen) {
        const work = { validation: 0, filter: 0 };
        const left = take(box, index.chosen, work)!;
        assertEquals(left.length, 2 * n - 2);
        assertEquals(work.filter, 2 * n);
        assertEquals(work.validation, kind === "crossed" ? 2 * n + 1 : 3 * n);
        assertEquals(first.chosen?.ids[1], kind === "last" ? n : 2 * n - 1);
        assertEquals(index.chosen.ids[1], kind === "crossed" ? 2 * n - 1 : n);
      } else assertEquals(first.chosen, undefined);
    }
  }
  let rejected = false;
  try {
    indexedMinimum([result(3, 0), tick(3, 0)]);
  } catch (e) {
    rejected = e instanceof Error && e.message === "duplicate occurrence";
  }
  assert(rejected);
});

Deno.test("C4: count matching, selection and grouped removal separately", () => {
  const box = [result(2, 0), result(1, 0), tick(3, 0)];
  for (
    const [mode, probes, comparisons, selected, left, visits] of [
      ["first", 3, 0, 2, 1, 4],
      ["minimum", 18, 1, 1, 2, 5],
    ] as const
  ) {
    const m = selectPair(box, mode);
    assertEquals([m.probes, m.comparisons], [probes, comparisons]);
    assert(m.chosen);
    assertEquals(m.chosen.ids, [selected, 3]);
    const work = { validation: 0, filter: 0 };
    const residual = take(box, m.chosen, work);
    assertEquals(work, { validation: visits, filter: 3 });
    assertEquals(residual, [result(left, 0)]);
    assertEquals(box.length, 3);
  }
  for (const size of [1, 2, 4, 8, 16]) {
    const miss = Array.from(
      { length: size },
      (_, i) => i % 2 === 0 ? result(i, 0) : tick(i, 1),
    );
    for (const mode of ["first", "minimum"] as const) {
      const m = selectPair(miss, mode);
      assertEquals([m.chosen === undefined, m.probes, m.comparisons], [
        true,
        2 * size * size,
        0,
      ]);
    }
  }
});

Deno.test("C4: bounded search agrees with enumeration and the minimum survives reversal", () => {
  let checked = 0;
  function visit(box: Msg[]) {
    checked++;
    const all = candidates(box, partition);
    const first = selectPair(box, "first");
    const least = selectPair(box, "minimum");
    assertEquals(first.chosen, all[0]);
    assertEquals(least.probes, 2 * box.length ** 2);
    assertEquals(least.comparisons, Math.max(0, all.length - 1));
    assert(first.probes <= least.probes);
    const expected =
      all.toSorted((a, b) => a.ids[0] - b.ids[0] || a.ids[1] - b.ids[1])[0];
    assertEquals(least.chosen, expected);
    assertEquals(indexedMinimum(box).chosen, expected);
    assertEquals(indexedMinimum(box.toReversed()).chosen, expected);
    assertEquals(selectPair(box.toReversed(), "minimum").chosen, expected);
    if (box.length === 4) return;
    for (const channel of [result, tick]) {
      for (const key of [0, 1]) {
        for (const payload of [true, false]) {
          visit([...box, channel(box.length, key, payload)]);
        }
      }
    }
  }
  visit([]);
  assertEquals(checked, 4681);
});

Deno.test("C4: a plain join, a keyed join and two selective receives differ", () => {
  const box = [result(1, 0), result(2, 1), tick(3, 1)];
  // Forget data tests. A two-name reaction can pair either result with the tick.
  const plain = box.filter((x) => x.tag === "result").flatMap((r) =>
    box.filter((x) => x.tag === "tick").map((t) => [r.id, t.id])
  );
  assertEquals(plain, [[1, 3], [2, 3]]);
  const admissible = candidates(box, partition);
  assertEquals(admissible.map((h) => h.ids), [[2, 3]]);
  assertEquals(take(box, admissible[0]), [result(1, 0)]);
  // Model only the first matching message in the current queue. No timeout or rollback.
  const first = box.find((x) => x.tag === "result")!;
  const rest = box.filter((x) => x.id !== first.id);
  assertEquals(rest, [result(2, 1), tick(3, 1)]);
  assertEquals(
    rest.find((x) => x.tag === "tick" && x.request === first.request),
    undefined,
  );
  assertEquals(candidates(rest, partition).length, 1);
});

type Site = "A" | "B";
type Vessel = { at: Site; msg: Msg };

// Original ground CHAM instance: two molecules of the required shapes
// in the same solution. The flat rule has no permit or scan metric.
function chemicalPairs(solution: Msg[]) {
  const pairs: string[] = [];
  for (const a of solution) {
    for (const b of solution) {
      if (
        a.tag === "result" && b.tag === "tick" && a.request === b.request &&
        a.id !== b.id
      ) {
        pairs.push([a.id, b.id].join("/"));
      }
    }
  }
  return pairs.sort();
}

// No implicit crossing. Only a permitted receiver can consume its own
// molecules, and movement transfers one occurrence rather than copying it.
function relocate(input: Vessel[], to: Site, ids: number[], permit: boolean) {
  if (
    !permit || new Set(ids).size !== ids.length ||
    ids.some((id) => !input.some((x) => x.msg.id === id && x.at !== to))
  ) return;
  return input.map((x) => ids.includes(x.msg.id) ? { at: to, msg: x.msg } : x);
}
function localJoin(input: Vessel[], sites: Site[]) {
  let probes = 0;
  const pairs: string[] = [];
  for (const site of sites) {
    const box = input.filter((x) => x.at === site).map((x) => x.msg);
    for (const clause of partition) {
      for (const r of box) {
        for (const t of box) {
          probes++;
          const hit = join(clause, r, t);
          if (hit) pairs.push(hit.ids.join("/"));
        }
      }
    }
  }
  return { pairs: pairs.sort(), probes };
}

Deno.test("membrane and transfer rights change the enabled join and its search work", () => {
  const split: Vessel[] = [{ at: "A", msg: result(2, 0) }, {
    at: "A",
    msg: result(1, 0),
  }, { at: "B", msg: tick(3, 0) }];
  const both = chemicalPairs(split.map((x) => x.msg));
  assertEquals(both, ["1/3", "2/3"]);
  assertEquals(localJoin(split, ["A", "B"]), { pairs: [], probes: 10 });
  assertEquals(relocate(split, "A", [3], false), undefined);
  assertEquals(relocate(split, "A", [3, 3], true), undefined);
  const moved = relocate(split, "A", [3], true)!;
  assertEquals(relocate(moved, "A", [3], true), undefined);
  assertEquals(localJoin(moved, ["A", "B"]), { pairs: both, probes: 18 });
  assertEquals(localJoin(moved, ["B"]), { pairs: [], probes: 0 });
  const one = relocate(split, "B", [1], true)!;
  assertEquals(localJoin(one, ["A", "B"]), { pairs: ["1/3"], probes: 10 });
  const two = relocate(split, "B", [1, 2], true)!;
  assertEquals(localJoin(two, ["A", "B"]), { pairs: both, probes: 18 });
  for (const v of [moved, one, two]) {
    assertEquals(
      v.map((x) => x.msg),
      split.map((x) => x.msg),
    );
  }
});

Deno.test("two solution chemistry agrees with local joins for fixed authority", () => {
  for (let keys = 0; keys < 8; keys++) {
    for (let layout = 0; layout < 8; layout++) {
      for (let payloads = 0; payloads < 4; payloads++) {
        const bag = [
          result(2, keys & 1, !!(payloads & 1)),
          result(1, (keys >> 1) & 1, !!(payloads & 2)),
          tick(3, (keys >> 2) & 1),
        ];
        const placed: Vessel[] = bag.map((msg, i) => ({
          msg,
          at: layout & (1 << i) ? "A" : "B",
        }));
        const left = placed.filter((x) => x.at === "A").map((x) => x.msg);
        const right = placed.filter((x) => x.at === "B").map((x) => x.msg);
        const scoped = [...chemicalPairs(left), ...chemicalPairs(right)].sort();
        const enabled = localJoin(placed, ["A", "B"]);
        assertEquals(enabled.pairs, scoped);
        assertEquals(
          enabled.probes,
          2 * (left.length ** 2 + right.length ** 2),
        );
        assertEquals(localJoin(placed, ["A"]).pairs, chemicalPairs(left));
        for (const pair of scoped) assert(chemicalPairs(bag).includes(pair));
      }
    }
  }
});
