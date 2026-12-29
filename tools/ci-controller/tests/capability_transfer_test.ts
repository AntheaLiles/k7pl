// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { fixture } from "../../modal/capability_transfer.ts";
import { assert, assertEquals } from "./assert.ts";

const read = (path: string) =>
  Deno.readTextFileSync(new URL("../../../models/" + path, import.meta.url));
const source = read("K7PLMemoryCapabilities.tla");
const config = read("TLA07-CapabilityLifetime.cfg");

Deno.test("write mutants change only the action, keeping the registered oracle", () => {
  assertEquals(fixture(source, config, "original"), { model: source, config });
  const [head, tail] = source.split("WriteCell(c, cell, fibre) ==");
  for (const variant of ["wrong-cell", "former-owner"] as const) {
    const f = fixture(source, config, variant);
    assertEquals(f.config, config);
    assert(f.model.startsWith(head));
    assert(f.model.endsWith(tail.slice(tail.indexOf("Next =="))));
    assertEquals(
      f.model.split("\n").filter((line, i) => line !== source.split("\n")[i])
        .length,
      1,
    );
  }
  const witness = fixture(source, config, "handoff");
  assert(witness.config.startsWith(config));
  assert(witness.model.includes("ENABLED WriteCell(c, cell, owners[c])"));
});

Deno.test("capability probe rejects ambiguous guards or a missing oracle", () => {
  for (
    const [model, profile] of [[source + source, config], [source, ""], [
      "",
      config,
    ]]
  ) {
    let rejected = false;
    try {
      fixture(model, profile, "former-owner");
    } catch (e) {
      rejected = e instanceof Error && e.message.startsWith("Missing");
    }
    assert(rejected);
  }
});
