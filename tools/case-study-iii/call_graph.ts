// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { closure, type Edge } from "./reachability.ts";

// Project a CPython trace --trackcalls report onto named checker functions.
// Exclude generated comprehensions, module initialisers and external callers.
// Presence of an edge records at least one call, not call frequency.
export function graph(report: string) {
  const pairs = new Set<string>();
  const names = new Set<string>();
  const local =
    /^(?:check_spec|[A-Za-z_]\w*)\.(?:[A-Za-z_]\w*\.)*[A-Za-z_]\w*$/;
  const modules = new Set(["check_spec"]);
  for (const match of report.matchAll(/scripts\/spec_checks\/(\w+)\.py/g)) {
    modules.add(match[1]);
  }
  for (const line of report.split(/\r?\n/)) {
    const parts = line.trim().split(" -> ");
    if (
      parts.length !== 2 ||
      !parts.every((p) => local.test(p) && modules.has(p.split(".")[0]))
    ) continue;
    names.add(parts[0]);
    names.add(parts[1]);
    pairs.add(parts.join(" "));
  }
  const vertices = [...names].sort();
  if (!vertices.includes("check_spec.main") || !pairs.size) {
    throw new Error("no checker graph");
  }
  const index = new Map(vertices.map((name, i) => [name, i]));
  const edges: Edge[] = [...pairs].sort().map((p) => {
    const [a, b] = p.split(" ");
    return [index.get(a)!, index.get(b)!];
  });
  return { vertices, edges };
}
if (import.meta.main) {
  const { vertices, edges } = graph(await Deno.readTextFile(Deno.args[0]));
  const n = vertices.length;
  // Compare every run to an independent positive-path traversal.
  if (n > 1024) throw new RangeError("vertex count");
  const out = Array.from({ length: n }, () => [] as number[]);
  for (const [a, b] of edges) out[a].push(b);
  const expected = new Set<number>();
  for (let i = 0; i < n; i++) {
    const todo = new Set(out[i]);
    for (const j of todo) {
      expected.add(i * n + j);
      for (const k of out[j]) todo.add(k);
    }
  }
  const bytes = new TextEncoder().encode(JSON.stringify({ vertices, edges }));
  const digest = new Uint8Array(await crypto.subtle.digest("SHA-256", bytes));
  console.log(digest.toHex());
  for (const mode of ["naive", "delta"] as const) {
    for (const encoding of ["range", "rows"] as const) {
      const { source, target, ...result } = closure(
        n,
        edges,
        mode,
        "view",
        encoding,
      );
      const actual = new Set(source.map((v, i) => v * n + target[i]));
      if (
        source.length !== expected.size || actual.size !== expected.size ||
        !actual.isSubsetOf(expected)
      ) {
        throw new Error("positive reachability differs");
      }
      console.log(
        JSON.stringify({
          n,
          edges: edges.length,
          mode,
          encoding,
          facts: source.length,
          ...result,
        }),
      );
    }
  }
}
