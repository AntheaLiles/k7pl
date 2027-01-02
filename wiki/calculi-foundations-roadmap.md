<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# K7PL — Calculi foundations and demonstrations

The 25 December 2026 review *K7PL et les fondations des calculi, calcul par calcul* defines the scope of
[PR #352](https://github.com/AntheaLiles/k7pl/pull/352). This is the live inventory for all seven chapters,
the conclusion and Annex A. The [execution plan](calculi-foundations-execution-plan.md) orders the work.
The [chapter and source matrix](calculi-specification-evidence.md#chapter-and-source-matrix)
links every entry to a use site and its evidence. The specification remains the authority for language claims.

## Reading the review

The 28 December review starts from [4f88766d](https://github.com/AntheaLiles/k7pl/commit/4f88766d950c184d76f96d330be6613e4bdb430c).
The line ranges below refer to `k7pl-ancrage-calculi-par-calcul.md` as supplied on 25 December. Read the local evidence and the
remaining test together. A tick applies only to the complete wording of one item. A published proof
transcribed in Lean establishes its source result. Transfer to K7PL requires the hypotheses in the
[claim matrix](calculi-specification-evidence.md). An open question records where to look next.

The [recount](calculi-foundations-evidence-audit.md#4-initial-bibliography-and-ci-correction) reads these boxes.
The PR mirrors the active boxes. Reviews 34 and 37 are tracked in #356. Their entries retain
the original wording without a completion mark. Review 41 remains here. Work packages overlap
and their actions are counted separately.
Keep results and decisions with the affected statement, proof or model. The entries below point back to them.
[Work carried forward](calculi-foundations-execution-plan.md#work-carried-forward-from-pr-352) associates the open
checks with their artifacts. The merge decision does not waive demonstrations or settle language choices.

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
communications and preserves reachable success.
[Scoped contexts](../proofs/Metatheory/BoudolContexts.lean) commute with filling.
The [private step construction](../proofs/Metatheory/PrivateSteps.lean) gives a quotient and a selected handshake.
[Path lifting](../proofs/Metatheory/ProcessPaths.lean) recovers representatives from class paths.
[Exposure](../proofs/Metatheory/ExposedSteps.lean) proves the square for disjoint components.
[Restriction collection](../proofs/Metatheory/StaticRestrictions.lean) preserves a shared residual.
[Lemma 4](../proofs/Metatheory/CommunicationForm.lean) normalises the residual and removes unused restrictions.
[Lemma 5](../proofs/Metatheory/PreparedReduction.lean) moves replication expansions to the front.
[Lemma 6](../proofs/Metatheory/ReplicationReflection.lean) reflects forward replication expansions.
[Two private moves](../proofs/Metatheory/PrefixDelivery.lean) can complete any initial target communication.
[Lemma 7](../proofs/Metatheory/SourceRecognition.lean) recovers both prefixes in one source context.
[Lemma 9](../proofs/Metatheory/PlainPeak.lean) now has two normalised presentations for asynchronous terms.
[Observation 1](../proofs/Metatheory/ScopeMatching.lean) matches live scopes bijectively and fixes the outer names.
[Private commutation](../proofs/Metatheory/PrivateCommutation.lean) holds for the scoped pair and yields Corollaries 1–3.
[Class paths](../proofs/Metatheory/AsyncPaths.lean) preserve asynchrony without discarding target transitions.
[Sending the subject itself](../proofs/Metatheory/PrivateFreshness.lean) separates the local rule from the freshness test alone.
[The closed control](../proofs/Metatheory/ReachabilityBoundary.lean) cannot be a whole derivative.
[Handshake roles](../proofs/Metatheory/HandshakeSorts.lean) exclude self-payload outputs in every
subterm of every congruent representative reached from a translation.
[Theorems 1–3](../proofs/Metatheory/ReferencePaths.lean) give class completion, success equivalence and divergence reflection.
[Weak correspondence](../proofs/Metatheory/ReferenceCorrespondence.lean) uses final congruence on representatives.
[Literal completion](calculi-specification-evidence.md#literal-completion-and-final-congruence)
fails for the local representatives. Both contracts remain under study for K7PL.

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
[Incoming labels](calculi-specification-evidence.md#representing-labelled-fairness-by-state-pairs)
preserve both fairness tests. Transport to actual actor transitions stays open. [Wilke, Theorem 3](../proofs/Metatheory/Wilke.lean)
relates automaton acceptance to parity games. [C6](../spec/Spec/C6/VerificationAndTestStrategies.lean)
compares LTL, CTL and CTL* and gives the recurrent service witness. The timing comparison assumes
one clock unit per step. The [Lean compiler](../proofs/Metatheory/WilkeBasic.lean) covers Theorem 1
without fixed points. [Return segments](../proofs/Metatheory/WilkeSegments.lean) cover nested μ and ν
on positive bodies. [Entry priorities](../proofs/Metatheory/WilkePriority.lean) classify legal branches.
[Positive substitution](../proofs/Metatheory/WilkeComposition.lean) checks both directions of Lemma 4.
[Unfolding](../proofs/Metatheory/WilkeUnfold.lean) gives a fixed point of the body for either binder.
[The two extremal laws](../proofs/Metatheory/WilkeExtrema.lean) select the least for μ and greatest for ν.
The [structural compiler](../proofs/Metatheory/WilkeCompiler.lean) connects nested positive formulas,
flat finite automata, return segments and parity games on the same pointed structure.
The minimum fragment needed by K7PL remains open. The [scheduler comparison](calculi-specification-evidence.md#scheduler-profile-and-differential-replay)
checks the two-fibre graph against TLC with and without fairness. It does not establish actor correspondence.
The general lower bound comes from Carreiro et al. It is not inferred from that graph.
The [scope decisions](calculi-specification-evidence.md#scope-of-the-property-logic) retain both
alternation options. [Nominal modal equivalence](calculi-specification-evidence.md#nominal-observations-and-bisimulation)
uses bounded, finitely supported conjunctions. The K7PL instance and spatial isolation remain separate studies.
The selection item remains open. The demonstration below covers the service queries and the scheduler model.
[Both recurrence formulas](../proofs/Metatheory/CarreiroRecurrence.lean) agree on arbitrary structures.
[Separation](../proofs/Metatheory/AlternationFree.lean) rules out a uniform alternation-free equivalent
using infinite binary trees. Necessity on reachable profiles and the C4 projection remain open.

- [x] Add the λ/π/μ triad anchor and distinguish modal μ, μF and Parigot's control μ.
- [x] Explicitly distinguish protocol-recursion μ and situate it relative to the other uses.
- [x] Relate delay to “next”, permanence to νZ.φ and eventuality to μZ.φ; situate LTL, CTL/CTL*, alternation, parity games and automata.
- [Review 34, transferred to the final decisions in #356](https://github.com/AntheaLiles/k7pl/blob/123afc2a4ce0ab1acb5886e2450d08abe581f0dd/theoretical-projects/notation-and-theory-coverage.md#final-decisions). Define safety, liveness, starvation and weak/strong fairness over transitions; decide name quantification, alternation and spatiality; state decidability bounds and the finite-state case.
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
separate generated syntax from semantic membership. [The finite quotient](calculi-specification-evidence.md#a-decidable-ordered-quotient-for-scoped-annotations)
checks the demonstration including iteration and both time projections. Full K7PL laws remain open.
Unrestricted ω composition fails in the language model.
[Grouping by three](calculi-specification-evidence.md#grouping-before-iteration) separates reachability
even when grouping by two succeeds. The ordered quotient and C4 step under Sc need proofs.

- [x] Cite Plotkin–Power (2003) and Plotkin–Pretnar (2009).
- [x] Cite Plotkin alone; situate Eff, Koka, scoped effects and hefted algebras; document the factorisation condition.
- [x] **Required demonstration:** transformer monoid, normal forms, decidability and opposite temporal projections, compared with scoped effects.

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
[The same typed witness in Lean](../proofs/Metatheory/ExplicitLoop.lean) normalises for ordinary β
and fails strong normalisation after explicit substitution. The proposed explanation by index alone
fails [even when every reduct must remain closed](../proofs/Metatheory/ExplicitScope.lean).
The index explanation is refuted. Termination of actual K7PL expansion remains open.
The example uses a specific injection, with a decreasing measure for pending renamings only.
[Expansion order and demand](calculi-specification-evidence.md#expansion-order-and-demand)
separate the body prefix, occurrence order and per-path usage.
[Expansion inputs](calculi-specification-evidence.md#expansion-inputs-and-compiler-phases)
compare confinement and recorded dependencies without changing the language policy.
Full hygiene, the graded law, recursive expansion and surface binding are separate obligations.

- [x] Cite λσ and Melliès' normalisation counterexample; explain why K7PL's scope index avoids this defect; disambiguate σ, Σ and ς. **Premise refuted** by `closed_failure`. [C5](../spec/Spec/C5/SpecialisedNotations.lean) distinguishes all three symbols. Expansion termination remains a separate obligation.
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

_Review, lines 191–203._ [Categorical machine](calculi-specification-evidence.md#categorical-machine) compares product terms and code.
The checked fragment has no binders. General elimination and Wasm compilation remain open.

- [x] Situate Schönfinkel, Curry and categorical combinators if compilation without binders is claimed; otherwise state the absence.
- [x] **Required demonstration:** typed compilation of a binder-free fragment to an abstract machine, to establish precisely the scope of the categorical-combinator precedent in the Wasm route.

### ς object calculus — out of scope

_Review, lines 205–217._ [Fields and receivers](calculi-specification-evidence.md#fields-and-receivers) separates method update from a lens.
The presence construction is local to K7PL. Collision policy and linear frame preservation stay open.

- [x] Explicitly state that K7PL does not implement Abadi–Cardelli's object calculus; contrast rows/lenses; disambiguate σ/Σ/ς.
- [x] No direct opportunity to demonstrate; document graded rows as a K7PL construction.

### Dependent Π-types and π-calculus — direct neighbour

_Review, lines 219–231._ [Indexed traversal](calculi-specification-evidence.md#indexed-traversal) follows a size from C1 through C3 to C6.
The usage context is zeroed, not deleted. The general simultaneous substitution theorem stays open.

- [x] Disambiguate dependent Π and process π; situate pragmatic dependency outside λΠ/cube, with its limits and mechanisms (solver, refinement, emptied context).
- [x] **Required demonstration:** a dependent grade under an emptied context, with an explicit boundary showing that this is not general dependent typing.

### Destinations and ownership calculus — direct neighbour

_Review, lines 233–245._ [Destination experiments](calculi-specification-evidence.md#destination-obligations) compare ages, ranks and per-slot use.
A bounded publication check leaves freshness, eventual completion and durable replay open.

- [x] Compare Bagrel–Spiwack (ages, holes, Coq proof) with K7PL (grades, arenas, obligations); situate Pony capabilities.
- [x] **Required demonstration:** experimental/formal unification of destination and grade on a write-to-hole example.

### Datalog and deductive fixed-point calculus — direct neighbour

_Review, lines 247–259._ [Strata and provenance](calculi-specification-evidence.md#strata-and-provenance) extends the
[positive comparison](calculi-specification-evidence.md#finite-call-graph-experiment) with a negative dependency.
[Case III](../spec/Spec/C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean) remains descriptive.
The [integration study in PR #356](https://github.com/AntheaLiles/k7pl/pull/356) owns the language interface and recovery policy.

- [x] Anchor Case Study III in Datalog; situate monotone fix, semi-naïve evaluation, stratified negation (Apt–Blair–Walker) and semiring provenance.
- [x] **Required demonstration:** minimal deductive engine, naïve/semi-naïve comparison, stratified case and provenance count compared with solver budget.

### Refinement calculus — direct neighbour

_Review, lines 261–273._ [Fair refinement](calculi-specification-evidence.md#fair-refinement) separates the three obligations.
The service example and two failures concern a finite model. Full abstraction and K7PL fairness stay open.

- [x] Name the three K7PL refinements and their relationship; assess Back/Morgan and fair refinement; distinguish the categorical refinement functor.
- [x] **Required demonstration:** translation/simulation preserving a fairness property, with a counterexample when a premise is absent.

### Chord diagrams and graphical calculus — direct neighbour

_Review, lines 275–287._ [C4](../spec/Spec/C4/UnderlyingProcessCalculus.lean) gives a typed planar calculation for a fixed pair and branch.
[Ordered join and cut](calculi-specification-evidence.md#ordered-join-and-cut) checks its boundary and dependencies.
Only the scalar calculation is transcribed in Lean. Process coherence and complete journal equality remain open.

- [x] State whether figures are illustrations or proofs; cite Kelly–Laplaza, Joyal–Street and Selinger if diagrammatic reasoning is claimed.
- [x] **Required demonstration:** graphical proof of a composition of join/session patterns and a coherence check.

### Quantum calculi — out of scope

_Review, lines 289–301._ [C1](../spec/Spec/C1/GerminalAxiomatics.lean) contrasts strict and affine uses with
[quantum data under classical control](calculi-specification-evidence.md#classical-resource-discipline).
Both marks below concern scope. Neither asserts a theorem about quantum computation.

- [x] State that K7PL linearity is classical and makes no quantum claim; distinguish the no-cloning analogy from quantum semantics.
- [x] Record the exclusion of a direct quantum demonstration.

## Process calculi and neighbouring models

### Join-calculus — constitutive

_Review, lines 305–317._ [C4](../spec/Spec/C4/UnderlyingProcessCalculus.lean) separates reaction sites from macro expansion.
[Matching costs](calculi-specification-evidence.md#join-search-and-receive) compare plain, keyed and sequential
reception. The finite check measures probes and visits on a snapshot. Distributed locality with and without delegation,
selection policy, concurrent removal and native cost remain open.

- [x] Cite Fournet–Gonthier; explain the cost of exhaustive coverage, matching cost and locality; distinguish join reflection from macro homoiconicity.
- [x] **Required demonstration:** exhaustive join example, determinism proof/check, matching-cost measurement and comparison with join receive.

### Psi-calculi — partial borrowing, instance unproved

_Review, lines 319–331._ [C4](../spec/Spec/C4/MetalanguageSortSystem.lean) and [the binary check](calculi-specification-evidence.md#sorted-substitution)
refute matching solely by prefix permissions. The demonstration uses the counterexample alternative.
No failure of the strict instance follows. Its congruence and the extended join and link cases remain open.

- [x] List instance conditions as verified/in progress/open; do not present the instance as established before verification. See the [sort obligations](calculi-specification-evidence.md#sort-obligations).
- [x] **Required demonstration:** mechanised minimal instance and effective inheritance of bisimulation/congruence, or a counterexample to a missing condition.

### Session calculi — constitutive

_Review, lines 333–345._ [C3](../spec/Spec/C3/ValueConstraints.lean) separates induction on wait edges from cycle extraction.
[Binary cut and FIFO](calculi-specification-evidence.md#binary-cut-and-fifo) covers single-cut progress and
a bounded two-way correspondence. The general graph invariant, closure and session preservation stay open.

- [x] Cite Honda (1993), Caires–Pfenning (2010) and Wadler (2012).
- [x] Situate the K7PL encoding on the intuitionistic side without claiming type preservation.
- [x] Cite Honda–Vasconcelos–Kubo.
- [x] Turn the simulation required for deadlock freedom into a provable obligation; retain the cyclic counterexample.
- [x] **Required demonstration:** a session fragment where deadlock freedom is inherited by correspondence, plus an example outside the fragment where it is not.

### Graded sessions — direct neighbour

_Review, lines 347–359._ [C3](../spec/Spec/C3/GradedSystem.lean) and [the graded comparison](calculi-specification-evidence.md#graded-session-uses)
separate borrowing, shared single actions, replication and residual contexts.
[Typed signatures](../proofs/Metatheory/GradedFork.lean) include the multicast payload and both client vectors.
[Framing and parallel swap](calculi-specification-evidence.md#leftovers-and-protocol-order)
use paired natural multiplicities. Four filters distinguish resource balance, identity and order.
The choice of grade placement and adoption remains open. The checked box compares published signatures.

- [Review 37, transferred to the final decisions in #356](https://github.com/AntheaLiles/k7pl/blob/123afc2a4ce0ab1acb5886e2450d08abe581f0dd/theoretical-projects/notation-and-theory-coverage.md#final-decisions). Situate Marshall–Orchard and leftover typing; decide whether graded sharing is adopted, adapted or excluded, and where the grade resides.
- [x] **Required demonstration:** protocol with a shared channel and bounded replication, compared with Granule.

### Multiparty sessions and choreographies — useful contrast

_Review, lines 361–373._ [C4](../spec/Spec/C4/SystemScale.lean) extends the C3 protocol with an outcome notice for comparison.
[Role projection and recovery](calculi-specification-evidence.md#role-projection-and-recovery) includes the static
and dynamic cases. [Annex A](../spec/Spec/AnnexA/ProtocolsSessionsAndDistributedTopology.lean) keeps topology separate.

The author deferred delegation. Exclusion needs recursive payload checking and preservation.
Controlled transfer needs unique ownership through transit, cancellation and recovery. Locality remains open for both.

- [x] Distinguish choreography/orchestration, global types/global states and the three projections; state what projection guarantees and what dynamism/failures prevent; keep delegation explicitly out of scope if that is the choice.
- [x] **Required demonstration:** correct projection of a static K7PL protocol and a dynamic counterexample.

### CCS — direct neighbour

_Review, lines 375–387._ [Hennessy and Milner](../proofs/Metatheory/HennessyMilner.lean) require finite branching per state and label.
[Milner](../proofs/Metatheory/SilentChoice.lean) exhibits weak equivalence lost under choice on a closed fragment.
Extending these results to mobile names and K7PL contexts requires a separate argument.

- [x] Name CCS, Hennessy–Milner and Park in the equivalence apparatus; distinguish strong/weak bisimulation and the image-finiteness assumption.
- [x] **Required demonstration:** modal characterisation of an image-finite fragment and a τ-law example/congruence counterexample. See the [published results and limits](calculi-specification-evidence.md#published-results-and-lean-transcriptions) for the observation relations and closed choice fragment. The K7PL transfer stays open.

### CSP — useful contrast

_Review, lines 389–401._ [Actor observations](../spec/Spec/C4/ActorScale.lean) separate traces, stable failures and divergence.
[The finite comparison](calculi-specification-evidence.md#traces-refusals-and-divergence) includes a restricted CCS
action, a synchronising pair and a hidden retry loop. No runtime or scheduler refinement follows.

- [x] Disambiguate process CSP and constraint satisfaction; compare rendezvous/alphabet with session channels, hiding/divergence with CCS/π restriction; distinguish CSP refinement from the three K7PL refinements.
- [x] **Required demonstration:** finite profile checked by refinement/model checking and an example involving traces/failures/divergence.

### Ambient calculi — useful contrast

_Review, lines 403–415._ [Spatial boundaries](calculi-specification-evidence.md#spatial-boundaries) separate nesting, consent and access.
[Actors](../spec/Spec/C4/ActorScale.lean) contrast movement with the [finite transfer](../spec/Spec/C4/MemoryModels.lean).
TLC detects a retained right and an out-of-range write. Dynamic partitioning remains open.

- [x] Distinguish ambient, ambient authority and arena; compare boundaries/co-capabilities with K7PL capabilities and sorts; state whether an analogue exists.
- [x] **Required demonstration:** isolation/boundary-crossing property on a K7PL model, or a counterexample.

### Fusion calculus — useful contrast

_Review, lines 417–429._ [Name fusion](calculi-specification-evidence.md#name-fusion) separates a scope binder from input.
[Lean](../proofs/Metatheory/FusionCatalyst.lean) checks the published substitution on free occurrences.
A guard separates permutations from substitutions. A common quotient can still conflate linear rights.
Neither the session relation nor its preservation is inferred from this diagnostic.

- [x] Distinguish Parrow–Victor name fusion from generic fusion; state whether global identification is incompatible with locality/linearity.
- [x] **Required demonstration:** small example comparing a single binder/global fusion with K7PL channels, to evaluate concretely substitution-closed hyper-equivalence against the session logical relation indexed by name correspondence.

### ρ-calculi — four homonyms, out of scope

_Review, lines 431–443._ [Four uses of rho](calculi-specification-evidence.md#four-uses-of-rho) separates the two process calculi
from pattern abstraction and its typed extension. Only the trivial constraint instance gives the stated π fragment.
The exclusion check covers the current local matcher. No normative rewriting demonstration is claimed.

- [x] Do not attribute a unified theory to ρ; disambiguate Niehren–Müller's π subcalculus, Cirstea–Kirchner rewriting, the ρ-cube and reflective ρ in the documents that cite them.
- [x] No normative demonstration; produce one only if pattern rewriting becomes normative.

### τ — action, not an autonomous calculus

_Review, lines 445–457._ [Rooted laws](calculi-specification-evidence.md#silent-steps-and-deadlines)
hold on the closed prefix fragment. [Two projections](../spec/Spec/C4/OperationalSemantics.lean) separate
a silent elaboration from a tick that enables a timeout. [Lean projection](../proofs/Metatheory/SilentProjection.lean)
checks the demonstration on closed terms. Transfer to the language LTS remains required for each hidden
class, including journal, contexts and divergence.

- [x] Define τ, divergence and weak equivalence in the π apparatus; cite CCS/fusion τ-laws.
- [x] **Required demonstration:** make internal elaboration/tick steps unobservable and verify the corresponding τ-laws.

### Bigraphs — useful contrast

_Review, lines 459–471._ [Places, links and reaction labels](calculi-specification-evidence.md#places-links-and-reaction-labels)
vary the parent and link of one deadline independently. A relative pushout in an additive context category
gives the label for a restricted join. A second receiver separates the first pair. General matching stays open.

- [x] Situate place graphs/link graphs, RPOs and derived congruence; distinguish an interpretive framework from an execution foundation.
- [x] **Required demonstration:** example where RPO derives a rewriting equivalence, with explicit limits (concrete/abstract, matching).

### Chemical Abstract Machine (CHAM) — direct neighbour

_Review, lines 473–485._ [Membranes and local consumption](calculi-specification-evidence.md#membranes-and-local-consumption)
compare the same keyed join under a flat rule, two sealed solutions and explicit transfers.
The profile counts moves and predicate calls separately. No placement strategy or implementation is selected.

- [x] Make matching cost explicit as a resource and locality explicit as a K7PL property distinct from pure chemical semantics.
- [x] **Required demonstration:** interpret the same join in CHAM and a local K7PL model, with visible cost.

### Actor model — constitutive

_Review, lines 487–499._ [Two unary clauses](calculi-specification-evidence.md#actor-reception-and-replay) compare a guarded asynchronous
receiver with a mailbox and an ordered policy. A clause can progress while a particular occurrence starves.
Multi-message joins, open contexts and durable delivery remain obligations.

- [x] Separate Hewitt/Agha from industrial Erlang/OTP; state what is adopted from each; define or exclude links, monitors, strategies, supervision trees, restart intensity, selective receive and fault model.
- [x] Relate mailbox/replay to Agha's configurations and receptacles; define fairness over transitions.
- [x] **Required demonstration:** encode a K7PL actor in asynchronous π under uniqueness/freshness/persistence assumptions, translating clauses and stating fidelity obligations.

### Nominal calculus — direct neighbour, metatheory

_Review, lines 501–513._ [Freshness and use](calculi-specification-evidence.md#freshness-and-use) compares nominal abstraction and
indices under one binder, including capture and usage failures. [Pitts in Lean](../proofs/Metatheory/LocalNames.lean)
checks the two inverses under arbitrary nesting. [Linear opening](../proofs/Metatheory/LinearNames.lean)
adds a typed one-slot witness, linear consumption and scope recovery. Branch usage and transfer to K7PL remain open.

- [x] Explain finite support, freshness, equivariance and nominal abstraction; compose freshness and linearity; compare Pitts/nominal Isabelle with scope indices.
- [x] **Required demonstration:** fresh name consumed linearly, capture impossible, and proof of the nominal/scope invariant.

### Petri nets — direct neighbour, semantic model

_Review, lines 515–527._ [Two choices for one deadline](calculi-specification-evidence.md#unfolding-a-join)
compares all reachable markings and projected steps for two through six results.
The final marking merges distinct histories. The fixed slots do not implement fresh names.

- [x] Bound the analogy: marking/tensor versus multiset mailbox; join/atomic firing; partial-order trace versus pomsets/event structures; state that basic Petri nets lack binders/fresh names.
- [x] **Required demonstration:** unfold a K7PL example into an event structure and compare reachability/complexity.

### Timed and stochastic calculi — direct neighbour

_Review, lines 529–541._ [Deadline and rate](calculi-specification-evidence.md#deadline-and-rate)
separates urgency, time domains and a two-phase performance estimate.
PEPA remains a comparison model. Rates are illustrative and uncalibrated. No deadline transfers to K7PL.

- [x] Distinguish TeCCS/TiCCS/TCCS, deterministic delay and exponential rates; state for each modality whether it guarantees a delay or estimates a rate; include or exclude PEPA.
- [x] **Required demonstration:** timed automaton/TCTL for bounded delay and a separate PEPA model for performance estimation.

### Probabilistic process calculi — useful contrast

_Review, lines 543–555._ [Transition groups and election](calculi-specification-evidence.md#transition-groups-and-election)
tests the joint effect of group availability and notification on two symmetric participants.
A solo retry policy prevents election in the permissive profile. The other profile restricts scheduling.
[Asynchronous election](calculi-specification-evidence.md#almost-sure-election-without-scheduler-fairness)
demonstrates the requested property for three finite rings, over unbounded time and every scheduler.
The separate Herescu–Palamidessi correspondence and the arbitrary-size case remain open.
Neither protocol has been adopted.

- [x] Keep probability outside the safety core; distinguish internal probabilistic choice from nondeterministic scheduling.
- [x] **Required demonstration:** almost-sure election under every scheduler, clearly separated from deterministic guarantees.

## Cross-cutting synthesis and deliverables

_Synthesis, lines 557–565._ The [dependency order](calculi-foundations-execution-plan.md#3-dependencies)
protects modal logic and encoding work while the kernel is incomplete. The sequencing tick records
that order only. The [conclusion](../spec/Spec/Conclusion.lean) applies three project criteria to replay contexts,
transport costs and linear residues. Their statement does not establish a transfer.
[Annex A](../spec/Spec/AnnexA.lean) gives an illustrative diagnostic catalogue.
A diagnostic alone cannot establish the property it names.
[Shared notation](calculi-specification-evidence.md#reading-shared-notation) links each contrast to its use site.
[Evidence by artifact](calculi-specification-evidence.md#verification-by-artifact) identifies the reviewed tree,
job logs, reproduction commands and later changes. Unfinished demonstrations still need their own evidence.

- [x] State the three criteria for adopting an imported calculus: congruence of the equivalence, distributed implementation cost, compatibility with affine/linear resources.
- [x] State the distinct roles: λ substrate, π target/borrowed and bounded process calculus, modal μ property logic; nominal = metatheory, probabilistic = equivalence, Petri = semantic model, choreographies = type discipline/global language, CHAM = semantic format.
- [x] Disambiguate homonyms: four μs; Π/π; σ/Σ/ς; three pattern notions; CSP; CCS/π restriction vs CSP hiding; ambient/authority/arena; CSP/λ divergence; rate/duration; choreography/orchestration and projections.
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
