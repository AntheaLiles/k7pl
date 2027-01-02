// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

/**
 * security.yaml runs both on its own (weekly, by hand) and called by ci.yaml.
 * Code Scanning names an analysis after the calling workflow unless the
 * upload states a category, so an upload without one creates a configuration
 * on main that no pull request can match ("1 configuration not found").
 */

import { assert, assertEquals } from "./assert.ts";

const SECURITY = new URL(
  "../../../.github/workflows/security.yaml",
  import.meta.url,
).pathname;

/** The steps and reusable-workflow calls of a workflow that upload SARIF without a fixed category. */
function uploadsWithoutCategory(workflow: string): string[] {
  const found: string[] = [];
  const lines = workflow.split("\n");
  lines.forEach((line, index) => {
    const uses = line.match(/^(\s*)(?:- )?uses: (\S+)/);
    if (uses === null) return;
    const action = uses[2];
    // The block that holds `uses`: up to the next step or job.
    const rest = lines.slice(index + 1);
    const end = rest.findIndex((next) =>
      /^\s*- /.test(next) || /^ {2}\S/.test(next)
    );
    const block = (end === -1 ? rest : rest.slice(0, end)).join("\n");
    if (action.startsWith("github/codeql-action/upload-sarif@")) {
      if (!/^\s+category: [\w-]+\s*$/m.test(block)) found.push(action);
    } else if (action.includes("osv-scanner-reusable")) {
      // It uploads by default and has no category input.
      if (!/^\s+upload-sarif: false\s*$/m.test(block)) found.push(action);
    }
  });
  return found;
}

Deno.test("every SARIF upload of security.yaml has a category that does not depend on the caller", async () => {
  const workflow = await Deno.readTextFile(SECURITY);
  assertEquals(uploadsWithoutCategory(workflow), []);
  assert(
    /^\s+category: osv-scanner$/m.test(workflow),
    "the OSV results are no longer uploaded to Code Scanning",
  );
});

Deno.test("an upload without a category, or left to the OSV reusable workflow, is reported", () => {
  const osv =
    "google/osv-scanner-action/.github/workflows/osv-scanner-reusable.yml@0";
  const upload = "github/codeql-action/upload-sarif@0";
  const calls = (value: string) =>
    `jobs:\n  a:\n    uses: ${osv}\n    with:\n      upload-sarif: ${value}\n  b:\n`;
  assertEquals(uploadsWithoutCategory(calls("true")), [osv]);
  assertEquals(uploadsWithoutCategory(calls("false")), []);
  assertEquals(
    uploadsWithoutCategory(
      `      - uses: ${upload}\n        with:\n          sarif_file: r\n      - run: x\n        category: y\n`,
    ),
    [upload],
  );
});
