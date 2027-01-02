// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

/** A new commit on a pull request cancels the CI run in progress, for every job but the verdict. */

import { assert, assertEquals } from "./assert.ts";

const WORKFLOWS =
  new URL("../../../.github/workflows/", import.meta.url).pathname;

/** The jobs whose own condition is always(): GitHub keeps them running in a cancelled run. */
function uncancellableJobs(workflow: string): string[] {
  const found: string[] = [];
  let job = "";
  for (const line of workflow.split("\n")) {
    job = line.match(/^ {2}([\w-]+):\s*$/)?.[1] ?? job;
    if (/^ {4}if:.*\balways\(\)/.test(line)) found.push(job);
  }
  return found;
}

Deno.test("a pull request run is cancellable, except for short verdict jobs", async () => {
  const ci = await Deno.readTextFile(`${WORKFLOWS}ci.yaml`);
  assert(
    ci.includes(
      "\n  cancel-in-progress: ${{ github.event_name == 'pull_request' }}\n",
    ),
    "ci.yaml does not cancel superseded pull request runs",
  );
  const called = [...ci.matchAll(/uses: \.\/\.github\/workflows\/(\S+)/g)]
    .map((match) => match[1]);
  assert(called.length > 0, "ci.yaml calls no workflow");
  const found: string[] = [];
  for (const file of new Set(["ci.yaml", ...called])) {
    const text = await Deno.readTextFile(WORKFLOWS + file);
    found.push(...uncancellableJobs(text).map((job) => `${file}:${job}`));
  }
  assertEquals(found.sort(), [
    "ci.yaml:ci-ok", // verdict, in seconds, whatever happened before
    "ci.yaml:deploy-pages", // push to main only, never cancelled
    "security.yaml:osv-guard", // verdict
    "verify.yaml:verification-result", // verdict
  ]);
});
