// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
// SPDX-License-Identifier: CECILL-2.1

import { assert, assertEquals } from "./assert.ts";

// Original sequential comparison, not a K7PL evaluator or a type checker.
// One counter per dynamic capture, shared by every alias in the clause.
type Limit = "upper" | "exact";
type Capture = "persistent" | "affine" | "linear";
type Outcome = { value: number } | "exhausted" | "closed" | "failed";
type Resume = (argument: number) => Outcome;

function handle(
  grade: number,
  limit: Limit,
  capture: Capture,
  continuation: (argument: number) => number,
  clause: (resume: Resume) => void,
) {
  if (!Number.isSafeInteger(grade) || grade < 0) throw new RangeError();
  if (capture !== "persistent" && grade > 1) return "copy";
  if (capture === "linear" && (grade !== 1 || limit !== "exact")) {
    return "discard";
  }
  let left = grade;
  let closed = false;
  let failed = false;
  const resume: Resume = (x) => {
    if (closed) return "closed";
    if (left === 0) return "exhausted";
    left--;
    try {
      return { value: continuation(x) };
    } catch {
      failed = true;
      return "failed";
    }
  };
  try {
    clause(resume);
  } finally {
    closed = true;
  }
  // An exhausted request does not execute. Failure spends a use, not a successful return.
  return { left, complete: !failed && (limit === "upper" || left === 0) };
}

const succ = (x: number) => x + 1;

Deno.test("upper and exact differ below the grade and reject the next call through an alias", () => {
  for (const limit of ["upper", "exact"] as const) {
    for (let grade = 0; grade <= 8; grade++) {
      for (let attempts = 0; attempts <= grade + 2; attempts++) {
        const log: number[] = [];
        const result = handle(grade, limit, "persistent", (x) => {
          log.push(x);
          return succ(x);
        }, (resume) => {
          const alias = resume;
          for (let i = 0; i < attempts; i++) {
            const call = i % 2 === 0 ? alias : resume;
            assertEquals(call(i), i < grade ? { value: i + 1 } : "exhausted");
          }
        });
        const spent = Math.min(grade, attempts);
        assertEquals(log, Array.from({ length: spent }, (_, i) => i));
        assertEquals(result, {
          left: grade - spent,
          complete: limit === "upper" || spent === grade,
        });
      }
    }
  }
});

Deno.test("two resumptions of successor vs two fresh one-shot captures", () => {
  // Arithmetic instance of reset (succ (shift k. k 2 + k 3)).
  function sum(grade: number) {
    let output: number | undefined;
    handle(grade, "upper", "persistent", succ, (k) => {
      const a = k(2), b = k(3);
      if (typeof a === "object" && typeof b === "object") {
        output = a.value + b.value;
      }
    });
    return output;
  }
  assertEquals(sum(2), 7);
  assert(sum(1) === undefined);
  const once: Outcome[] = [];
  for (const x of [2, 3]) {
    handle(1, "exact", "linear", succ, (k) => once.push(k(x)));
  }
  assertEquals(once, [{ value: 3 }, { value: 4 }]);

  // Deliberately outside handle: the mutable cell is not persistent.
  function allocate() {
    let cell = 0;
    return () => ++cell;
  }
  const shared = allocate();
  assertEquals([shared(), shared()], [1, 2]);
  assertEquals([allocate()(), allocate()()], [1, 1]);
});

Deno.test("an upper bound permits discard, a linear capture needs an exact use", () => {
  const skip = () => {};
  assertEquals(handle(1, "upper", "affine", succ, skip), {
    left: 1,
    complete: true,
  });
  assertEquals(handle(1, "upper", "linear", succ, skip), "discard");
  assertEquals(handle(0, "exact", "linear", succ, skip), "discard");
  assertEquals(handle(1, "exact", "linear", succ, skip), {
    left: 1,
    complete: false,
  });
  assertEquals(handle(1, "exact", "linear", succ, (k) => k(5)), {
    left: 0,
    complete: true,
  });
  for (const mode of ["affine", "linear"] as const) {
    assertEquals(handle(2, "exact", mode, succ, skip), "copy");
  }
});

Deno.test("charge before reentry, close on exit and retain the debit on failure", () => {
  let saved: Resume = () => {
    throw new Error("not installed");
  };
  const calls: Outcome[] = [];
  const result = handle(1, "exact", "linear", (x) => {
    calls.push(saved(x));
    throw new Error("after debit");
  }, (k) => {
    saved = k;
    calls.push(k(1), k(2));
  });
  assertEquals(calls, ["exhausted", "failed", "exhausted"]);
  assertEquals(result, { left: 0, complete: false });
  assertEquals(saved(3), "closed");
  handle(2, "upper", "persistent", succ, (k) => {
    saved = k;
  });
  assertEquals(saved(4), "closed");
});

Deno.test("fresh control after a lost acknowledgement: replay, unique ids and collisions", () => {
  // The key and payload are separate. A single atomic append is assumed here.
  function run(policy: "append" | "payload" | "key", loseKeys = false) {
    const journal: number[] = [];
    const seen = new Set<number>();
    for (const [id, crash] of [[7, true], [7, false], [8, false]] as const) {
      const result = handle(1, "exact", "linear", (key) => {
        const payload = 42;
        if (
          policy === "append" ||
          (policy === "key" ? !seen.has(key) : !journal.includes(payload))
        ) {
          journal.push(payload);
          seen.add(key);
        }
        if (crash) throw new Error("lost acknowledgement");
        return key;
      }, (k) => {
        k(id);
      });
      assertEquals(result, { left: 0, complete: !crash });
      if (crash && loseKeys) seen.clear();
    }
    return journal;
  }
  assertEquals(run("append"), [42, 42, 42]);
  assertEquals(run("payload"), [42]);
  assertEquals(run("key"), [42, 42]);
  assertEquals(run("key", true), [42, 42, 42]);
});
