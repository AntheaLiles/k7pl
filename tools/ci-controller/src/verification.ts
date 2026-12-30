// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

const rules: Record<string, string[]> = {
  quick: ["docs_links", "spec_check", "tracking_views"],
  impl: ["lean_build"],
  "lake-check": ["lean_build", "spec_build"],
  "proofs-workspace": ["lean_build", "axiom_audit"],
  "python-tests": ["python_tests"],
  "tikz-assets": ["spec_build"],
  spec: ["spec_build"],
  "spec-pdf": ["spec_build"],
  "veil-models": ["veil_models"],
};

export function failures(
  flags: Record<string, unknown>,
  jobs: Record<string, { result: string }>,
): string[] {
  const errors = [];
  for (const key of ["full", ...new Set(Object.values(rules).flat())]) {
    if (typeof flags[key] !== "boolean") errors.push("invalid flag " + key);
  }
  for (const name of Object.keys(jobs)) {
    if (!Object.hasOwn(rules, name)) errors.push("unexpected job " + name);
  }
  for (const [name, keys] of Object.entries(rules)) {
    const required = flags.full || keys.some((key) => flags[key]);
    const result = jobs[name]?.result;
    if (result === "success" || (!required && result === "skipped")) continue;
    errors.push(name + "=" + result);
  }
  return errors;
}

if (import.meta.main) {
  const flags = JSON.parse(Deno.env.get("FLAGS") ?? "{}");
  const jobs = JSON.parse(Deno.env.get("JOBS") ?? "{}");
  const errors = failures(flags, jobs);
  if (errors.length) throw new Error(errors.join(", "));
}
