// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Jacobs §4, fixed GV example. A pair of single-use functions models
// one rendezvous. Promises drive the experiment, not the paper's scheduler.
type Port<A, B> = (x: A) => Promise<B>;
type Unit = null;
type End = Port<Unit, Unit>;
type More = Port<[End, Unit], Unit>;
type Label = { left: End } | { right: Port<Unit, [End, Unit]> };
type Select = Port<Label, Unit>;
type Offer = Port<Unit, Label>;

function experiment() {
  const spent = new Set<number>();
  let next = 0;
  const children: Promise<Unit>[] = [];
  function fork<A, B>(child: (other: Port<B, A>) => Promise<Unit>): Port<A, B> {
    const i = next++;
    const j = next++;
    const a = Promise.withResolvers<A>();
    const b = Promise.withResolvers<B>();
    function use(id: number) {
      if (spent.has(id)) throw new Error("spent endpoint");
      spent.add(id);
    }
    children.push(child((x) => {
      use(j);
      b.resolve(x);
      return a.promise;
    }));
    return (x) => {
      use(i);
      a.resolve(x);
      return b.promise;
    };
  }
  function send<A, B>(c: Port<[Port<B, A>, Unit], Unit>, v: Unit): Port<A, B> {
    return fork((d) => c([d, v]));
  }
  const tellL = (c: Select): End => fork((d) => c({ left: d }));
  const tellR = (c: Select): More => fork((d) => c({ right: d }));
  const close = (c: End) => c(null);
  async function run(left: boolean) {
    const trace: string[] = [];
    const sender = fork<[Offer, Unit], Unit>(async (peer) => {
      const [offer, first] = await peer(null);
      assertEquals(first, null);
      trace.push("unit");
      const choice = await offer(null);
      if ("left" in choice) {
        trace.push("left");
        return close(choice.left);
      }
      trace.push("right");
      const [end, second] = await choice.right(null);
      assertEquals(second, null);
      trace.push("unit");
      return close(end);
    });
    const choose = send<Label, Unit>(sender, null);
    const last = left ? tellL(choose) : send<Unit, Unit>(tellR(choose), null);
    await close(last);
    await Promise.all(children);
    assertEquals(spent.size, next);
    // Try to use the original end again after consuming its continuation.
    let rejected = false;
    try {
      await sender([() => Promise.resolve({ left: last }), null]);
    } catch (e) {
      rejected = e instanceof Error && e.message === "spent endpoint";
    }
    assert(rejected);
    return { trace, ends: spent.size };
  }
  return run;
}

Deno.test("left consumes three barrier pairs and skips the second send", async () => {
  assertEquals(await experiment()(true), { trace: ["unit", "left"], ends: 6 });
});
Deno.test("right passes a fresh continuation before the final close", async () => {
  assertEquals(await experiment()(false), {
    trace: ["unit", "right", "unit"],
    ends: 8,
  });
});
