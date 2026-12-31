// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { computation, type KNode as Term, type Reading } from "./kast.ts";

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

interface Residual {
  label: string;
  operands: string[];
}

function literal(term: Term): [string, string] {
  if (term.node !== "KToken" || !term.sort?.name || term.token === undefined) {
    throw new Error(`expected a literal, got ${JSON.stringify(term)}`);
  }
  return [term.sort.name, term.token];
}

function expectedLiteral(value: string): [string, string] {
  return [value === "false" || value === "true" ? "Bool" : "Int", value];
}

/** Match the root and its immediate arguments, including sorts on stuck terms. */
export function checkResult(label: string, term: Term, expected: string | Residual): void {
  if (typeof expected === "string") {
    compare(label, expectedLiteral(expected), literal(term));
  } else {
    compare(label, ["KApply", expected.label], [term.node, term.label?.name]);
    compare(label, expected.operands.map(expectedLiteral), term.args?.map(literal));
  }
}

export async function lexemes(root: string, krun: string, scratch: string): Promise<void> {
  const source = await Deno.readTextFile(`${root}/src/k/.build/generated/example-results.json`);
  const cases = new Map<string, string | Residual>(Object.entries(JSON.parse(source)));
  const dir = `${root}/tests/examples`;
  const files = [...Deno.readDirSync(dir)].filter((e) => e.isFile && e.name.endsWith(".k7"));
  if (!files.length) throw new Error("empty example corpus");
  compare("example inventory", [...cases.keys()].sort(), files.map((e) => e.name).sort());
  const paths = [...cases.keys()].map((name) => `${dir}/${name}`);
  const probes: [string, string | Residual][] = [
    ["(< 2 1)", "false"],
    ["(select true 7 (+ false 1))", "7"],
    ["(select false (+ true 1) 8)", "8"],
    ["(+ 9223372036854775807 1)", "9223372036854775808"],
    ["(+ -9223372036854775808 -1)", "-9223372036854775809"],
    ["(< -9223372036854775809 -9223372036854775808)", "true"],
    ["(< (+ 1 2) (+ 4 -1))", "false"],
    ["(+ (+ 1 2) (+ 4 -1))", "6"],
    ["(+ true 1)", { label: "k7Add", operands: ["true", "1"] }],
    ["(+ true (+ 1 2))", { label: "k7Add", operands: ["true", "3"] }],
    ["(< (+ 1 2) false)", { label: "k7Lt", operands: ["3", "false"] }],
    ["(select 1 2 3)", { label: "k7Select", operands: ["1", "2", "3"] }],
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
    const value = typeof expected === "string" ? expected : "stuck";
    compare(label, lean[i].value, value);
    checkResult(label, term, expected);
    console.log(`PASS K/Lean ${label} => ${value}`);
  }
}
