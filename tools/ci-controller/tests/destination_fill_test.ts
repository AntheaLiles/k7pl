// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Original C3 experiment. Physical destination identity includes the arena
// generation. A slot can only be written with the obligation for that slot.
type Key = { epoch: number; slot: number };
type State = {
  epoch: number;
  cells: (number | null)[];
  owed: boolean[];
  published: boolean;
};
type Event = Key | "finalize";

function initial(epoch = 0): State {
  return { epoch, cells: [null, null], owed: [true, true], published: false };
}

function transition(s: State, e: Event): State | undefined {
  if (s.published) return;
  if (e === "finalize") {
    if (s.owed.some(Boolean) || s.cells.includes(null)) return;
    return { ...s, published: true };
  }
  if (
    e.epoch !== s.epoch || s.owed[e.slot] !== true || s.cells[e.slot] !== null
  ) return;
  const cells = [...s.cells], owed = [...s.owed];
  cells[e.slot] = e.slot + 7;
  owed[e.slot] = false;
  return { ...s, cells, owed };
}

// Independent grade interpretation: count writes per key in a trace.
// Authority alone bounds each count above. Publication adds lower bounds.
function admissible(events: Event[], exact: boolean) {
  let done = false;
  const uses = [0, 0];
  for (const e of events) {
    if (done) return false;
    if (e === "finalize") {
      if (exact && uses.some((x) => x !== 1)) return false;
      done = true;
    } else {
      if (e.epoch !== 0 || ![0, 1].includes(e.slot) || ++uses[e.slot] > 1) {
        return false;
      }
    }
  }
  return true;
}

Deno.test("slot obligations agree with exact grades on publication, not just upper bounds", () => {
  const a = { epoch: 0, slot: 0 }, b = { epoch: 0, slot: 1 };
  const alphabet: Event[] = [
    a,
    b,
    { epoch: 1, slot: 0 },
    { epoch: 0, slot: 2 },
    "finalize",
  ];
  let visited = 0, published = 0;
  function visit(trace: Event[], state: State | undefined) {
    visited++;
    assertEquals(state !== undefined, admissible(trace, true));
    if (state?.published) {
      published++;
      assertEquals(state.cells, [7, 8]);
    }
    if (trace.length < 4) {
      for (const e of alphabet) {
        visit([...trace, e], state && transition(state, e));
      }
    }
  }
  visit([], initial());
  assertEquals([visited, published], [781, 2]);
  assert(admissible([a, "finalize"], false));
  assert(!admissible([a, "finalize"], true));
  assert(!admissible([a, a, "finalize"], true));
  // Wrong key after reuse and inconsistent snapshots in either direction.
  assertEquals(transition(initial(1), a), undefined);
  assertEquals(
    transition({ ...initial(), owed: [false, false] }, "finalize"),
    undefined,
  );
  assertEquals(
    transition({ ...initial(), cells: [7, 8] }, "finalize"),
    undefined,
  );
});

Deno.test("age precision and rank descent answer different questions", () => {
  // Figure 4 finite age order is discrete. A rank comparison is strict.
  for (let i = 0; i < 4; i++) {
    for (let j = 0; j < 4; j++) {
      const compatible = i === j;
      const descends = i > j;
      assert(!(compatible && descends));
    }
  }
  // Acyclic chain 2 -> 1 -> 0 with outstanding work. Each source is
  // written once, yet the cycle 0 -> 1 -> 0 also meets local upper bounds.
  const down = (edges: number[][]) => edges.every(([src, dst]) => src > dst);
  assert(down([[2, 1], [1, 0]]));
  assert(!down([[0, 1], [1, 0]]));
  assert(!down([[1, 1]]));
  assert(!down([[1, 2]])); // acyclic, but these particular ranks fail
});

Deno.test("durable replay must reconcile the write with its receipt", () => {
  const a = { epoch: 0, slot: 0 };
  const once = transition(initial(), a);
  assert(once);
  assertEquals(transition(once, a), undefined);
  // If recovery sees the pre-write image it can execute a second write.
  // A durable image containing the receipt rejects that same request.
  assert(transition(initial(), a) !== undefined);
  assert(once.owed[1] && !once.published);
});
