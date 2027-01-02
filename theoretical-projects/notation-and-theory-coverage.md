<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# K7PL work beyond the three active programmes

This list holds the residual theory coverage and, since 30 December 2026,
the [Datalog study](datalog-layer-integration.md) merged from [#353](https://github.com/AntheaLiles/k7pl/pull/353).
The three active programmes are [#335](https://github.com/AntheaLiles/k7pl/pull/335),
[#350](https://github.com/AntheaLiles/k7pl/pull/350) and [#352](https://github.com/AntheaLiles/k7pl/pull/352).
This checklist takes outstanding [source transcriptions](#source-transcriptions-from-352) and comparisons from
#352 and, since 2 January 2027, the [checks of its own evidence](#checks-of-352s-evidence). Reserve [decisions](#final-decisions) for the very end of #356, after all research and comparisons.
Transfers to K7PL belong to [#357](https://github.com/AntheaLiles/k7pl/pull/357).
Nothing here changes the specification, the readers, a language decision or a proof status.

## Establish the residual scope

- [ ] Reconcile [the specification](../spec/Spec/Conclusion.lean), its annex, [open questions](../wiki/questions.md),
  [roadmap](../wiki/roadmap.md) and [adversarial cases](k7os/SPEC-DELTA-REGISTER.md) against the three other PRs.
  Count open commitments in those PRs as covered. Record outstanding questions by statement and model.
- [ ] Keep lexical dossiers and trains in [#335](https://github.com/AntheaLiles/k7pl/pull/335),
  the Lean and Veil migration in [#350](https://github.com/AntheaLiles/k7pl/pull/350),
  and the completed work on the calculi in [#352](https://github.com/AntheaLiles/k7pl/pull/352).
  Datalog integration, merged from [#353](https://github.com/AntheaLiles/k7pl/pull/353), is tracked below.
  Recheck scope at each revision. Retain only distinct residual questions below.

## Theory inventory

Consolidated on 30 December 2026 from the [calculi inventory][roadmap], the [execution plan][plan] and the
[carried-forward work][carried] of #352 at `1df65424`, and from the [model registry][models] of #350 at `f33cf131`.
The table below is a historical snapshot. For the handoff use the [chapter matrix][current] at
`b7fba5ac`. The open source proofs and the choices now belong here. Since 2 January 2027 the
verification of #352's own attributions and evidence does too ([checks](#checks-of-352s-evidence)). #357 owns the proof of applicability on actual K7PL rules.

The role is the one #352 assigns. A source-side check establishes a published result under its own
hypotheses, or a bounded comparison. It never establishes the K7PL property. The last column proposes
where to check a transfer first. It decides nothing about the language.

- [x] Gather the 39 theories treated in #352 with their role, source-side evidence, open items and a first layer.
- [ ] Confirm each row against the [updated matrix][current] once #352 merges: primary statement, hypotheses,
  model, proof and limits.
- [x] Map the cited entries of the bibliography to these rows. Add a row for each theory that has none.
  The 391 entries are mapped in [the theory sources](theory-sources.md#theories-with-cited-sources).
  The 18 cited theories with no #352 row are listed [below](#cited-theories-without-a-352-row).
- [x] Source every theory the specification evokes. [The theory sources](theory-sources.md) list 140
  theories with an uncited mention, a primary source proposed for 127 of them, and 3 items to watch.
- [x] Refresh the theory sources at the head `36e0db34` of #352, and apply the citation rule of
  27 December 2026 to the [names without a key](theory-sources.md#names-in-the-text-without-a-key).
- [ ] Add a row for each area of the next section once its primary result is located.
- [ ] Confirm the proposed pairing of model families after the same-run comparison in #350.

### Theories treated in #352

| Theory | Role | Checked on the source side | Still open | Layers first |
|---|---|---|---|---|
| λ-calculus | constitutive | Lean: STLC substitution, full β preservation, weak call-by-value safety; confluence of annotated preterms; strong normalisation at arrow types; `rename_subst`. Analytical L3 observer (Böhm, Lévy–Longo, Lassen) | Language-wide observer and its transport to π; graded substitution and termination for L3; Loader's Theorem 3.12 | L3 |
| π-calculus | constitutive | Lean: Peters–van Glabbeek on abstract relations, divergence witness, full abstraction lemmas, Milner–Parrow–Walker name identification, Boudol in three communications, inert paths under premises | Binding actions, admissible typed contexts, congruence; operational soundness, reverse success and divergence reflection on processes; the five Gorla criteria | L2 |
| Modal μ-calculus | property logic under review | Lean: Tarski, one-action fairness (Lamport), Wilke Theorem 3 and Example 1, Theorem 1 without fixed points, recursive segments. Finite profiles; scheduler checked with TLC | Flat priority machine and separation argument; minimum fragment; fairness and safety definitions; transport to actor transitions; decidability | L2 |
| Simply typed λ and System F | direct neighbour | Analytical graded diagonal with finite controls; Lean reference security module and a conditional implication | Graded abstraction theorem, interpretation of effects, link from causal order to replay | L3, L2 traces |
| Linear logic and linear λ | constitutive | Grade-one example, both branches, synchronous cut, seven local typing derivations (Jacobs) | Effective K7PL translation, preservation, delegation | L1, L2 sessions |
| Graded λ, coeffects and modes | constitutive | Lean: exact-count linear and graded substitution (GrMini) | Partial budget transport, zone extension, effectful substitution; separate coeffects, grades, modes, effects and time | L1, then all |
| CBPV | constitutive | Finite usage matrix (nine capture cases); conditional Fire Triangle in Lean | Graded F ⊣ U adjunction and thunkability, K7PL consistency, shared cell and L2 sharing | L2 |
| Algebraic effects and handlers | constitutive | Lean: exception homomorphism, scoped choice, forwarding counterexample. Finite ordered quotient with a membership procedure; grouping by three | Full K7PL laws; ω composition counterexample; admission of zero repetitions; ordered quotient and C4 step | L2 |
| λμ and control | useful contrast | Sequential graded-resumption handler: exact and upper limits, shared and fresh captures, lost acknowledgement | Capture typing, failure and trace preservation; multiple uses stay excluded | L2 |
| Explicit substitutions (λσ) | useful contrast | Lean: Melliès loop; two terminating direct traversals | Citation of λσ and Melliès; normalisation of the actual expansion rules; hygiene, graded law, recursive expansion, surface binding | macro expansion |
| Resource and differential λ | direct neighbour | Two Lean examples and a scalar sensitivity comparison | Effectful programs; sensitivity kept apart from budget and journal | L1, L3 |
| Pattern calculus | direct neighbour | Conditional and exhaustive selection on a fixed tuple | Payload semantics, selection between tuples, atomic consumption, journal equality | L2 |
| κ-calculus | direct neighbour | One-input integer fragment by symbolic readback and finite execution | Full L3 train language, higher-order arguments, budgeted specialisation, stack bounds, floating-point order | L3 |
| Combinatory logic | useful contrast, demonstration required | Categorical machine on products: six typed steps, bounded compiler | General elimination; Wasm transfer | L3 |
| ς object calculus | out of scope | Documented exclusion; rows, receivers and lenses | Collision policy and linear frame preservation of K7PL rows | L1 |
| Dependent Π | direct neighbour | Indexed traversal from C1 through C3 to C6; one finite instance | General simultaneous substitution and erasure | L1 grades |
| Destinations and ownership | direct neighbour | Two-hole experiment, bounded publication | Freshness, completion, rank preservation, H1, replay, constant-time publication | L1 |
| Datalog | direct neighbour | Finite signed-graph theorem, naïve and semi-naïve rounds, provenance counts | See [Datalog across the three layers](#datalog-across-the-three-layers) | L3, L2, L1 |
| Refinement calculus | direct neighbour | Weak fairness on a reference machine, service example, two failures | Activation and occurrence transfer; full abstraction; K7PL fairness | L2 |
| Chord diagrams | direct neighbour | Scalar planar calculation in Lean; ordered join and cut | Process coherence, journal equality | L2 |
| Quantum calculi | out of scope | Exclusion documented | None | none |
| Join-calculus | constitutive | Matching costs on snapshots: plain, keyed and sequential reception; 4,681 queues | Coverage and determinism proofs; concurrent insertion and cancellation; locality; native atomicity | L2, L1 |
| Psi-calculi | partial borrowing | Binary sorted substitution; matching by prefix permissions refuted | Instance (equivariance, sorts, compatibility, subsort), congruence, join and link cases | L2 |
| Session calculi | constitutive | Lean: single-cut progress, finite binary duality (Jacobs); FIFO lifting on 13 pairs | Type preservation, wait-graph simulation, closure, general graph invariant | L2 |
| Graded sessions | direct neighbour | Lean channel, server and payload signatures; two traces | Grade placement and adoption, compared in phase 3 below | L2, L1 |
| Multiparty sessions | useful contrast | Static projection and a dynamic counterexample | Recovery and locality; delegation deferred by the author | L2 |
| CCS | direct neighbour | Lean: Hennessy–Milner under image-finiteness; weak equivalence lost under choice | Mobile names and K7PL contexts | L2 |
| CSP | useful contrast | Finite traces, refusals and divergence | Actor scheduling | L2 |
| Ambient calculi | useful contrast | TLC: retained right and out-of-range write on fixed regions | Admission, mobility, dynamic partitions | L1 |
| Fusion calculus | useful contrast, demonstration required | Lean catalyst substitution; guard on permutations | Linear rights under a common quotient; session worlds | L2 |
| ρ-calculi | out of scope | Exclusion trigger checked | A demonstration only if pattern rewriting becomes normative | conditional |
| τ (silent action) | action, not a calculus | Lean T1–T3 on closed prefix terms | Each hidden class of the language LTS; journal, contexts, divergence, timed contexts | L2 |
| Bigraphs | useful contrast | One additive relative pushout and a separating receiver | General matching, K7PL congruence | L2 |
| CHAM | direct neighbour | Same keyed join flat, sealed and with transfers | Placement strategy; permission and cost kept independent | L2 |
| Actor model | constitutive | Two unary clauses with guarded input and replay | Encoding in asynchronous π; multi-message joins, open contexts, durable delivery | L2 |
| Nominal calculus | metatheory | Lean: Pitts opening and closing, linear opening with scope recovery | Branch usage; graded, many-sorted transfer; sorted syntax | all |
| Petri nets | semantic model | Reachable markings for two to six results | Fresh names; distinct histories behind equal markings | L2 |
| Timed and stochastic calculi | direct neighbour | TCTL interval endpoints; PEPA with illustrative rates | No deadline transfers yet; calibration before any performance claim | L2 |
| Probabilistic calculi | useful contrast | Almost-sure election on rings of three to five under every scheduler | Arbitrary size, Herescu–Palamidessi, retry and notice; outside the safety core | L2 |

### Cited theories without a #352 row

The specification cites these theories, but #352 treats none of them as a calculus. The entries are listed
in [the theory sources](theory-sources.md#theories-with-cited-sources). The closest area is proposed.
A row moves to the table above only once a demonstration or a bounded comparison exists for it.

| Theory | Entries | Chapters | Closest area |
|---|---|---|---|
| Refinement types and refinement systems | 2 | C2, C3, C6 | Value constraints, abstract interpretation, decision procedures, certificates |
| Containers and indexed containers | 3 | C1, C2 | Induction, coinduction, well-founded descent, guarded productivity |
| Initial algebras, final coalgebras and recursion schemes | 14 | C2, C3, C4 | Induction, coinduction, well-founded descent, guarded productivity |
| Modal λ-calculi | 1 | C1 | none yet |
| Automata, categorical and coalgebraic automata | 13 | C1, C3, C4, C5 | Recognisers and transducers on words, trees and nested structures |
| Parsing expression grammars | 2 | C4 | Recognisers and transducers on words, trees and nested structures |
| Game semantics and geometry of interaction | 3 | C1, C6 | none yet |
| Information flow and noninterference | 13 | C1, C2, C3, C4, C6 | Information flow, integrity, declassification, authority, side channels |
| Cost semantics and amortised analysis | 12 | C1, C2, C4, C6 | Native parallel cost, locality, cache and communication |
| Weak memory and linearizability | 4 | C4, C6 | Weak memory, hardware consistency, provenance, separation, borrowing, reclamation |
| Full abstraction, secure and verified compilation | 7 | C6 | Categorical models of inclusion, conservativity and erasure |
| Dataflow and streams | 2 | C2, C4 | none yet |
| Macros, hygiene and staging | 3 | C5 | none yet |
| Type classes, implicits and coherence | 4 | C5 | none yet |
| Module systems | 1 | C6 | none yet |
| Arithmetic: division by zero, floating point, error analysis | 4 | C3, C4 | none yet |
| Predicative classification | 1 | C1 | none yet |
| Semantics and syntax (survey) | 1 | C6 | none yet |

### Areas not yet inventoried

These areas come from [the coverage items](#complete-the-theoretical-coverage-and-its-models) below.
Each becomes a row above once its primary result, hypotheses, model and limits are located.

| Area | Possible place in K7PL |
|---|---|
| Categorical models of inclusion, conservativity and erasure | Layer inclusions and erasure maps |
| Graded distributive laws and value-indexed grading | Branch joins of grades |
| Induction, coinduction, well-founded descent, guarded productivity | L3 termination and L2 productivity |
| Recognisers and transducers on words, trees and nested structures | Patterns compiled to automata, readers |
| Value constraints, abstract interpretation, decision procedures, certificates | Refinements and solver answers |
| Native parallel cost, locality, cache and communication | L1 performance claims |
| Weak memory, hardware consistency, provenance, separation, borrowing, reclamation | Arenas, foreign and unsafe boundaries |
| Information flow, integrity, declassification, authority, side channels | Noninterference and declassification |
| Crash recovery, partial writes, partitions, external effects, isolation | Durable isolated execution |
| Developer intent, contracts and application-level validation | Contracts and diagnostics |

### Bounded models after #350

The [model registry][models] holds 16 families. The pairing is proposed here. A bounded verdict is
evidence at its bounds only, and none discharges a proof.

| Family | Theories it can witness |
|---|---|
| TLA01 Session Network, TLA14 Noise Session | Session calculi, wait graphs |
| TLA02 Join Patterns | Join-calculus, pattern selection |
| TLA03 Scheduler, TLA10 Temporal Scheduling | Fairness, modal μ, timed calculi |
| TLA04 Actor Lifecycle, TLA05 Cancellation | Actor model, handlers, recovery |
| TLA06 Foreign Boundary, TLA07 Memory Capabilities | Ambients, arenas, H1, foreign boundaries |
| TLA08 Parallel Execution | Fork and join decomposition (L1.1) |
| TLA09 Resource Accounting | Grades and budgets |
| TLA11 Trace Noninterference | Parametricity, information flow |
| TLA12 Reactive Pipeline | Actors, observation of flows |
| TLA13 Deductive Job | Datalog |
| TLA15 Replica Convergence, TLA16 SPSCQueue | Persistence, weak memory |

## Datalog across the three layers

Merged from [#353](https://github.com/AntheaLiles/k7pl/pull/353). The [study](datalog-layer-integration.md)
asks how K7PL can integrate Datalog while preserving termination in L3, productivity and durable isolation
in L2, and linear ownership and native parallel performance in L1. #352 keeps the foundational comparisons
and the Case III demonstrations. The decision to stratify negation at compile time stands. The interface and
the transfer of results across layers remain open.

- [x] Locate the existing decision, C2 proof sketch, C4 boundary, C7 example and Annex A rejection.
- [x] Specify expected observations for a diamond graph, an isolated vertex, insertion, deletion and a negative cycle. Execution is pending.
- [ ] Compare library, embedded rules and common representation. Record trade-offs for the final review.
- [ ] L3. Define the universe, stratification algorithm, rejection witness, semantics and termination hypotheses.
- [ ] L2. Define effects, productivity, completion of an input version, retractions, failure and replay.
- [ ] L1. Measure partitioning, joins, ownership, reclamation and capacity limits on native workloads.
- [ ] Relate the three executions to the same committed answer, including negative controls.
- [ ] Map primary results to Lean 4 transcriptions and document missing transfer theorems at each boundary.
List affected statements for reconciliation after the final review.

## Source transcriptions from #352

Review numbers refer to the 30 December list and preserve overlaps. The [published results][ledger]
have eight rows marked open at the handoff. For each statement below record its canonical key,
edition, locator, direction, hypotheses, Lean 4 declaration, exact axioms, fresh kernel check,
negative control, limits and tested revision. Use the [protocol](sedimentation-protocol.md) and
the [literature watch][watch] for gaps. Record an unsupported connection as
« à surveiller dans la littérature » with its next trigger. Do not infer a K7PL result.

- [ ] **15** [Abel and Pientka](https://doi.org/10.1017/S0956796816000022), Cor. 41(2). Strong normalization of a typed program term with copatterns. No scheduling or delivery guarantee.
- [ ] **15** [Damato, Altenkirch and Ljungström](https://doi.org/10.4230/LIPIcs.ITP.2025.17), Thms 13 and 14. Parameterized container representations for initial algebras and terminal coalgebras. Account for equality in Cubical Agda.
- [ ] **15** [Kurz et al.](https://doi.org/10.4230/LIPIcs.CALCO.2015.205), Cor. 4, Prop. 10, Ex. 11 and Thm 15. Coalgebraic pairing and canonical truncations. Convergence alone permits holes.
- [ ] **15** [Torczon et al.](https://cassiatorczon.github.io/Archivos/OOPSLA2024_CBPV.pdf), Thms 2.1, 3.1 and 4.3. Separate effects, general coeffects and resource semantics. Match each assumption before combining.
- [ ] **15** [Caires and Pfenning](https://www.cs.cmu.edu/~fp/papers/concur10.pdf), Thms 5.3, 5.6 and 5.8. Subject reduction follows from the process step simulation. Progress requires closed contexts, a live process and result type 1.
- [ ] **15** [Caires and Pérez, Thms 3.2 and 3.3](https://ir.cwi.nl/pub/25748/25748.pdf). Preservation and progress have different premises. Progress needs an empty linear context and an exposed action. Compare abort with timeout and controlled transfer only after specifying the mailbox steps.
- [ ] **15** [Jacobs](https://julesjacobs.com/pdf/lambdabar.pdf), Thms 2 and 12. Global progress and the stronger configuration invariant have distinct conclusions. Neither selects a fair scheduler.
- [ ] **15** [Lindley and Morris](https://homepages.inf.ed.ac.uk/slindley/papers/talking-bananas.pdf), Thms 2 and 10. Structural sessions and CPS simulation in their calculus. Reactive productivity in layer 2 needs its own correspondence.

Other source work and limits of existing examples

- [ ] **15** Check partial statements in the ledger as well. In particular reconcile literal completion and the final congruence counterexample in the [asynchronous translation][async].
- [ ] **17** Reconstruct the transition groups and notification rule of [Table 3][election]. Check the scheduler and tail bound for arbitrary ring sizes independently of the alternate finite protocol on rings 3–5.
- [ ] **50** Establish decidability and complexity bounds per candidate logic and system class. Retain the witness models, counterexamples and replay commands for the final choice.
- [ ] **66** Check signatures and laws for algebraic and scoped handlers including forwarding, multiplicity and delimited effects. Record exact assumptions for each law.
- [ ] **67** Verify unit, composition, associativity, normal forms, decidability and the two temporal projections for the transformer monoid. Keep examples outside the ordered finite quotient.

Attach the costs and failure cases to each comparison. The following review numbers also cover the
corresponding work packages. #357 checks transfer to concrete rules once the relevant premises exist.

## Checks of #352's evidence

Received on 2 January 2027, before #352 merges, at the author's request: « Transfert les actions restantes
de la PR 352 […] aux autres PR ouvertes ou en draft par pertinence d'action ». These are the three rows the
[handoff](https://github.com/AntheaLiles/k7pl/blob/c1ef8134/wiki/calculi-foundations-execution-plan.md#remaining-checks-in-352) at `c1ef8134` had left in #352.
They verify what #352 delivered and add no result. Start from `c1ef8134` until the same files are on `main`.
The merge of #352 closes none of them.

- [ ] **22** Check the attributions in the remaining passages against the original editions. Qualify, exclude
  or flag each unsupported statement: a scoped statement, a justified exclusion or an open obligation. Keep the
  metadata corrections (the [bibliographic observations](calculi-foundations/README.md#questions-settled-by-sedimentation-1-january-2027))
  apart from the missing transcriptions above. Start at the [source audit](https://github.com/AntheaLiles/k7pl/blob/c1ef8134/wiki/calculi-foundations-evidence-audit.md#3-lot-by-lot-actual-work).
- [ ] **41** For each demonstration #352 delivered, record the verified primary reference, assumptions, artefact
  and revision, reproduction command, expected and observed result, proof, test or counterexample, negative
  control, limits, status and CI link. Record a job result only for the files that job runs. The local replay at
  `e2c9401b` covered 410 of the 494 declarations of the audit contract; record the scope of each replay. Start at the
  [evidence by artifact](https://github.com/AntheaLiles/k7pl/blob/c1ef8134/wiki/calculi-specification-evidence.md#verification-by-artifact).
- [ ] **77** Reconcile those records with the 39 inventory entries and all seven chapters. Check each evidence
  class and link each record to a run covering its revision. The result is the calculus × chapter × status ×
  evidence matrix and the reproducibility dossier, and it settles the first open item of the
  [theory inventory](#theory-inventory). Start at the [chapter matrix](https://github.com/AntheaLiles/k7pl/blob/c1ef8134/wiki/calculi-specification-evidence.md#chapter-and-source-matrix)
  and the [reproduction](https://github.com/AntheaLiles/k7pl/blob/c1ef8134/wiki/calculi-specification-evidence.md#reproduction).

Where the other actions that remained in #352 went:

| Action in the handoff at `c1ef8134` | Destination | Reason |
|---|---|---|
| Record the cases of the bounded fork study beyond the TLA-08 profiles, and their limits | [#357](https://github.com/AntheaLiles/k7pl/pull/357) | It holds the unbounded correspondence (rows 42–44) and the mapping between Lean and TLA-08 |
| Check, for the revision merged, the CI aggregate, the formal job with the exact axiom sets of all 494 declarations, the profile verdicts and the export validation | The merge of #352 | It concerns the revision merged; it cannot be done after |
| The separate domain audit proposed in the [formalisation plan](https://github.com/AntheaLiles/k7pl/blob/c1ef8134/proofs/FORMALIZATION-PLAN.md#priorité-dassurance-ci--indépendance-du-domaine) | Not written from here | It reorganises the CI of K and KLean, which #350 reworks; the author asked that #350 not be touched from here |
| The five migration actions (C3 reader discrepancy, integration, Lean 4.36 port, profile reconciliation, differential verification against TLC) | [#350](https://github.com/AntheaLiles/k7pl/pull/350), unchanged | The handoff already assigns them there |

## Phase 3 comparisons after #352

Carry the comparisons below to the affected theories and examples before asking for a
language decision. Transfer proofs belong to #357. Use the same witnesses and observations for competing options.
Document the primary source, applicable hypotheses, falsifying case, integration cost and behaviour lost for
each option.

- [ ] Compare the exact λ source fragments and their evaluation strategies against synchronous and asynchronous π targets. Fix the observers, contexts, barbs and congruences used by each comparison.
- [ ] Compare direct substitution with private communication on an identity return, including capture, unused outputs, grades and time. Retain the structural congruence target.
- [ ] Compare a specialised cut with a typed relay on typing, confinement, progress, cross-level causality and recovery. Separate delivery from durable commitment. Keep substitution sort-preserving.
- [ ] Test result-before-log, final log equality, each prefix, causal reordering of two independent outputs and recovery. Keep full journal equality as the target.
- [ ] Compare conditional End and closure-sensitive End when only one endpoint closes. Test excluded and transferred endpoints inside nested payloads, cancellation and recovery.
- [ ] Compare leftover typing with graded channel sharing on the same clients. Record the grade location and the cost of adoption, adaptation or exclusion.
- [ ] Distinguish mailbox drainage from journal handoff on loss and residual messages. Specify the environment and administrative steps in both profiles.
- [ ] Compare alternation-free and unrestricted fixed points on one-path recurrence. Keep fresh names and spatial isolation as separate extensions. Assess data, freshness, renaming, composition and decidability independently.
- [ ] Compare silent and visible actions with a deadline, divergence and fairness. Justify image-finiteness or nominal observation for each candidate profile.
- [ ] Require a reason at the relevant model before any demotion of an outstanding contrast. Retain the original demonstration, loss, cost and reopening condition for final review.

## Complete the theoretical coverage and its models

- [ ] Inventory every remaining theory, including implicit assumptions and unnamed intermediate constructions.
  For each, locate the primary statement, hypotheses, model, proof and limits. Identify independent alternatives.
- [ ] Examine categorical models of inclusion, conservativity and erasure. Separate faithful embeddings,
  full embeddings and adjunctions. Check which direction of each map the source result supports.
- [ ] Study graded distributive laws and value-indexed grading as identified in the conclusion.
  Compare branch joins and index-sensitive models on the same pair of branches.
- [ ] Cover induction, coinduction, well-founded descent, guarded productivity and the conditions
  for composing initial algebras with final coalgebras.
- [ ] Cover recognisers and transducers beyond the calculi inventory. Compare automata on words, trees
  and nested structures, ambiguity, expressiveness and resource bounds.
- [ ] Examine the remaining foundations of value constraints, abstract interpretation, decision procedures,
  certificates and the meaning of an inconclusive answer.
- [ ] Model native parallel cost, locality, cache and communication effects. Separate work, span,
  throughput, worst-case execution time and schedulability.
- [ ] Compare weak memory and hardware consistency models, provenance, separation, borrowing and
  reclamation without garbage collection or reference counting. Include foreign and unsafe boundaries.
- [ ] Study information flow, integrity, declassification, authority, confinement and side channels.
  State the observer and threat assumptions of each model.
- [ ] Compare failure and persistence models for crash recovery, partial writes, partitions, external effects
  and isolation. Distinguish durability, availability, consistency and recovery guarantees.
- [ ] Examine the foundations of developer intent, contracts and application-level validation.
  Compare formal and partially formal requirements, a common core and domain-specific interpretations.
- [ ] For each missing theorem or link, search primary literature in both directions. Record unresolved
  searches as “à surveiller dans la littérature” with terms, sources, date and a reason to revisit.
- [ ] Map published results to Lean 4 transcriptions of their own models. Keep a direct theorem-to-source
  reference. Distinguish executable examples, bounded checks and proofs.

## Connect the theories before any transfer

- [ ] For each connection, identify the shared objects, maps, direction, domains and observations.
  Check identities, composition, associativity and coherence where applicable.
- [ ] Test the connections between indexed resources and erasure, productivity and scheduling,
  memory order and persistence, confidentiality and replay, and abstract cost and machine time.
- [ ] Compare competing models on shared examples and separating counterexamples. Record assumptions,
  cost and excluded behaviours for each option. List remaining choices for the final review.
- [ ] Reconcile the resulting coverage against all chapters and the three original project goals.
  Defer language transfers, new K7PL proofs and normative changes to separately reviewed work.

## Record remaining work for later projects

- [ ] Inventory gaps beyond the migration in the complete executable language, type checker, native backend,
  runtime, standard library and foreign interfaces. Separate existing commitments from missing deliverables.
- [ ] Specify future measurements for native scaling, memory retention, isolation and recovery under failure,
  including reproducibility criteria and cases that would refute a claim.
- [ ] Identify remaining work on diagnostics, source navigation, interactive explanations of obligations
  and validation with developers. Keep implementation and user studies outside this inventory.

## Final decisions

This is the last stage of #356, after the source work, all comparisons, Datalog, the coverage
review and the inventory of later projects. Apply the [recorded outcomes](calculi-foundations/README.md#questions-settled-by-sedimentation-1-january-2027).
Preserve settled findings. Submit only residual choices with their hypotheses, differences in
behaviour, costs, cited evidence and conditions for reopening. Record the disposition at the
affected artifact. Each adoption still needs its own transfer proof in #357.

- [ ] **3, 34, 47, 48, 50** Resolve CALC-15 on reachable profiles. Compare full, depth-at-most-two and alternation-free recursion with external fairness. Fix syntax, positivity, semantics and the role of nominal, data and spatial extensions separately. Distinguish step counts from elapsed time.
- [ ] **14, 46** Choose immediate observations, silent steps, divergence, barbs, traces, contexts, strong and weak bisimulation and congruence. Record finite images or nominal conditions.
- [ ] **4, 5, 51, 52, 62** Fix the λ grammar, typing, reduction and evaluation strategy for pure, affine, linear, polymorphic and control fragments. Select the π target including synchrony, names, restriction, replication and structural congruence. Resolve cut versus relay and substitution versus private communication.
- [ ] **12, 37, 59** Resolve CALC-19 on deep exclusion versus linear delegation. Decide the End policy and adopt, adapt or exclude leftover typing and graded sharing. Specify where the grade resides.
- [ ] **28** Fix the administrative frame, environment, termination, mailbox residuals and drainage versus journal handoff. Resolve CALC-18 on supervision in the specification or deployment profile. Record the fault model and replay conditions.
- [ ] **17** Record any reclassification individually with its justification and author disposition. Preserve exclusions and unresolved demonstrations if no change is approved.
- [ ] Review the Datalog integration alternatives and record the statements to reconcile afterwards. Keep the existing stratification decision.
- [ ] Review the [six citation questions](theory-sources.md#citations-to-check-for-the-author), source fit and bibliography choices for writing. Keep CALC-13 on watch pending the printed end page.
- [ ] Return wording and placement (CALC-06, CALC-07, CALC-11) and organisation (X-1) to the author. Retain the X-2 and X-3 results and verify the numbering after #352. Preserve the separate publication deferral in #360.

[roadmap]: https://github.com/AntheaLiles/k7pl/blob/1df654241e22e23d30c4bbd211ef82e0321629d4/wiki/calculi-foundations-roadmap.md
[plan]: https://github.com/AntheaLiles/k7pl/blob/1df654241e22e23d30c4bbd211ef82e0321629d4/wiki/calculi-foundations-execution-plan.md
[carried]: https://github.com/AntheaLiles/k7pl/blob/1df654241e22e23d30c4bbd211ef82e0321629d4/wiki/calculi-foundations-execution-plan.md#work-carried-forward-from-pr-352
[evidence]: https://github.com/AntheaLiles/k7pl/blob/1df654241e22e23d30c4bbd211ef82e0321629d4/wiki/calculi-specification-evidence.md
[models]: https://github.com/AntheaLiles/k7pl/blob/f33cf13111e27bf92303f2a45b3c8a60a45c4a52/models/TLC-PROFILES.json

[current]: https://github.com/AntheaLiles/k7pl/blob/b7fba5ac5ba58655b886a64fa0be42d3e3d6650d/wiki/calculi-specification-evidence.md#chapter-and-source-matrix
[ledger]: https://github.com/AntheaLiles/k7pl/blob/b7fba5ac5ba58655b886a64fa0be42d3e3d6650d/wiki/calculi-specification-evidence.md#published-results-and-lean-transcriptions
[watch]: https://github.com/AntheaLiles/k7pl/blob/b7fba5ac5ba58655b886a64fa0be42d3e3d6650d/wiki/calculi-specification-evidence.md#transfer-questions-under-literature-review
[async]: https://github.com/AntheaLiles/k7pl/blob/b7fba5ac5ba58655b886a64fa0be42d3e3d6650d/wiki/calculi-specification-evidence.md#reference-translation-into-asynchronous-π
[election]: https://github.com/AntheaLiles/k7pl/blob/b7fba5ac5ba58655b886a64fa0be42d3e3d6650d/wiki/calculi-specification-evidence.md#transition-groups-and-election
