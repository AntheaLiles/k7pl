// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

const root = new URL("../../../", import.meta.url);
const read = (file: string) => Deno.readTextFileSync(new URL(file, root));

// Follow the manuscript's actual include graph, not every Lean file in the tree.
// This source check covers the current literal roles, not arbitrary Verso macros.
function citations(load: (file: string) => string) {
  const keys = new Set<string>();
  const seen = new Set<string>();
  function visit(name: string) {
    if (seen.has(name)) return;
    seen.add(name);
    const source = load("spec/" + name.replaceAll(".", "/") + ".lean");
    const start = source.search(/^#doc\s/m);
    assert(start >= 0, name);
    let fence = 0;
    for (const line of source.slice(start).split("\n")) {
      const ticks = line.match(/^\s*(`{3,})/)?.[1].length;
      if (ticks) {
        if (!fence) fence = ticks;
        else if (ticks >= fence) fence = 0;
        continue;
      }
      if (fence || /^\s*--/.test(line)) continue;
      const include = line.match(
        /^\s*\{include\s+\d+\s+(Spec(?:\.\w+)+)\}\s*$/,
      );
      if (include) visit(include[1]);
      const prose = line.replace(/`[^`]*`/g, "");
      for (const match of prose.matchAll(/\{cite\s+"([^"]+)"\}\[\]/g)) {
        for (const key of match[1].split(",")) keys.add(key.trim());
      }
    }
  }
  visit("Spec");
  return keys;
}

Deno.test("citation audit follows includes, grouped keys and skips examples", () => {
  const files: Record<string, string> = {
    "spec/Spec.lean":
      '#doc Manual\n{include 0 Spec.Body}\n```\n{cite "fake"}[]\n```',
    "spec/Spec/Body.lean": '#doc Manual\n{cite "a, b"}[] and `{cite "fake"}[]`',
    "spec/Spec/Dead.lean": '#doc Manual\n{cite "missing"}[]',
  };
  assertEquals([...citations((file) => files[file])], ["a", "b"]);
});

Deno.test("every current bibliography exception is necessary, dated and explained", () => {
  const entries = new Set(
    Object.keys(JSON.parse(read("wiki/references.json")).entries),
  );
  const decisions = JSON.parse(read("wiki/bibliography-decisions.json"))
    .maintenues_sans_citation;
  const cited = citations(read);
  assert(cited.size > 0);
  assertEquals([...cited].filter((key) => !entries.has(key)), []);
  assertEquals(
    [...entries].filter((key) => !cited.has(key)).sort(),
    Object.keys(decisions).sort(),
  );
  for (const key of Object.keys(decisions)) {
    const { depuis, motif, revoir_a } = decisions[key];
    assert(
      /^\d{4}-\d{2}-\d{2}$/.test(depuis) && motif.trim() && revoir_a.trim(),
      key,
    );
  }
  console.log({
    entries: entries.size,
    cited: cited.size,
    exceptions: Object.keys(decisions).length,
  });
});
