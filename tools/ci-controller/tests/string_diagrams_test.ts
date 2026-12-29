// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assertEquals } from "./assert.ts";

// C4 fixture only. Each rewrite consumes a contiguous, ordered slice of the frontier.
// The tree remembers the input ports. The log separately remembers preparation order.
type Occurrence = {
  port: "R0" | "T0";
  id: number;
  key: number;
  payload: boolean;
};
type Wire = { port: string; tree: string; tokens: Occurrence[] };
const boxes = {
  f: { input: ["R0"], output: "R" },
  g: { input: ["T0"], output: "T" },
  J: { input: ["R", "T"], output: "A" },
  C: { input: ["A"], output: "1" },
};
type Box = keyof typeof boxes;
const r: Occurrence = { port: "R0", id: 1, key: 7, payload: true };
const t: Occurrence = { port: "T0", id: 2, key: 7, payload: true };

function run(inputs: Occurrence[], schedule: Box[], branch: "left" | "right") {
  const frontier: Wire[] = inputs.map((o) => ({
    port: o.port,
    tree: o.port + "#" + o.id,
    tokens: [o],
  }));
  let log = "";
  for (const name of schedule) {
    const { input, output } = boxes[name];
    const start = frontier.findIndex((_, i) =>
      input.every((p, j) => frontier[i + j]?.port === p)
    );
    if (start < 0) return null;
    const consumed = frontier.splice(start, input.length);
    const tokens = consumed.flatMap((w) => w.tokens);
    if (name === "J") {
      const [a, b] = tokens;
      if (a.id === b.id || a.key !== b.key || !a.payload) return null;
    }
    if (name === "f" || name === "g") log += name;
    const label = name === "J" ? name + "_" + branch : name;
    frontier.splice(start, 0, {
      port: output,
      tree: label + "(" + consumed.map((w) => w.tree).join(",") + ")",
      tokens,
    });
  }
  if (frontier.length !== 1 || frontier[0].port !== "1") return null;
  return { tree: frontier[0].tree, log };
}

function orders(todo: Box[]): Box[][] {
  if (!todo.length) return [[]];
  return todo.flatMap((x) =>
    orders(todo.filter((y) => y !== x)).map((rest) => [x, ...rest])
  );
}

for (const branch of ["left", "right"] as const) {
  Deno.test(
    "C4: planar slides keep the " + branch +
      " cut and distinguish complete logs",
    () => {
      const all = orders(["f", "g", "J", "C"]);
      assertEquals(all.length, 24);
      const accepted = all.flatMap((order) => {
        const result = run([r, t], order, branch);
        return result ? [{ order: order.join(""), ...result }] : [];
      });
      const tree = "C(J_" + branch + "(f(R0#1),g(T0#2)))";
      assertEquals(accepted, [{ order: "fgJC", tree, log: "fg" }, {
        order: "gfJC",
        tree,
        log: "gf",
      }]);
    },
  );
}

Deno.test("C4: payload equality cannot repair swapped ports or invalid matches", () => {
  assertEquals(r.payload, t.payload);
  for (
    const inputs of [
      [t, r],
      [r],
      [t],
      [r, { ...t, id: r.id }],
      [r, { ...t, key: 8 }],
      [{ ...r, payload: false }, t],
      [r, t, t],
    ]
  ) {
    for (const order of orders(["f", "g", "J", "C"])) {
      assertEquals(run(inputs, order, "left"), null);
    }
  }
});
