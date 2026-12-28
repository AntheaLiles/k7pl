// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// C4 eq:traduction-temps and eq:traduction-fils, result projection only.
// A payload is a flat list of names. A restricted pair has one output
// and one input. No rule for grades, time, general contexts or sessions.
type Output = { channel: string; payload: string[] };
type Cut = {
  restricted: string;
  sent: Output;
  input: { channel: string; binder: string; then: Output };
};

// Direct reading. The environment is extended only for the body.
function direct(value: string, body: string[]): Output {
  const env = new Map([["x", value]]);
  return { channel: "z", payload: body.map((name) => env.get(name) ?? name) };
}

// Channel reading. The proposed binder convention is explicit here.
// Neither the equation nor the syntax of K7PL has been changed by this test.
function viaChannel(value: string, body: string[], a: string, y: string): Cut {
  const avoid = new Set(["z", "x", value, ...body]);
  if (avoid.has(a) || avoid.has(y) || a === y) {
    throw Error("Choose distinct fresh names");
  }
  return {
    restricted: a,
    sent: { channel: a, payload: [value] },
    input: {
      channel: a,
      binder: y,
      then: { channel: "z", payload: body.map((v) => v === "x" ? y : v) },
    },
  };
}

// One monadic communication, following the input substitution rule
// of Milner, Parrow and Walker (1992), part I. No binder in the continuation.
function communicate(c: Cut): Output | undefined {
  const { input, sent, restricted } = c;
  if (
    sent.channel !== restricted || input.channel !== restricted ||
    sent.payload.length !== 1
  ) return;
  const replace = (v: string) => v === input.binder ? sent.payload[0] : v;
  return {
    channel: replace(input.then.channel),
    payload: input.then.payload.map(replace),
  };
}

function immediate(p: Cut | Output, channel: string) {
  return "sent" in p
    ? p.sent.channel === channel && p.restricted !== channel
    : p.channel === channel;
}

Deno.test("C4 private result reaches the same output one communication later", () => {
  const d = direct("b", ["x"]);
  const p = viaChannel("b", ["x"], "a", "y");
  assertEquals(d, { channel: "z", payload: ["b"] });
  assert(immediate(d, "z"));
  assert(!immediate(p, "z") && !immediate(p, "a"));
  assertEquals(communicate(p), d);
  assertEquals(
    communicate({ ...p, input: { ...p.input, channel: "other" } }),
    undefined,
  );
});

Deno.test("C4 the link between the received binder and the body matters", () => {
  const p = viaChannel("b", ["x"], "a", "y");
  // Negative control: no environment update for the continuation.
  p.input.then.payload = ["x"];
  assertEquals(communicate(p), { channel: "z", payload: ["x"] });
  assertEquals(direct("b", ["x"]).payload, ["b"]);
});

Deno.test("C4 fresh intermediate names leave the returned payload invariant", () => {
  for (const value of ["b", "x", "free"]) {
    for (const body of [[], ["free"], ["x"], ["x", "free"], ["x", "x"]]) {
      for (const [a, y] of [["a", "y"], ["local", "bound"]]) {
        assertEquals(
          communicate(viaChannel(value, body, a, y)),
          direct(value, body),
        );
      }
    }
  }
  // This checks a single receive followed by data substitution, not
  // duplication of a linear resource or two receives on a one-shot channel.
});

Deno.test("C4 reject name choices that may capture payload or result", () => {
  for (
    const [a, y] of [["a", "free"], ["free", "y"], ["b", "y"], ["a", "a"], [
      "z",
      "y",
    ]]
  ) {
    let rejected = false;
    try {
      viaChannel("b", ["x", "free"], a, y);
    } catch (e) {
      rejected = e instanceof Error &&
        e.message === "Choose distinct fresh names";
    }
    assert(rejected);
  }
});
