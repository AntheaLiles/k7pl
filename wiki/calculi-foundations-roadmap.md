<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# K7PL — Calculi foundations and demonstrations

The 25 December 2026 review *K7PL et les fondations des calculi, calcul par calcul* defines the scope of
[PR #352](https://github.com/AntheaLiles/k7pl/pull/352). This is the live inventory for all seven chapters,
the conclusion and Annex A. The [execution plan](calculi-foundations-execution-plan.md) orders the work.
The specification remains the authority for language claims.

## Reading the review

The 28 December review starts from [4f88766d](https://github.com/AntheaLiles/k7pl/commit/4f88766d950c184d76f96d330be6613e4bdb430c).
The line ranges below refer to `k7pl-ancrage-calculi-par-calcul.md` as supplied on 25 December. Read the local evidence and the
remaining test together. A tick applies only to the complete wording of one item. A published proof
transcribed in Lean establishes its source result. Transfer to K7PL requires the hypotheses in the
[claim matrix](calculi-specification-evidence.md). An open question records where to look next.

The [recount](calculi-foundations-evidence-audit.md#4-initial-bibliography-and-ci-correction) reads these boxes.
The PR mirrors them. Work packages overlap and their actions are counted separately.
Keep results and decisions with the affected statement, proof or model. The entries below point back to them.

## Treatment rules

- **Constitutive:** state the lineage, fragment, inherited properties and limits.
- **Direct neighbour:** compare constructions precisely and bound the analogy.
- **Useful contrast:** document the choice, exclusion or boundary.
- **Out of scope:** state the absence explicitly where this prevents a false attribution.
- **Demonstration:** every “opportunity” in the report is a required deliverable, not an optional direction. Each demonstration must have a statement, a minimal reproducible artefact (Lean proof, execution, model, test or formal example, as appropriate), an expected result, limitations and a primary reference. A demonstration that cannot be mechanised must be a reproducible analytical example, not an illustration alone.
- Never claim inheritance, encoding, equivalence, full abstraction, decidability or preservation without defining the relevant relations and supplying the corresponding proof.

The current [execution plan](calculi-foundations-execution-plan.md#4-common-evidence-protocol) gives priority
to reconstructing published proofs in Lean 4. An analytical comparison can document a boundary but cannot
discharge a proof obligation. The open items below remain the target inventory across phases.

A neighbour or contrast may be proposed for reclassification only at its individual item. Preserve the
original wording, proposed replacement, evidence gap, scientific loss, cost and reopening condition.
Record the author's explicit disposition there before changing scope. A delay leaves the box open.
Combinatory logic and fusion remain required. The conditional scope of pattern rewriting is unchanged.

## Priority 1 — The three poles

### λ-calculus — constitutive

_Review, lines 7–19._ [C1](../spec/Spec/C1/GerminalAxiomatics.lean) fixes the monomorphic comparison.
[ValueSubstitution](../proofs/Grades/ValueSubstitution.lean) proves `rename_subst` for injections,
exhibits a collision and handles β for a returning body under explicit usage laws.
[STLC](../proofs/Metatheory/STLC.lean) covers binders for ordinary arrows, full β preservation
and weak call-by-value safety. [Confluence](../proofs/Metatheory/LambdaConfluence.lean)
and uniqueness of normal forms hold for annotated preterms, without a typing premise.
[Strong normalisation](../proofs/Metatheory/LambdaNormalization.lean) assumes a typing derivation
in the arrow fragment. The reducibility argument covers open terms and reductions under binders.
The separate proof of Loader's Theorem 3.12 is still open.
The [observation comparison](calculi-specification-evidence.md#lambda-observations-and-evaluation-order)
includes a terminating pair and a binary result test for L3. Only the analytical comparison and
the definition on that fragment are checked below. Adopting a language-wide observer, transporting
it to π and proving graded substitution and termination for L3 remain open.

- [x] Name the reference calculus for the pure fragment (simply typed, System F, or another justified choice). C1 limits the simply typed comparison to the monomorphic value/return/application fragment after erasure.
- [x] State β-reduction, capture-avoiding substitution and inherited properties (confluence, normalisation, safety); distinguish what must be reproved under grading and concurrency.
- [x] Cite Church from a primary source.
- [x] **Required demonstration:** compare Lévy–Longo and Böhm tree equality with Lassen's eager normal-form bisimilarity; establish a definition and discriminating examples of observational equivalence for layer 3.

### π-calculus — constitutive

_Review, lines 21–33._ [C4](../spec/Spec/C4/UnderlyingProcessCalculus.lean) gives partial clauses and a conditional forward sketch.
[The property review](calculi-specification-evidence.md#status-of-the-process-translation) separates the
claims of C1, C2, C4 and C6. Its classification does not close any translation theorem.
[The five checks](calculi-specification-evidence.md#translation-criteria) still require witnesses for K7PL.
[Peters and van Glabbeek](../proofs/Metatheory/OperationalCorrespondence.lean) characterize weak correspondence
on unlabelled reductions. Instantiating their preorder, reflecting divergence and observing success remain open.
[The pure return test](calculi-specification-evidence.md#return-and-private-communication) compares
direct substitution and a private receive. Immediate output distinguishes the initial processes.
Strong commutation remains open for both readings. [Time transfers](calculi-specification-evidence.md#transfers-and-observable-prefixes)
compare a specialised cut with a relay on finite words. The journal and commitment contracts remain under review.
[Divergence](../proofs/Metatheory/DivergenceWitness.lean) on literal translations can differ from
divergence on a mixed witness. [Full abstraction](../proofs/Metatheory/FullAbstraction.lean)
requires independent observational relations and does not imply operational correspondence.
[Milner, Parrow and Walker, II, (6)–(7)](../proofs/Metatheory/NameIdentification.lean)
separate distinct subjects from identified subjects in the calculus with sum. The [reference calculus](calculi-specification-evidence.md#reference-translation-into-asynchronous-π)
fixes its names, scope, monadic communication, structural laws and observers in C4. The definition
item covers the reference notions. K7PL still needs binding actions, a choice of admissible typed
contexts and proof that its own relations are congruences.
[Five observations](calculi-specification-evidence.md#five-observations-in-c4) separate [replay](../spec/Spec/C4/SystemScale.lean),
[Nerode observations](../spec/Spec/C4/LocalScale.lean), [polymorphic tests](../spec/Spec/C4/UnderlyingProcessCalculus.lean),
[session worlds](../spec/Spec/C4/MetalanguageSortSystem.lean) and bisimilarity on their own domains.
The comparison identifies missing transfers. Conditional and closure-sensitive End remain distinct.
Actual closure on both sides remains a separate progress obligation.
The witness below is [Boudol's translation](../proofs/Metatheory/Boudol.lean). The
[experiments](../tools/ci-controller/tests/encoding_controls_test.ts) distinguish the intermediate
handshake, competing clients and one defective translation per criterion. Each failure concerns
that mutant alone. The paper establishes all five criteria for the reference translation.
[Lean](../proofs/Metatheory/ProcessReduction.lean) now matches each reference reduction in three
communications and preserves reachable success. Operational soundness, the reverse success
implication without hypotheses and divergence reflection still need transcription.
No counterexample to K7PL follows from a missing proof.

- [x] Cite Milner–Parrow–Walker (1992), Parts I and II, and Milner (1992), *Functions as Processes*.
- [x] Define names, restriction, communication, observation, barbs, contexts, congruence, LTS and weak bisimulation.
- [x] State Gorla's criteria and assess compositionality, name invariance, operational correspondence, divergence reflection and success sensitivity separately. Assessment only. All five criteria remain to be established for the K7PL translation.
- [x] Classify each property of the K7PL→π translation as proved, conditional, partial or open; do not call a construction an “encoding” if it fails the criteria.
- [x] Reconcile the five notions of equality/equivalence used in the text: replay, graded Nerode identity, polymorphic behavioural equivalence, session logical relation and bisimilarity.
- [x] **Required demonstration:** construct a small witness encoding, constructor by constructor, and a counterexample for every unmet criterion; compare the typed, linear and asynchronous π fragments relevant to channel-sharing bounds.

### Modal μ-calculus — property logic under review

_Review, lines 35–47._ [C3](../spec/Spec/C3/TypingRules.lean) and [C6](../spec/Spec/C6/VerificationAndTestStrategies.lean)
separate availability from truth on paths. [Tarski](../proofs/Metatheory/Tarski.lean) establishes existence,
[FiniteModal](../proofs/Metatheory/FiniteModal.lean) tests terminal conventions and
[ActionFairness](../proofs/Metatheory/ActionFairness.lean) proves one implication for a fixed projection.
[Wilke, Example 1](../proofs/Metatheory/WilkePaths.lean) characterises the three path queries in Lean.
The [finite profiles](calculi-specification-evidence.md#finite-modal-experiment) separate possible,
inevitable and recurrent service. Erasing labels can change both fairness verdicts.
Transport to actual actor transitions stays open. [Wilke, Theorem 3](../proofs/Metatheory/Wilke.lean)
relates automaton acceptance to parity games. [C6](../spec/Spec/C6/VerificationAndTestStrategies.lean)
compares LTL, CTL and CTL* and gives the recurrent service witness. The timing comparison assumes
one clock unit per step. The [Lean compiler](../proofs/Metatheory/WilkeBasic.lean) covers Theorem 1
without fixed points. Recursive translation, the Lean separation argument and the minimum fragment
needed by K7PL remain open. The [scheduler comparison](calculi-specification-evidence.md#scheduler-profile-and-differential-replay)
checks the two-fibre graph against TLC with and without fairness. It does not establish actor correspondence.
The general lower bound comes from Carreiro et al. It is not inferred from that graph.
The [scope decisions](calculi-specification-evidence.md#scope-of-the-property-logic) retain both
alternation options. Nominal quantification is a separate target and spatial isolation a separate study.
The selection item remains open. The demonstration below covers the service queries and the scheduler model.
Its alternation witness is existential recurrence on general transition systems, with its path meaning
proved in Lean and the separation result identified in the literature. Neither the necessity of alternation
on reachable profiles nor the C4 projection follows from the model check.

- [x] Add the λ/π/μ triad anchor and distinguish modal μ, μF and Parigot's control μ.
- [x] Explicitly distinguish protocol-recursion μ and situate it relative to the other uses.
- [x] Relate delay to “next”, permanence to νZ.φ and eventuality to μZ.φ; situate LTL, CTL/CTL*, alternation, parity games and automata.
- [ ] Define safety, liveness, starvation and weak/strong fairness over transitions; decide name quantification, alternation and spatiality; state decidability bounds and the finite-state case.
- [x] **Required demonstration:** express representative K7PL properties in μ-calculus (and LTL fragments), produce a transition model, model-checking result and counterexamples; exhibit a property requiring higher alternation.

## Functional and control calculi

### Simply typed λ-calculus and System F — direct neighbour

_Review, lines 51–63._ [C2](../spec/Spec/C2/RefinementSystem.lean) uses parametricity in a proposed non-interference argument.
The [C1 comparison](../spec/Spec/C1/GerminalAxiomatics.lean) stops before universal quantification.
[C3](../spec/Spec/C3/TypingRules.lean) relates Gen and Inst to System F.
The [graded diagonal and security comparison](calculi-specification-evidence.md#polymorphism-grades-and-observations)
distinguishes related results, resource demand and ordered traces. The checked demonstration is
an analytical example with finite controls. [Lean](../proofs/Metatheory/ParametricSecurity.lean)
covers the reference security module and a conditional implication. K7PL still needs a graded
abstraction theorem, an interpretation of effects and a proof relating causal order to replay.

- [x] Situate layer 3 relative to simply typed λ-calculus and System F; state the role and limits of Reynolds parametricity.
- [x] **Required demonstration:** a graded-parametricity example and comparison with sequential/concurrent non-interference.

### Linear logic and linear λ-calculus — constitutive

_Review, lines 65–77._ [C2](../spec/Spec/C2/ExponentialComonadAndFragments.lean) separates full completeness
from process observations. [C5](../spec/Spec/C5/WhatAMacroDeclares.lean) tracks contraction in expansion.
[Grade-one example](calculi-specification-evidence.md#linear-channels-as-functions) with both branches,
a synchronous cut and local typing proofs in the reference calculus. The effective K7PL translation,
preservation and the treatment of delegation remain open.

- [x] Cite Girard in Chapter 3.
- [x] Extend the historical anchor and caveats from Chapter 2 to the other poles; cite Girard in Chapter 5.
- [x] **Required demonstration:** a complete propositions-as-sessions example and translation of a term/session in the graded linear fragment.

### Graded λ-calculus, coeffects and modes — constitutive

_Review, lines 79–91._ [Comparison and executable cases](calculi-specification-evidence.md#graded-substitution-and-modes).
[Linear and graded substitution](../proofs/Metatheory/GradedSubstitution.lean) cover the exact-count reference
fragment. Neither the zone extension nor effectful substitution follows. The region here is lexical.

- [x] Restore the genealogy of coeffects and graded linear logic before Granule; retain the caveat concerning factorisation of contextual composition.
- [x] **Required demonstration:** a case where contextual composition, time cost and region-as-mode differ from Granule, and a case where the operators coincide.

### Call-by-push-value (CBPV) — constitutive

_Review, lines 93–105._ [Matrix, isomorphisms and counterexamples](calculi-specification-evidence.md#suspension-demand-and-sharing).
The matrix decides the usage condition for the three clients under fixed side conditions.
[The Fire Triangle](../proofs/Metatheory/FireTriangle.lean) is a conditional reference theorem.
The graded adjunction, K7PL consistency and the treatment of a shared cell remain open.

- [x] Cite Levy (1999) and Moggi (1991) at the corresponding occurrences.
- [x] Situate F ⊣ U, thunkability and the relationship between suspension and grades.
- [x] **Required demonstration:** a matrix of examples showing which suspensions are legal for which grades.

### Algebraic effects and handlers — constitutive

_Review, lines 107–119._ [Reference homomorphism and scoped choice](calculi-specification-evidence.md#handling-and-delimitation).
[Finite normal forms, temporal projections and counterexamples](calculi-specification-evidence.md#scoped-transformers-and-their-limits)
separate generated syntax from semantic membership. The full demonstration stays open.
Unrestricted ω composition fails in the language model. The ordered quotient and C4 step under Sc need proofs.

- [x] Cite Plotkin–Power (2003) and Plotkin–Pretnar (2009).
- [x] Cite Plotkin alone; situate Eff, Koka, scoped effects and hefted algebras; document the factorisation condition.
- [ ] **Required demonstration:** transformer monoid, normal forms, decidability and opposite temporal projections, compared with scoped effects.

### λμ and control calculi — useful contrast

_Review, lines 121–133._ [C1](../spec/Spec/C1/GerminalAxiomatics.lean) distinguishes Parigot's control operator from modal fixed points.
[Graded handler and controls](calculi-specification-evidence.md#graded-resumptions-and-control)
compare exact and upper limits, shared and fresh captures, and restart after a lost acknowledgement.
The demonstration is sequential and external to K7PL. Capture typing and preservation remain open.

- [x] Disambiguate μ; explicitly situate the exclusion of multiple continuations relative to λμ, λ̄μμ̃ and shift/reset.
- [x] **Required demonstration:** a handler whose resumption is indexed by a grade and allowed at most n times; show what the cited classical systems do not type in this form.

### Explicit substitutions, λσ — useful contrast

_Review, lines 135–147._ [C5](../spec/Spec/C5/WhatAMacroDeclares.lean) indexes syntax by scope and discusses duplication.
[Lean instance and traversal checks](calculi-specification-evidence.md#scope-transport-and-strong-normalisation)
separate capture from scope and structural traversal from strong normalisation of a rewrite system.
The source request to explain avoidance by index stays open because that inference fails.
The example uses a specific injection, with a decreasing measure for pending renamings only.
[Expansion order and demand](calculi-specification-evidence.md#expansion-order-and-demand)
separate the body prefix, occurrence order and per-path usage.
[Expansion inputs](calculi-specification-evidence.md#expansion-inputs-and-compiler-phases)
compare confinement and recorded dependencies without changing the language policy.
Full hygiene, the graded law, recursive expansion and surface binding are separate obligations.

- [ ] Cite λσ and Melliès' normalisation counterexample; explain why K7PL's scope index avoids this defect; disambiguate σ, Σ and ς.
- [x] **Required demonstration:** a substitution/macro example where capture is impossible by index, accompanied by a relevant normalisation invariant.

### Resource λ-calculus and differential λ-calculus — direct neighbour

_Review, lines 149–161._ [Resource and differential rules](calculi-specification-evidence.md#resources-and-differentiation)
separate multiset contents, usage, formal sums and the maximum over exclusive paths.
The typed scalar example compares finite change and directional sensitivity against two arithmetic budgets.
The examples leave the transfer to effectful K7PL programs open.

- [x] Cite Boudol before Ehrhard–Regnier; compare resource multisets, graded contraction and sums of grades/terms.
- [x] **Required demonstration:** differentiate a simple program and relate the result to budget/cost and quantitative sensitivity.

### Pattern calculus — direct neighbour

_Review, lines 163–175._ [Matching, capture and selection](calculi-specification-evidence.md#pattern-matching-and-occurrence-selection).
C4 defines a predicate relative to a payload relation and instantiates it for two Boolean channels.
The finite determinism case concerns clause selection for a fixed tuple. Full payload semantics, selection
between tuples, refinement of atomic consumption and complete journal equality remain open.

- [x] Distinguish join patterns, matching patterns and @ patterns; situate Jay and Jay–Kesner; define the matching predicate.
- [x] **Required demonstration:** a confluence/determinism case under the chosen pattern discipline and exhaustive coverage.

### κ-calculus — direct neighbour

_Review, lines 177–189._ [Contextual equations and train compilation](calculi-specification-evidence.md#contextual-calculus-and-trains).
The comparison checks the one-input integer fragment by symbolic readback and finite execution.
The equivalence of the complete L3 train language with κ is not established.
Higher-order arguments, budgeted specialisation and floating-point reduction order remain separate questions.

- [x] Evaluate κ as a theory of the first-order fragment of concatenative trains; state precisely where K7PL differs.
- [x] **Required demonstration:** compilation and equality of a train fragment without higher-order abstraction.

### Combinatory logic — useful contrast

_Review, lines 191–203._ The [C6 verification discussion](../spec/Spec/C6/VerificationAndTestStrategies.lean) is the comparison site.
Identify the binder-free source fragment, target instructions and a preserved observation.
A comparison with an abstract machine does not commit the Wasm route to using combinators.

- [ ] Situate Schönfinkel, Curry and categorical combinators if compilation without binders is claimed; otherwise state the absence.
- [ ] **Required demonstration:** typed compilation of a binder-free fragment to an abstract machine, to establish precisely the scope of the categorical-combinator precedent in the Wasm route.

### ς object calculus — out of scope

_Review, lines 205–217._ Compare [graded rows](../spec/Spec/C3/OpenStructuresEffectsAndMetatheory.lean) and
[lenses](../spec/Spec/C5/InPractice.lean) with method invocation and update.
The documentary task is to delimit the analogy and identify the origin of the presence grade.
No object-calculus implementation or direct proof is requested.

- [ ] Explicitly state that K7PL does not implement Abadi–Cardelli's object calculus; contrast rows/lenses; disambiguate σ/Σ/ς.
- [ ] No direct opportunity to demonstrate; document graded rows as a K7PL construction.

### Dependent Π-types and π-calculus — direct neighbour

_Review, lines 219–231._ [C1](../spec/Spec/C1/GerminalAxiomatics.lean) distinguishes the two symbols and limits index dependency.
Follow a concrete index from [typing](../spec/Spec/C3/TypingRules.lean) to the
[solver boundary](../spec/Spec/C6/WhatTheSolverReturns.lean).
Contrast an erased dependency with a term that would consume the indexed resource.

- [ ] Disambiguate dependent Π and process π; situate pragmatic dependency outside λΠ/cube, with its limits and mechanisms (solver, refinement, emptied context).
- [ ] **Required demonstration:** a dependent grade under an emptied context, with an explicit boundary showing that this is not general dependent typing.

### Destinations and ownership calculus — direct neighbour

_Review, lines 233–245._ [C3](../spec/Spec/C3/GradedSystem.lean) describes `Dest`, `Incomplete` and the age restriction.
[Pony capabilities](../spec/Spec/C4/ActorScale.lean) and
[arena ownership](../proofs/Memory/CapabilityOwnership.lean) constrain sharing.
Compare authority to write with the obligation to fill a destination exactly once.
A single legal write cannot establish that every hole is eventually filled.

- [ ] Compare Bagrel–Spiwack (ages, holes, Coq proof) with K7PL (grades, arenas, obligations); situate Pony capabilities.
- [ ] **Required demonstration:** experimental/formal unification of destination and grade on a write-to-hole example.

### Datalog and deductive fixed-point calculus — direct neighbour

_Review, lines 247–259._ [Case III](../spec/Spec/C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean) is descriptive.
[CallGraph](../proofs/Metatheory/CallGraph.lean) proves positive reachability and a delta identity.
[The executable comparison](calculi-specification-evidence.md#finite-call-graph-experiment) checks the finite fixtures.
Add a negative dependency between strata and two derivations of the same fact.
Report distinct facts, derivations and solver cost separately.

- [ ] Anchor Case Study III in Datalog; situate monotone fix, semi-naïve evaluation, stratified negation (Apt–Blair–Walker) and semiring provenance.
- [ ] **Required demonstration:** minimal deductive engine, naïve/semi-naïve comparison, stratified case and provenance count compared with solver budget.

### Refinement calculus — direct neighbour

_Review, lines 261–273._ Compare the [refinement functor](../spec/Spec/C2/RefinementSystem.lean) with
[configuration simulation](../spec/Spec/C4/UnderlyingProcessCalculus.lean) and
[profile observations](../spec/Spec/C6/VerificationAndTestStrategies.lean).
For a fair-refinement test, give both paths and identify the step whose activation or execution is lost.

- [ ] Name the three K7PL refinements and their relationship; assess Back/Morgan and fair refinement; distinguish the categorical refinement functor.
- [ ] **Required demonstration:** translation/simulation preserving a fairness property, with a counterexample when a premise is absent.

### Chord diagrams and graphical calculus — direct neighbour

_Review, lines 275–287._ Use a concrete cut in [the process calculus](../spec/Spec/C4/UnderlyingProcessCalculus.lean).
Record the typed source and target of each wire and the law for each diagram transformation.
A rendered figure alone does not establish coherence. Check the effect of exchanging two ordered resources.

- [ ] State whether figures are illustrations or proofs; cite Kelly–Laplaza, Joyal–Street and Selinger if diagrammatic reasoning is claimed.
- [ ] **Required demonstration:** graphical proof of a composition of join/session patterns and a coherence check.

### Quantum calculi — out of scope

_Review, lines 289–301._ [C1](../spec/Spec/C1/GerminalAxiomatics.lean) states the classical resource interpretation.
Both marks below concern scope. Neither asserts a theorem about quantum computation.

- [x] State that K7PL linearity is classical and makes no quantum claim; distinguish the no-cloning analogy from quantum semantics.
- [x] Record the exclusion of a direct quantum demonstration.

## Process calculi and neighbouring models

### Join-calculus — constitutive

_Review, lines 305–317._ [C4](../spec/Spec/C4/UnderlyingProcessCalculus.lean) cites Fournet and Gonthier and explains reflection.
[Lean](../proofs/Metatheory/ProcessBoundaries.lean) separates clause coverage for a fixed pair from
competition between occurrences. Count candidate pairs, record the selected pair and measure atomic removal
with two results and one tick. Selection and cost remain open.

- [ ] Cite Fournet–Gonthier; explain the cost of exhaustive coverage, matching cost and locality; distinguish join reflection from macro homoiconicity.
- [ ] **Required demonstration:** exhaustive join example, determinism proof/check, matching-cost measurement and comparison with join receive.

### Psi-calculi — partial borrowing, instance unproved

_Review, lines 319–331._ The [sort audit](calculi-specification-evidence.md#sort-obligations) checks pointwise guard sorts.
A collision of roles refutes a shortcut to identifying preorders. It does not refute an instance.
Test substitution under a binder, restriction and equivariance in the [target](../spec/Spec/C4/MetalanguageSortSystem.lean).

- [x] List instance conditions as verified/in progress/open; do not present the instance as established before verification. See the [sort obligations](calculi-specification-evidence.md#sort-obligations).
- [ ] **Required demonstration:** mechanised minimal instance and effective inheritance of bisimulation/congruence, or a counterexample to a missing condition.

### Session calculi — constitutive

_Review, lines 333–345._ [C3](../spec/Spec/C3/ValueConstraints.lean) retains the wait cycle and assumes its simulation.
[Jacobs](../proofs/Metatheory/SessionDuality.lean) covers finite binary duality. Session preservation remains open.
Define wait edges independently for sends, joins and timeouts. Test a closed cycle and a wait for external input.

- [x] Cite Honda (1993), Caires–Pfenning (2010) and Wadler (2012).
- [x] Situate the K7PL encoding on the intuitionistic side without claiming type preservation.
- [x] Cite Honda–Vasconcelos–Kubo.
- [ ] Turn the simulation required for deadlock freedom into a provable obligation; retain the cyclic counterexample.
- [ ] **Required demonstration:** a session fragment where deadlock freedom is inherited by correspondence, plus an example outside the fragment where it is not.

### Graded sessions — direct neighbour

_Review, lines 347–359._ Separate [grades](../spec/Spec/C3/GradedSystem.lean) from the [message rules](../spec/Spec/C3/TypingRules.lean).
Compare borrowing one endpoint, splitting uses and replicating a service on the same bounded protocol.
Check where each system charges a second use and what context remains. Grade placement stays open.

- [ ] Situate Marshall–Orchard and leftover typing; decide whether graded sharing is adopted, adapted or excluded, and where the grade resides.
- [ ] **Required demonstration:** protocol with a shared channel and bounded replication, compared with Granule.

### Multiparty sessions and choreographies — useful contrast

_Review, lines 361–373._ [Annex A](../spec/Spec/AnnexA/ProtocolsSessionsAndDistributedTopology.lean) records a static topology check.
[C4](../spec/Spec/C4/SystemScale.lean) discusses compatibility. Neither supplies a projection algorithm.
Project each role, then change membership during recovery and identify which local expectation fails.

The author deferred the delegation choice on 28 December 2026. Compare both variants.
Exclusion requires a payload restriction, including nested values, and preservation under reduction.
Controlled linear delegation requires ownership in transit, recovery and an extended name relation.
The [scope of locality](../spec/Spec/C4/SystemScale.lean) remains open in both cases.

- [ ] Distinguish choreography/orchestration, global types/global states and the three projections; state what projection guarantees and what dynamism/failures prevent; keep delegation explicitly out of scope if that is the choice.
- [ ] **Required demonstration:** correct projection of a static K7PL protocol and a dynamic counterexample.

### CCS — direct neighbour

_Review, lines 375–387._ [Hennessy and Milner](../proofs/Metatheory/HennessyMilner.lean) require finite branching per state and label.
[Milner](../proofs/Metatheory/SilentChoice.lean) exhibits weak equivalence lost under choice on a closed fragment.
Extending these results to mobile names and K7PL contexts requires a separate argument.

- [x] Name CCS, Hennessy–Milner and Park in the equivalence apparatus; distinguish strong/weak bisimulation and the image-finiteness assumption.
- [x] **Required demonstration:** modal characterisation of an image-finite fragment and a τ-law example/congruence counterexample. See the [published results and limits](calculi-specification-evidence.md#published-results-and-lean-transcriptions) for the observation relations and closed choice fragment. The K7PL transfer stays open.

### CSP — useful contrast

_Review, lines 389–401._ [C4](../spec/Spec/C4/ActorScale.lean) contrasts rendezvous and mailboxes.
Compare two processes with the same traces but different refusals. Hide an internal loop and test divergence.
State which observations each refinement preserves before comparing the results.

- [ ] Disambiguate process CSP and constraint satisfaction; compare rendezvous/alphabet with session channels, hiding/divergence with CCS/π restriction; distinguish CSP refinement from the three K7PL refinements.
- [ ] **Required demonstration:** finite profile checked by refinement/model checking and an example involving traces/failures/divergence.

### Ambient calculi — useful contrast

_Review, lines 403–415._ [Actors](../spec/Spec/C4/ActorScale.lean) contrast movement and opening with local isolation.
Test whether crossing an [arena boundary](../spec/Spec/C4/MemoryModels.lean) changes location or access rights.
Identify what a spatial formula observes that the current transition labels omit.

- [ ] Distinguish ambient, ambient authority and arena; compare boundaries/co-capabilities with K7PL capabilities and sorts; state whether an analogue exists.
- [ ] **Required demonstration:** isolation/boundary-crossing property on a K7PL model, or a counterexample.

### Fusion calculus — useful contrast

_Review, lines 417–429._ The [session relation](../spec/Spec/C4/MetalanguageSortSystem.lean) indexes corresponding names.
Test a substitution identifying two names with incompatible usage rights. Check whether the relation
survives identification and whether the same observation survives in the fusion model.

- [ ] Distinguish Parrow–Victor name fusion from generic fusion; state whether global identification is incompatible with locality/linearity.
- [ ] **Required demonstration:** small example comparing a single binder/global fusion with K7PL channels, to evaluate concretely substitution-closed hyper-equivalence against the session logical relation indexed by name correspondence.

### ρ-calculi — four homonyms, out of scope

_Review, lines 431–443._ Check the four uses separately against [local reduction](../spec/Spec/C4/LocalScale.lean).
An expression that matches a value does not by itself install a rewriting calculus.
The trigger below concerns only the rewriting interpretation.

- [ ] Do not attribute a unified theory to ρ; disambiguate Niehren–Müller's π subcalculus, Cirstea–Kirchner rewriting, the ρ-cube and reflective ρ in the documents that cite them.
- [ ] No normative demonstration; produce one only if pattern rewriting becomes normative.

### τ — action, not an autonomous calculus

_Review, lines 445–457._ [C4](../spec/Spec/C4/UnderlyingProcessCalculus.lean) identifies the observation problem for internal steps.
Compare [operational steps](../spec/Spec/C4/OperationalSemantics.lean) before and after a deadline.
Test whether hiding a tick changes enabled actions, next-step formulas or observable divergence.

- [ ] Define τ, divergence and weak equivalence in the π apparatus; cite CCS/fusion τ-laws.
- [ ] **Required demonstration:** make internal elaboration/tick steps unobservable and verify the corresponding τ-laws.

### Bigraphs — useful contrast

_Review, lines 459–471._ Start with one [system](../spec/Spec/C4/SystemScale.lean) reaction. Vary nesting while preserving links,
then vary connectivity while preserving nesting. Exhibit the required relative pushout and the induced
labels before claiming congruence. An architectural diagram alone cannot establish it.

- [ ] Situate place graphs/link graphs, RPOs and derived congruence; distinguish an interpretive framework from an execution foundation.
- [ ] **Required demonstration:** example where RPO derives a rewriting equivalence, with explicit limits (concrete/abstract, matching).

### Chemical Abstract Machine (CHAM) — direct neighbour

_Review, lines 473–485._ [C4](../spec/Spec/C4/UnderlyingProcessCalculus.lean) relates join definitions to the reflexive machine.
Replay the competing occurrences above across a membrane. Compare eligible tuples, messages moved
and the authority to consume them locally. Cost and confinement require distinct observations.

- [ ] Make matching cost explicit as a resource and locality explicit as a K7PL property distinct from pure chemical semantics.
- [ ] **Required demonstration:** interpret the same join in CHAM and a local K7PL model, with visible cost.

### Actor model — constitutive

_Review, lines 487–499._ [C4](../spec/Spec/C4/ActorScale.lean) separates Agha and OTP. [C6](../spec/Spec/C6/VerificationAndTestStrategies.lean)
defines fairness over step classes. Compare first matching receive with a conjunctive guard.
Test starvation of one occurrence despite repeated clause selection, then track the journal across restart.

- [ ] Separate Hewitt/Agha from industrial Erlang/OTP; state what is adopted from each; define or exclude links, monitors, strategies, supervision trees, restart intensity, selective receive and fault model.
- [ ] Relate mailbox/replay to Agha's configurations and receptacles; define fairness over transitions.
- [ ] **Required demonstration:** encode a K7PL actor in asynchronous π under uniqueness/freshness/persistence assumptions, translating clauses and stating fidelity obligations.

### Nominal calculus — direct neighbour, metatheory

_Review, lines 501–513._ [C4](../spec/Spec/C4/UnderlyingProcessCalculus.lean) cites results for binding actions.
[Value substitution](../proofs/Grades/ValueSubstitution.lean) and [occurrence identity](../proofs/Metatheory/CausalHistory.lean)
do not establish nominal abstraction. Rename a binder under restriction and check capture and single use together.

- [ ] Explain finite support, freshness, equivariance and nominal abstraction; compose freshness and linearity; compare Pitts/nominal Isabelle with scope indices.
- [ ] **Required demonstration:** fresh name consumed linearly, capture impossible, and proof of the nominal/scope invariant.

### Petri nets — direct neighbour, semantic model

_Review, lines 515–527._ [C1](../spec/Spec/C1/GerminalAxiomatics.lean) gives an analogy.
[Occurrence histories](../proofs/Metatheory/CausalHistory.lean) provide cases to compare.
Find executions with equal final markings and distinct dependencies. Compare the unfolding with both histories.

Dropping the unfolding would lose the comparison of reachable markings and causal histories.
Revisit with explicit occurrences, binding and freshness. No downgrade approved.

- [ ] Bound the analogy: marking/tensor versus multiset mailbox; join/atomic firing; partial-order trace versus pomsets/event structures; state that basic Petri nets lack binders/fresh names.
- [ ] **Required demonstration:** unfold a K7PL example into an event structure and compare reachability/complexity.

### Timed and stochastic calculi — direct neighbour

_Review, lines 529–541._ [C3](../spec/Spec/C3/TypingRules.lean) and [C6](../spec/Spec/C6/VerificationAndTestStrategies.lean)
give temporal obligations. Test the deadline at its boundary and one tick later.
Estimate the same workload with explicit rates separately. A measured rate cannot discharge a delay bound.

Dropping PEPA would lose rate-based evaluation. A deadline check cannot replace it.
Revisit when workload rates and a measurement profile are available. No downgrade approved.

- [ ] Distinguish TeCCS/TiCCS/TCCS, deterministic delay and exponential rates; state for each modality whether it guarantees a delay or estimates a rate; include or exclude PEPA.
- [ ] **Required demonstration:** timed automaton/TCTL for bounded delay and a separate PEPA model for performance estimation.

### Probabilistic process calculi — useful contrast

_Review, lines 543–555._ [C4](../spec/Spec/C4/SystemScale.lean) discusses sampling and observation.
Separate random draws from scheduler choices on a symmetric network. For each admitted scheduler,
identify the measure of runs that never elect a leader. Finite samples cannot settle that quantifier.

Dropping election would lose the almost-sure claim under every scheduler.
Identify the scheduler class and progress assumptions of the primary source before applying it.
Restricting the quantifier requires a decision. No downgrade approved.

- [ ] Keep probability outside the safety core; distinguish internal probabilistic choice from nondeterministic scheduling.
- [ ] **Required demonstration:** almost-sure election under every scheduler, clearly separated from deterministic guarantees.

## Cross-cutting synthesis and deliverables

_Synthesis, lines 557–565._ The [dependency order](calculi-foundations-execution-plan.md#3-dependencies)
protects modal logic and encoding work while the kernel is incomplete. The sequencing tick records
that order only. Check the [conclusion](../spec/Spec/Conclusion.lean) against the three adoption criteria
and [Annex A](../spec/Spec/AnnexA.lean) against the actual scope of diagnostics.
A diagnostic alone cannot establish the property it names.

- [ ] State the three criteria for adopting an imported calculus: congruence of the equivalence, distributed implementation cost, compatibility with affine/linear resources.
- [ ] State the distinct roles: λ substrate, π target/borrowed and bounded process calculus, modal μ property logic; nominal = metatheory, probabilistic = equivalence, Petri = semantic model, choreographies = type discipline/global language, CHAM = semantic format.
- [ ] Disambiguate homonyms: four μs; Π/π; σ/Σ/ς; three pattern notions; CSP; CCS/π restriction vs CSP hiding; ambient/authority/arena; CSP/λ divergence; rate/duration; choreography/orchestration and projections.
- [x] Preserve the priority order: (1) μ and property logic; (2) equivalences and Gorla validation of λ→π; (3) founders' lineage (Church, Milner π, Honda, Wadler, Plotkin–Pretnar, Levy, Girard, Kozen); (4) absences/contrasts, actors/OTP, arenas/ambients, refinements, Datalog Case Study III, guarantee/estimation.
- [ ] For each demonstration: verified primary reference, assumptions, artefact/version, reproduction command, expected result, proof/test/counterexample, limits, status and CI link.
- [x] Do not merge the statuses “inherited”, “adapted”, “analogous”, “conjectured” and “proved”.
- [x] Do not present this PR as a completed implementation: it opens the programme of specification corrections and demonstrations.

## Limits of the exclusions

The object and quantum entries require scope statements without direct demonstrations.
The rewriting variant of ρ requires a demonstration only if pattern rewriting becomes normative.
The report's combinatory logic and fusion sections both identify comparisons to perform.
The typed abstract machine and substitution-closed equivalence demonstrations remain required even
if neither calculus becomes part of K7PL. Absences must be stated and justified, not artificially converted into K7PL features.
