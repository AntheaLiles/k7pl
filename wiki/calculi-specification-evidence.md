<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Calculi and K7PL claims under review

The [audit](calculi-foundations-evidence-audit.md) starts at the parent of the branch. The intermediate comparison used [28642b0](https://github.com/AntheaLiles/k7pl/commit/28642b085bec0e27dc5516b7c82b70fcbbc1ce9b). The [PR checklist](https://github.com/AntheaLiles/k7pl/pull/352) links each verification run to its commit. The [roadmap](calculi-foundations-roadmap.md) tracks the broader inventory. This matrix covers the claims examined in this pass.

## Claims, evidence and consequences

| Calculus and source | K7PL expectation and location | What the check establishes | What remains open |
| --- | --- | --- | --- |
| λ, simply typed products and CBPV. Church, Levy and Moggi as cited in C1/C3 | [C1](../spec/Spec/C1/GerminalAxiomatics.lean), [C3](../spec/Spec/C3/TypingRules.lean) and [C4](../spec/Spec/C4/OperationalSemantics.lean). Reuse at unrestricted usage, exact demand at application. | [ValueSubstitution](../proofs/Grades/ValueSubstitution.lean) instantiates [C2 commutation](../spec/Spec/C2/SixMetatheorySchemas.lean) for injective renaming of binder-free values. Collapsing two names breaks it. Substitution charges the argument once per occurrence. A returning β-redex and contractum have the same indices under the stated local composition and unit equations. | General capture avoidance, dependent indices, resource admissibility and preservation for arbitrary computations. Simple types are a comparison after erasure. |
| Modal μ and ν. [Kozen 1983](https://doi.org/10.1016/0304-3975(82)90125-6) | C1 distinguishes a protocol binder from modal recursion. [C3 grammar](../spec/Spec/C3/TypeGrammar.lean) has no direct recursive session binder. Discrete availability is separate from state predicates. | [FiniteModal](../proofs/Metatheory/FiniteModal.lean) proves uniqueness for each fixed terminal convention by induction on finite Boolean paths. Weak next gives invariance with conjunction. Strong next gives eventuality with disjunction. Reversing the conventions degenerates both tests. | The proof does not identify least and greatest fixed points on infinite or branching systems. C6 states action fairness. The runtime projection, alternation needs and type correspondence remain open. |
| Join and π. [Fournet and Gonthier, Theorem 2](https://doi.org/10.1145/237721.237805), [Ma and Maranget](https://doi.org/10.2168/LMCS-4(1:7)2008) | [C4 process calculus](../spec/Spec/C4/UnderlyingProcessCalculus.lean) and [system scale](../spec/Spec/C4/SystemScale.lean). Reproducible consumption of a matching tuple. | The comparison with asynchronous sum-free π uses weak output barbs. [ProcessBoundaries](../proofs/Metatheory/ProcessBoundaries.lean) proves a two-clause Boolean partition. With results 0 and 1 and tick 2, the same clause can consume (0,2) or (1,2), leaving different occurrences. The C4 listing instead gives two alternative single-message clauses. | A tuple selection policy, tie-breaking, cost and a refinement proof for physical withdrawal. The witness tests the abstract choice before any priority policy. |
| Sorted psi. [Borgström et al., §§2.3–2.5](https://doi.org/10.2168/LMCS-12(1:8)2016) | [C4 sort system](../spec/Spec/C4/MetalanguageSortSystem.lean). Protect the private effect channels while permitting translated uses. | The role counterexample and pointwise check below distinguish the borrowed predicates from a full instance. | No inherited bisimulation or congruence. |
| λ to π. [Milner 1992](https://www.pure.ed.ac.uk/ws/files/15366259/Functions_as_processes.pdf), [Gorla 2010](https://doi.org/10.1016/j.ic.2010.05.002) | C4 and [C6](../spec/Spec/C6/VerificationAndTestStrategies.lean). A reference interpreter must preserve relevant observations. | Documentary correction. Type preservation and one-way finite simulation have different conclusions. A target that can also diverge or produce a different observation can still match every source path. | The finite forward step remains conditional. Full interpreter fidelity and full abstraction are separate targets. Its finite-path statement requires composition modulo target congruence and preservation of the specified terminal observations. |
| Positive Datalog. [Bancilhon and Ramakrishnan 1986](https://pages.cs.wisc.edu/~anhai/courses/784-sp16/amateurRecursion.pdf) | C4 and [C7](../spec/Spec/C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean). Bound the space and convergence of one call-graph query. | [CallGraph](../proofs/Metatheory/CallGraph.lean) proves saturation, exact nonempty reachability and equality of one-step results with delta processing under the processed-facts invariant. | This is a descriptive case study. No new language construct, compiler support, stratified negation or provenance guarantee follows. |

## Translation criteria

| Gorla criterion | Status in K7PL | Missing evidence |
| --- | --- | --- |
| Compositionality | Partial clauses for return, let, tick and operation | Provide a target context per constructor and free-name set, including all binders and administrative forms. |
| Name invariance | Open. The value renaming lemma concerns only source syntax. | Define the name policy. Check equality up to renaming for injective substitutions and target equivalence for noninjective ones. Account for the private time channel. |
| Operational correspondence | Forward direction sketched. Reverse direction open. | Relate complete configurations and match both source steps and reachable target computations, allowing justified administrative paths. |
| Divergence reflection | Open | Exclude spurious infinite administrative execution or exhibit a counterexample. |
| Success sensitivity | Open | Define and compare reachability of distinguished success. A local return and global success can differ. |

These obligations are distinct from preserving typing and from both directions of full abstraction. The weak output congruence used in the join comparison cannot silently stand in for timed replay in C6.

## Sort obligations

| Obligation | Evidence class and status |
| --- | --- |
| Sort assignment and four compatibility predicates | Specified in C4. The Lean model copies the send and receive rows, parameterized by the level relation. It does not derive the sort assignment from translation. |
| Substitution and usage preorders | Counterexample checked. Given two operation labels at the same level, both predicates give identical incoming and outgoing roles. The sorts are distinct. Equality-based substitution rejects the pair. This refutes the claim that discrete substitution forces identity preorders. It does not refute the possibility of a psi instance. |
| Conjunctive input | Componentwise sort checks are preserved by sort equality. Simultaneous matching, repeated binders and capture avoidance remain open. |
| Equivariance, nominal support, assertion composition, entailment, pattern variables and matching | Open for the full target. Omitting explicit assertions in the language still requires an interpretation satisfying the framework's laws. |
| Atomic join and transfer | K7PL extensions. Provide a justified encoding or reprove the affected results before using congruence. |

## Finite call-graph experiment

The [Deno implementation](../tools/case-study-iii/reachability.ts) takes directed edges as a set. A fact (x,y) joins each base edge (y,z). The naïve loop scans all known facts. The delta loop scans only the previous additions. Both freeze the upper read index before writing. A single append-only pair table suffices, with a separate membership bitmap represented by one byte per pair. This refutes a need for two full physical copies in this algorithm. It does not establish a legal K7PL borrow, grade conversion or aliasing discipline.

| Synthetic graph on 32 vertices | Final pairs | Strict rounds after seeding | Scanned facts, naïve / delta | Join attempts, naïve / delta |
| --- | ---: | ---: | ---: | ---: |
| Chain 0 to 31 | 496 | 30 | 10416 / 496 | 9920 / 465 |
| Chain plus 31 to 0 | 1024 | 31 | 16896 / 1024 | 16896 / 1024 |
| Star from 0 to all others | 31 | 0 | 31 / 31 | 0 / 0 |

Counts include the final stability check. Each run reserves 9216 bytes for two 32-bit columns and the byte index, excluding adjacency lists, runtime overhead and input. These are deterministic operation counts, not latency, cache locality, total memory or coercion costs. The star shows why a strict saving cannot be claimed for every graph. The [tests](../tools/ci-controller/tests/case_study_iii_test.ts) compare additions round by round for all 512 three-vertex directed graphs, including loops. An independent Warshall implementation checks the final sets. This finite test does not certify the TypeScript implementation against Lean.

## Reproduction

Use the repository pins Lean 4.34.0 and Deno 2.9.8. From the repository root, with the pinned Lake dependencies available, run

```sh
(cd proofs && lake build Grades.ValueSubstitution Metatheory.CausalHistory Metatheory.ProcessBoundaries Metatheory.FiniteModal Metatheory.CallGraph)
deno run tools/case-study-iii/reachability.ts
deno test tools/ci-controller/tests/case_study_iii_test.ts
python3 scripts/check_spec.py
python3 -m unittest scripts.ci.test_specbib_fresh
```

The expected result is 28 additional audited declarations, three passing experiment tests, the counts above and no specification or generator drift. [Causal histories](calculi-l1-1-transition-system.md#510-nested-occurrences-and-message-dependencies) are a separate L1.1 candidate. The complete CI audit and its evidence links are recorded in the PR.
