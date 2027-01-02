<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# K7PL — Calculi foundations execution plan

Planning baseline: 2026-12-25
The [handoff](#review-rows-by-destination) separates three local checks from work in #356 and #357.
The seven work packages span several PRs. Their scientific acceptance criteria still apply.
Detailed inventory: [calculi-foundations-roadmap.md](calculi-foundations-roadmap.md).
Evidence audit: [calculi-foundations-evidence-audit.md](calculi-foundations-evidence-audit.md).
L1.1 work record: [calculi-l1-1-transition-system.md](calculi-l1-1-transition-system.md).

## 1. Governance

This plan orders work across #352, #356 and #357 by potential impact on the normative specification. The roadmap is the live inventory. Its [historical reconciliation](calculi-foundations-evidence-audit.md#4-initial-bibliography-and-ci-correction) distinguishes review snapshots. The lots below group them by semantic dependency, deliverable and acceptance condition.

No lot is closed by a literature citation, a prose explanation, a sketch, or a bounded model check alone. Every claim must be matched to the evidence class that supports it: Lean proof, mathematical proof, bounded model checking, runtime experiment, or documentary comparison. No result established for a source calculus transfers automatically to K7PL.

## 2. Priority order

### L1 — Transition semantics and property logic (critical)

**Current status:** L1.1 in progress. C1 and C3 now distinguish the restored design targets from correspondence results.

1. Define the complete state space: sequential and concurrent configurations, process/mailbox state, arena state, event trace and initial-state contract.
2. Define a labelled transition system, its action alphabet and erasure to the current unlabelled reduction.
3. Decompose the current big-step `parallel`/`vmap` rules into elementary interleaving transitions.
4. Define local terminality, global finality, quiescence, deadlock, infinite execution and silent divergence separately.
5. Define observations, barbs if needed, traces, contexts, strong/weak bisimulation and congruence.
6. Select the property-logic fragment actually required by K7PL: syntax, interpretation, positivity, μ/ν fixed points and modalities.
7. Decide whether alternation, name quantification, data operators or spatial operators are required by a concrete property.
8. Define safety, liveness, progress, starvation and weak/strong fairness over explicit enabled transitions and executions.
9. Keep `next` discrete as currently stated. Dense or continuous time is a separate extension.
10. Establish decidability bounds for the chosen logic and transition-system class; construct witness models, counterexamples and reproducible checks.

**Acceptance:** a complete LTS contract and rule mapping; justified property fragment; explicit fairness and environment assumptions; reproducible positive and negative models; no unsupported transfer of Hennessy–Milner, Janin–Walukiewicz, automata or parity-game results.

### L2 — Equivalences and λ-to-π translation (critical)

1. Fix each source λ fragment actually used: pure, linear/affine, polymorphic, control and evaluation strategy.
2. Fix the π target: synchronous/asynchronous communication, restriction, names, replication, structural congruence and observations.
3. Define adequacy over complete configurations (term, arena state and trace).
4. Separate type preservation, forward simulation, backward simulation, bisimulation, observational equivalence and full abstraction.
5. Assess Gorla's five criteria independently: compositionality, name invariance, operational correspondence, divergence reflection and success sensitivity.
6. Give a constructor-by-constructor encoding, proofs and counterexamples.
7. Treat Böhm trees, Lévy–Longo trees and Lassen's normal-form bisimulation only under an explicit observation and evaluation strategy.
8. Compare typed, linear and asynchronous π fragments only where K7PL's channel discipline requires it.

**Acceptance:** a defined encoding with criterion-by-criterion evidence and a precise boundary on every fidelity claim.

### L3 — Session types, linearity and process calculi (very high)

1. Prove type preservation for K7PL's session encoding.
2. Separate protocol duality, local/global progress, deadlock freedom, starvation freedom and termination under fairness.
3. Prove the simulation between the static dependency graph and dynamic wait-for graph, rule by rule; retain cyclic counterexamples outside the hypotheses.
4. Decide whether leftover typing and graded channel sharing are adopted, adapted or excluded.
5. Construct and verify the proposed psi-calculus instance: equivariance, sorts, compatibility predicates and subsort relation.
6. Prove join-pattern coverage and determinism; measure matching cost on a declared workload.
7. Separate choreography from orchestration and global types from global states; prove projection or provide a counterexample.

**Acceptance:** explicit session guarantees, type preservation and graph simulation under stated hypotheses; checked psi-calculus obligations; reproducible join demonstration.

### L4 — Functional substrate, grades, effects and control (very high)

1. Specify the exact λ fragments used by K7PL, including grammar, typing, reduction and evaluation strategy.
2. Instantiate relevant C2 metatheory schemas: substitution commutation, translation preservation, induction/coinduction, termination/productivity, coherence and refinement.
3. Separate coeffects, grades, modes, effects and time costs; verify composition laws on actual K7PL operations.
4. Establish the CBPV/F ⊣ U correspondence and its thunkability conditions.
5. Verify algebraic-effect and handler signatures/laws, including scoped effects.
6. Prove transformer-monoid laws and normal-form claims; give counterexamples outside assumptions.
7. Bound λμ, shift/reset, explicit substitutions, differential λ, κ-calculus, combinatory logic and dependent Π to fragments actually used; record any exclusions without dropping the comparisons and demonstrations in the roadmap.

**Acceptance:** coherent functional core; instantiated metatheory obligations; proofs/counterexamples for each adopted mechanism; explicit separation of inherited results and K7PL adaptations.

### L5 — Concurrent, temporal and neighbouring semantics (high)

1. Distinguish the original actor model, later Agha-style models and industrial Erlang/OTP semantics.
2. Source the actor, CSP/Hoare and Pony claims that remain in C4.
3. Define fairness over transitions; separate scheduler fairness, memory propagation, message delivery and environment assumptions.
4. Bound the Petri-net analogy: markings, atomic transitions, partial orders and join patterns.
5. Separate deterministic delay, dense/continuous time and exponential rates; PEPA is a performance model, not a deadline guarantee.
6. Separate probability from scheduling nondeterminism; retain probabilistic calculi outside the core unless the scope is reopened.
7. Compare CCS/CSP/π only for labels, silent actions, hiding, divergence, traces, failures and congruence actually used.
8. Treat ambients/authority/arenas, name fusion, bigraphs and CHAM as targeted contrasts, not automatic K7PL sublanguages.

**Acceptance:** sourced lineage, explicit fairness and time assumptions, and no transfer of guarantees across distinct models.

### L6 — Neighbouring calculi and case studies (medium/high)

1. Resolve the C4/C7 Datalog scope tension: language extension or descriptive case study.
2. Define the relation domain, order, height, immediate-consequence operator and monotonicity hypotheses.
3. Source and verify stratified negation for the required comparison. Keep adoption in the language separate.
4. Build a minimal reproducible naïve and semi-naïve engine with rule/data fixtures and per-round deltas.
5. Measure rounds, locality/accesses, fact volume, coercion cost and memory on declared datasets.
6. Compare semiring provenance with the solver budget on the case-study fixture. Keep language adoption separate.
7. Tie destinations and ownership, refinements, chord diagrams, graded parametricity and differential λ to concrete claims. Document a failed transfer alongside its required example.

**Acceptance:** explicit scope decision, reproducible engine, termination proof under exact hypotheses, measured results and limits.

### L7 — Boundaries, exclusions, bibliography and editorial consolidation (structural)

1. Resolve remaining notation collisions with occurrence, meaning, context and notation decision; do not repeat distinctions already fixed in C1.
2. Add primary-source references only where a specific K7PL passage uses them.
3. Check the existing Gorla and Bancilhon–Ramakrishnan citations. Verify the stratification and actor sources before citing.
4. Reconcile uncited-reference decisions with actual citations.
5. Regenerate `tools/SpecBib.lean` through the repository generator; never edit generated output manually.
6. Produce the calculus × chapter × status × evidence matrix and the reproducibility dossier.

**Acceptance:** coherent bibliography, traceable primary citations, non-redundant glossary and claim/evidence matrix.

## 3. Dependencies

The work packages below refer to the plan. Language layers are named explicitly.
The project uses sedimentation to test the compatibility of published theories across the three layers.
Native parallel performance, memory safety without GC or reference counting, and durable isolated execution
are the design objectives. Formal verification serves those objectives.

- First, develop the modal property logic on parameterized systems. Translate the published results on
  fairness and automata. Binding them to K7PL requires an observation function and environment contract.
- In parallel, L2 compares each Gorla criterion against the available translation clauses. Track typing,
  contextual full abstraction and modal transport separately. Study published operational relations now.
  L1.1 blocks the complete configuration correspondence, not the literature work.
- L3 can transcribe the published session results and isolate their context and graph invariants now.
  Guard, timeout, delegation and recovery require a separate transfer analysis. No dependency on H1
  is presumed for abstract process results.
- Continue foundational genealogy and explicit contrasts, in that order. L4–L7 remain open.
  Give each imported law its hypotheses, including composition, units, associativity and exchange.
- Restrict kernel-dependent deferral to the rows in §6. The cost is an unresolved source guarantee
  for parallel writes and reads. Snapshot experiments cannot choose the native memory model.
  Resume at the missing rule or interface, independently of other branches.

## 4. Common evidence protocol

Use the existing statement, declaration or profile as the unit of review. Each demonstration records: statement and hypotheses; primary source; exact K7PL artefact; toolchain/version/command; expected and observed result; counterexample and limits; commit and CI run; and the precise documentary consequence.

A Lean theorem, a bounded TLC/model-checking run, a runtime test, and a refinement proof are different evidence classes. They must not be reported as interchangeable.

Current phase. Reconstruct the proofs used from the literature in Lean 4 before attempting original
K7PL proofs. At each declaration give the canonical reference key, exact result or equation, direction,
domain and assumptions. Link back from the corresponding claim. Audit the axiom set and replay the kernel.
A reconstruction verifies the source result under the recorded interpretation. To transfer it, match all
hypotheses and the conclusion to the relevant layer. Report changed hypotheses explicitly.
Keep earlier independent K7PL lemmas as local evidence. Never assign them a retrospective source.

For a missing connection, search for the specific law and both constructions, including variant notation.
Record the primary result examined, its boundary and the next literature trigger at the affected claim.
If the search is inconclusive, mark it « à surveiller dans la littérature ». Do not assert nonexistence,
invent a connecting theorem or impose a new restriction merely to make a source theorem applicable.

## 5. Current execution ledger

| Work item | Status | Evidence |
| --- | --- | --- |
| Initial evidence audit and plan | Published | PR #352 documentation |
| Bibliography count and stale Wadler decision | Corrected | `references.json`, `SpecBib.lean`, C3 citation |
| L1.1 — LTS contract | In progress. Rule mapping audited. The execution policy remains open. | [Checked fragment](calculi-l1-1-transition-system.md#57-candidate-forkjoin-decomposition-and-checked-fragment) and [TLA-08 results](../models/CHAPTER-COVERAGE.md#472-tla-08-snapshotoverlay-extension). Lean relates independent finite paths and disjoint snapshot joins. A checked hand-off witness separates instantaneous ownership from historical separation. The [partitioned fork](calculi-l1-1-transition-system.md#58-from-c3-usage-to-cell-level-separation) derives cell exclusivity and the local write law for a single pre-partitioned arena under a projected usage bound. |
| L1.1 — causal traces | Proved for one independent frame | [Lean results and counterexample](calculi-l1-1-transition-system.md#59-causality-and-linear-extensions-of-a-single-fork). Normalized frontier, exact recovery of causality and prefix updates for arbitrary finite branch lengths. |
| L1.1 — finality | [Two closed profiles](calculi-specification-evidence.md#progress-in-a-closed-batch) | Drainage and journal handoff differ on recorded residuals. Define the actual lifecycle and prove conservation before transfer. |
| L1.1 — source correspondence | Kernel-dependent proofs deferred to §6 | Continue work on global identity, message dependencies, nested frames, process completion, residual messages and environment closure. |
| L1.1 — nested occurrences | Candidate proof | [Append-only history and message dependencies](calculi-l1-1-transition-system.md#510-nested-occurrences-and-message-dependencies). Relate identifiers, guard selection and effects to source steps. |
| L1 — property logic | Published results transcribed | [Tarski](../proofs/Metatheory/Tarski.lean) covers monotone maps on complete lattices. [Lamport §5.3](../proofs/Metatheory/ActionFairness.lean) treats one action. [Incoming labels](../proofs/Metatheory/LabelledFairness.lean) preserve both fairness verdicts and characterise exact occurrence erasure. [Wilke, Theorem 3](../proofs/Metatheory/Wilke.lean) relates acceptance to parity games. [Example 1](../proofs/Metatheory/WilkePaths.lean) covers the path queries. The [scheduler](calculi-specification-evidence.md#scheduler-profile-and-differential-replay) exercises fairness on one graph. [Recursive segments](../proofs/Metatheory/WilkeSegments.lean) verify odd and even re-entry. [Entry priorities](../proofs/Metatheory/WilkePriority.lean) settle the two branch cases. [Positive substitution](../proofs/Metatheory/WilkeComposition.lean) covers disjoint machines. [Unfolding](../proofs/Metatheory/WilkeUnfold.lean) gives a fixed point. [Lemma 5](../proofs/Metatheory/WilkeExtrema.lean) identifies both extrema. [Recursive compilation](../proofs/Metatheory/WilkeCompiler.lean) preserves satisfaction and gives the parity game equivalence. [Separation](../proofs/Metatheory/AlternationFree.lean) holds on infinite binary trees. [Parrow et al., §3](calculi-specification-evidence.md#nominal-observations-and-bisimulation) give both directions under nominal laws. Profile selection, runtime projection and fair-path transport remain open. |
| L2 — Boudol | [Chosen private path and quotient](../proofs/Metatheory/PrivateSteps.lean) | [Scoped contexts](../proofs/Metatheory/BoudolContexts.lean) preserve filling. [Path lifting](../proofs/Metatheory/ProcessPaths.lean) retains final congruence. [Normal form](../proofs/Metatheory/CommunicationForm.lean) and [expansion reflection](../proofs/Metatheory/ReplicationReflection.lean) hold. [Preparation](../proofs/Metatheory/PreparedReduction.lean) and [two private moves after any first step](../proofs/Metatheory/PrefixDelivery.lean) hold. [Competing steps](../proofs/Metatheory/PlainPeak.lean) have plain residuals. [Class paths](../proofs/Metatheory/AsyncPaths.lean) retain asynchrony. [Observation 1](../proofs/Metatheory/ScopeMatching.lean) and [private commutation](../proofs/Metatheory/PrivateCommutation.lean) hold for the scoped fragment. [Lemma 7](../proofs/Metatheory/SourceRecognition.lean) restores the source context. [Theorems 1–3](../proofs/Metatheory/ReferencePaths.lean) give class completion, reachable success equivalence and divergence reflection. [Literal completion](calculi-specification-evidence.md#literal-completion-and-final-congruence) fails for the current representatives. |
| L2 — translation | [Properties classified](calculi-specification-evidence.md#status-of-the-process-translation) | [Success and divergence](../proofs/Metatheory/OperationalCorrespondence.lean) and [full abstraction](../proofs/Metatheory/FullAbstraction.lean) are transcribed for abstract relations. The [time projection](calculi-specification-evidence.md#transfers-and-observable-prefixes) compares two transfer mechanisms. Full fidelity and all [five checks](calculi-specification-evidence.md#translation-criteria) remain open for K7PL. |
| L3 — join selection | [Search and receive](calculi-specification-evidence.md#join-search-and-receive) | Finite probes and residuals. Native atomicity, distributed locality and fairness remain open. |
| L3 — sorted substitution | [Binary fragment](calculi-specification-evidence.md#sorted-substitution) | Checked substitution and a failed matching rule. No inherited congruence. |
| L3 — binary progress | [Binary cut and FIFO](calculi-specification-evidence.md#binary-cut-and-fifo) | Single-cut proof and bounded lifting. General wait simulation remains open. |
| L3 — graded sessions | [Shared and replicated uses](calculi-specification-evidence.md#graded-session-uses) | [Channel, server and payload signatures](../proofs/Metatheory/GradedFork.lean) and [paired leftovers](calculi-specification-evidence.md#leftovers-and-protocol-order). Framing and parallel swap hold for natural pairs. The four filters accept 96, 24, 6 and 2 words. Grade placement and adoption deferred. |
| L3 — multiparty sessions | [Projection and replacement](calculi-specification-evidence.md#role-projection-and-recovery) | Two published examples and one extended protocol. No transfer to recovery or delegation. |
| L3 — join and psi | Counterexamples checked | Disjoint clauses can compete for occurrences. Equal substitution sorts do not imply identity of usage preorders. [Jacobs](../proofs/Metatheory/SessionDuality.lean) treats duality on finite binary protocols. The [session sources](calculi-specification-evidence.md#published-results-and-lean-transcriptions) identify distinct progress and preservation hypotheses. Full transfer remains open. |
| L4 — reference β | Confluence on annotated preterms | [Church–Rosser and uniqueness](../proofs/Metatheory/LambdaConfluence.lean) concern full β. Parallel contraction here says nothing about scheduling concurrent branches. |
| L4 — stream representation | [Discrete and stream completeness](calculi-specification-evidence.md#continuous-stream-functions) | Total streams supply the next input. Check availability, reactivation and the observation map before any claim about actors. |
| L4 — reference termination | [Strong normalisation](../proofs/Metatheory/LambdaNormalization.lean) at simple arrow types | The reducibility proof covers all full β steps. The graded translation must also account for potentially infinite sequences of erased steps. |
| L4 — polymorphism | [Graded diagonal and trace controls](calculi-specification-evidence.md#polymorphism-grades-and-observations) | Reference module operations verified. A proof for all typed clients and a transfer to concurrent traces remain open. |
| L4 — linear sessions | [Term encoding and cut](calculi-specification-evidence.md#linear-channels-as-functions) | Seven local typing derivations in the linear target. The term example does not establish a simulation of K7PL configurations. |
| L4 — linear and graded substitution | [GrMini and mode controls](calculi-specification-evidence.md#graded-substitution-and-modes) | Exact-count proofs, finite time and order cases. Transfer through partial budget transport remains open. |
| L4 — CBPV | [Suspension and demand](calculi-specification-evidence.md#suspension-demand-and-sharing) | Reference inconsistency argument and finite usage matrix. Prove graded naturality, triangles, compatibility and L2 sharing separately. |
| L4 — effects | [Reference handlers](calculi-specification-evidence.md#handling-and-delimitation) and [C3 transformers](calculi-specification-evidence.md#scoped-transformers-and-their-limits) | [Sequencing and the forwarding counterexample](../proofs/Metatheory/ScopedForwarding.lean) on typed trees. [Finite quotient](calculi-specification-evidence.md#a-decidable-ordered-quotient-for-scoped-annotations) with an exact membership procedure. Resolve the ω counterexample and admission of zero repetitions before claiming preservation. |
| L4 — control | [Graded resumptions](calculi-specification-evidence.md#graded-resumptions-and-control) | Sequential experimental handler. Keep multiple uses excluded. Check capture typing, failure and trace preservation separately. |
| L4 — explicit substitutions | [Scope transport](calculi-specification-evidence.md#scope-transport-and-strong-normalisation) | [Melliès in Lean](../proofs/Metatheory/ExplicitLoop.lean) refutes preservation for explicit composition, [even on closed terms](../proofs/Metatheory/ExplicitScope.lean). Two direct traversals terminate. Resolve open template transport and prove normalisation for the actual expansion rules. |
| L4 — resource and differential calculi | [Two Lean examples and a scalar comparison](calculi-specification-evidence.md#resources-and-differentiation) | Keep directional sensitivity separate from budget and full journal equality. |
| L4 — patterns | [Conditional and exhaustive tuple selection](calculi-specification-evidence.md#pattern-matching-and-occurrence-selection) | Distinguish deterministic filtering from atomic consumption and replay. |
| L4 — κ-calculus | [Context and stack experiment](calculi-specification-evidence.md#contextual-calculus-and-trains) | Function model and integer fragment. General parsing, stack bounds, modifiers and reproducible parallel arithmetic remain open. |
| L4 — functional core | Restricted proof | C3 value substitution and a return-only β case under explicit laws. |
| L5 — process observations | [Refusals and hiding](calculi-specification-evidence.md#traces-refusals-and-divergence) | Finite checks and a published refusal table. No transfer to actor scheduling. |
| L5 — spatial boundaries | [Ownership transfer](calculi-specification-evidence.md#spatial-boundaries) | TLC checks enabled writes on fixed regions. Admission, mobility and dynamic partitions remain separate. |
| L5 — name fusion | [Substitution and worlds](calculi-specification-evidence.md#name-fusion) | Lean checks the catalyst substitution. A strong step separates a guarded pair. Preservation of session worlds remains open. |
| L5 — four uses of rho | [Source distinctions](calculi-specification-evidence.md#four-uses-of-rho) | Only the exclusion trigger was checked. First-class pattern rewriting would require a new demonstration. |
| L5 — silent steps | [Root condition and deadline](calculi-specification-evidence.md#silent-steps-and-deadlines) | [T1–T3](../proofs/Metatheory/SilentProjection.lean) after hiding both events on closed terms. Tick erasure can change readiness. Hiding can mask productivity. Transport to C4 stays open. |
| L5 — bigraphs | [Contexts and labels](calculi-specification-evidence.md#places-links-and-reaction-labels) | One additive RPO and a separating receiver. Full bigraph and K7PL congruence remain open. |
| L5 — chemical machine | [Same keyed reaction](calculi-specification-evidence.md#membranes-and-local-consumption) | Moving one deadline or two results restores the same pairs. Permission and cost are independent. |
| L5 — actors | [Guarded input and replay](calculi-specification-evidence.md#actor-reception-and-replay) | Two unary clauses. Serial reception alone guarantees neither selection order nor recovery. |
| L5 — nominal binding | [Freshness and use](calculi-specification-evidence.md#freshness-and-use) | [Linear opening](../proofs/Metatheory/LinearNames.lean) checks scope, recovery and a single use under nested binders. Graded branch transfer remains open. |
| L5 — Petri nets | [Cuts and histories](calculi-specification-evidence.md#unfolding-a-join) | Fixed one-shot deposits. Equal terminal marking, different join parents. No name creation. |
| L5 — timed service | [TCTL and PEPA](calculi-specification-evidence.md#deadline-and-rate) | Exact interval endpoints for a two-phase chain. Illustrative rates do not imply a bound. |
| L5 — probability | [Election under scheduling](calculi-specification-evidence.md#transition-groups-and-election) | [Ring certificates](calculi-specification-evidence.md#almost-sure-election-without-scheduler-fairness) cover all schedulers for sizes 3–5. The separate retry and notice issues remain open. |
| L5 — neighbouring semantics | Partial comparison | [Actors, CSP, OTP, Pony and ambients](../spec/Spec/C4/ActorScale.lean) and [CCS](../spec/Spec/C4/UnderlyingProcessCalculus.lean) distinguish the source mechanisms. K7PL congruence, failure, delivery, matching cost and timed profiles remain open. |
| L6 — combinators | [CAM on products](calculi-specification-evidence.md#categorical-machine) | Six typed steps and a bounded compiler. No general elimination or Wasm transfer. |
| L6 — object contrast | [Rows, receivers and lenses](calculi-specification-evidence.md#fields-and-receivers) | Documented exclusion. Composition on total lenses does not prove a frame law or fusion. |
| L6 — indexed grades | [Traversal and erased contexts](calculi-specification-evidence.md#indexed-traversal) | Arithmetic and one finite instance. No general substitution or erasure transfer. |
| L6 — destinations | [Scope ages and slot obligations](calculi-specification-evidence.md#destination-obligations) | Two-hole experiment. Keep H1, completion, rank preservation, replay and constant-time publication open. |
| L6 — call graph | [Read windows and locality](calculi-specification-evidence.md#read-windows-and-locality) | [Permission traffic](calculi-specification-evidence.md#access-rights-on-a-recorded-call-graph) measured on a checker trace. K7PL typing remains open. |
| L6 — fair refinement | [Service projection](calculi-specification-evidence.md#fair-refinement) | Weak fairness on a reference machine. Activation and occurrence transfer for K7PL remain open. |
| L6 — planar composition | [Ordered join and cut](calculi-specification-evidence.md#ordered-join-and-cut) | Typed equation for one wiring. No process coherence or replay transfer. |
| L6 — quantum contrast | [Classical resource discipline](calculi-specification-evidence.md#classical-resource-discipline) | Existing exclusion documented. No quantum demonstration. |
| L6 — case study III | [Stratification and path counts](calculi-specification-evidence.md#strata-and-provenance) | Finite signed graph theorem and bounded comparison. Native conversion, recovery and hardware costs remain open. |
| L7 — adoption | [Criteria and roles](../spec/Spec/Conclusion.lean) | Congruence, distributed cost and resource use. Distinct from the five encoding criteria. No new adoption. |
| L7 — editorial evidence | In progress | [All 39 use sites](calculi-specification-evidence.md#chapter-and-source-matrix), [shared notation](calculi-specification-evidence.md#reading-shared-notation), canonical notices and generated SpecBib checked separately. |

Independent work is authorized while L1.1 is open. The [inventory](calculi-foundations-roadmap.md) tracks remaining tasks, including conditions on exclusions.

### Work carried forward from PR #352

The author accepted carrying unfinished demonstrations forward. The PR checklists now
track work at its destination. A transfer changes responsibility only. All hypotheses,
negative controls, limitations and scientific acceptance criteria remain in force.

- [#356 source work](https://github.com/AntheaLiles/k7pl/blob/123afc2a4ce0ab1acb5886e2450d08abe581f0dd/theoretical-projects/notation-and-theory-coverage.md#source-transcriptions-from-352) starts from the eight untranscribed
  entries and the partial results in the [ledger](calculi-specification-evidence.md#published-results-and-lean-transcriptions).
  Keep the literature watch, phase 3 comparisons and Datalog study from closed #353 there.
  [Decisions](https://github.com/AntheaLiles/k7pl/blob/123afc2a4ce0ab1acb5886e2450d08abe581f0dd/theoretical-projects/notation-and-theory-coverage.md#final-decisions) are the last stage of #356, after the evidence and comparisons.
- [#357](https://github.com/AntheaLiles/k7pl/blob/043b4ff1f571e4e77f35193ab935d7aa2c981deb/theoretical-projects/theory-transfer-obligations.md#obligations-received-from-352) owns the phase 5 guarantees on actual K7PL rules.
  Use the four inputs in §6 independently. For a mixed question, #356 compares the alternatives
  and records the decision. #357 establishes or refutes its consequences on K7PL.
- [#352](#remaining-checks-in-352) retains verification of what it already reports.
  The [reproduction table](calculi-specification-evidence.md#evidence-added-after-the-integration-review)
  distinguishes local verification from historical workflows.

Resume at the affected artifact below. Use the original action in §2 and the corresponding ledger entry above
for its full scope. Update the statement, proof or profile with the disposition and limits before updating
the inventory. The missing kernel premises in §6 block only the transfers that require them.

| Artifact | Next discriminating check and cost of deferral |
|---|---|
| [C3 effective rules](../spec/Spec/C3/EffectiveKernel.lean) and [fork traces](calculi-l1-1-transition-system.md) | Relate the initial state, arena permissions, nested frames, allocation and message dependencies to elementary steps and erasure. Until then neither faithful replay nor general parallel safety follows. |
| [C4 observations](calculi-specification-evidence.md#five-observations-in-c4) and [C6 logic](calculi-specification-evidence.md#scope-of-the-property-logic) | Compare drainage with journal handoff on losses and residuals. Specify barbs, contexts, silent divergence and fair transport. Check whether the separation on infinite binary trees applies to reachable profiles. Compare both alternation scopes and assess nominal and spatial extensions separately before claiming decidability. |
| [C4 translation](../spec/Spec/C4/UnderlyingProcessCalculus.lean) and [inert paths](../proofs/Metatheory/InertPaths.lean) | The [self-payload control](../proofs/Metatheory/ReachabilityBoundary.lean) cannot be an entire reachable derivative. [Handshake roles](../proofs/Metatheory/HandshakeSorts.lean) also exclude self-payload outputs under guards and replication. Check which roles survive the K7PL clauses. [Weak correspondence](../proofs/Metatheory/ReferenceCorrespondence.lean) allows final congruence on representatives. Reconcile literal completion with the final swap control. Check each constructor, direct substitution versus private communication, cut versus relay, and prefix versus final journals. Typing, adequacy, the five Gorla criteria and full abstraction each require their own evidence. |
| [Session endpoints](calculi-specification-evidence.md#binary-cut-and-fifo) and [grades](calculi-specification-evidence.md#graded-session-uses) | Compare conditional and closure-sensitive End, delegation and exclusion, and leftover and graded use. Derive preservation and wait-graph simulation before claiming locality or global progress. |
| [Join selection](calculi-specification-evidence.md#join-search-and-receive) and [sorts](calculi-specification-evidence.md#sort-obligations) | Extend the measured snapshot policies to concurrent insertion and cancellation. Prove coverage and determinism. Verify the psi instance including substitution and equivariance before importing any congruence. |
| [C2 schemas](../spec/Spec/C2/SixMetatheorySchemas.lean) and [C3 typing](../spec/Spec/C3/TypingRules.lean) | Fix each source fragment and evaluation strategy. Check substitution, graded composition, exchange, CBPV sharing, parametricity and coherence on actual rules. Keep L3 termination separate from L2 productivity. |
| [Transformers](calculi-specification-evidence.md#scoped-transformers-and-their-limits) and [scope](calculi-specification-evidence.md#scope-transport-and-strong-normalisation) | Extend the finite ordered quotient to the full laws, normal forms, decidability and both temporal projections. Test expansion, hygiene and erased steps against the explicit-substitution counterexample. A scope index alone cannot discharge termination. |
| [Silent steps](calculi-specification-evidence.md#silent-steps-and-deadlines), [names](calculi-specification-evidence.md#freshness-and-use) and [election](calculi-specification-evidence.md#transition-groups-and-election) | Transfer finite hiding to timed contexts and linear opening to sorted syntax. Resolve the Table 3 discrepancy and election beyond the checked rings. Keep probabilistic and deterministic guarantees distinct. |
| [Destinations](calculi-specification-evidence.md#destination-obligations) and [columnar arenas](calculi-specification-evidence.md#read-windows-and-locality) | Check collisions, reclamation, erasure, native publication and recovery. Transfer the measured permission protocol to typed K7PL operations. Logical traffic cannot settle hardware costs. |
| [Verification dossier](calculi-specification-evidence.md#verification-by-artifact) and [source audit](calculi-foundations-evidence-audit.md) | Finish each source check and matrix row with hypotheses, reproduction, failures and exact CI scope. No demotion by omission. Keep unresolved links on literature watch. |

[PR #350](https://github.com/AntheaLiles/k7pl/pull/350) owns the [C3 reader discrepancy](calculi-foundations-evidence-audit.md#4-initial-bibliography-and-ci-correction),
integration, the Lean 4.36 port, profile reconciliation and differential verification against TLC.
These five actions are outside the #352 checklist and do not block it. The exchange proposition retains
its current status and evidence.

## 6. Deferred until the initial kernel is available

These source-level demonstrations remain required for the corresponding K7PL claims. The current effective fragment supports the checks in [§5.8](calculi-l1-1-transition-system.md#58-from-c3-usage-to-cell-level-separation). It does not supply the missing premises below. Resume each item when its own input exists.

| Deferred demonstration | Input needed to resume | Evidence required for closure |
| --- | --- | --- |
| Initial arena and unique write authority (H1) | An initial-state judgement and a rule eliminating an arena into capabilities | Derive one root per arena, show that splitting consumes the parent and exclude duplicate live write authorities. Keep H2 and H3 separate. |
| From contexts to cells | Binding semantics, admissibility and rules relating the composition operators of `Slice` and `Par` | Derive the projected bound and faithful key-to-cell mapping. Account for aliasing and read permissions. |
| Sharing the `vmap` function | Capture, thunk introduction and forcing rules for the kernel | Derive admissibility for each length or exhibit a typed counterexample. Count captured linear grants across all invocations. |
| Faithful operational projection | Executable or inductive primitive rules for the relevant source fragment, including stores and permission changes | Prove primitive erasure, preserve same-value writes in the log, and justify the discipline under allocation, release and transfer. Then instantiate the macro projection and interpreter correspondence on that fragment. |

Independent work can continue on trace composition, explicit communication edges, frame identity, completion policies and their counterexamples. A conditional result does not clear a deferred item.

## Remaining checks in 352

Three checklist rows remain. Complete them for evidence delivered in this PR. Each later PR
must add its own verification to the corresponding artifact when it supplies new work.

| Review | What to verify | Starting point |
|---|---|---|
| 22 | Check attributions in the remaining passages against the original editions. Qualify, exclude or flag any unsupported statement. Separate metadata corrections from the missing transcriptions. | [Source audit](calculi-foundations-evidence-audit.md#3-lot-by-lot-actual-work) and [bibliographic observations](https://github.com/AntheaLiles/k7pl/blob/123afc2a4ce0ab1acb5886e2450d08abe581f0dd/theoretical-projects/calculi-foundations/README.md#questions-settled-by-sedimentation-1-january-2027) |
| 41 | Supply source, assumptions, artifact and revision, command, expected and observed result, negative control, limits, status and CI for each demonstration. | [Evidence by artifact](calculi-specification-evidence.md#verification-by-artifact) |
| 77 | Reconcile those records with the 39 inventory entries and all seven chapters. Check each evidence class and link to a run covering the relevant revision. | [Chapter matrix](calculi-specification-evidence.md#chapter-and-source-matrix) and [reproduction](calculi-specification-evidence.md#reproduction) |

Two checks occur outside the three checkbox labels.

- The [bounded fork study](calculi-l1-1-fork-join-design.md#bounded-model-obligations)
  calls for cases beyond the [TLA-08 profiles](../models/CHAPTER-COVERAGE.md#472-tla-08-snapshotoverlay-extension).
  Record the uncovered cases and their limits in the dossier. Keep the unbounded correspondence in #357.
- For the revision under review, check the CI aggregate, the formal job including exact axiom sets,
  the profile verdicts and the export validation separately. The [local replay](calculi-specification-evidence.md#local-checks-at-e2c9401b)
  covered 410 of 494 declarations. The [proposal for a separate domain audit](../proofs/FORMALIZATION-PLAN.md#priorité-dassurance-ci--indépendance-du-domaine)
  is a CI improvement, separate from the current integration check.

## Review rows by destination

This is the wording of the 49 open rows at `b7fba5ac` with links made relative to this file.
The numbers identify rows in the 30 December review. They carry no priority or proof status.
Each row has one primary destination. A comparison and its later implementation proof can share
an example. The 231 checked rows remain unchanged. The five migration actions in #350 are excluded.

| Original list | Still in #352 | To #356 | To #357 | Total open at handoff |
|---|---:|---:|---:|---:|
| Thematic and verification | 1 | 8 | 14 | 23 |
| Calculi | 1 | 2 | 0 | 3 |
| Work packages | 1 | 10 | 12 | 23 |
| Total | 3 | 20 | 26 | 49 |

### Attribution and evidence in #352

[Working checklist](#remaining-checks-in-352)

| Review | Original action |
|---|---|
| 22 | Complete primary-source checks for the remaining calculi and replace each unsupported attribution with a scoped statement, a justified exclusion or an open obligation. |
| 41 | For each demonstration: verified primary reference, assumptions, artefact/version, reproduction command, expected result, proof/test/counterexample, limits, status and CI link. |
| 77 | Produce the calculus × chapter × status × evidence matrix and the reproducibility dossier. |

### Source results and choices in #356

[Working checklist](https://github.com/AntheaLiles/k7pl/blob/123afc2a4ce0ab1acb5886e2450d08abe581f0dd/theoretical-projects/notation-and-theory-coverage.md#source-transcriptions-from-352)

| Review | Original action |
|---|---|
| 3 | Determine the fragment needed on reachable profiles and justify transport of fair paths from C4. Preserve the difference between step count and elapsed time. |
| 4 | Keep ordinary substitution sort-preserving. Compare a specialised cut with a typed relay. Establish typing, confinement and progress for each. Compare synchronised delivery against separate durable commitment. Preserve the complete journal goal and handle cross-level causality and recovery. |
| 5 | Retain both readings and the [structural congruence target](../spec/Spec/C4/OperationalSemantics.lean). Account for the time channel, unused outputs, capture and grades in each. No Gorla criterion follows from this result projection. |
| 12 | Keep both delegation variants under study. Compare exclusion through nested payloads with linear transfer through messages, cancellation and recovery. The [name relation](../spec/Spec/C4/MetalanguageSortSystem.lean), locality proof and dynamic wait graph simulation remain open. No typing rule or proof status changed in this review. |
| 14 | Verify image-finiteness or justify nominal observations for the actual K7PL profiles. Check whether silent transitions preserve the chosen observations, including divergence and fairness. |
| 15 | Complete the [published proof transcriptions](calculi-specification-evidence.md#published-results-and-lean-transcriptions) and maintain the [literature watch](calculi-specification-evidence.md#transfer-questions-under-literature-review) for unsupported transfers. Work on published results first. Keep original K7PL proof obligations deferred. |
| 17 | Review any proposed demotion of neighbours and contrasts at its own entry. The separate Table 3 question and arbitrary ring sizes remain open. Petri and PEPA have scoped profiles. No demotions. |
| 28 | Define the administrative frame, environment, residual-mailbox and global finality policies. |
| 34 | Define safety, liveness, starvation and weak/strong fairness over transitions; decide name quantification, alternation and spatiality; state decidability bounds and the finite-state case. |
| 37 | Situate Marshall–Orchard and leftover typing; decide whether graded sharing is adopted, adapted or excluded, and where the grade resides. |
| 46 | Define observations, barbs if needed, traces, contexts, strong/weak bisimulation and congruence. |
| 47 | Select the property-logic fragment actually required by K7PL: syntax, interpretation, positivity, μ/ν fixed points and modalities. |
| 48 | Decide whether alternation, name quantification, data operators or spatial operators are required by a concrete property. |
| 50 | Establish decidability bounds for the chosen logic and transition-system class; construct witness models, counterexamples and reproducible checks. |
| 51 | Fix each source λ fragment actually used: pure, linear/affine, polymorphic, control and evaluation strategy. |
| 52 | Fix the π target: synchronous/asynchronous communication, restriction, names, replication, structural congruence and observations. |
| 59 | Decide whether leftover typing and graded channel sharing are adopted, adapted or excluded. |
| 62 | Specify the exact λ fragments used by K7PL, including grammar, typing, reduction and evaluation strategy. |
| 66 | Verify algebraic-effect and handler signatures/laws, including scoped effects. |
| 67 | Prove transformer-monoid laws and normal-form claims; give counterexamples outside assumptions. |

### K7PL guarantees in #357

[Working checklist](https://github.com/AntheaLiles/k7pl/blob/043b4ff1f571e4e77f35193ab935d7aa2c981deb/theoretical-projects/theory-transfer-obligations.md#obligations-received-from-352)

| Review | Original action |
|---|---|
| 2 | Prove scope and linear usage across binders. LinearNames covers the reference fragment. Graded, many-sorted transfer remains open. General congruence, fair simulation and durable replay stay open. |
| 7 | Resolve collisions on linear fields. Prove fusion, erasure, Wasm preservation and constant-time publication with replay. |
| 8 | Establish safe reclamation across replay. Prove scheduling determinism and compiler correctness. Keep empty inputs and rounding order open. |
| 9 | Resolve unbounded repetition, Sc admission and handler costs. Prove graded hygiene, strong normalisation of expansion and full journal preservation. No control extension or phase policy adopted. |
| 10 | Prove transfer through partial contexts, graded adjunction laws, K7PL consistency and L2 sharing. Preserve both closure and delegation studies. |
| 11 | Prove the graded transfer, client parametricity and the link from causal order to complete journal replay. Keep the per-resource comparison separate. |
| 16 | Establish the runtime observation map, fair-path interpretation, needed alternation and the five Gorla criteria. Keep property logic, encoding and session research active independently of fork/join and H1–H3. |
| 25 | Establish or refute each of the five translation criteria on a declared source/target pair. Complete the instance and inheritance obligations for psi and the preservation proof for sessions. |
| 26 | Prove completeness of dependency recording, fresh process allocation, retirement, and composition with the single-frame model. |
| 27 | Relate nested traces to the composite effect and the interpreter's actual time channel. |
| 29 | Derive initial root issuance and write authority uniqueness (H1) from the arena rules. |
| 30 | Derive admissibility, context composition, binding-to-cell mapping and read permissions. |
| 31 | Justify `vmap` closure sharing under the actual capture and forcing rules. |
| 32 | Prove primitive erasure and faithful recording of writes and permission changes. Instantiate the macro correspondence and interpreter proofs on the relevant source fragment. |
| 42 | Define the complete state space: sequential and concurrent configurations, process/mailbox state, arena state, event trace and initial-state contract. |
| 43 | Define a labelled transition system, its action alphabet and erasure to the current unlabelled reduction. |
| 44 | Decompose the current big-step `parallel`/`vmap` rules into elementary interleaving transitions. |
| 53 | Define adequacy over complete configurations (term, arena state and trace). |
| 55 | Give a constructor-by-constructor encoding, proofs and counterexamples. |
| 56 | Prove type preservation for K7PL's session encoding. |
| 58 | Prove the simulation between the static dependency graph and dynamic wait-for graph, rule by rule; retain cyclic counterexamples outside the hypotheses. |
| 60 | Construct and verify the proposed psi-calculus instance: equivariance, sorts, compatibility predicates and subsort relation. |
| 61 | Prove join-pattern coverage and determinism; measure matching cost on a declared workload. |
| 63 | Instantiate relevant C2 metatheory schemas: substitution commutation, translation preservation, induction/coinduction, termination/productivity, coherence and refinement. |
| 64 | Separate coeffects, grades, modes, effects and time costs; verify composition laws on actual K7PL operations. |
| 65 | Establish the CBPV/F ⊣ U correspondence and its thunkability conditions. |
