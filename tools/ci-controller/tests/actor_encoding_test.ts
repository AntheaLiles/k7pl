// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Original C4 profile. Two exhaustive unary clauses on a closed batch.
// A put stores its occurrence name. Read replies carry that name or the initial value.
type Letter = { id: string; tag: "put" | "read" };
type Source = { state: string; box: Letter[]; replies: string[] };
function fire(s: Source, i: string): Source {
  const m = s.box.find((x) => x.id === i);
  if (!m) throw Error("missing occurrence");
  return {
    state: m.tag === "put" ? i : s.state,
    box: s.box.filter((x) => x.id !== i),
    replies: m.tag === "read"
      ? [...s.replies, i + "=" + s.state].sort()
      : s.replies,
  };
}

// A(a,s) = a(i,t).[t=put](A(a,i), A(a,s) | out< i,s >).
// One communication followed by local choice, folded at the next input.
// Addresses and tags are names. The observer never sends to the reply channel.
type Input = { channel: string; value: string };
type Output = { channel: string; args: [string, string] };
type Term = { inputs: Input[]; outputs: Output[] };
function encode(s: Source): Term {
  return {
    inputs: [{ channel: "a", value: s.state }],
    outputs: s.box.map((m) => ({ channel: "a", args: [m.id, m.tag] })),
  };
}

function reduce(p: Term, persist = true, reply = "out") {
  return p.inputs.flatMap((x, k) =>
    p.outputs.flatMap((y, j) => {
      if (x.channel !== y.channel) return [];
      const [id, tag] = y.args;
      const inputs = p.inputs.toSpliced(k, 1);
      const outputs = p.outputs.toSpliced(j, 1);
      if (tag !== "put") outputs.push({ channel: reply, args: [id, x.value] });
      if (persist) {
        inputs.push({
          channel: x.channel,
          value: tag === "put" ? id : x.value,
        });
      }
      return [{ id, next: { inputs, outputs } }];
    })
  );
}

function compare(s: Source, p: Term): number {
  assertEquals(p.inputs, [{ channel: "a", value: s.state }]);
  assertEquals(
    p.outputs.filter((y) => y.channel === "out").map((y) => y.args.join("="))
      .sort(),
    s.replies,
  );
  assertEquals(
    p.outputs.filter((y) => y.channel === "a").map((y) => y.args),
    s.box.map((m) => [m.id, m.tag]),
  );
  const moves = reduce(p);
  assertEquals(moves.map((m) => m.id).sort(), s.box.map((m) => m.id).sort());
  return 1 + moves.reduce((n, m) => n + compare(fire(s, m.id), m.next), 0);
}
function initial(...tags: Letter["tag"][]): Source {
  return {
    state: "zero",
    box: tags.map((tag, i) => ({ id: String(i), tag })),
    replies: [],
  };
}

Deno.test("actor: compare every prefix for all binary tag words of length zero through four", () => {
  let nodes = 0;
  for (let n = 0; n <= 4; n++) {
    for (let mask = 0; mask < 2 ** n; mask++) {
      const s = initial(
        ...Array.from(
          { length: n },
          (_, i) => mask & (1 << i) ? "put" as const : "read" as const,
        ),
      );
      nodes += compare(s, encode(s));
    }
  }
  assertEquals(nodes, 1 + 2 * 2 + 4 * 5 + 8 * 16 + 16 * 65);
});

Deno.test("actor: duplicate input, lost continuation and channel alias have distinct witnesses", () => {
  const p = encode(initial("put", "read"));
  const duplicate =
    reduce({ ...p, inputs: [...p.inputs, ...p.inputs] })[0].next;
  assertEquals(reduce(duplicate).map((m) => m.next.outputs[0].args[1]).sort(), [
    "0",
    "zero",
  ]);
  const lost = reduce(p, false)[0].next;
  assertEquals([lost.outputs.length, reduce(lost).length], [1, 0]);
  const alias = reduce(encode(initial("read")), true, "a")[0].next;
  assertEquals(reduce(alias).map((m) => m.id), ["0"]);
});

Deno.test("actor: first matching arrival fixes one reply, unordered delivery admits another", () => {
  const s = initial("put", "read");
  const fifo = fire(fire(s, "0"), "1");
  const other = fire(fire(s, "1"), "0");
  assertEquals([fifo.replies, other.replies], [["1=0"], ["1=zero"]]);
  assertEquals(fifo.state, other.state);
  assertEquals(reduce(encode(s)).map((m) => m.id), ["0", "1"]);
});

Deno.test("actor: replay the consumption order from the original batch at every cut", () => {
  const batch = initial("put", "read", "put");
  // Reconstruct from the last preceding write, without running the actor.
  const replay = (ids: string[]): Source => {
    const last = (prefix: string[]) =>
      prefix.findLast((id) => batch.box[Number(id)].tag === "put") ??
        batch.state;
    return {
      state: last(ids),
      box: batch.box.filter((x) => !ids.includes(x.id)),
      replies: ids.flatMap((id, k) =>
        batch.box[Number(id)].tag === "read"
          ? [id + "=" + last(ids.slice(0, k))]
          : []
      ).sort(),
    };
  };
  for (const order of [["0", "1", "2"], ["2", "1", "0"]]) {
    for (let i = 0; i <= order.length; i++) {
      const before = replay(order.slice(0, i));
      assertEquals(before, order.slice(0, i).reduce(fire, batch));
      const after = order.slice(i).reduce(fire, before);
      assertEquals(after, replay(order));
      if (i > 0) assert(before.box.length !== batch.box.length);
    }
  }
  assertEquals(replay(["2", "1", "0"]).replies, ["1=2"]);
  assertEquals(replay(["0", "1", "2"]).replies, ["1=0"]);
});
