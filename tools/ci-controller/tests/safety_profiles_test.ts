// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";
import {
  safetyFamilies,
  safetyInputs,
  safetyOutcomes,
  witness,
} from "../src/safety_profiles.ts";
import { tlcResult } from "../src/model_evidence.ts";

function rejects(action: () => unknown) {
  let failed = false;
  try {
    action();
  } catch {
    failed = true;
  }
  assert(failed);
}

Deno.test("seven bounded safety configurations agree with the checkout", () => {
  const root = new URL("../../../models/", import.meta.url);
  const read = (file: string) => {
    const path = file.endsWith(".lean") ? "veil/" + file : file;
    return Deno.readTextFileSync(new URL(path, root));
  };
  let total = 0;
  for (const f of safetyFamilies) {
    total += safetyInputs(f, read).length;
    const mutate = (p: string) => read(p).replace("FALSE", "TRUE");
    rejects(() => safetyInputs(f, mutate));
    const trust = (p: string) => read(p).replace("trust false", "trust true");
    rejects(() => safetyInputs(f, trust));
    rejects(() => safetyOutcomes(f, "No violation (explored 33 states)"));
  }
  assertEquals(total, 7);
});

Deno.test("safety checks never silently discharge temporal obligations", () => {
  const pass = "Model checking completed. No error has been found.";
  const stats = "49 states generated, 33 distinct states found";
  const log = pass + "\n" + stats;
  assertEquals(tlcResult(log, undefined, false).distinct, 33);
  rejects(() => tlcResult(log));
  rejects(() => tlcResult(stats, undefined, false));
  const trace = [
    "State 1: <Initial predicate>",
    "State 2: <HandleEvent>",
    "State 3: <ApplyPatch>",
  ];
  rejects(() => witness(trace.join("\n"), false, "DOMWriteRequiresCapability"));
});
