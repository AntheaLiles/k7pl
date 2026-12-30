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

## Consolidated inventory of 30 December 2026

The inventory below gathers, theory by theory, what [#352][pr352] checked on the source side and
what remains to transfer to K7PL. It reads the [calculi inventory][roadmap], the
[execution plan][plan] and the [carried-forward work][carried] at #352's head `1df65424`,
the [Datalog study][datalog] of #353 at `89dcd48d`, the [coverage list][coverage] of #356 at `ee9f53de`
and the [model registry][models] of #350 at `f33cf131`. Refresh it when one of these heads moves.

The role is the one #352 assigns. A source-side check establishes the published result under its own
hypotheses, or a bounded comparison. It never establishes the K7PL property. The layer column is a
proposal of where to check the transfer first. It decides nothing about the language.

### Theories treated in #352

| Theory | Role | Checked on the source side | Open transfer to K7PL | Layers first |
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
| Explicit substitutions (λσ) | useful contrast | Lean: Melliès loop; two terminating direct traversals | Normalisation of the actual expansion rules; hygiene, graded law, recursive expansion, surface binding | macro expansion |
| Resource and differential λ | direct neighbour | Two Lean examples and a scalar sensitivity comparison | Effectful programs; sensitivity kept apart from budget and journal | L1, L3 |
| Pattern calculus | direct neighbour | Conditional and exhaustive selection on a fixed tuple | Payload semantics, selection between tuples, atomic consumption, journal equality | L2 |
| κ-calculus | direct neighbour | One-input integer fragment by symbolic readback and finite execution | Full L3 train language, higher-order arguments, budgeted specialisation, stack bounds, floating-point order | L3 |
| Combinatory logic | useful contrast, demonstration required | Categorical machine on products: six typed steps, bounded compiler | General elimination; Wasm transfer | L3 |
| ς object calculus | out of scope | Documented exclusion; rows, receivers and lenses | Collision policy and linear frame preservation of K7PL rows | L1 |
| Dependent Π | direct neighbour | Indexed traversal from C1 through C3 to C6; one finite instance | General simultaneous substitution and erasure | L1 grades |
| Destinations and ownership | direct neighbour | Two-hole experiment, bounded publication | Freshness, completion, rank preservation, H1, replay, constant-time publication | L1 |
| Datalog | direct neighbour | Finite signed-graph theorem, naïve and semi-naïve rounds, provenance counts | Owned by #353: stratification and termination, productivity and retractions, partitioned joins and ownership | L3, L2, L1 |
| Refinement calculus | direct neighbour | Weak fairness on a reference machine, service example, two failures | Activation and occurrence transfer; full abstraction; K7PL fairness | L2 |
| Chord diagrams | direct neighbour | Scalar planar calculation in Lean; ordered join and cut | Process coherence, journal equality | L2 |
| Quantum calculi | out of scope | Exclusion documented | None | none |
| Join-calculus | constitutive | Matching costs on snapshots: plain, keyed and sequential reception; 4,681 queues | Coverage and determinism proofs; concurrent insertion and cancellation; locality; native atomicity | L2, L1 |
| Psi-calculi | partial borrowing | Binary sorted substitution; matching by prefix permissions refuted | Instance (equivariance, sorts, compatibility, subsort), congruence, join and link cases | L2 |
| Session calculi | constitutive | Lean: single-cut progress, finite binary duality (Jacobs); FIFO lifting on 13 pairs | Type preservation, wait-graph simulation, closure, general graph invariant | L2 |
| Graded sessions | direct neighbour | Lean channel, server and payload signatures; two traces | Grade placement and adoption, compared in #356 | L2, L1 |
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

### Theories not yet inventoried

[#356][coverage] owns their inventory. Each becomes a row above once its primary result, hypotheses,
model and limits are located.

| Area | Possible transfer target |
|---|---|
| Categorical models of inclusion, conservativity and erasure | Layer inclusions and erasure maps |
| Graded distributive laws and value-indexed grading | Branch joins of grades |
| Induction, coinduction, well-founded descent, guarded productivity | L3 termination and L2 productivity |
| Recognisers and transducers on words, trees and nested structures | Patterns compiled to automata, readers |
| Value constraints, abstract interpretation, decision procedures, certificates | Refinements and solver answers |
| Native parallel cost, locality, cache and communication | L1 performance claims |
| Weak memory, hardware consistency, provenance, separation, borrowing, reclamation | Arenas, foreign and unsafe boundaries |
| Information flow, integrity, declassification, authority, side channels | Noninterference and `declassify` |
| Crash recovery, partial writes, partitions, external effects, isolation | Durable isolated execution |
| Developer intent, contracts and application-level validation | Contracts and diagnostics |

### Bounded models available after #350

The [model registry][models] holds 16 families. The pairing below is proposed here. A bounded
verdict is evidence at its bounds only, and none discharges a proof.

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

## Transfer to-do list

### Operational semantics and durable traces

[Start at OperationalSemantics.lean](../spec/Spec/C4/OperationalSemantics.lean)

- [ ] Define the complete state space: sequential and concurrent configurations, process/mailbox state, arena state, event trace and initial-state contract.
- [ ] Define a labelled transition system, its action alphabet and erasure to the current unlabelled reduction.
- [ ] Decompose the current big-step `parallel`/`vmap` rules into elementary interleaving transitions.
- [ ] Define local terminality, global finality, quiescence, deadlock, infinite execution and silent divergence separately.
- [ ] Define observations, barbs where needed, traces, contexts, strong and weak bisimulation and congruence.
- [ ] Prove completeness of dependency recording, fresh process allocation, retirement, and composition with the single-frame model.
- [ ] Relate identifiers, guard selection and effects of nested occurrences to source steps.
- [ ] Relate nested traces to the composite effect and the interpreter's actual time channel.
- [ ] Once #356 compares drainage with journal handoff, prove conservation for the chosen lifecycle.
- [ ] Establish the runtime observation map, fair-path interpretation, needed alternation and the five Gorla criteria. Keep property logic, encoding and session research active independently of fork/join and H1–H3.

### Property logic

[Start at VerificationAndTestStrategies.lean](../spec/Spec/C6/VerificationAndTestStrategies.lean)

- [ ] Select the fragment K7PL actually needs: syntax, interpretation, positivity, μ and ν fixed points, modalities.
- [ ] Decide alternation, name quantification, data and spatial operators from concrete properties. Keep both alternation scopes until #356 compares them.
- [ ] Define safety, liveness, progress, starvation and weak and strong fairness over enabled transitions.
- [ ] Keep `next` discrete. Treat dense or continuous time as a separate extension.
- [ ] Complete Wilke's Theorem 1 for recursion. Flatten return segments to the priority machine and transcribe the general separation argument.
- [ ] Transport fair paths from C4 to actor transitions. Preserve the difference between step count and elapsed time.
- [ ] Establish decidability bounds for the chosen logic and transition-system class, with witness models and counterexamples.

### Translation from λ to π and equivalences

[Start at UnderlyingProcessCalculus.lean](../spec/Spec/C4/UnderlyingProcessCalculus.lean)

- [ ] Fix each source λ fragment and its evaluation strategy: pure, linear or affine, polymorphic, control.
- [ ] Fix the π target: synchronous or asynchronous communication, restriction, replication, structural congruence, observations.
- [ ] Define adequacy over complete configurations (term, arena state and trace).
- [ ] Separate type preservation, forward and backward simulation, bisimulation, observational equivalence and full abstraction.
- [ ] Give a constructor-by-constructor encoding, proofs and counterexamples.
- [ ] Establish or refute each of the five translation criteria on a declared source/target pair. Complete the instance and inheritance obligations for psi and the preservation proof for sessions.
- [ ] Complete arbitrary first steps and commutation on the quotient. Then prove operational soundness, reverse success and divergence reflection on processes.
- [ ] Adopt or reject an L3 observer (Böhm, Lévy–Longo or Lassen) under an explicit strategy, then transport it to π.
- [ ] Compare typed, linear and asynchronous π fragments only where K7PL's channel discipline requires it.
- [ ] Once #356 has compared them, transfer the chosen readings of return (substitution or private communication), cut or relay, and prefix or final journal, with the time channel, unused outputs, capture and grades.

### Binding, elaboration and executable observations

[Start at TypingRules.lean](../spec/Spec/C3/TypingRules.lean)

- [ ] Prove scope and linear usage across binders. General congruence, fair simulation and durable replay stay open.
- [ ] Demo make internal elaboration/tick steps unobservable and verify the corresponding τ-laws.
- [ ] Demo fresh name consumed linearly, capture impossible, and proof of the nominal/scope invariant.
- [ ] Transfer linear opening to sorted syntax and to usage across branches.
- [ ] Prove normalisation for the actual expansion rules. Test them against the explicit-substitution counterexample: a scope index alone cannot discharge termination.
- [ ] Keep full hygiene, the graded law, recursive expansion and surface binding as separate obligations.

### Functional and graded structure

[Start at SixMetatheorySchemas.lean](../spec/Spec/C2/SixMetatheorySchemas.lean)

- [ ] Prove transfer through partial contexts, graded adjunction laws, K7PL consistency and L2 sharing. Preserve both closure and delegation studies.
- [ ] Prove the graded transfer, client parametricity and the link from causal order to complete journal replay. Keep the per-resource comparison separate.
- [ ] Instantiate relevant C2 metatheory schemas: substitution commutation, translation preservation, induction/coinduction, termination/productivity, coherence and refinement.
- [ ] Separate coeffects, grades, modes, effects and time costs; verify composition laws on actual K7PL operations.
- [ ] Establish the CBPV/F ⊣ U correspondence and its thunkability conditions.
- [ ] Prove graded substitution and termination for L3. Transcribe Loader's Theorem 3.12 separately.
- [ ] Transfer exact-count substitution through partial budget transport, then to zones and effectful substitution.
- [ ] Bound λμ, shift/reset, explicit substitutions, differential λ, κ, combinatory logic and dependent Π to the fragments K7PL uses. Keep each comparison and demonstration.
- [ ] Prove general simultaneous substitution and erasure for indexed grades.
- [ ] Relate the full L3 train language to the checked κ fragment: higher-order arguments, budgeted specialisation, stack bounds, floating-point reduction order.
- [ ] Extend the categorical machine to general elimination and check the Wasm route.
- [ ] Transfer the sensitivity examples to effectful programs. Keep sensitivity apart from budget and journal.

### Effects, handlers and control

[Start at OpenStructuresEffectsAndMetatheory.lean](../spec/Spec/C3/OpenStructuresEffectsAndMetatheory.lean)

- [ ] Verify effect and handler signatures and laws, scoped effects included.
- [ ] Extend the finite ordered quotient to the transformer-monoid laws, normal forms, decidability and both temporal projections. Give counterexamples outside the hypotheses.
- [ ] Resolve unbounded repetition, Sc admission and handler costs. Prove graded hygiene, strong normalisation of expansion and full journal preservation. No control extension or phase policy adopted.
- [ ] Check capture typing, failure and trace preservation for graded resumptions. Keep multiple uses excluded.

### Encoding, sessions and joins

[Start at UnderlyingProcessCalculus.lean](../spec/Spec/C4/UnderlyingProcessCalculus.lean)

- [ ] Prove type preservation for K7PL's session encoding.
- [ ] Separate duality, local and global progress, deadlock freedom, starvation freedom and termination under fairness.
- [ ] Prove the simulation between the static dependency graph and dynamic wait-for graph, rule by rule; retain cyclic counterexamples outside the hypotheses.
- [ ] Once #356 has compared them, transfer the chosen End (conditional or closure-sensitive) and sharing discipline (leftover or graded). The author decides where the grade resides.
- [ ] Separate choreography from orchestration. Prove projection or give a counterexample. Recovery and delegation stay out until the author reopens them.
- [ ] Construct and verify the proposed psi-calculus instance: equivariance, sorts, compatibility predicates and subsort relation.
- [ ] Prove psi congruence and the extended join and link cases before importing any congruence.
- [ ] Prove join-pattern coverage and determinism; measure matching cost on a declared workload.
- [ ] Extend join selection to concurrent insertion and cancellation, distributed locality and native atomicity.
- [ ] Encode a K7PL actor in asynchronous π under uniqueness, freshness and persistence. Cover multi-message joins, open contexts and durable delivery.

### Concurrency, time and neighbouring semantics

[Start at ActorScale.lean](../spec/Spec/C4/ActorScale.lean)

- [ ] Separate scheduler fairness, memory propagation, message delivery and environment assumptions.
- [ ] Source the actor, CSP and Pony claims that remain in C4.
- [ ] Transfer the τ-laws to each hidden class of the language LTS, timed contexts included.
- [ ] Extend Hennessy–Milner and weak equivalence under choice to mobile names and K7PL contexts.
- [ ] Transfer refusals and divergence to actor scheduling.
- [ ] Transfer fair refinement to activation and occurrences.
- [ ] Keep deterministic delay, dense time and exponential rates apart. Calibrate before any performance claim.
- [ ] Extend election beyond rings of three to five and check the Herescu–Palamidessi correspondence. Keep probability outside the safety core.
- [ ] Transfer fixed-region ownership to admission, mobility and dynamic partitions.
- [ ] Check whether a fusion quotient conflates linear rights in K7PL session worlds.
- [ ] Extend relative pushouts to general matching, and the planar composition to process coherence and journal equality.

### Native execution and recovery

[Start at MemoryModels.lean](../spec/Spec/C4/MemoryModels.lean)

- [ ] Resolve collisions on linear fields. Prove fusion, erasure, Wasm preservation and constant-time publication with replay.
- [ ] Establish safe reclamation across replay. Prove scheduling determinism and compiler correctness. Keep empty inputs and rounding order open.
- [ ] Check freshness, eventual completion and rank preservation of destinations.
- [ ] Transfer the measured permission protocol of columnar arenas to typed K7PL operations. Logical traffic cannot settle hardware costs.

### Datalog across the layers

[Start at the Datalog study][datalog]. #353 owns the study and the interface choice.

- [ ] L3: transfer stratification, the rejection witness and termination per stratum. Check Datafun's Lemma 4 hypotheses on each stratum.
- [ ] L2: transfer productivity, completion of an input version, retractions, failure and replay.
- [ ] L1: transfer partitioned joins, ownership, reclamation and capacity limits, with measurements.
- [ ] Relate the three executions to the same committed answer, with negative controls.

### Resume each proof when its kernel premise exists

[Start at EffectiveKernel.lean](../spec/Spec/C3/EffectiveKernel.lean)

- [ ] Derive initial root issuance and write authority uniqueness (H1) from the arena rules.
- [ ] Derive admissibility, context composition, binding-to-cell mapping and read permissions.
- [ ] Justify `vmap` closure sharing under the actual capture and forcing rules.
- [ ] Prove primitive erasure and faithful recording of writes and permission changes. Instantiate the macro correspondence and interpreter proofs on the relevant source fragment.

### Theories still to inventory

- [ ] Add a row for each area of [#356][coverage] once its primary result is located: categorical models, graded distributive laws, induction and coinduction, recognisers and transducers, value constraints, parallel cost, weak memory, information flow, failure and persistence, developer intent.
- [ ] Wait for #356's notation decision before any transfer that touches the layer readers or their refusal codes.

### Evidence and bookkeeping

- [ ] Give each transfer its primary reference, hypotheses, artefact and version, command, expected and observed result, counterexample, limits, status and CI link.
- [ ] Pair each transfer with its bounded model family after #350. Report a bounded verdict as bounded.
- [ ] Wait for the reader repair in #350 (68 detected results against 69 headers) before transferring the exchange proposition.
- [ ] Record each unresolved link as « à surveiller dans la littérature » with terms, sources, date and the reason to revisit.

[pr352]: https://github.com/AntheaLiles/k7pl/pull/352
[roadmap]: https://github.com/AntheaLiles/k7pl/blob/1df654241e22e23d30c4bbd211ef82e0321629d4/wiki/calculi-foundations-roadmap.md
[plan]: https://github.com/AntheaLiles/k7pl/blob/1df654241e22e23d30c4bbd211ef82e0321629d4/wiki/calculi-foundations-execution-plan.md
[carried]: https://github.com/AntheaLiles/k7pl/blob/1df654241e22e23d30c4bbd211ef82e0321629d4/wiki/calculi-foundations-execution-plan.md#work-carried-forward-from-pr-352
[datalog]: https://github.com/AntheaLiles/k7pl/blob/89dcd48d94b6dbe48c6b4b279242df84929dec16/theoretical-projects/datalog-layer-integration.md
[coverage]: https://github.com/AntheaLiles/k7pl/blob/ee9f53de09837af5ade59b8eb20c7cbae6cb57f7/theoretical-projects/notation-and-theory-coverage.md
[models]: https://github.com/AntheaLiles/k7pl/blob/f33cf13111e27bf92303f2a45b3c8a60a45c4a52/models/TLC-PROFILES.json
