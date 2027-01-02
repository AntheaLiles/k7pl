// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Closed experiments with globally fresh private names. Continuations
// receive the payload directly. Only synchronisations count as steps.
// Reference: van Glabbeek, arXiv:1802.09182v2, sections 3 and 4.
type Agent = "ok" | { send: string; value: string; next: Net } | {
  recv: string;
  body: (value: string) => Net;
  repeat: boolean;
};
type Net = Agent[];
const out = (send: string, value: string, next: Net = []): Agent => ({
  send,
  value,
  next,
});
const input = (
  recv: string,
  body: (value: string) => Net,
  repeat = false,
): Agent => ({ recv, body, repeat });

function steps(p: Net) {
  const edges: { payload: string; target: Net }[] = [];
  p.forEach((s, i) => {
    if (s === "ok" || !("send" in s)) return;
    p.forEach((r, j) => {
      if (r === "ok" || !("recv" in r) || r.recv !== s.send) return;
      const rest = p.filter((_, k) => k !== i && (r.repeat || k !== j));
      edges.push({
        payload: s.value,
        target: [...rest, ...s.next, ...r.body(s.value)],
      });
    });
  });
  return edges;
}

// Used only on the replication-free examples below.
function may(p: Net): boolean {
  return p.includes("ok") || steps(p).some((e) => may(e.target));
}

Deno.test("Boudol: the sender is released before delivery of the payload", () => {
  const receive = (y: string): Net => [out("answer", y)];
  const source: Net = [out("x", "b", ["ok"]), input("x", receive)];
  const target: Net = [
    out("x", "u"),
    input("u", (v) => [out(v, "b"), "ok"]),
    input("x", (u) => [out(u, "v"), input("v", receive)]),
  ];
  let p = target;
  for (const [i, name] of ["u", "v", "b"].entries()) {
    const edges = steps(p);
    assertEquals(edges.map((e) => e.payload), [name]);
    p = edges[0].target;
    assertEquals(p.includes("ok"), i >= 1);
  }
  assertEquals(steps(source).length, 1);
  assertEquals(p, steps(source)[0].target);
  assert(may(source) && may(target));
});

Deno.test("two clients can compete for one message of the same type", () => {
  const client = (a: string) => input("x", (v) => [out(a, v)]);
  const targets = steps([out("x", "unit"), client("left"), client("right")])
    .map((e) => e.target);
  assertEquals(targets.map((p) => p[1]), [
    out("left", "unit"),
    out("right", "unit"),
  ]);
  assert(targets.every((p) => steps(p).length === 0));
});

// Each control defines a deliberately faulty translation on its test fragment.
// They are neither counterexamples to Boudol nor assessed K7PL programs.
type Body = "0" | "0|0";
Deno.test("composition: equal hole images, unequal images under the same prefix", () => {
  const erase = (_p: Body): Net => [];
  const badPrefix = (p: Body): Net => p === "0" ? [] : ["ok"];
  assertEquals(erase("0"), erase("0|0")); // same empty free-name set
  assert(may(badPrefix("0")) !== may(badPrefix("0|0")));
});

Deno.test("names: a hardwired subject violates an injective swap", () => {
  const swap = (x: string) => x === "x" ? "y" : x === "y" ? "x" : x;
  const bad = (_subject: string) => ({ send: "x", value: "b" });
  const p = bad("x");
  const renamed = { send: swap(p.send), value: swap(p.value) };
  assert(bad(swap("x")).send !== renamed.send);
});

Deno.test("completeness: deleting communications loses a reachable success", () => {
  const source: Net = [out("x", "b", ["ok"]), input("x", () => [])];
  const bad = (p: Net) => p.filter((a) => a === "ok");
  const edges = steps(source);
  assertEquals(edges.length, 1);
  assertEquals(bad(edges[0].target), ["ok"]);
  assertEquals(bad(source), []);
  assertEquals(steps(bad(source)), []); // only the empty path, identity comparison
});

Deno.test("divergence: an added private server feeds itself forever", () => {
  const server = input("private", (v) => [out("private", v)], true);
  const bad = (p: Net): Net => [...p, server, out("private", "b")];
  assertEquals(steps([]), []);
  const start = bad([]);
  const edges = steps(start);
  assertEquals(edges.length, 1);
  assert(edges[0].target[0] === server); // include the callback in the identity check
  assertEquals(edges[0].target, start); // identical server and token, no fuel argument
});

Deno.test("success: dropping the marker changes may-success", () => {
  const bad = (p: Net) => p.filter((a) => a !== "ok");
  assert(may(["ok"]) && !may(bad(["ok"])));
});
