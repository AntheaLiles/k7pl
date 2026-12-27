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
Each heading follows the corresponding section of the original report. Read the local evidence and the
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
- [x] Name the reference calculus for the pure fragment (simply typed, System F, or another justified choice). C1 limits the simply typed comparison to the monomorphic value/return/application fragment after erasure.
- [ ] State β-reduction, capture-avoiding substitution and inherited properties (confluence, normalisation, safety); distinguish what must be reproved under grading and concurrency.
- [x] Cite Church from a primary source.
- [ ] **Required demonstration:** compare Lévy–Longo and Böhm tree equality with Lassen's eager normal-form bisimilarity; establish a definition and discriminating examples of observational equivalence for layer 3.

### π-calculus — constitutive
- [x] Cite Milner–Parrow–Walker (1992), Parts I and II, and Milner (1992), *Functions as Processes*.
- [ ] Define names, restriction, communication, observation, barbs, contexts, congruence, LTS and weak bisimulation.
- [x] State Gorla's criteria and assess compositionality, name invariance, operational correspondence, divergence reflection and success sensitivity separately. Assessment only. All five criteria remain to be established for the K7PL translation.
- [ ] Classify each property of the K7PL→π translation as proved, conditional, partial or open; do not call a construction an “encoding” if it fails the criteria.
- [ ] Reconcile the five notions of equality/equivalence used in the text: replay, graded Nerode identity, polymorphic behavioural equivalence, session logical relation and bisimilarity.
- [ ] **Required demonstration:** construct a small witness encoding, constructor by constructor, and a counterexample for every unmet criterion; compare the typed, linear and asynchronous π fragments relevant to channel-sharing bounds.

### Modal μ-calculus — property logic under review
- [x] Add the λ/π/μ triad anchor and distinguish modal μ, μF and Parigot's control μ.
- [x] Explicitly distinguish protocol-recursion μ and situate it relative to the other uses.
- [ ] Relate delay to “next”, permanence to νZ.φ and eventuality to μZ.φ; situate LTL, CTL/CTL*, alternation, parity games and automata.
- [ ] Define safety, liveness, starvation and weak/strong fairness over transitions; decide name quantification, alternation and spatiality; state decidability bounds and the finite-state case.
- [ ] **Required demonstration:** express representative K7PL properties in μ-calculus (and LTL fragments), produce a transition model, model-checking result and counterexamples; exhibit a property requiring higher alternation.

## Functional and control calculi

### Simply typed λ-calculus and System F — direct neighbour
- [ ] Situate layer 3 relative to simply typed λ-calculus and System F; state the role and limits of Reynolds parametricity.
- [ ] **Required demonstration:** a graded-parametricity example and comparison with sequential/concurrent non-interference.

### Linear logic and linear λ-calculus — constitutive
- [x] Cite Girard in Chapter 3.
- [ ] Extend the historical anchor and caveats from Chapter 2 to the other poles; cite Girard in Chapter 5.
- [ ] **Required demonstration:** a complete propositions-as-sessions example and translation of a term/session in the graded linear fragment.

### Graded λ-calculus, coeffects and modes — constitutive
- [ ] Restore the genealogy of coeffects and graded linear logic before Granule; retain the caveat concerning factorisation of contextual composition.
- [ ] **Required demonstration:** a case where contextual composition, time cost and region-as-mode differ from Granule, and a case where the operators coincide.

### Call-by-push-value (CBPV) — constitutive
- [x] Cite Levy (1999) and Moggi (1991) at the corresponding occurrences.
- [ ] Situate F ⊣ U, thunkability and the relationship between suspension and grades.
- [ ] **Required demonstration:** a matrix of examples showing which suspensions are legal for which grades.

### Algebraic effects and handlers — constitutive
- [x] Cite Plotkin–Power (2003) and Plotkin–Pretnar (2009).
- [ ] Cite Plotkin alone; situate Eff, Koka, scoped effects and hefted algebras; document the factorisation condition.
- [ ] **Required demonstration:** transformer monoid, normal forms, decidability and opposite temporal projections, compared with scoped effects.

