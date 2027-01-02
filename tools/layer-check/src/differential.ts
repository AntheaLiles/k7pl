// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import type { Reading } from "./kast.ts";
import { tokensOf } from "./lexical.ts";

export interface Observation {
  tree: string[][] | null;
  stream: string[][];
  atoms: string[][];
  value: string | null;
}

export function compare(label: string, lean: unknown, k: unknown): void {
  if (JSON.stringify(lean) !== JSON.stringify(k)) {
    throw new Error(`${label}: Lean=${JSON.stringify(lean)} K=${JSON.stringify(k)}`);
  }
}

export function reports(reading: Reading, located: boolean): string[][] | null {
  if (reading.kind === "unreadable") {
    if (!located && reading.failure === "parse") return null;
    throw new Error(reading.detail);
  }
  return reading.refusals.map(({ code, message, site }) => {
    if (!located) return [code, message];
    if (!site) throw new Error(`unlocated K refusal: ${code}`);
    return [code, message, site];
  });
}

async function run(command: string, args: string[]): Promise<string> {
  const output = await new Deno.Command(command, { args }).output();
  const decode = (bytes: Uint8Array) => new TextDecoder().decode(bytes);
  if (!output.success) throw new Error(`${command}: ${decode(output.stderr)}`);
  return decode(output.stdout);
}

export async function observations(paths: string[]): Promise<Observation[]> {
  if (!paths.length) throw new Error("empty differential corpus");
  const lines = (await run(".lake/build/bin/migrationOracle", paths)).trimEnd().split("\n");
  compare("observation count", lines.length, paths.length);
  return lines.map((line) => JSON.parse(line));
}

interface Term {
  node?: string;
  label?: { name?: string };
  args?: Term[];
  items?: Term[];
}

/** Select the sole computation, excluding K's sibling generatedCounter cell. */
export function computation(doc: { term?: Term }): Term {
  const top = doc.term;
  if (top?.node !== "KApply" || top.label?.name !== "<generatedTop>") {
    throw new Error("expected K generated configuration");
  }
  const cells = top.args?.filter((t) => t.node === "KApply" && t.label?.name === "<k>");
  if (cells?.length !== 1 || cells[0].args?.length !== 1) {
    throw new Error("expected one computation cell");
  }
  const seq = cells[0].args[0];
  if (seq.node !== "KSequence" || seq.items?.length !== 1) {
    throw new Error("expected a single residual computation");
  }
  return seq.items[0];
}

export async function lexemes(root: string, krun: string, scratch: string): Promise<void> {
  const source = await Deno.readTextFile(`${root}/src/k/.build/generated/example-results.json`);
  const cases = new Map<string, string>(Object.entries(JSON.parse(source)));
  const dir = `${root}/tests/examples`;
  const files = [...Deno.readDirSync(dir)].filter((e) => e.isFile && e.name.endsWith(".k7"));
  if (!files.length) throw new Error("empty example corpus");
  compare("example inventory", [...cases.keys()].sort(), files.map((e) => e.name).sort());
  const paths = [...cases.keys()].map((name) => `${dir}/${name}`);
  const probes = [
    ["(< 2 1)", "false"],
    ["(select true 7 (+ false 1))", "7"],
    ["(select false (+ true 1) 8)", "8"],
    ["(+ 9223372036854775807 1)", "9223372036854775808"],
    ["(+ true 1)", "stuck"],
  ];
  for (const [source, expected] of probes) {
    const path = `${scratch}/probe-${paths.length}.k7`;
    await Deno.writeTextFile(path, source + "\n");
    paths.push(path);
    cases.set(source, expected);
  }
  const lean = await observations(paths);
  for (const [i, [label, expected]] of [...cases].entries()) {
    const args = ["--definition", `${root}/src/k/.build/kompiled`, "--output", "json", paths[i]];
    const raw = await run(krun, args);
    const term = computation(JSON.parse(raw));
    const tokens = tokensOf(term);
    compare(label, lean[i].value, expected);
    if (expected === "stuck") {
      compare(label, term.label?.name, "k7Add");
      compare(label, tokens.map((t) => t.token), ["true", "1"]);
    } else {
      const sort = expected === "false" || expected === "true" ? "Bool" : "Int";
      compare(label, [[sort, expected]], tokens.map((t) => [t.sort, t.token]));
    }
    console.log(`PASS K/Lean ${label} => ${expected}`);
  }
}
