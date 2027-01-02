// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

const packages = [
  "leanprover-community/mathlib4",
  "leanprover/cslib",
  "leanprover/verso",
];

export function pins(
  root: string,
  formal: string,
  version: string,
  revision: string,
) {
  if (!/^v\d+\.\d+\.\d+$/.test(version)) throw new Error("invalid Lean");
  if (!/^[a-f0-9]{40}$/.test(revision)) throw new Error("invalid Blueprint");
  for (const pkg of packages) {
    const prefix = '  "https://github.com/' + pkg + '" @ "';
    const lines = root.split("\n");
    const rows = lines.filter((s) => s.startsWith(prefix));
    const valid = /^v\d+\.\d+\.\d+"$/;
    if (rows.length !== 1 || !valid.test(rows[0].slice(prefix.length))) {
      throw new Error("expected one version for " + pkg);
    }
    root = lines.map((s) => s === rows[0] ? prefix + version + '"' : s)
      .join("\n");
  }
  const key = 'require VersoBlueprint from git "';
  const base = key + 'https://github.com/leanprover/verso-blueprint"@"';
  const lines = formal.split("\n");
  const rows = lines.filter((s) => s.startsWith(key));
  if (
    rows.length !== 1 || !rows[0].startsWith(base) ||
    !/^[a-f0-9]{40}"$/.test(rows[0].slice(base.length))
  ) throw new Error("expected one immutable Blueprint pin");
  formal = lines.map((s) => s === rows[0] ? base + revision + '"' : s)
    .join("\n");
  return { root, formal };
}

if (import.meta.main) {
  const [version, revision] = Deno.args;
  const root = "lakefile.lean";
  const chain = "spec/formal-chain/lakefile.lean";
  const next = pins(
    Deno.readTextFileSync(root),
    Deno.readTextFileSync(chain),
    version,
    revision,
  );
  Deno.writeTextFileSync(root, next.root);
  Deno.writeTextFileSync(chain, next.formal);
  for (const dir of ["", "proofs/", "spec/formal-chain/"]) {
    const toolchain = "leanprover/lean4:" + version + "\n";
    Deno.writeTextFileSync(dir + "lean-toolchain", toolchain);
  }
}
