// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

/** C4 finite diagnostic. No transition closure or K7PL type checker. */
import { assert, assertEquals } from "./assert.ts";

const names = [0, 1, 2];
const substitutions = names.flatMap((a) =>
  names.flatMap((b) => names.map((z) => [a, b, z]))
);
type Renaming = number[];

// [a=b](u)(u z | output(u,z)) has a private reaction only after the
// guard opens. The subject is fresh for all free names. Table 1, §2.2
// of Laneve and Victor uses the identity fusion for equal payloads.
function reaction([a, b, z]: Renaming) {
  const u = Symbol("private");
  const offers = a === b
    ? [{ subject: u, send: false, value: z }, {
      subject: u,
      send: true,
      value: z,
    }]
    : [];
  return offers.some((input) =>
    !input.send &&
    offers.some((out) =>
      out.send && out.subject === input.subject && out.value === input.value
    )
  );
}

Deno.test("a collision exposes a strong step unmatched by inaction", () => {
  const permutations = substitutions.filter((s) =>
    new Set(s).size === names.length
  );
  assertEquals(permutations.length, 6);
  assert(!permutations.some(reaction));
  assertEquals(substitutions.filter(reaction).length, 9);
  assert(!reaction([0, 1, 2]));
  assert(reaction([1, 1, 2]));
});

// Pair i on the left with i on the right before applying independent
// substitutions. Repeated pairs are permitted, conflicting pairs are not.
function isBijection(left: Renaming, right: Renaming) {
  const pairs = new Set(names.map((i) => JSON.stringify([left[i], right[i]])));
  return pairs.size === new Set(left).size &&
    pairs.size === new Set(right).size;
}

Deno.test("the induced correspondence needs matching equality classes", () => {
  let admissible = 0;
  for (const left of substitutions) {
    for (const right of substitutions) {
      const compatible = names.every((i) =>
        names.every((j) => (left[i] === left[j]) === (right[i] === right[j]))
      );
      assertEquals(isBijection(left, right), compatible);
      if (compatible) {
        admissible++;
        assertEquals(reaction(left), reaction(right));
      }
    }
  }
  assertEquals(admissible, 153);
  assert(!isBijection([0, 0, 2], [0, 1, 2]));
  assert(!isBijection([0, 1, 2], [0, 0, 2]));
  assert(isBijection([0, 0, 2], [1, 1, 0]));
});

// Illustrative side conditions on each quotient class. A linear endpoint
// has one use in this example. This is not a rule for endpoint delegation.
function checkClasses(map: Renaming, sorts: string[], uses: number[]) {
  return [...new Set(map)].map((rep) => {
    const block = names.filter((i) => map[i] === rep);
    return {
      oneSort: new Set(block.map((i) => sorts[i])).size === 1,
      demand: block.reduce((sum, i) => sum + uses[i], 0),
    };
  });
}
Deno.test("even a common quotient can lose a sort or combine two owners' demands", () => {
  const left = [0, 0, 2], right = [1, 1, 0];
  assert(isBijection(left, right));
  assertEquals(checkClasses(left, ["link", "time", "link"], [1, 0, 1])[0], {
    oneSort: false,
    demand: 1,
  });
  assertEquals(checkClasses(left, ["link", "link", "link"], [1, 1, 1])[0], {
    oneSort: true,
    demand: 2,
  });
  assertEquals(checkClasses(left, ["link", "link", "link"], [1, 0, 1])[0], {
    oneSort: true,
    demand: 1,
  });
});
