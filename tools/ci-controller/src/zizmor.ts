// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

export function findings(doc: unknown): string[] {
  if (
    !doc || typeof doc !== "object" || !("runs" in doc) ||
    !Array.isArray(doc.runs) || doc.runs.length === 0
  ) throw new Error("Missing SARIF runs");
  const messages: string[] = [];
  for (const run of doc.runs) {
    if (!Array.isArray(run?.results)) throw new Error("Missing SARIF results");
    for (const result of run.results) {
      const loc = result.locations?.[0]?.physicalLocation;
      const uri = loc?.artifactLocation?.uri ?? "?";
      const line = loc?.region?.startLine ?? "?";
      messages.push(JSON.stringify([result.ruleId ?? "?", uri, line]));
    }
  }
  return messages;
}

if (import.meta.main) {
  const file = Deno.args[0];
  if (!file) throw new Error("Missing report");
  const results = findings(JSON.parse(Deno.readTextFileSync(file)));
  for (const result of results) console.log(result);
  if (results.length) throw new Error(`zizmor: ${results.length} finding(s)`);
  console.log("zizmor reported no finding.");
}
