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
