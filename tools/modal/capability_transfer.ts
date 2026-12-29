// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

/** C4 differential experiment on copies of the registered lifetime profile.
 * Keep the original Next, constants and invariants. Test enabled writes,
 * including idempotent ones that would not change the writtenCells set. */
const root = new URL("../../", import.meta.url);
const moduleName = "K7PLMemoryCapabilities";
type Variant = "original" | "former-owner" | "wrong-cell" | "handoff";
function replaceOnce(source: string, from: string, to: string) {
  if (source.split(from).length !== 2) {
    throw new Error("Missing or ambiguous source anchor: " + from);
  }
  return source.replace(from, () => to);
}
export function fixture(source: string, config: string, variant: Variant) {
  if (!config.split(/\r?\n/).includes("INVARIANT AuthorizedWrite")) {
    throw new Error("Missing registered check");
  }
  let model = source;
  if (variant === "former-owner") {
    model = replaceOnce(
      model,
      "/\\ owners[c] = fibre",
      "/\\ (owners[c] = fibre \\/ OwnerOf(c) = fibre)",
    );
  }
  if (variant === "wrong-cell") {
    model = replaceOnce(
      model,
      "/\\ cell \\in CapCells(c)\n        /\\ writtenCells'",
      "/\\ cell \\in Cells\n        /\\ writtenCells'",
    );
  }
  if (variant === "handoff") {
    model = replaceOnce(
      model,
      "Next ==",
      String.raw`
NoHandoffWitness ==
    ~(\E c \in validCapabilities :
        /\ owners[c] # OwnerOf(c)
        /\ \E cell \in CapCells(c) : ENABLED WriteCell(c, cell, owners[c]))
Next ==`,
    );
    config += "\nINVARIANT NoHandoffWitness\n";
  }
  return { model, config };
}

async function verifiedJar(path: string) {
  const inventory = await Deno.readTextFile(
    new URL(".github/ci/components.yaml", root),
  );
  const pin = inventory.match(
    /^ {2}- id: tlc\n(?: {4}.*\n)*? {4}sha256: ([0-9a-f]{64})$/m,
  )?.[1];
  const bytes = await Deno.readFile(path);
  if (
    !pin ||
    new Uint8Array(await crypto.subtle.digest("SHA-256", bytes)).toHex() !== pin
  ) {
    throw new Error("TLC digest mismatch or missing component pin");
  }
  return bytes;
}
async function run() {
  if (Deno.args.length !== 1) {
    throw new Error("Expected a path to the pinned tla2tools.jar");
  }
  const jar = await verifiedJar(Deno.args[0]);
  const source = await Deno.readTextFile(
    new URL("models/" + moduleName + ".tla", root),
  );
  const config = await Deno.readTextFile(
    new URL("models/TLA07-CapabilityLifetime.cfg", root),
  );
  for (
    const variant of [
      "original",
      "former-owner",
      "wrong-cell",
      "handoff",
    ] as const
  ) {
    const dir = await Deno.makeTempDir();
    try {
      const f = fixture(source, config, variant);
      await Deno.writeFile(dir + "/tlc.jar", jar);
      await Deno.writeTextFile(dir + "/" + moduleName + ".tla", f.model);
      await Deno.writeTextFile(dir + "/run.cfg", f.config);
      const result = await new Deno.Command("java", {
        cwd: dir,
        args: [
          "-cp",
          "tlc.jar",
          "tlc2.TLC",
          "-workers",
          "1",
          "-config",
          "run.cfg",
          moduleName,
        ],
        stderr: "piped",
        stdout: "piped",
      }).output();
      const log = new TextDecoder().decode(result.stdout) + "\n" +
        new TextDecoder().decode(result.stderr);
      const violation = variant !== "original";
      const expected = variant === "handoff"
        ? "NoHandoffWitness"
        : "AuthorizedWrite";
      const ok = violation
        ? result.code === 12 &&
          log.includes("Invariant " + expected + " is violated.") &&
          (variant === "wrong-cell" || log.includes("<TransferCapability"))
        : result.success &&
          log.includes("Model checking completed. No error has been found.");
      if (!ok) throw new Error(variant + " exit " + result.code + "\n" + log);
      const states = log.match(/[\d,]+ distinct states found/)?.[0];
      console.log(variant, violation ? "violation reproduced" : "pass", states);
      if (violation) {
        console.log(
          log.split("\n").filter((l) => l.startsWith("State ")).join("\n"),
        );
      }
    } finally {
      await Deno.remove(dir, { recursive: true });
    }
  }
}
if (import.meta.main) await run();
