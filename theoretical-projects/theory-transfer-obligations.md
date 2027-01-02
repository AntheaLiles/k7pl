<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Transferring published guarantees to K7PL

Phase 5 follows [source demonstrations](https://github.com/AntheaLiles/k7pl/pull/352),
[the remaining transcriptions, Datalog study and final choices](https://github.com/AntheaLiles/k7pl/pull/356).
This is a non-normative work list. It records no adoption or proof.
The [starting ledger](https://github.com/AntheaLiles/k7pl/blob/b7fba5ac5ba58655b886a64fa0be42d3e3d6650d/wiki/calculi-foundations-execution-plan.md#work-carried-forward-from-pr-352)
links source results and limits. Read overlapping rows as separate acceptance questions.

For each transfer, attach the original theorem, primary reference and Lean declaration to the affected rule.
Map hypotheses and conclusions across the three layers. Separate L3 termination, L2 productivity and L1 linear use.
Test the mapping against a counterexample outside the hypotheses. Where no source supports the connection,
record the exact gap as « à surveiller dans la littérature ». Obtain an author decision before original proof work.
Keep native performance, memory safety without reclamation by GC or reference counting, and durable isolation
as the three objectives. Require checked evidence at the claimed scope before changing any status.

## Obligations received from #352

The numbers on the existing tasks identify 26 rows from the 30 December review still open at
`b7fba5ac`. Two other tasks on silent steps and names concern transfer of reference results
already checked in #352. On 2 January 2027 one check #352 had kept outside its checkboxes joined them: the
bounded fork cases beyond TLA-08. The three rows #352 still held went to
[#356](https://github.com/AntheaLiles/k7pl/blob/f1c67f9e/theoretical-projects/notation-and-theory-coverage.md#checks-of-352s-evidence). Reuse the [evidence matrix](https://github.com/AntheaLiles/k7pl/blob/b7fba5ac5ba58655b886a64fa0be42d3e3d6650d/wiki/calculi-specification-evidence.md#chapter-and-source-matrix)
and distinguish each required rule from the four missing [kernel premises](https://github.com/AntheaLiles/k7pl/blob/b7fba5ac5ba58655b886a64fa0be42d3e3d6650d/wiki/calculi-foundations-execution-plan.md#6-deferred-until-the-initial-kernel-is-available).
Work can resume independently as those premises become available. #356 owns the source proofs,
comparisons and final choices. In mixed rows check the concrete consequences here.

## Operational semantics and durable traces

[Start at OperationalSemantics.lean](../spec/Spec/C4/OperationalSemantics.lean)

- [ ] **42** Define the complete state space: sequential and concurrent configurations, process/mailbox state, arena state, event trace and initial-state contract.
- [ ] **43** Define a labelled transition system, its action alphabet and erasure to the current unlabelled reduction.
- [ ] **44** Decompose the current big-step `parallel`/`vmap` rules into elementary interleaving transitions.
- [ ] **26** Prove completeness of dependency recording, fresh process allocation, retirement, and composition with the single-frame model.
- [ ] **27** Relate nested traces to the composite effect and the interpreter's actual time channel.
- [ ] **16** Establish the runtime observation map, fair-path interpretation, the selected logic on reachable profiles and the five Gorla criteria. Keep property logic, encoding and session research active independently of fork/join and H1–H3.
- [ ] From #352, received on 2 January 2027 before its merge, at the author's request. The [bounded fork study](https://github.com/AntheaLiles/k7pl/blob/c1ef8134/wiki/calculi-l1-1-fork-join-design.md#bounded-model-obligations) calls for cases beyond the [TLA-08 profiles](https://github.com/AntheaLiles/k7pl/blob/c1ef8134/models/CHAPTER-COVERAGE.md#472-tla-08-snapshotoverlay-extension): a silent branch beside an emitting sibling, nested forks, message edges with globally fresh occurrences across frames, failure or cancellation during the fork, and blocking under both environment policies. Record each uncovered case and its limits in the evidence dossier, beside the unbounded correspondence of 42–44. A bounded run covers its finite instances only. A new bounded profile, if one is written, uses the model checker in force after #350.

## Binding, elaboration and executable observations

[Start at TypingRules.lean](../spec/Spec/C3/TypingRules.lean)

- [ ] **2** Prove scope and linear usage across binders. General congruence, fair simulation and durable replay stay open.
- [ ] Check the finite hiding laws on actual elaboration and tick steps, with deadlines, divergence, fairness and the journal.
- [ ] Extend fresh linear opening to the graded many-sorted binders, preserving scopes and preventing capture.
- [ ] **9** Resolve unbounded repetition, Sc admission and handler costs. Prove graded hygiene, strong normalisation of expansion and full journal preservation. No control extension or phase policy adopted.

## Functional and graded structure

[Start at SixMetatheorySchemas.lean](../spec/Spec/C2/SixMetatheorySchemas.lean)

- [ ] **10** Prove transfer through partial contexts, graded adjunction laws, K7PL consistency and L2 sharing. Preserve both closure and delegation studies.
- [ ] **11** Prove the graded transfer, client parametricity and the link from causal order to complete journal replay. Keep the per-resource comparison separate.
- [ ] **63** Instantiate relevant C2 metatheory schemas: substitution commutation, translation preservation, induction/coinduction, termination/productivity, coherence and refinement.
- [ ] **64** Separate coeffects, grades, modes, effects and time costs; verify composition laws on actual K7PL operations.
- [ ] **65** Establish the CBPV/F ⊣ U correspondence and its thunkability conditions.

## Encoding, sessions and joins

[Start at UnderlyingProcessCalculus.lean](../spec/Spec/C4/UnderlyingProcessCalculus.lean)

- [ ] **53** Define adequacy over complete configurations (term, arena state and trace).
- [ ] **55** Give a constructor-by-constructor encoding, proofs and counterexamples.
- [ ] **25** Establish or refute each of the five translation criteria on a declared source/target pair. Complete the instance and inheritance obligations for psi and the preservation proof for sessions.
- [ ] **56** Prove type preservation for K7PL's session encoding.
- [ ] **58** Prove the simulation between the static dependency graph and dynamic wait-for graph, rule by rule; retain cyclic counterexamples outside the hypotheses.
- [ ] **60** Construct and verify the proposed psi-calculus instance: equivariance, sorts, compatibility predicates and subsort relation.
- [ ] **61** Prove join-pattern coverage and determinism; measure matching cost on a declared workload.

## Native execution and recovery

[Start at MemoryModels.lean](../spec/Spec/C4/MemoryModels.lean)

- [ ] **7** Resolve collisions on linear fields. Prove fusion, erasure, Wasm preservation and constant-time publication with replay.
- [ ] **8** Establish safe reclamation across replay. Prove scheduling determinism and compiler correctness. Keep empty inputs and rounding order open.

## Resume each proof when its kernel premise exists

[Start at EffectiveKernel.lean](../spec/Spec/C3/EffectiveKernel.lean)

- [ ] **29** Derive initial root issuance and write authority uniqueness (H1) from the arena rules.
- [ ] **30** Derive admissibility, context composition, binding-to-cell mapping and read permissions.
- [ ] **31** Justify `vmap` closure sharing under the actual capture and forcing rules.
- [ ] **32** Prove primitive erasure and faithful recording of writes and permission changes. Instantiate the macro correspondence and interpreter proofs on the relevant source fragment.

## Conditions for discharging shared rows

Use the [16 L1.1 obligations](https://github.com/AntheaLiles/k7pl/blob/b7fba5ac5ba58655b886a64fa0be42d3e3d6650d/wiki/calculi-l1-1-transition-system.md#6-open-obligations--l11-is-not-closed),
[formal fork requirements](https://github.com/AntheaLiles/k7pl/blob/b7fba5ac5ba58655b886a64fa0be42d3e3d6650d/wiki/calculi-l1-1-fork-join-design.md#formal-obligations)
and [formalisation plan](https://github.com/AntheaLiles/k7pl/blob/b7fba5ac5ba58655b886a64fa0be42d3e3d6650d/proofs/FORMALIZATION-PLAN.md#travaux-différés) when checking the rows above.

| Existing rows | Evidence needed on K7PL |
|---|---|
| 42–44, 26–27 | Type each process and mailbox. Give each primitive its label and erasure. Distinguish branch post-state from write delta, preserve untouched cells and prove projection of finite macro paths in both directions. Check parent resumption, slots, indexed order, fresh occurrences, frontier inheritance, nested forks and send/receive dependencies. Show the interpreter trace is a permitted linear extension. Relate Lean and TLA-08 through a state and step mapping. |
| 29–32 | Derive one root and consumption on splitting. Separate H1, H2 and H3. Relate Slice and Par composition, aliases and read rights to cells. Cover zero, one and arbitrary closure uses. Record unchanged-value writes, allocation, release and transfer. Keep typed counterexamples. |
| 16, 25, 53, 55 | For the choices in 3–5, 14, 28, 34, 46–52 and 62, prove transport of fair paths, reachability restrictions, finite images or nominal laws, lifecycle conservation and correspondence for the selected clauses. Match each of Gorla's five criteria separately and retain counterexamples. |
| 2, 9–12, 56, 58, 60–61 | Check actual name relations, confinement, locality, cancellation, recovery, closure, leftover and graded use under the choices in 12, 37 and 59. Relate static and dynamic waits per rule. Preserve conflicts and cost measurements under concurrent insertion and cancellation. |
| 63–67 | Transfer handler laws and transformer results from 66–67 only under their premises. For each operation exhibit consumption, admissibility, residual and cost, including partial composition, graded sharing and both time projections. Check layer-specific step relations. |
| 7–8 | Relate capabilities to K transitions, generation bounds, exhaustion, aliasing, late references, quiescence and reclamation. Distinguish logical access counts, actual grade conversion and native performance. Check compiler preservation, replay and scheduling independently. |
