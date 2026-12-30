<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Transferring published guarantees to K7PL

Phase 5 follows [source demonstrations](https://github.com/AntheaLiles/k7pl/pull/352),
[the Datalog study](https://github.com/AntheaLiles/k7pl/pull/353) and
[the comparison of competing contracts](https://github.com/AntheaLiles/k7pl/pull/356).
This is a non-normative work list. It records no adoption or proof.
The [starting ledger](https://github.com/AntheaLiles/k7pl/blob/0673037254aa673f538ad4bab95e9d680e42cc7b/wiki/calculi-foundations-execution-plan.md#work-carried-forward-from-pr-352)
links source results and limits. Read overlapping rows as separate acceptance questions.

For each transfer, attach the original theorem, primary reference and Lean declaration to the affected rule.
Map hypotheses and conclusions across the three layers. Separate L3 termination, L2 productivity and L1 linear use.
Test the mapping against a counterexample outside the hypotheses. Where no source supports the connection,
record the exact gap as « à surveiller dans la littérature ». Obtain an author decision before original proof work.
Keep native performance, memory safety without reclamation by GC or reference counting, and durable isolation
as the three objectives. Require checked evidence at the claimed scope before changing any status.

## Operational semantics and durable traces

[Start at OperationalSemantics.lean](../spec/Spec/C4/OperationalSemantics.lean)

- [ ] Define the complete state space: sequential and concurrent configurations, process/mailbox state, arena state, event trace and initial-state contract.
- [ ] Define a labelled transition system, its action alphabet and erasure to the current unlabelled reduction.
- [ ] Decompose the current big-step `parallel`/`vmap` rules into elementary interleaving transitions.
- [ ] Prove completeness of dependency recording, fresh process allocation, retirement, and composition with the single-frame model.
- [ ] Relate nested traces to the composite effect and the interpreter's actual time channel.
- [ ] Establish the runtime observation map, fair-path interpretation, needed alternation and the five Gorla criteria. Keep property logic, encoding and session research active independently of fork/join and H1–H3.

## Binding, elaboration and executable observations

[Start at TypingRules.lean](../spec/Spec/C3/TypingRules.lean)

- [ ] Prove scope and linear usage across binders. General congruence, fair simulation and durable replay stay open.
- [ ] Demo make internal elaboration/tick steps unobservable and verify the corresponding τ-laws.
- [ ] Demo fresh name consumed linearly, capture impossible, and proof of the nominal/scope invariant.
- [ ] Resolve unbounded repetition, Sc admission and handler costs. Prove graded hygiene, strong normalisation of expansion and full journal preservation. No control extension or phase policy adopted.

## Functional and graded structure

[Start at SixMetatheorySchemas.lean](../spec/Spec/C2/SixMetatheorySchemas.lean)

- [ ] Prove transfer through partial contexts, graded adjunction laws, K7PL consistency and L2 sharing. Preserve both closure and delegation studies.
- [ ] Prove the graded transfer, client parametricity and the link from causal order to complete journal replay. Keep the per-resource comparison separate.
- [ ] Instantiate relevant C2 metatheory schemas: substitution commutation, translation preservation, induction/coinduction, termination/productivity, coherence and refinement.
- [ ] Separate coeffects, grades, modes, effects and time costs; verify composition laws on actual K7PL operations.
- [ ] Establish the CBPV/F ⊣ U correspondence and its thunkability conditions.

## Encoding, sessions and joins

[Start at UnderlyingProcessCalculus.lean](../spec/Spec/C4/UnderlyingProcessCalculus.lean)

- [ ] Define adequacy over complete configurations (term, arena state and trace).
- [ ] Give a constructor-by-constructor encoding, proofs and counterexamples.
- [ ] Establish or refute each of the five translation criteria on a declared source/target pair. Complete the instance and inheritance obligations for psi and the preservation proof for sessions.
- [ ] Prove type preservation for K7PL's session encoding.
- [ ] Prove the simulation between the static dependency graph and dynamic wait-for graph, rule by rule; retain cyclic counterexamples outside the hypotheses.
- [ ] Construct and verify the proposed psi-calculus instance: equivariance, sorts, compatibility predicates and subsort relation.
- [ ] Prove join-pattern coverage and determinism; measure matching cost on a declared workload.

## Native execution and recovery

[Start at MemoryModels.lean](../spec/Spec/C4/MemoryModels.lean)

- [ ] Resolve collisions on linear fields. Prove fusion, erasure, Wasm preservation and constant-time publication with replay.
- [ ] Establish safe reclamation across replay. Prove scheduling determinism and compiler correctness. Keep empty inputs and rounding order open.

## Resume each proof when its kernel premise exists

[Start at EffectiveKernel.lean](../spec/Spec/C3/EffectiveKernel.lean)

- [ ] Derive initial root issuance and write authority uniqueness (H1) from the arena rules.
- [ ] Derive admissibility, context composition, binding-to-cell mapping and read permissions.
- [ ] Justify `vmap` closure sharing under the actual capture and forcing rules.
- [ ] Prove primitive erasure and faithful recording of writes and permission changes. Instantiate the macro correspondence and interpreter proofs on the relevant source fragment.
