// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Executable reading of Marshall and Orchard §§5.1–5.2 on two protocols,
// not a Granule invocation. Each word names successive client-side actions.
type Action = "send" | "receive";
const once: Action[] = ["send"];
const requestReply: Action[] = ["send", "receive"];
function shared(p: Action[], n: number, uses: number) {
  if (p.length !== 1) return "outside single action";
  if (uses > n) return "overdrawn";
  return n - uses;
}
// The local client sends first, so its dual server has a receive prefix.
function replicated(p: Action[], n: number, clients: number[], exact: boolean) {
  if (p[0] !== "send") return "outside receive prefix";
  const slots = Array.from({ length: n }, (_, i) => i);
  for (const id of clients) {
    const i = slots.indexOf(id);
    if (i === -1) return "missing endpoint";
    slots.splice(i, 1);
  }
  if (exact && slots.length) return "unconsumed";
  return slots;
}
Deno.test("one action: exact modal uses and bounded client slots have different residuals", () => {
  assertEquals([0, 1, 2, 3].map((n) => shared(once, 2, n)), [
    2,
    1,
    0,
    "overdrawn",
  ]);
  for (const p of [once, requestReply]) {
    assertEquals(replicated(p, 2, [], false), [0, 1]);
    assertEquals(replicated(p, 2, [0], false), [1]);
    assertEquals(replicated(p, 2, [0], true), "unconsumed");
    assertEquals(replicated(p, 2, [0, 1], true), []);
    assertEquals(replicated(p, 2, [1, 0], false), []);
    assertEquals(replicated(p, 2, [0, 0], false), "missing endpoint");
    assertEquals(replicated(p, 2, [0, 1, 2], false), "missing endpoint");
  }
  assertEquals(shared(requestReply, 2, 2), "outside single action");
  assertEquals(
    replicated(["receive"], 2, [0], false),
    "outside receive prefix",
  );
});

// All interleavings of two request/reply clients preserving local order.
// A shared endpoint would advance one cursor. Replication gives each slot its own.
function accepted(order: number[], separate: boolean) {
  const cursor = [0, 0], local = [0, 0];
  for (const c of order) {
    const endpoint = separate ? c : 0;
    const action = requestReply[local[c]++];
    if (!action || action !== requestReply[cursor[endpoint]]) return false;
    cursor[endpoint] = (cursor[endpoint] + 1) % 2;
  }
  return local.every((n) => n === 2) && cursor.every((n) => n === 0);
}
Deno.test("request/reply: counting two uses cannot order the continuations", () => {
  const orders = ["0011", "0101", "0110", "1001", "1010", "1100"];
  const filter = (separate: boolean) =>
    orders.filter((w) => accepted([...w].map(Number), separate));
  assertEquals(filter(false), ["0011", "1100"]);
  assertEquals(filter(true), orders);
});

// Ordered prefix/suffix vs a numeric remainder on the same endpoint.
Deno.test("borrowed prefix must be consumed before the original suffix", () => {
  const run = (trace: Action[]) => {
    let suffix = requestReply.slice();
    for (const a of trace) {
      if (suffix[0] !== a) return null;
      suffix = suffix.slice(1);
    }
    return suffix;
  };
  assertEquals(run(["send"]), ["receive"]);
  assertEquals(run(["receive"]), null);
  assertEquals(run(["send", "send"]), null);
  assertEquals(run(["send", "receive"]), []);
  assertEquals(run(["send", "receive", "send"]), null);
  // A count-only check cannot distinguish these two length-two words.
  const debit = (trace: Action[]) => trace.reduce((n) => n - 1, 2);
  assertEquals(debit(["send", "send"]), 0);
  assertEquals(debit(["send", "receive"]), 0);
  assert(debit(["send", "receive", "send"]) < 0);
});

// Compare filters on the *same* proposed words. These are resource
// debits and cursors, not operational traces of the source calculi.
// The payload is unit with zero usage as in Leftovers.two_clients.
type Event = { slot: number; action: Action };
function consumesPairs(word: Event[], separate: boolean) {
  const count = separate
    ? [{ send: 1, receive: 1 }, { send: 1, receive: 1 }]
    : [{ send: 2, receive: 2 }];
  for (const { slot, action } of word) {
    if (--count[separate ? slot : 0][action] < 0) return false;
  }
  return count.every((x) => x.send === 0 && x.receive === 0);
}

function orderedClients(word: Event[]) {
  return [0, 1].every((id) => {
    const local = word.filter((e) => e.slot === id);
    return local.length === requestReply.length &&
      local.every((e, i) => e.action === requestReply[i]);
  });
}

Deno.test("paired leftovers, endpoint identity and order on 256 common client words", () => {
  const counts = [0, 0, 0, 0];
  for (let code = 0; code < 256; code++) {
    const word: Event[] = Array.from({ length: 4 }, (_, i) => {
      const digit = (code >> (2 * i)) & 3;
      return { slot: digit >> 1, action: requestReply[digit & 1] };
    });
    const pooled = consumesPairs(word, false);
    const separate = consumesPairs(word, true);
    const clients = orderedClients(word);
    const serial = clients && accepted(word.map((e) => e.slot), false);
    assert(!separate || pooled);
    assert(!clients || separate);
    for (const [i, pass] of [pooled, separate, clients, serial].entries()) {
      if (pass) counts[i]++;
    }
  }
  // Choose two sends, then either slot independently at each position.
  // Distinct per-slot debits require a permutation of four distinct events.
  assertEquals(counts, [6 * 16, 24, 6, 2]);
  const first: Event[] = requestReply.map((action) => ({ slot: 0, action }));
  const reused = [...first, ...first];
  assert(consumesPairs(reused, false));
  assert(!consumesPairs(reused, true));
  const backwards = [...first].reverse().concat(
    requestReply.map((action) => ({ slot: 1, action })),
  );
  assert(consumesPairs(backwards, true));
  assert(!orderedClients(backwards));
});
