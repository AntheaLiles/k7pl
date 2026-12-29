// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

/** C4 diagnostic. Fixed roots, public names and additive contexts only.
 * Leifer and Milner (2000), Fig. 2, Definitions 1, 2, 5 and 6.
 * The multiset model is an example, not their full category of contexts. */
import { assert, assertEquals } from "./assert.ts";

type Leaf = { id: number; role: "R" | "T"; parent: "A" | "B"; link: "k" | "l" };
// A string is a sorted bag. r,t are the two offers at A,k, s,u at B,k.
// Keep names and roots fixed. Forget support identities and traversal order.
const kind = {
  Ak: { R: "r", T: "t" },
  Bk: { R: "s", T: "u" },
  Al: { R: "v", T: "w" },
  Bl: { R: "x", T: "y" },
};
function project(nodes: Leaf[]) {
  assertEquals(new Set(nodes.map((n) => n.id)).size, nodes.length);
  return nodes.map((n) =>
    kind[`${n.parent}${n.link}` as keyof typeof kind][n.role]
  ).sort().join("");
}
const add = (a: string, b: string) => [...a, ...b].sort().join("");
function parts(bag: string) {
  const all = new Set([""]);
  for (const letter of bag) for (const p of [...all]) all.add(add(p, letter));
  return [...all];
}
function remove(bag: string, part: string) {
  for (const letter of part) {
    assert(bag.includes(letter));
    bag = bag.replace(letter, "");
  }
  return bag;
}

type Factor = { left: string; right: string; tail: string };
// Decompose the given bound, without assuming the least square.
// Every possible common tail is a subbag of the first leg.
function factors(a: string, l: string, F: string, D: string) {
  assertEquals(add(a, F), add(l, D));
  const out: Factor[] = [];
  for (const tail of parts(F)) {
    if (!parts(D).includes(tail)) continue;
    const left = remove(F, tail), right = remove(D, tail);
    if (add(a, left) === add(l, right)) out.push({ left, right, tail });
  }
  return out;
}
function mediators(h: Factor, b: Factor) {
  return parts(h.tail).filter((k) =>
    add(k, b.tail) === h.tail && add(k, h.left) === b.left &&
    add(k, h.right) === b.right
  );
}
function rpo(a: string, l: string, F: string, D: string) {
  const all = factors(a, l, F, D);
  const universal = all.filter((h) =>
    all.every((b) => mediators(h, b).length === 1)
  );
  assertEquals(universal.length, 1);
  return universal[0];
}

Deno.test("relative factorisation discards common context, including repeated leaves", () => {
  // Agent r+s and redex r+t. Extra context v occurs twice in the bound.
  const all = factors("rs", "rt", "tvv", "svv");
  assertEquals(all.length, 3);
  const h = rpo("rs", "rt", "tvv", "svv");
  assertEquals(h, { left: "t", right: "s", tail: "vv" });
  assertEquals(all.map((b) => mediators(h, b)), [["vv"], ["v"], [""]]);
  assertEquals(mediators(all[0], h), []);
  assertEquals(rpo("rs", "rt", "t", "s").tail, "");
});

// The disjoint sum bound always exists. Its RPO yields the IPO label.
// Rewriting consumes the pair, leaving the empty reactum in context D.
function step(agent: string, redex: string) {
  const { left, right } = rpo(agent, redex, redex, agent);
  assertEquals(rpo(agent, redex, left, right), { left, right, tail: "" });
  return { label: left, target: right };
}

const r: Leaf = { id: 1, role: "R", parent: "A", link: "k" };
const t: Leaf = { id: 2, role: "T", parent: "A", link: "k" };
const s: Leaf = { ...r, id: 3, parent: "B" };
Deno.test("location and connectivity independently change local matching", () => {
  const active = project([r, t]);
  assertEquals(step(active, "rt"), { label: "", target: "" });
  assertEquals(step(project([r, { ...t, parent: "B" }]), "rt"), {
    label: "t",
    target: "u",
  });
  assertEquals(step(project([r, { ...t, link: "l" }]), "rt"), {
    label: "t",
    target: "w",
  });
  assertEquals(project([{ ...t, id: 12 }, { ...r, id: 11 }]), active);
  const duplicate = { ...r, id: 4 };
  const bag = [r, t, duplicate];
  const matches = bag.flatMap((x) =>
    bag.filter((y) =>
      x.id !== y.id && x.role === "R" && y.role === "T" && x.parent === "A" &&
      x.parent === y.parent && x.link === "k" && x.link === y.link
    )
      .map((y) => [x.id, y.id])
  );
  assertEquals(matches, [[1, 2], [4, 2]]);
  assertEquals(
    matches.map((ids) => project(bag.filter((n) => !ids.includes(n.id)))),
    ["r", "r"],
  );
  assertEquals(step(project([r, t, duplicate]), "rt"), {
    label: "",
    target: "r",
  });
});

// Exhaust the complete successor closure before computing greatest bisimulation.
// A target is a subbag of its source, so no search depth bound is needed.
function equivalent(a: string, b: string, rules: string[]) {
  const states = new Set([a, b]);
  const moves = new Map<string, ReturnType<typeof step>[]>();
  for (const p of states) {
    const edges = rules.map((l) => step(p, l));
    moves.set(p, edges);
    for (const { target } of edges) states.add(target);
  }
  const rel = new Map([...states].map((p) => [p, new Set(states)]));
  function sim(p: string, q: string) {
    return moves.get(p)!.every((e) =>
      moves.get(q)!.some((f) =>
        e.label === f.label && rel.get(e.target)!.has(f.target)
      )
    );
  }
  let changed;
  do {
    changed = false;
    for (const [p, partners] of rel) {
      for (const q of partners) {
        if (!sim(p, q) || !sim(q, p)) {
          partners.delete(q);
          rel.get(q)!.delete(p);
          changed = true;
        }
      }
    }
  } while (changed);
  return rel.get(a)!.has(b);
}

Deno.test("same IPO behaviour for one receiver, separated by a second rule", () => {
  const a = project([r]), b = project([r, s]);
  assert(equivalent(a, b, ["rt"]));
  assert(!equivalent(a, b, ["rt", "su"]));
  assertEquals(step(a, "su"), { label: "su", target: "r" });
  assertEquals(step(b, "su"), { label: "u", target: "r" });
  for (const context of parts("rstu")) {
    assert(equivalent(add(a, context), add(b, context), ["rt"]));
  }
  // Equal first labels do not imply bisimilarity after the first reaction.
  assertEquals(step("r", "rt").label, step("rr", "rt").label);
  assert(!equivalent("r", "rr", ["rt"]));
});
