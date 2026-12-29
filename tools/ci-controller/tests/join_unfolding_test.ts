// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Original C4 profile. Values and keys coincide; each one-shot deposit has its own slot.
// No capacity guard: safety is checked on every firing. No cutoff or state truncation.
type Rule = { label: string; take: string[]; put: string[] };
const key = (xs: string[]) => [...xs].sort().join(",");
const ids = (n: number) => Array.from({ length: n }, (_, i) => String(i + 1));

function net(n: number) {
  const names = ids(n);
  const initial = ["clock", ...names.map((i) => "source" + i)];
  const rules: Rule[] = [{ label: "tick", take: ["clock"], put: ["t"] }];
  for (const i of names) {
    rules.push({ label: "send" + i, take: ["source" + i], put: ["r" + i] });
    rules.push({ label: "join" + i, take: ["r" + i, "t"], put: ["ack"] });
    rules.push({
      label: "finish" + i,
      take: ["ack", ...names.filter((j) => j !== i).map((j) => "r" + j)],
      put: ["done"],
    });
  }
  return { initial, rules };
}

function markings(n: number) {
  const { initial, rules } = net(n);
  const states = new Map([[key(initial), initial]]);
  const edges: string[] = [];
  for (const [k, m] of states) {
    for (const r of rules) {
      if (!r.take.every((p) => m.includes(p))) continue;
      const next = [...m.filter((p) => !r.take.includes(p)), ...r.put];
      assertEquals(new Set(next).size, next.length);
      states.set(key(next), next);
      edges.push([k, r.label, key(next)].join(":"));
    }
  }
  return { states: [...states.keys()].sort(), edges: edges.sort() };
}

// Explicit event structure of the unfolding. Each acknowledgement has its own
// history. Sharing a clock token creates direct conflict between distinct joins.
// Conflict propagates to all successors, including the final events.
function unfolding(n: number) {
  const names = ids(n);
  const causes = new Map<string, string[]>([["tick", []]]);
  for (const i of names) {
    causes.set("send" + i, []);
    causes.set("join" + i, ["send" + i, "tick"]);
    causes.set("finish" + i, [
      "join" + i,
      ...names.filter((j) => i !== j).map((j) => "send" + j),
    ]);
  }
  function past(e: string): string[] {
    return [e, ...causes.get(e)!.flatMap(past)];
  }
  function conflict(e: string, f: string) {
    return past(e).some((a) =>
      a.startsWith("join") &&
      past(f).some((b) => b.startsWith("join") && a !== b)
    );
  }
  // Project a cut independently of the firing function. Keep occurrence names
  // until projection: ack in the net forgets which join produced it.
  function project(c: string[]) {
    if (c.some((e) => e.startsWith("finish"))) return "done";
    const m: string[] = [];
    const joined = names.find((i) => c.includes("join" + i));
    if (joined) m.push("ack");
    else m.push(c.includes("tick") ? "t" : "clock");
    for (const i of names) {
      if (i !== joined) {
        m.push(c.includes("send" + i) ? "r" + i : "source" + i);
      }
    }
    return key(m);
  }
  const configs = new Map<string, string[]>([["", []]]);
  const edges: string[] = [];
  for (const c of configs.values()) {
    for (const [e, preds] of causes) {
      if (
        c.includes(e) || !preds.every((p) => c.includes(p)) ||
        c.some((f) => conflict(e, f))
      ) continue;
      const next = [...c, e];
      configs.set(key(next), next);
      edges.push([project(c), e, project(next)].join(":"));
    }
  }
  return {
    configs: [...configs.values()],
    edges: edges.sort(),
    causes,
    past,
    conflict,
    project,
  };
}

Deno.test("join: different causal parents survive an identical final marking", () => {
  const u = unfolding(2);
  assert(u.conflict("join1", "join2"));
  assert(u.conflict("join1", "finish2"));
  assert(u.conflict("finish1", "finish2"));
  assert(!u.conflict("send2", "join1"));
  assert(!u.past("join1").includes("send2"));
  assertEquals(u.causes.get("join1"), ["send1", "tick"]);
  assertEquals(u.causes.get("join2"), ["send2", "tick"]);
  assertEquals(
    u.configs.filter((c) => u.project(c) === "done").map(key).sort(),
    [
      "finish1,join1,send1,send2,tick",
      "finish2,join2,send1,send2,tick",
    ],
  );
  assertEquals(u.configs.length, 14);
  assertEquals(markings(2).states.length, 13);
});

Deno.test("join: compare all reachable cuts and labelled edges against direct firing", () => {
  for (let n = 2; n <= 6; n++) {
    const u = unfolding(n);
    const m = markings(n);
    assertEquals([...new Set(u.configs.map(u.project))].sort(), m.states);
    assertEquals(u.edges, m.edges);
    assertEquals(u.causes.size, 3 * n + 1);
    const before = 2 ** (n + 1), after = n * 2 ** (n - 1);
    assertEquals(m.states.length, before + after + 1);
    assertEquals(u.configs.length, before + after + n);
    assertEquals(u.configs.filter((c) => u.project(c) === "done").length, n);
  }
});
