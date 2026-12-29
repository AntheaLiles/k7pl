// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Original C6 finite systems. A state has a visible service counter modulo three and a
// hidden phase. Every abstract state enables service. The map drops phase.
type Policy = "always" | "gated" | "hidden";
type Step = { source: number; target: number; label: "serve" | "turn" };
const visible = (s: number) => s >> 1;
function moves(p: Policy, s: number): Step[] {
  const out: Step[] = [{ source: s, target: s ^ 1, label: "turn" }];
  if (p !== "gated" || s % 2 === 0) {
    out.push({
      source: s,
      target: p === "hidden" ? s ^ 1 : (s + 2) % 6,
      label: "serve",
    });
  }
  return out;
}
function classify(p: Policy, loop: Step[]) {
  assert(loop.length > 0);
  let always = true, sometimes = false, taken = false, mapped = false;
  loop.forEach((e, i) => {
    assertEquals(e.target, loop[(i + 1) % loop.length].source);
    const next = moves(p, e.source);
    assert(next.some((x) => x.target === e.target && x.label === e.label));
    const enabled = next.some((x) =>
      x.label === "serve" && x.target !== x.source
    );
    always &&= enabled;
    sometimes ||= enabled;
    taken ||= e.label === "serve" && e.source !== e.target;
    mapped ||= visible(e.source) !== visible(e.target);
  });
  return {
    weak: !always || taken,
    strong: !sometimes || taken,
    abstractWeak: mapped,
  };
}

Deno.test("state mapping checks every transition, including allowed stutters", () => {
  assertEquals(visible(0), 0);
  for (const p of ["always", "gated", "hidden"] as const) {
    for (let s = 0; s < 6; s++) {
      const edges = moves(p, s);
      for (const e of edges) {
        const src = visible(s), dst = visible(e.target);
        assert(dst === src || dst === (src + 1) % 3);
        if (e.label === "turn") assertEquals(dst, src);
        if (p !== "hidden" && e.label === "serve") {
          assertEquals(dst, (src + 1) % 3);
        }
      }
      if (p === "always") {
        assert(edges.some((e) => e.label === "serve" && s !== e.target));
      }
    }
  }
});

Deno.test("weakly fair cycles up to length four in the always-ready machine stay fair", () => {
  let checked = 0;
  function visit(s: number, path: Step[]) {
    if (path.length > 0 && path[0].source === s) {
      const result = classify("always", path);
      assertEquals(result.weak, result.abstractWeak);
      checked++;
    }
    if (path.length < 4) {
      for (const e of moves("always", s)) visit(e.target, [...path, e]);
    }
  }
  for (let s = 0; s < 6; s++) visit(s, []);
  assertEquals(checked, 18);
});

Deno.test("loss of enabling and loss of occurrence give distinct infinite witnesses", () => {
  const turns: Step[] = [{ source: 0, target: 1, label: "turn" }, {
    source: 1,
    target: 0,
    label: "turn",
  }];
  assertEquals(classify("gated", turns), {
    weak: true,
    strong: false,
    abstractWeak: false,
  });
  const serves: Step[] = turns.map((e) => ({ ...e, label: "serve" }));
  assertEquals(classify("hidden", serves), {
    weak: true,
    strong: true,
    abstractWeak: false,
  });
  // A concrete step is selected by label and change, not by state pair alone.
  assertEquals(classify("hidden", turns), {
    weak: false,
    strong: false,
    abstractWeak: false,
  });
});
