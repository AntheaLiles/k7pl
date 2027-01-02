// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// One variable x, s = thunk(return x). These are C3 usage projections,
// not a full checker. Force binds a fresh result used once, as required by Let.
type Client = "unit" | "force" | { letForce: Client };
const clients: Client[] = ["unit", "force", { letForce: "force" }];
function demand(c: Client): number {
  if (c === "unit") return 0;
  if (c === "force") return 1;
  return 1 + demand(c.letForce);
}
const modes = [
  { min: 1, max: 1, weak: false, contract: false },
  { min: 0, max: 1, weak: true, contract: false },
  { min: 0, max: Infinity, weak: true, contract: true },
];
Deno.test("one capture per suspension, three clients and three structural modes", () => {
  const counts = clients.map(demand);
  assertEquals(counts, [0, 1, 2]);
  const intervals = modes.map(({ min, max }) =>
    counts.map((n) => min <= n && n <= max)
  );
  const permissions = modes.map(({ weak, contract }) =>
    counts.map((n) => n === 0 ? weak : n === 1 || contract)
  );
  assertEquals(permissions, intervals);
  assertEquals(intervals, [[false, true, false], [true, true, false], [
    true,
    true,
    true,
  ]]);
});
// McDermott & Mycroft Fig. 3, first demand vs. repeated force.
// Instrument evaluations independently of result accesses. "run" is a
// probe in this experiment, not an effect of return x.
function execute(c: Client, shared: boolean) {
  const trace: string[] = [];
  let saved: object | undefined;
  function force() {
    if (!shared || !saved) {
      trace.push("run");
      saved = {};
    }
    trace.push("read");
    return saved;
  }
  function go(t: Client): object[] {
    if (t === "unit") return [];
    if (t === "force") return [force()];
    const first = force();
    return [first, ...go(t.letForce)];
  }
  const values = go(c);
  return { values, trace };
}
Deno.test("sharing eliminates one evaluation but not a second result access", () => {
  for (const client of clients) {
    const cold = execute(client, false), shared = execute(client, true);
    const n = demand(client);
    assertEquals(cold.trace.filter((x) => x === "run").length, n);
    assertEquals(
      shared.trace.filter((x) => x === "run").length,
      Math.min(1, n),
    );
    for (const r of [cold, shared]) {
      assertEquals(r.trace.filter((x) => x === "read").length, n);
    }
  }
  const twice = execute(clients[2], true);
  assert(twice.values[0] === twice.values[1]);
  assertEquals(twice.trace, ["run", "read", "read"]);
});
// Observable writer model of the two sides of the compatibility equation.
// The model tests trace equality, not definitional equality of K7PL.
Deno.test("a suspended emission distinguishes skipping, forcing once and replay", () => {
  for (const n of [0, 1, 2]) {
    const side = (eager: boolean, pure: boolean) => {
      const output: string[] = [];
      const t = () => {
        if (!pure) output.push("a");
        return 1;
      };
      const f = (s: () => number) => Array.from({ length: n }, s);
      const results = eager ? ((x: number) => f(() => x))(t()) : f(t);
      return { results, output };
    };
    assertEquals(side(true, true), side(false, true));
    assertEquals(side(true, false).results, side(false, false).results);
    assertEquals(side(true, false).output, ["a"]);
    assertEquals(side(false, false).output, Array(n).fill("a"));
  }
});
// Placement relative to a different event matters even for one use.
Deno.test("one demand alone does not give compatibility for ordered logs", () => {
  const log: string[] = [];
  const t = () => {
    log.push("a");
    return 1;
  };
  const f = (s: () => number) => {
    log.push("b");
    return s();
  };
  const x = t();
  f(() => x);
  assertEquals(log, ["a", "b"]);
  log.length = 0;
  f(t);
  assertEquals(log, ["b", "a"]);
});