### λμ and control calculi — useful contrast
- [ ] Disambiguate μ; explicitly situate the exclusion of multiple continuations relative to λμ, λ̄μμ̃ and shift/reset.
- [ ] **Required demonstration:** a handler whose resumption is indexed by a grade and allowed at most n times; show what the cited classical systems do not type in this form.

### Explicit substitutions, λσ — useful contrast
- [ ] Cite λσ and Melliès' normalisation counterexample; explain why K7PL's scope index avoids this defect; disambiguate σ, Σ and ς.
- [ ] **Required demonstration:** a substitution/macro example where capture is impossible by index, accompanied by a relevant normalisation invariant.

### Resource λ-calculus and differential λ-calculus — direct neighbour
- [ ] Cite Boudol before Ehrhard–Regnier; compare resource multisets, graded contraction and sums of grades/terms.
- [ ] **Required demonstration:** differentiate a simple program and relate the result to budget/cost and quantitative sensitivity.

### Pattern calculus — direct neighbour
- [ ] Distinguish join patterns, matching patterns and @ patterns; situate Jay and Jay–Kesner; define the matching predicate.
- [ ] **Required demonstration:** a confluence/determinism case under the chosen pattern discipline and exhaustive coverage.

### κ-calculus — direct neighbour
- [ ] Evaluate κ as a theory of the first-order fragment of concatenative trains; state precisely where K7PL differs.
- [ ] **Required demonstration:** compilation and equality of a train fragment without higher-order abstraction.

### Combinatory logic — useful contrast
- [ ] Situate Schönfinkel, Curry and categorical combinators if compilation without binders is claimed; otherwise state the absence.
- [ ] **Required demonstration:** typed compilation of a binder-free fragment to an abstract machine, to establish precisely the scope of the categorical-combinator precedent in the Wasm route.

### ς object calculus — out of scope
- [ ] Explicitly state that K7PL does not implement Abadi–Cardelli's object calculus; contrast rows/lenses; disambiguate σ/Σ/ς.
- [ ] No direct opportunity to demonstrate; document graded rows as a K7PL construction.

### Dependent Π-types and π-calculus — direct neighbour
- [ ] Disambiguate dependent Π and process π; situate pragmatic dependency outside λΠ/cube, with its limits and mechanisms (solver, refinement, emptied context).
- [ ] **Required demonstration:** a dependent grade under an emptied context, with an explicit boundary showing that this is not general dependent typing.

### Destinations and ownership calculus — direct neighbour
- [ ] Compare Bagrel–Spiwack (ages, holes, Coq proof) with K7PL (grades, arenas, obligations); situate Pony capabilities.
- [ ] **Required demonstration:** experimental/formal unification of destination and grade on a write-to-hole example.

### Datalog and deductive fixed-point calculus — direct neighbour
- [ ] Anchor Case Study III in Datalog; situate monotone fix, semi-naïve evaluation, stratified negation (Apt–Blair–Walker) and semiring provenance.
- [ ] **Required demonstration:** minimal deductive engine, naïve/semi-naïve comparison, stratified case and provenance count compared with solver budget.

### Refinement calculus — direct neighbour
- [ ] Name the three K7PL refinements and their relationship; assess Back/Morgan and fair refinement; distinguish the categorical refinement functor.
- [ ] **Required demonstration:** translation/simulation preserving a fairness property, with a counterexample when a premise is absent.

### Chord diagrams and graphical calculus — direct neighbour
- [ ] State whether figures are illustrations or proofs; cite Kelly–Laplaza, Joyal–Street and Selinger if diagrammatic reasoning is claimed.
- [ ] **Required demonstration:** graphical proof of a composition of join/session patterns and a coherence check.

### Quantum calculi — out of scope
- [x] State that K7PL linearity is classical and makes no quantum claim; distinguish the no-cloning analogy from quantum semantics.
- [x] Record the exclusion of a direct quantum demonstration.

## Process calculi and neighbouring models

### Join-calculus — constitutive
- [ ] Cite Fournet–Gonthier; explain the cost of exhaustive coverage, matching cost and locality; distinguish join reflection from macro homoiconicity.
- [ ] **Required demonstration:** exhaustive join example, determinism proof/check, matching-cost measurement and comparison with join receive.

