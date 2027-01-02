// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// C3 oauth-flow with an additional outcome notice, matching the three
// RoleProjection.lean guards. One independent reliable slot per channel.
type Verdict = "success" | "denied";
type Msg = "credentials" | Verdict | "token" | "status";
type Role = "client" | "server" | "journal";
type State = { pc: Record<Role, number>; inFlight: Msg[] };
const initial: State = {
  pc: { client: 0, server: 0, journal: 0 },
  inFlight: [],
};
function explore(v: Verdict, start = initial) {
  const tail: Msg[] = v === "success" ? ["token"] : [];
  const scripts: Record<Role, Msg[]> = {
    client: ["credentials", v, ...tail],
    server: ["credentials", v, ...tail, "status"],
    journal: ["status"],
  };
  const roles = Object.keys(scripts) as Role[];
  const seen = new Set<string>();
  const todo = [start];
  const terminals: State[] = [], stuck: State[] = [];
  const pending: State[] = [];
  while (todo.length) {
    const s = todo.pop()!;
    const key = JSON.stringify(s);
    if (seen.has(key)) continue;
    seen.add(key);
    if (s.inFlight.includes("status")) pending.push(s);
    let enabled = 0;
    for (const role of roles) {
      const m = scripts[role][s.pc[role]];
      if (!m) continue;
      const sender = m === "credentials" ? "client" : "server";
      const box = s.inFlight.slice();
      if (sender === role) {
        assert(!box.includes(m));
        box.push(m);
      } else {
        const i = box.indexOf(m);
        if (i === -1) continue;
        box.splice(i, 1);
      }
      enabled++;
      todo.push({ pc: { ...s.pc, [role]: s.pc[role] + 1 }, inFlight: box });
    }
    if (!enabled) {
      if (
        roles.every((role) => s.pc[role] === scripts[role].length) &&
        !s.inFlight.length
      ) terminals.push(s);
      else stuck.push(s);
    }
  }
  return { terminals, pending, stuck };
}
for (const v of ["success", "denied"] as const) {
  Deno.test(
    "fixed roles complete the " + v + " branch under every order",
    () => {
      const { terminals, pending, stuck } = explore(v);
      assertEquals(stuck, []);
      assertEquals(terminals.length, 1);
      assert(pending.length > 0);
      // On separate channels a notice may be read before the client consumes its reply.
      assert(pending.some((s) => s.inFlight.includes(v)));
    },
  );
  Deno.test(
    "a new empty mailbox cannot consume an old " + v + " notice",
    () => {
      const { pending } = explore(v);
      for (const s of pending) {
        const old = s.inFlight.filter((m) => m === "status");
        const fresh: Msg[] = [];
        assertEquals(old, ["status"]);
        assertEquals(s.pc.journal, 0);
        const untouched = s.inFlight.filter((m) => m !== "status");
        const restart = (inbox: Msg[]) =>
          explore(v, { pc: s.pc, inFlight: [...untouched, ...inbox] });
        const lost = restart(fresh);
        assertEquals(lost.terminals, []);
        assertEquals(lost.stuck.map((t) => t.pc.journal), [0]);
        // Compare draining before switch, moving once and copying across a replay.
        const drain = old.slice();
        assertEquals(drain.shift(), "status");
        assertEquals(drain.length + fresh.length, 0);
        const move = old.slice();
        fresh.push(...move.splice(0));
        assertEquals(restart(fresh).stuck, []);
        assertEquals(restart(fresh).terminals.length, 1);
        assertEquals([move.length, fresh.shift(), fresh.length], [
          0,
          "status",
          0,
        ]);
        const replay = [...old, ...old];
        assertEquals(restart(replay).stuck.map((t) => t.inFlight), [[
          "status",
        ]]);
      }
    },
  );
}

type Payload = "data" | "endpoint" | [Payload, Payload];
const admissible = (p: Payload): boolean =>
  Array.isArray(p) ? p.every(admissible) : p === "data";
Deno.test("delegation alternatives: payload exclusion or unique ownership in transit", () => {
  assert(admissible(["data", "data"]));
  assert(!admissible(["data", ["endpoint", "data"]]));
  type Owner = "sender" | "message" | "recipient";
  const transfer = (
    holder: Owner,
    event: "send" | "accept" | "cancel",
  ): Owner | null => {
    if (event === "send" && holder === "sender") return "message";
    if (event === "accept" && holder === "message") return "recipient";
    if (event === "cancel" && holder === "message") return "sender";
    return null;
  };
  const flight = transfer("sender", "send")!;
  assertEquals(flight, "message");
  assertEquals(transfer(flight, "send"), null);
  const done = transfer(flight, "accept")!;
  assertEquals(transfer(done, "accept"), null);
  assertEquals(transfer(done, "cancel"), null);
  assertEquals(transfer(transfer(flight, "cancel")!, "accept"), null);
  // Restoring an old snapshot independently would duplicate the right.
  assertEquals(new Set([done, "sender"]).size, 2);
});
