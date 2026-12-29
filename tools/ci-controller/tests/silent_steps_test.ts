// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { evaluate } from "../../modal/finite.ts";
import { assert, assertEquals } from "./assert.ts";

// Edges keep their source label. Projection changes only the observation.
type Label = "int" | "tick" | "request" | "result" | "timeout";
type State = [Label, State][];
const stop: State = [];
const pre = (l: Label, p: State = stop): State => [[l, p]];
const sum = (p: State, q: State): State => [...p, ...q];
type Hidden = ReadonlySet<Label>;

function closure(p: State, hidden: Hidden) {
  const seen = new Set([p]);
  for (const x of seen) for (const [l, y] of x) if (hidden.has(l)) seen.add(y);
  return seen;
}

// Mendler and Lüttgen, p. 6. At the root require a real central
// transition even for a hidden label. Else tau* may be empty.
function compare(p: State, q: State, hidden: Hidden) {
  const states = new Set([p, q]);
  for (const s of states) for (const [, v] of s) states.add(v);
  const rel = new Map([...states].map((s) => [s, new Set(states)]));
  function matches(s: State, t: State, root: boolean) {
    return s.every(([label, next]) => {
      const accepts = (v: State) => rel.get(next)!.has(v);
      const quiet = hidden.has(label);
      const before = closure(t, hidden);
      if (quiet && !root) return [...before].some(accepts);
      return [...before].some((u) =>
        u.some(([l, v]) =>
          (quiet ? hidden.has(l) : l === label) &&
          [...closure(v, hidden)].some(accepts)
        )
      );
    });
  }
  let changed;
  do {
    changed = false;
    for (const [s, partners] of rel) {
      for (const t of partners) {
        if (!matches(s, t, false) || !matches(t, s, false)) {
          partners.delete(t);
          rel.get(t)!.delete(s);
          changed = true;
        }
      }
    }
  } while (changed);
  return {
    weak: rel.get(p)!.has(q),
    rooted: matches(p, q, true) && matches(q, p, true),
  };
}

const admin = new Set<Label>(["int"]);
const coarse = new Set<Label>(["int", "tick"]);
const result = pre("result"), timeout = pre("timeout");

Deno.test("weak stuttering cannot answer the root or preserve a competing timeout", () => {
  const pending = pre("int", result);
  assertEquals(compare(pending, result, admin), { weak: true, rooted: false });
  assert(!compare(sum(pending, timeout), sum(result, timeout), admin).weak);
  assert(!compare(pending, result, new Set()).weak);
});

Deno.test("T1 to T3 on fixed continuations after hiding either step", () => {
  const terms = [
    stop,
    result,
    timeout,
    pre("int", result),
    sum(result, timeout),
  ];
  const actions: Label[] = ["int", "tick", "result", "timeout"];
  for (const silent of ["int", "tick"] as const) {
    const hidden = silent === "tick" ? coarse : admin;
    for (const p of terms) {
      const delayed = pre(silent, p);
      assert(compare(sum(p, delayed), delayed, hidden).rooted);
      for (const l of actions) {
        assert(compare(pre(l, delayed), pre(l, p), hidden).rooted);
        for (const q of terms) {
          const offer = pre(l, sum(q, delayed));
          assert(compare(sum(pre(l, p), offer), offer, hidden).rooted);
        }
      }
    }
  }
  // The log-aware observer must detect each failed law with tick in place of tau.
  const paid = pre("tick", result), branch = pre("result", sum(timeout, paid));
  for (
    const [l, r] of [[pre("result", paid), pre("result", result)], [
      sum(result, paid),
      paid,
    ], [sum(pre("result", result), branch), branch]]
  ) {
    assert(!compare(l, r, admin).weak);
  }
});

// Original diagnostic, not a physical clock. The observer reads a nonempty
// tick journal as an expired budget, with no scheduler or fairness premise.
function afterRequest(action: "int" | "tick" | null): State {
  const enabled = (ticks: number) => ticks === 0 ? result : timeout;
  const continuation = action === null
    ? enabled(0)
    : pre(action, enabled(action === "tick" ? 1 : 0));
  return pre("request", continuation);
}
Deno.test("hiding the tick preserves the budget update, deleting it loses the timeout", () => {
  const erased = afterRequest(null);
  const elaborated = afterRequest("int");
  const paid = afterRequest("tick");
  assert(compare(elaborated, erased, admin).rooted);
  assert(!compare(paid, erased, coarse).weak);
  const direct = (s: State, l: Label) => s.some(([action]) => action === l);
  const before = paid[0][1], after = before[0][1];
  assert(!direct(before, "timeout") && direct(after, "timeout"));
  assert([...closure(before, coarse)].some((s) => direct(s, "timeout")));
  assert(![...closure(before, admin)].some((s) => direct(s, "timeout")));
  // Immediate diamond and projected reachability do not agree.
  assert(!direct(elaborated[0][1], "result") && direct(erased[0][1], "result"));
});

Deno.test("a productive stream of ticks becomes a silent divergence under projection", () => {
  // One-state projection of the control only, forgetting the growing journal.
  const loop: State = [];
  loop.push(["tick", loop]);
  assert(!compare(loop, stop, admin).weak);
  assertEquals(compare(loop, stop, coarse), { weak: true, rooted: false });
  const diverges = (s: State, h: Hidden) =>
    evaluate([s.filter(([l]) => h.has(l)).map(() => 0)], [true]).recurring[0];
  assert(
    !diverges(loop, admin) && diverges(loop, coarse) && !diverges(stop, coarse),
  );
});