### Psi-calculi — partial borrowing, instance unproved
- [x] List instance conditions as verified/in progress/open; do not present the instance as established before verification. See the [sort obligations](calculi-specification-evidence.md#sort-obligations).
- [ ] **Required demonstration:** mechanised minimal instance and effective inheritance of bisimulation/congruence, or a counterexample to a missing condition.

### Session calculi — constitutive
- [x] Cite Honda (1993), Caires–Pfenning (2010) and Wadler (2012).
- [x] Situate the K7PL encoding on the intuitionistic side without claiming type preservation.
- [ ] Cite Honda–Vasconcelos–Kubo.
- [ ] Turn the simulation required for deadlock freedom into a provable obligation; retain the cyclic counterexample.
- [ ] **Required demonstration:** a session fragment where deadlock freedom is inherited by correspondence, plus an example outside the fragment where it is not.

### Graded sessions — direct neighbour
- [ ] Situate Marshall–Orchard and leftover typing; decide whether graded sharing is adopted, adapted or excluded, and where the grade resides.
- [ ] **Required demonstration:** protocol with a shared channel and bounded replication, compared with Granule.

### Multiparty sessions and choreographies — useful contrast
- [ ] Distinguish choreography/orchestration, global types/global states and the three projections; state what projection guarantees and what dynamism/failures prevent; keep delegation explicitly out of scope if that is the choice.
- [ ] **Required demonstration:** correct projection of a static K7PL protocol and a dynamic counterexample.

### CCS — direct neighbour
- [x] Name CCS, Hennessy–Milner and Park in the equivalence apparatus; distinguish strong/weak bisimulation and the image-finiteness assumption.
- [x] **Required demonstration:** modal characterisation of an image-finite fragment and a τ-law example/congruence counterexample. See the [published results and limits](calculi-specification-evidence.md#published-results-and-lean-transcriptions) for the observation relations and closed choice fragment. The K7PL transfer stays open.

### CSP — useful contrast
- [ ] Disambiguate process CSP and constraint satisfaction; compare rendezvous/alphabet with session channels, hiding/divergence with CCS/π restriction; distinguish CSP refinement from the three K7PL refinements.
- [ ] **Required demonstration:** finite profile checked by refinement/model checking and an example involving traces/failures/divergence.

### Ambient calculi — useful contrast
- [ ] Distinguish ambient, ambient authority and arena; compare boundaries/co-capabilities with K7PL capabilities and sorts; state whether an analogue exists.
- [ ] **Required demonstration:** isolation/boundary-crossing property on a K7PL model, or a counterexample.

### Fusion calculus — useful contrast
- [ ] Distinguish Parrow–Victor name fusion from generic fusion; state whether global identification is incompatible with locality/linearity.
- [ ] **Required demonstration:** small example comparing a single binder/global fusion with K7PL channels, to evaluate concretely substitution-closed hyper-equivalence against the session logical relation indexed by name correspondence.

### ρ-calculi — four homonyms, out of scope
- [ ] Do not attribute a unified theory to ρ; disambiguate Niehren–Müller's π subcalculus, Cirstea–Kirchner rewriting, the ρ-cube and reflective ρ in the documents that cite them.
- [ ] No normative demonstration; produce one only if pattern rewriting becomes normative.

### τ — action, not an autonomous calculus
- [ ] Define τ, divergence and weak equivalence in the π apparatus; cite CCS/fusion τ-laws.
- [ ] **Required demonstration:** make internal elaboration/tick steps unobservable and verify the corresponding τ-laws.

### Bigraphs — useful contrast
- [ ] Situate place graphs/link graphs, RPOs and derived congruence; distinguish an interpretive framework from an execution foundation.
- [ ] **Required demonstration:** example where RPO derives a rewriting equivalence, with explicit limits (concrete/abstract, matching).

### Chemical Abstract Machine (CHAM) — direct neighbour
- [ ] Make matching cost explicit as a resource and locality explicit as a K7PL property distinct from pure chemical semantics.
- [ ] **Required demonstration:** interpret the same join in CHAM and a local K7PL model, with visible cost.

### Actor model — constitutive
- [ ] Separate Hewitt/Agha from industrial Erlang/OTP; state what is adopted from each; define or exclude links, monitors, strategies, supervision trees, restart intensity, selective receive and fault model.
- [ ] Relate mailbox/replay to Agha's configurations and receptacles; define fairness over transitions.
- [ ] **Required demonstration:** encode a K7PL actor in asynchronous π under uniqueness/freshness/persistence assumptions, translating clauses and stating fidelity obligations.

### Nominal calculus — direct neighbour, metatheory
- [ ] Explain finite support, freshness, equivariance and nominal abstraction; compose freshness and linearity; compare Pitts/nominal Isabelle with scope indices.
- [ ] **Required demonstration:** fresh name consumed linearly, capture impossible, and proof of the nominal/scope invariant.

### Petri nets — direct neighbour, semantic model

Dropping the unfolding would lose the comparison of reachable markings and causal histories.
Revisit with explicit occurrences, binding and freshness. No downgrade approved.

- [ ] Bound the analogy: marking/tensor versus multiset mailbox; join/atomic firing; partial-order trace versus pomsets/event structures; state that basic Petri nets lack binders/fresh names.
- [ ] **Required demonstration:** unfold a K7PL example into an event structure and compare reachability/complexity.

### Timed and stochastic calculi — direct neighbour

Dropping PEPA would lose rate-based evaluation. A deadline check cannot replace it.
Revisit when workload rates and a measurement profile are available. No downgrade approved.

- [ ] Distinguish TeCCS/TiCCS/TCCS, deterministic delay and exponential rates; state for each modality whether it guarantees a delay or estimates a rate; include or exclude PEPA.
- [ ] **Required demonstration:** timed automaton/TCTL for bounded delay and a separate PEPA model for performance estimation.

### Probabilistic process calculi — useful contrast

Dropping election would lose the almost-sure claim under every scheduler.
Identify the scheduler class and progress assumptions of the primary source before applying it.
Restricting the quantifier requires a decision. No downgrade approved.

- [ ] Keep probability outside the safety core; distinguish internal probabilistic choice from nondeterministic scheduling.
- [ ] **Required demonstration:** almost-sure election under every scheduler, clearly separated from deterministic guarantees.

## Cross-cutting synthesis and deliverables

- [ ] State the three criteria for adopting an imported calculus: congruence of the equivalence, distributed implementation cost, compatibility with affine/linear resources.
- [ ] State the distinct roles: λ substrate, π target/borrowed and bounded process calculus, modal μ property logic; nominal = metatheory, probabilistic = equivalence, Petri = semantic model, choreographies = type discipline/global language, CHAM = semantic format.
- [ ] Disambiguate homonyms: four μs; Π/π; σ/Σ/ς; three pattern notions; CSP; CCS/π restriction vs CSP hiding; ambient/authority/arena; CSP/λ divergence; rate/duration; choreography/orchestration and projections.
- [ ] Preserve the priority order: (1) μ and property logic; (2) equivalences and Gorla validation of λ→π; (3) founders' lineage (Church, Milner π, Honda, Wadler, Plotkin–Pretnar, Levy, Girard, Kozen); (4) absences/contrasts, actors/OTP, arenas/ambients, refinements, Datalog Case Study III, guarantee/estimation.
- [ ] For each demonstration: verified primary reference, assumptions, artefact/version, reproduction command, expected result, proof/test/counterexample, limits, status and CI link.
- [x] Do not merge the statuses “inherited”, “adapted”, “analogous”, “conjectured” and “proved”.
- [x] Do not present this PR as a completed implementation: it opens the programme of specification corrections and demonstrations.

## Limits of the exclusions

The object and quantum entries require scope statements without direct demonstrations.
The rewriting variant of ρ requires a demonstration only if pattern rewriting becomes normative.
The report's combinatory logic and fusion sections both identify comparisons to perform.
The typed abstract machine and substitution-closed equivalence demonstrations remain required even
if neither calculus becomes part of K7PL. Absences must be stated and justified, not artificially converted into K7PL features.
