// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Original finite reading of Herescu and Palamidessi, Tables 2 and 3.
// A group contains exactly the positive-weight outcomes of ONE scheduler choice.
// Blind choices have weights (1/2,1/2), mixed groups (1-epsilon,epsilon),
// 0 < epsilon < 1. Only their supports matter here. Stop at output readiness.
// A pending output is a token. No implicit delivery or idling transition.
type Stage = "draw" | "wait0" | "wait1" | "hold0" | "hold1" | "won" | "told";
type Token = "offer" | "absent" | "notice";
type State = { p: Stage[]; x: Token[] };
type Profile = { allowSoloRetry: boolean; notifyBoth: boolean };
const initial: State = { p: ["draw", "draw"], x: ["offer", "offer"] };
const code = (s: State) => s.p.join(",") + ":" + s.x.join(",");
const winner = (s: State) => s.p.includes("won");
const agreement = (s: State) => winner(s) && s.p.includes("told");

function groups(s: State, profile: Profile) {
  const moves: State[][] = [];
  for (const i of [0, 1]) {
    const stage = s.p[i];
    const change = (next: Stage, j?: number, t?: Token): State => {
      const p = [...s.p], x = [...s.x];
      p[i] = next;
      if (j !== undefined && t !== undefined) x[j] = t;
      return { p, x };
    };
    if (stage === "draw") {
      moves.push([change("wait0"), change("wait1")]);
      continue;
    }
    if (stage === "won" || stage === "told") continue;
    const j = stage.endsWith("0") ? 0 : 1;
    if (stage.startsWith("wait")) {
      if (s.x[j] === "offer") {
        moves.push([change(j === 0 ? "hold0" : "hold1", j, "absent")]);
      }
      if (s.x[j] === "notice") moves.push([change("told", j, "absent")]);
      continue;
    }
    assertEquals(s.x[j], "absent");
    const retry = change("draw", j, "offer");
    if (s.x[1 - j] === "offer") {
      const ok = change("won", j, "notice");
      ok.x[1 - j] = profile.notifyBoth ? "notice" : "absent";
      moves.push([ok, retry]);
      // PAR instead of COM, then RES removes the unsynchronised input.
      // Compare with requiring the mixed group whenever the offer is present.
      if (profile.allowSoloRetry) moves.push([retry]);
    } else {
      moves.push([retry]);
    }
  }
  return moves;
}

// All reachable states, with a self-loop only at deadlock. No depth bound.
function graph(profile: Profile) {
  const states = new Map([[code(initial), initial]]);
  const edges = new Map<string, string[][]>();
  for (const [k, s] of states) {
    const choices = groups(s, profile);
    if (!choices.length) choices.push([s]);
    edges.set(
      k,
      choices.map((group) =>
        group.map((next) => {
          states.set(code(next), next);
          return code(next);
        })
      ),
    );
  }
  return { states, edges };
}

// Parker, lecture 13, slides 6-7. Outside R the scheduler can avoid the
// goal with probability one. If every reachable state belongs to R,
// the minimum is one: the all-ones vector solves the unique equations.
// Both goals here are persistent. A bad reachable state therefore has
// a positive-probability path avoiding the goal.
function check(profile: Profile, goal: (s: State) => boolean) {
  const { states, edges } = graph(profile);
  const r = new Set([...states.keys()].filter((k) => goal(states.get(k)!)));
  for (;;) {
    const size = r.size;
    for (const [k, choices] of edges) {
      if (choices.every((g) => g.some((v) => r.has(v)))) r.add(k);
    }
    if (size === r.size) break;
  }
  return { almostSure: r.size === states.size, avoid: !r.has(code(initial)) };
}

Deno.test("election: scheduler groups and notification reachability are separate hypotheses", () => {
  for (const allowSoloRetry of [false, true]) {
    for (const notifyBoth of [false, true]) {
      const profile = { allowSoloRetry, notifyBoth };
      assertEquals(check(profile, winner), {
        almostSure: !allowSoloRetry,
        avoid: allowSoloRetry,
      });
      assertEquals(check(profile, agreement), {
        almostSure: !allowSoloRetry && notifyBoth,
        avoid: allowSoloRetry,
      });
      for (const s of graph(profile).states.values()) {
        assert(
          s.p.filter((x) => x === "won").length <= 1,
        );
        assert(!s.p.includes("told") || winner(s));
        if (agreement(s)) {
          assertEquals(
            s.x.filter((x) => x === "notice").length,
            Number(notifyBoth),
          );
        }
      }
    }
  }
});

Deno.test("election: both blind outcomes return to the start under the solo retry policy", () => {
  const p = { allowSoloRetry: true, notifyBoth: false };
  for (const draw of groups(initial, p)) {
    assertEquals(draw.length, 2);
    for (const committed of draw) {
      const take = groups(committed, p).find((g) => g.length === 1)!;
      const options = groups(take[0], p);
      assert(options.some((g) => g.some(winner)));
      assert(
        options.some((g) => g.length === 1 && code(g[0]) === code(initial)),
      );
    }
  }
});

Deno.test("election: a single notification can miss a late blind choice", () => {
  const p = { allowSoloRetry: false, notifyBoth: false };
  const dead: State = { p: ["won", "wait1"], x: ["notice", "absent"] };
  assert(graph(p).states.has(code(dead)));
  assertEquals(groups(dead, p), []);
  assert(!agreement(dead));
  assert(!graph({ ...p, notifyBoth: true }).states.has(code(dead)));
});
