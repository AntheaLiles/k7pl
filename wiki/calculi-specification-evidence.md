<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Calculi and K7PL claims under review

The [audit](calculi-foundations-evidence-audit.md) starts at the parent of the branch. The intermediate comparison used [28642b0](https://github.com/AntheaLiles/k7pl/commit/28642b085bec0e27dc5516b7c82b70fcbbc1ce9b). The [PR checklist](https://github.com/AntheaLiles/k7pl/pull/352) links each verification run to its commit. The [roadmap](calculi-foundations-roadmap.md) tracks the broader inventory. This matrix covers the claims examined in this pass.

## Claims, evidence and consequences

| Calculus and source | K7PL expectation and location | What the check establishes | What remains open |
| --- | --- | --- | --- |
| λ, simply typed products and CBPV. Church, [Levy, TLCA 1999, pp. 228–243](https://link.springer.com/book/10.1007/3-540-48959-2) and Moggi as cited in C1/C3. [Author institution record](https://research.birmingham.ac.uk/en/publications/call-by-push-value-a-subsuming-paradigm/) confirms the pagination and chapter DOI. | [C1](../spec/Spec/C1/GerminalAxiomatics.lean), [C3](../spec/Spec/C3/TypingRules.lean) and [C4](../spec/Spec/C4/OperationalSemantics.lean). Reuse at unrestricted usage, exact demand at application. | [ValueSubstitution](../proofs/Grades/ValueSubstitution.lean) instantiates [C2 commutation](../spec/Spec/C2/SixMetatheorySchemas.lean) for injective renaming of binder-free values. Collapsing two names breaks it. Substitution charges the argument once per occurrence. A returning β-redex and contractum have the same indices under the stated local composition and unit equations. | General capture avoidance, dependent indices, resource admissibility and preservation for arbitrary computations. Simple types are a comparison after erasure. |
| Modal μ and ν. [Kozen 1983](https://doi.org/10.1016/0304-3975(82)90125-6) | C1 distinguishes a protocol binder from modal recursion. [C3 grammar](../spec/Spec/C3/TypeGrammar.lean) has no direct recursive session binder. Discrete availability is separate from state predicates. | [FiniteModal](../proofs/Metatheory/FiniteModal.lean) proves uniqueness for each fixed terminal convention by induction on finite Boolean paths. Weak next gives invariance with conjunction. Strong next gives eventuality with disjunction. Reversing the conventions degenerates both tests. | The proof does not identify least and greatest fixed points on infinite or branching systems. C6 states action fairness. The runtime projection, alternation needs and type correspondence remain open. |
| Join and π. [Fournet and Gonthier, Theorem 2](https://doi.org/10.1145/237721.237805), [Ma and Maranget](https://doi.org/10.2168/LMCS-4(1:7)2008) | [C4 process calculus](../spec/Spec/C4/UnderlyingProcessCalculus.lean) and [system scale](../spec/Spec/C4/SystemScale.lean). Reproducible consumption of a matching tuple. | The comparison with asynchronous sum-free π uses weak output barbs. [ProcessBoundaries](../proofs/Metatheory/ProcessBoundaries.lean) proves a two-clause Boolean partition. With results 0 and 1 and tick 2, the same clause can consume (0,2) or (1,2), leaving different occurrences. The C4 listing instead gives two alternative single-message clauses. | A tuple selection policy, tie-breaking, cost and a refinement proof for physical withdrawal. The witness tests the abstract choice before any priority policy. |
| Sorted psi. [Borgström et al., §§2.3–2.5](https://doi.org/10.2168/LMCS-12(1:8)2016) | [C4 sort system](../spec/Spec/C4/MetalanguageSortSystem.lean). Protect the private effect channels while permitting translated uses. | The role counterexample and pointwise check below distinguish the borrowed predicates from a full instance. | No inherited bisimulation or congruence. |
| λ to π. [Milner 1992](https://www.pure.ed.ac.uk/ws/files/15366259/Functions_as_processes.pdf), [Gorla 2010](https://doi.org/10.1016/j.ic.2010.05.002) | C4 and [C6](../spec/Spec/C6/VerificationAndTestStrategies.lean). A reference interpreter must preserve relevant observations. | Documentary correction. Type preservation and one-way finite simulation have different conclusions. A target that can also diverge or produce a different observation can still match every source path. | The finite forward step remains conditional. Full interpreter fidelity and full abstraction are separate targets. Its finite-path statement requires composition modulo target congruence and preservation of the specified terminal observations. |
| Positive Datalog. [Bancilhon and Ramakrishnan 1986](https://pages.cs.wisc.edu/~anhai/courses/784-sp16/amateurRecursion.pdf) | C4 and [C7](../spec/Spec/C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean). Bound the space and convergence of one call-graph query. | [CallGraph](../proofs/Metatheory/CallGraph.lean) proves saturation, exact nonempty reachability and equality of one-step results with delta processing under the processed-facts invariant. | This is a descriptive case study. No new language construct, compiler support, stratified negation or provenance guarantee follows. |

## Chapter and source matrix

The rows follow the [39 inventory entries](calculi-foundations-roadmap.md) in order.
Each chapter link identifies a use site. The key names an entry in the [canonical bibliography](references.json)
cited there. The first column leads to the evidence, including separate sources for the experiments.
The [citation test](../tools/ci-controller/tests/bibliography_usage_test.ts) checks the inventory order,
evidence anchors and citation keys in the linked chapters. Only the stated proof or experiment supports
each result.
For open transcriptions see the [source ledger](#published-results-and-lean-transcriptions).
[Commands](#reproduction) and [checks by revision](#verification-by-artifact) have separate scopes.

| Calculus and evidence | Use site | Citation key | Result and boundary |
|---|---|---|---|
| [λ-calculus](#lambda-observations-and-evaluation-order) | [C1](../spec/Spec/C1/GerminalAxiomatics.lean) | `loaderNotes1998` | Lean proves arrow normalisation. The graded L3 observer is open. |
| [π-calculus](#reference-translation-into-asynchronous-π) | [C4](../spec/Spec/C4/UnderlyingProcessCalculus.lean) | `vanGlabbeekValidity2018` | Lean proves class correspondence. Literal completion fails on representatives. |
| [Modal μ-calculus](#structural-compilation) | [C6](../spec/Spec/C6/VerificationAndTestStrategies.lean) | `wilkeAlternatingTreeAutomata` | Lean compiles positive formulas. [Labelled fairness](#representing-labelled-fairness-by-state-pairs) is separate. Runtime projection is open. |
| [Simply typed λ-calculus and System F](#polymorphism-grades-and-observations) | [C2](../spec/Spec/C2/RefinementSystem.lean) | `algehedSimpleNoninterferenceParametricity2019` | Lean checks the module conditional on client parametricity. |
| [Linear logic and linear λ-calculus](#linear-channels-as-functions) | [C2](../spec/Spec/C2/ExponentialComonadAndFragments.lean) | `girardLinearLogic1987` | Seven local typings in the Jacobs target. No session preservation transfer. |
| [Graded λ-calculus, coeffects and modes](#graded-substitution-and-modes) | [C3](../spec/Spec/C3/GradedSystem.lean) | `orchardQuantitativeProgramReasoning2019` | Lean checks exact GrMini substitution. Partial transport is open. |
| [Call-by-push-value (CBPV)](#suspension-demand-and-sharing) | [C3](../spec/Spec/C3/TypingRules.lean) | `levyCallByPushValue1999` | Nine capture cases separate forcing from sharing. Graded triangles are open. |
| [Algebraic effects and handlers](#scoped-transformers-and-their-limits) | [C3](../spec/Spec/C3/TypingRules.lean) | `matacheScopedEffectsScoped2025` | Scoped forwarding has a counterexample. Finite tables lose multiplicity. |
| [λμ and control calculi](#graded-resumptions-and-control) | [C1](../spec/Spec/C1/GerminalAxiomatics.lean) | `parigotLambdaMuCalculus1992` | A sequential counter tests aliases. Multiple resumptions remain excluded. |
| [Explicit substitutions, λσ](#scope-transport-and-strong-normalisation) | [C5](../spec/Spec/C5/SpecialisedNotations.lean) | `melliesTypedExplicitSubstitutions1995` | Lean refutes preservation of strong normalisation on closed terms. K7PL expansion needs another measure. |
| [Resource λ-calculus and differential λ-calculus](#resources-and-differentiation) | [C3](../spec/Spec/C3/GradedSystem.lean) | `ehrhardDifferentialLambda2003` | Two Lean examples and a scalar probe distinguish multiplicity from sensitivity. |
| [Pattern calculus](#pattern-matching-and-occurrence-selection) | [C5](../spec/Spec/C5/UniversalSExpressions.lean) | `jayPurePattern2006` | Conditional matching and a waiting case. Tuple coverage leaves occurrence conflicts. |
| [κ-calculus](#contextual-calculus-and-trains) | [C5](../spec/Spec/C5/SpecialisedNotations.lean) | `hasegawaDecomposing1995` | Lean checks product equations. The bounded train parser excludes general modifiers. |
| [Combinatory logic](#categorical-machine) | [C6](../spec/Spec/C6/VerificationAndTestStrategies.lean) | `curienSemanticsSyntax2022` | Six product transitions and a bounded compiler. No general Wasm result. |
| [ς object calculus](#fields-and-receivers) | [C5](../spec/Spec/C5/SpecialisedNotations.lean) | `abadiPrimitiveObjects1996` | Object calculus excluded. Lens laws on existing sources do not bind receivers. |
| [Dependent Π-types and π-calculus](#indexed-traversal) | [C3](../spec/Spec/C3/ValueConstraints.lean) | `xiPractical1999` | Lengths 0–32 test indexed costs. General effectful substitution is open. |
| [Destinations and ownership calculus](#destination-obligations) | [C3](../spec/Spec/C3/GradedSystem.lean) | `bagrelDestinationCalculusLinear2025` | Age and two-hole checks. Reclamation and durable publication are open. |
| [Datalog and deductive fixed-point calculus](#strata-and-provenance) | [C7](../spec/Spec/C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean) | `bancilhonRamakrishnan1986` | Finite stratification and measured reachability. Language adoption is separate. |
| [Refinement calculus](#fair-refinement) | [C6](../spec/Spec/C6/VerificationAndTestStrategies.lean) | `abadiRefinement1991` | WF2 uses a tail premise. A phase change alone can lose service. |
| [Chord diagrams and graphical calculus](#ordered-join-and-cut) | [C4](../spec/Spec/C4/UnderlyingProcessCalculus.lean) | `delpeuchVicaryPlanar2022` | A planar wiring equation leaves the order of the complete journal unresolved. |
| [Quantum calculi](#classical-resource-discipline) | [C1](../spec/Spec/C1/GerminalAxiomatics.lean) | `selingerValironQuantum2006` | Quantum computation excluded. The resource rules have no measurement semantics. |
| [Join-calculus](#join-search-and-receive) | [C4](../spec/Spec/C4/SystemScale.lean) | `maAlgebraicPatternMatching2008` | Snapshot search on 4,681 queues. Concurrent cancellation remains open. |
| [Psi-calculi](#sort-obligations) | [C4](../spec/Spec/C4/MetalanguageSortSystem.lean) | `borgstromSortedSemanticFramework2016` | Sorted substitution in a binary fragment. No inherited congruence. |
| [Session calculi](#binary-cut-and-fifo) | [C3](../spec/Spec/C3/ValueConstraints.lean) | `cairesSessionTypesIntuitionistic2010` | A single cut and 13 FIFO pairs. A three-party cycle defeats unrestricted progress. |
| [Graded sessions](#leftovers-and-protocol-order) | [C3](../spec/Spec/C3/GradedSystem.lean) | `zalakainLeftovers2021` | Lean proves natural-pair framing. Four filters distinguish identity and order. |
| [Multiparty sessions and choreographies](#role-projection-and-recovery) | [C4](../spec/Spec/C4/SystemScale.lean) | `hondaMultiparty2008` | Static projection rejects a lost notice. Recovery remains open. |
| [CCS](#published-results-and-lean-transcriptions) | [C4](../spec/Spec/C4/UnderlyingProcessCalculus.lean) | `hennessyAlgebraicLaws1985` | Lean checks modal characterisation under finite images. Silent prefix fails under choice. |
| [CSP](#traces-refusals-and-divergence) | [C4](../spec/Spec/C4/ActorScale.lean) | `brookesTheory1984` | Refusals distinguish equal traces. Hiding retries can add divergence. |
| [Ambient calculi](#spatial-boundaries) | [C4](../spec/Spec/C4/ActorScale.lean) | `cardelliMobileAmbients2000` | TLC detects two boundary mutations on fixed regions. Mobility remains open. |
| [Fusion calculus](#name-fusion) | [C4](../spec/Spec/C4/MetalanguageSortSystem.lean) | `parrowFusion1998` | A catalyst and a guard distinguish identifications from permutations. Rights can collide. |
| [ρ-calculi](#four-uses-of-rho) | [C4](../spec/Spec/C4/LocalScale.lean) | `cirsteaRewritingCalculus2001` | Four uses distinguished. Reopen the rewriting demonstration if abstraction becomes normative. |
| [τ](#silent-steps-and-deadlines) | [C4](../spec/Spec/C4/UnderlyingProcessCalculus.lean) | `milnerObservationalCongruence1989` | Lean checks closed prefix and choice laws. Hiding a tick differs from removing its update. |
| [Bigraphs](#places-links-and-reaction-labels) | [C4](../spec/Spec/C4/SystemScale.lean) | `leiferReactiveCongruences2000` | An additive relative pushout supplies a label. General matching is open. |
| [Chemical Abstract Machine (CHAM)](#membranes-and-local-consumption) | [C4](../spec/Spec/C4/UnderlyingProcessCalculus.lean) | `berryChemicalAbstractMachine1992` | Moving a deadline changes local matching cost. Exposure supplies no permission. |
| [Actor model](#actor-reception-and-replay) | [C4](../spec/Spec/C4/ActorScale.lean) | `aghaFoundationActorComputation1997` | Two unary clauses permit starvation of one occurrence. Delivery after restart is open. |
| [Nominal calculus](#freshness-and-use) | [C5](../spec/Spec/C5/SpecialisedNotations.lean) | `pittsLocallyNameless2023` | Lean checks opening and linear usage. Graded branching is open. |
| [Petri nets](#unfolding-a-join) | [C4](../spec/Spec/C4/SystemScale.lean) | `nielsenPetriNets1981` | Finite cuts retain histories lost by markings. No name creation. |
| [Timed and stochastic calculi](#deadline-and-rate) | [C4](../spec/Spec/C4/SystemScale.lean) | `hillstonCompositionalApproachPerformance` | A timed bound and illustrative rates answer different questions. No calibration. |
| [Probabilistic process calculi](#almost-sure-election-without-scheduler-fairness) | [C4](../spec/Spec/C4/SystemScale.lean) | `herescuProbabilistic2001` | Rank certificates cover rings of size 3–5. Table 3 and general size remain open. |

The [conclusion](../spec/Spec/Conclusion.lean) asks about congruence, distributed cost and linear
resources for each proposed adoption. [Annex A.5](../spec/Spec/AnnexA/ProtocolsSessionsAndDistributedTopology.lean)
lists diagnostics such as a missing offer branch. Neither establishes the corresponding session theorem.
[Shared notation](#reading-shared-notation) separates the symbols by use site. The
[exclusions](calculi-foundations-roadmap.md#limits-of-the-exclusions) keep the combinatory and fusion
demonstrations mandatory. Stream representation is a [separate C2 source result](#continuous-stream-functions).
Outstanding transfers remain in the [literature watch](#transfer-questions-under-literature-review).

## Published results and Lean transcriptions

The result numbers refer to the cited editions. [#356](https://github.com/AntheaLiles/k7pl/blob/123afc2a4ce0ab1acb5886e2450d08abe581f0dd/theoretical-projects/notation-and-theory-coverage.md#source-transcriptions-from-352)
takes the eight open entries and the remaining portions of partial transcriptions.
[#357](https://github.com/AntheaLiles/k7pl/blob/043b4ff1f571e4e77f35193ab935d7aa2c981deb/theoretical-projects/theory-transfer-obligations.md#conditions-for-discharging-shared-rows) tracks the K7PL guarantees.
The [local dossier](calculi-foundations-execution-plan.md#remaining-checks-in-352) covers the evidence delivered in #352.
“Open” means the source proof still needs transcription.
The names in the last column are the only Lean transcriptions claimed by this table.
Earlier K7PL examples, counterexamples and conditional lemmas have separate evidence above.

| Source and locator | Boundary for sedimentation | Lean 4 |
| --- | --- | --- |
| [Loader, §§2.1–2.2](https://www.lfcs.inf.ed.ac.uk/reports/98/ECS-LFCS-98-381/ECS-LFCS-98-381.pdf#page=16) | Lemmas 2.3 and 2.7 at the last binder. The proof of 2.7 is set as Exercise 2.8. Lemma 2.9 covers full β, including under abstraction. | [STLC.weakening, substitution, preservation and subjectReduction](../proofs/Metatheory/STLC.lean) |
| [PLFA 22.08, DeBruijn](https://plfa.github.io/22.08/DeBruijn/) and [Properties](https://plfa.github.io/22.08/Properties/) | Reconstruct rename and subst with extrinsic typing. Reconstruct progress and preserve for weak call by value on the arrow fragment. No general recursion or natural number operations. | [STLC.rename_typed, simultaneous, progress and eval_preservation](../proofs/Metatheory/STLC.lean) |
| Loader, §1.7, Theorem 1.18 and Corollary 1.19, extended in §2.1 | Any two finite full β paths from one annotated preterm can be joined. Normal forms are unique modulo α when they exist. Indices implement α. | [STLC.confluence and normal_unique](../proofs/Metatheory/LambdaConfluence.lean) |
| [PLFA 22.08, Substitution](https://plfa.github.io/22.08/Substitution/) and [Confluence](https://plfa.github.io/22.08/Confluence/) | The simultaneous substitution laws give a triangle towards the complete development. Its two sides yield a diamond for parallel contraction. The strip argument lifts it to paths. | [STLC.subst_identity, open_lift, subst_contract, parallel_substitution, triangle, parallel_diamond and parallel_steps](../proofs/Metatheory/LambdaConfluence.lean) |
| [Girard, Proofs and Types](https://www.paultaylor.eu/stable/Proofs%2BTypes.html), §§6.1–6.2 | Reducibility at atoms and arrows. CR1 implies strong normalisation, CR2 transports reducibility along a reduction and CR3 recovers it for a neutral term from all immediate reducts. | [STLC.reducibility_criteria](../proofs/Metatheory/LambdaNormalization.lean) |
| [Same text, §§6.3.2–6.3.3](https://home.ttic.edu/~dreyer/course/papers/girard.pdf#page=52) | The abstraction lemma uses nested induction on accessibility instead of adding heights. The substitution proposition, theorem and corollary cover the arrow fragment. The predicate is defined on raw terms. Typing enters at the substitution proposition. | [STLC.abstraction, fundamental, reducible and strong_normalization](../proofs/Metatheory/LambdaNormalization.lean) |
| Loader, Exercise 1.10, Theorems 3.8 and 3.12 | Strong normalisation implies existence of a normal form by induction on accessibility. Theorem 3.8 has the same normalisation conclusion as the Girard fragment. The second proof (3.12) is not transcribed. | [STLC.normal_exists](../proofs/Metatheory/LambdaNormalization.lean) covers the forward implication of the exercise. |
| [Algehed and Bernardy, §4, pp. 89:10–11](https://research.chalmers.se/publication/527412/file/527412_Fulltext.pdf#page=10) | For the identity representation, prove the return, bind and up clauses and the final implication of Theorem 2 conditional on the client instance of Lemma 1. Prop-valued relations. No proof of the abstraction theorem or DCC translation. | [ParametricSecurity.related_return, related_bind, related_up and noninterference_of_parametricity](../proofs/Metatheory/ParametricSecurity.lean) |
| [Orchard, Liepelt and Eades, §3 and Lemmas 7.1–2](https://www.cs.kent.ac.uk/people/staff/dao7/publ/granule-icfp19.pdf) | GrMini, exact natural uses, fixed types and tags per name, binders chosen apart. Linear replacement requires a disjoint linear remainder. Graded replacement requires a graded context. | [GrMini.linear_substitution and graded_substitution](../proofs/Metatheory/GradedSubstitution.lean) |
| [Zalakain and Dardha, Definitions 6 and 8–11, Theorems 1 and 4](https://eprints.gla.ac.uk/248913/1/248913.pdf) | Pairs of natural multiplicities. Replace the remainder at fixed demand, then commute parallel branches. Only this case of Theorem 4. | [Leftovers.framing and swap](../proofs/Metatheory/Leftovers.lean) |
| [Plotkin and Pretnar, §2](https://www.research.ed.ac.uk/files/17909848/Plotkin_Pretnar_2009_Handlers_of_Algebraic_Effects.pdf) | The two clauses uniquely extend a return map into an exception model. Set-level sum, no recursion. | [Handlers.handle_unique](../proofs/Metatheory/Handlers.lean) |
| [Piróg et al., §1, equation (1) and counterexample](https://maciejpirog.github.io/papers/scopes.pdf#page=2) | Ordered finite lists. Choice commutes with bind, first success need not. No transfer to costs. | [Handlers.choice_bind, once_choice, once_not_algebraic](../proofs/Metatheory/Handlers.lean) |
| [Fiore and Szamozvancev, §3.6, steps 1–5](https://arxiv.org/pdf/2201.03504#page=15) | Move the global variable under a binder and instantiate both templates. One example with natural numbers, no general hygiene theorem. | [Metasubstitution.weakened_body, worked_example](../proofs/Metatheory/Metasubstitution.lean) |
| [Dominici et al., Fig. 2 and §2](https://arxiv.org/pdf/1211.4097) and [Ehrhard and Regnier, introduction and p. 9](https://doi.org/10.1016/S0304-3975(03)00392-X) | Singleton linear bags and the derivative of x (x y). Two distinct application rules. | [LinearSubstitution.two_positions, self_composition](../proofs/Metatheory/LinearSubstitution.lean) |
| [Jay and Kesner, §§2–3, Example 3.2](https://opus.lib.uts.edu.au/bitstream/10453/11805/1/2008007865.pdf) | Test True against True, False and a free variable. Failure yields identity. Waiting gives no result. | [PatternBranch.true_case, false_case, waiting_match](../proofs/Metatheory/PatternBranch.lean) |
| [Hasegawa, §3, pp. 8–9 of the author PDF](https://www.kurims.kyoto-u.ac.jp/~hassei/papers/ctcs95.pdf#page=8) | κ+ and κ−, then the four equations of Proposition 4. Functions and ordinary products only. | [ContextualCalculus](../proofs/Metatheory/ContextualCalculus.lean) |
| [Curien, p. 10](https://curien.galene.org/papers/French-school-PLC.pdf#page=10) | First six transitions on products, with CDR first and CAR second. | [CartesianMachine](../proofs/Metatheory/CartesianMachine.lean) |
| [Foster et al., p. 13](https://www.cis.upenn.edu/~bcpierce/papers/lenses-toplas-final.pdf#page=13) | Composition laws from Lemmas 4.3–4.4 for total lenses on existing sources. No creation or continuity. | [LensComposition.getPut and putGet](../proofs/Metatheory/LensComposition.lean) |
| [Kura et al., p. 5](https://arxiv.org/pdf/2601.14846#page=5) | Tick bound at termination and after a step. No finite global constant suffices. | [IndexedCost.done, advance and no_uniform_bound](../proofs/Metatheory/IndexedCost.lean) |
| [Bagrel and Spiwack, Fig. 4](https://arxiv.org/pdf/2503.07489#page=10) | Four instances of age and multiplicity operations. No type safety transfer. | [DestinationModes](../proofs/Metatheory/DestinationModes.lean) |
| [Apt, Blair and Walker, Lemma 1, pp. 97–98](https://ir.cwi.nl/pub/10404/10404D.pdf#page=9) | Natural levels exist exactly when no negative edge has a return path. Finite dependency graph. | [Stratification.criterion](../proofs/Metatheory/Stratification.lean) |
| [Lamport, Fig. 5, pp. 17–18](https://lamport.azurewebsites.net/pubs/lamport-actions.pdf#page=17) | WF2 argument on a fixed behaviour. Tail premise assumed. No transfer to labels or K7PL. | [FairRefinement.wf2](../proofs/Metatheory/FairRefinement.lean) |
| [Delpeuch and Vicary, p. 10:4](https://arxiv.org/pdf/1804.07832#page=4) | Eckmann–Hilton calculation for scalars with common unit and exchange. No typed process or coherence theorem. | [StringDiagrams.scalar_exchange](../proofs/Metatheory/StringDiagrams.lean) |
| [Borgström et al., Thm. 2.11(1)](https://arxiv.org/pdf/1510.01044#page=11) | Single variable pattern, free names replaced at equal sorts, binders by indices. No transition or congruence claim. | [SortedNames.substitution](../proofs/Metatheory/SortedNames.lean) |
| [Caires and Pfenning, Thms. 5.6 and 5.8](https://www.cs.cmu.edu/~fp/papers/concur10.pdf#page=12) | One synchronous cut with unit and binary sums. Principal cases only. | [BinaryCut.preservation and progress](../proofs/Metatheory/BinaryCut.lean) |
| [Honda, Yoshida and Carbone, Def. 4.1 and p. 278](https://www.doc.ic.ac.uk/~yoshida/multiparty/multiparty.pdf#page=6) | Binary choice with agreeing or conflicting projections for two uninvolved roles. No general coherence theorem. | [RoleProjection.conflicting_branches and equal_branches](../proofs/Metatheory/RoleProjection.lean) |
| [Brookes, Hoare and Roscoe, Fig. 2](https://www.cs.ox.ac.uk/people/bill.roscoe/publications/4.pdf#page=8) | All ten rows of initial events and refusals on two letters, without divergence. | [InitialRefusals.figure_two](../proofs/Metatheory/InitialRefusals.lean) |
| [Pédrot and Tabareau, §2.1, Theorem 1](https://www.xn--pdrot-bsa.fr/articles/dcbpv.pdf#page=3) | Boolean inconsistency argument. Conversion as equality, open inhabitation abstract. Assumes formation of the Leibniz motive and a separating predicate. No instantiation of the three premises for K7PL. | [FireTriangle.inconsistent](../proofs/Metatheory/FireTriangle.lean) |
| [Hennessy and Milner, §2 and Appendix A, pp. 155–156](https://www.scss.tcd.ie/matthew.hennessy/pubs/old/HMjacm85.pdf), Thm 2.1 | Finite images for each state and label. The intersection of all finite approximants is the greatest solution of the two-sided matching equation. | [HennessyMilner.greatest](../proofs/Metatheory/HennessyMilner.lean) |
| Same source, Thm 2.2 and its depth-indexed intermediate result | Finitary formulas with truth, negation, conjunction and diamond. No assumption of finitely many labels or states. No fixed points in the syntax. | [HennessyMilner.bounded and HennessyMilner.characterization](../proofs/Metatheory/HennessyMilner.lean) |
| [Milner, Parrow and Walker, II, Tables 2–3, equations (6) and (7)](https://www.pure.ed.ac.uk/ws/files/16426068/A_Calculus_of_Mobile_Processes_II.pdf#page=11) | With unused input and free output, parallel and the sum of both orders are strongly bisimilar for distinct subjects. Identifying them enables a silent step only in parallel. No general nominal bisimulation or translation is assumed. | [NameIdentification.distinct and NameIdentification.identified](../proofs/Metatheory/NameIdentification.lean) |
| [Mendler and Lüttgen, pp. 6 and 8, Table 1](https://swt-bamberg.de/luettgen/publications/pdf/IandC2010a.pdf#page=8) | T1, T2 and T3 satisfy the rooted condition, even for a silent prefix, on closed terms with two visible letters. No recursion, variable substitution, K7PL congruence or fusion law. | [SilentLaws.T1, T2 and T3](../proofs/Metatheory/SilentLaws.lean) |
| [Milner, p. 230](https://doi.org/10.1016/0890-5401(89)90070-9), example before Prop. 1.1 | In the closed prefix and choice fragment, `P ≈ τ.P` but `a.0 + b.0` and `τ.a.0 + b.0` are distinguishable. The latter can silently discard the b option. No congruence claim for K7PL. | [SilentChoice.silent_prefix and SilentChoice.choice_separates](../proofs/Metatheory/SilentChoice.lean) |
| [Tarski, Thm 1](https://msp.org/pjm/1955/5-2/pjm-v5-n2-p11-s.pdf), (1)–(4) and (5) | Greatest and least fixed points for a monotone endomap of a complete lattice. | [Tarski.greatest and Tarski.least](../proofs/Metatheory/Tarski.lean) |
| Same theorem, interval argument and (6) | Fixed points form a nonempty complete lattice in the inherited order. No convergence bound. | [Tarski.fixedJoin and Tarski.complete](../proofs/Metatheory/Tarski.lean) |
| [Lamport §5.3](https://lamport.azurewebsites.net/pubs/lamport-actions.pdf), immediately after (18) | Eventual permanence implies recurrence on infinite behaviours. | [ActionFairness.eventuallyAlways_infinitelyOften](../proofs/Metatheory/ActionFairness.lean) |
| Same source, (17), (18) and their consequence | The same action and projection are used in both formulas. This does not select a scheduler. | [ActionFairness.strong_implies_weak](../proofs/Metatheory/ActionFairness.lean) |
| [Peters and van Glabbeek](https://doi.org/10.4204/EPTCS.190.4), Lemma 3.14 and [Isabelle theory](https://isa-afp.org/browser_info/current/AFP/Encodability_Process_Calculi/OperationalCorrespondence.html) | Both directions for weak operational correspondence with a target preorder that is a correspondence simulation. Unlabelled reduction only. | [OperationalCorrespondence.weak_iff](../proofs/Metatheory/OperationalCorrespondence.lean) |
| [Peters and van Glabbeek, Lemma 4.3](https://arxiv.org/pdf/1508.06711#page=9) | A mixed witness respecting reachable success exists exactly under weak correspondence with the stated target preorder, success sensitivity and respect for success on that preorder. | [OperationalCorrespondence.success_iff](../proofs/Metatheory/OperationalCorrespondence.lean) |
| [Same source, weak variant after Lemma 4.4](https://arxiv.org/pdf/1508.06711#page=11) | Adding divergence reflection on both the translation graph and the target preorder gives the combined mixed witness and conversely. No scheduler fairness is assumed. | [OperationalCorrespondence.success_divergence_iff](../proofs/Metatheory/OperationalCorrespondence.lean) |
| [Peters and van Glabbeek, Figure 1 and §4.2](https://arxiv.org/pdf/1508.06711#page=10) | The encoding reflects divergence and satisfies weak correspondence. A response to the exit from s1 forces the terminal s2 to be paired with t1 or t3, both divergent. This rules out reflection on the whole mixed simulation. | [DivergenceWitness.graph and no_reflecting_simulation](../proofs/Metatheory/DivergenceWitness.lean) |
| [Peters and van Glabbeek, Lemma 3.8](https://arxiv.org/pdf/1508.06711#page=6) | Full abstraction for fixed preorders iff a transitive relation contains both directions of the translation graph and restricts exactly to those preorders. | [FullAbstraction.full_iff](../proofs/Metatheory/FullAbstraction.lean) |
| [Same source, Lemmas 4.6 and 4.7](https://arxiv.org/pdf/1508.06711#page=11) | With equivalences, the middle variant of Def. 3.10 and target bisimulation, the combined criterion characterises a transitive bisimulation. Its restriction yields source bisimulation. No extra path from the target derivative is allowed here. | [FullAbstraction.combined_iff and source_bisim](../proofs/Metatheory/FullAbstraction.lean) |
| [Same source, Figure 2](https://arxiv.org/pdf/1508.06711#page=12) | Full abstraction holds for the fixed partitions. Only the target can change classes. Operational correspondence fails. | [FullAbstraction.FigureTwo.separates](../proofs/Metatheory/FullAbstraction.lean) |
| [Van Glabbeek, §3 and Lemma 1](https://arxiv.org/pdf/1802.09182v2#page=3) | Boudol's translation on every constructor of the monadic sum-free calculus. Free names coincide and arbitrary name maps commute with translation, including non-injective maps. | [Boudol.free_iff and encode_rename](../proofs/Metatheory/Boudol.lean) |
| [Same source, §4.5](https://arxiv.org/pdf/1802.09182v2#page=6) | Lemma 10 gives unguarded success. The final implication of Theorem 3 uses operational completeness, weak soundness and persistence of success. Lemmas 3 and 11 and Theorem 1 are hypotheses of this Lean result. | [Boudol.immediate_iff and may_iff_of_operational](../proofs/Metatheory/Boudol.lean) |
| [Same source, §§3–4.3](https://arxiv.org/pdf/1802.09182v2#page=3) | Translation lands in asynchronous syntax. Lemma 2 preserves congruence, Lemma 3 matches one reduction by a path of length three. | [Boudol.encode_async, encode_congr, three_steps and operational_completeness](../proofs/Metatheory/ProcessReduction.lean) |
| Same source, §4.5 | Congruence preserves immediate success. Lemma 11 follows by reduction induction tracking the untouched parallel component. Theorem 3 holds forwards. The literal premise of may_iff_of_soundness fails locally. The class argument below gives the reverse implication. | [Boudol.immediate_congr, immediate_persists, may_preserved and may_iff_of_soundness](../proofs/Metatheory/ProcessReduction.lean) |
| [Van Glabbeek, §§4.3–4.4](https://arxiv.org/pdf/1802.09182#page=6) | Corollaries 1–3 transport bounded paths and infinite runs across inert reductions. The relational arguments of Theorems 1 and 2 require the first-step and commuting-square premises on classes. Theorem 1 also uses inclusion of inert moves in reductions. PrivateSteps supplies the quotient and inclusion for a restricted private step. | [InertPaths.one, many, soundness, infinite_after and reflects](../proofs/Metatheory/InertPaths.lean) |
| [Same source, §4.1](https://arxiv.org/pdf/1802.09182#page=3) | Translate an arbitrary scoped context before filling. Target syntax restricts outputs to messages. Hole order and multiplicity are preserved. | [Contexts.compositional](../proofs/Metatheory/BoudolContexts.lean) |
| [Same source, Definition 5 and Observation 3](https://arxiv.org/pdf/1802.09182#page=5) | Weakening excludes private names from the continuation and the payload. Every such inert move is a reduction. Each source step admits a target step and two such moves, on terms and classes. The quotient also contains raw terms. The private relation used for Lemma 9 checks asynchrony at its starting class. The first reaction below supplies the converse for any initial target step. | [PrivateSteps](../proofs/Metatheory/PrivateSteps.lean) |
| [Abel and Pientka](https://doi.org/10.1017/S0956796816000022), Cor. 41(2) | Strong normalization of a typed program term with copatterns. No scheduling or delivery guarantee. | Open |
| [Damato, Altenkirch and Ljungström](https://doi.org/10.4230/LIPIcs.ITP.2025.17), Thms 13 and 14 | Parameterized container representations for initial algebras and terminal coalgebras. Account for equality in Cubical Agda. | Open |
| [Ghani, Hancock and Pattinson](https://lmcs.episciences.org/713), Thms 2.1 and 3.1 | Discrete alphabets and infinite input, with a producer given by a pointed coalgebra. [Scope and control](#continuous-stream-functions). | [StreamProcessors.discrete and complete](../proofs/Metatheory/StreamProcessors.lean) |
| [Kurz et al.](https://doi.org/10.4230/LIPIcs.CALCO.2015.205), Cor. 4, Prop. 10, Ex. 11 and Thm 15 | Coalgebraic pairing and canonical truncations. Convergence alone permits holes. | Open |
| [Torczon et al.](https://cassiatorczon.github.io/Archivos/OOPSLA2024_CBPV.pdf), Thms 2.1, 3.1 and 4.3 | Separate effects, general coeffects and resource semantics. Match each assumption before combining. | Open |
| [Caires and Pfenning](https://www.cs.cmu.edu/~fp/papers/concur10.pdf), Thms 5.3, 5.6 and 5.8 | Subject reduction follows from the process step simulation. Progress requires closed contexts, a live process and result type 1. | Open |
| [Caires and Pérez, Thms 3.2 and 3.3](https://ir.cwi.nl/pub/25748/25748.pdf) | Preservation and progress have different premises. Progress needs an empty linear context and an exposed action. Compare abort with timeout and controlled transfer only after specifying the mailbox steps. | Open |
| [Jacobs, §4, pp. 23:8–23:10](https://julesjacobs.com/pdf/lambdabar.pdf), unnumbered fork lemma | Finite binary GV protocols. Reversing the arrow corresponds exactly to translating the dual. No process step or temporal modality is covered. | [SessionDuality.encode_dual_iff](../proofs/Metatheory/SessionDuality.lean) |
| [Jacobs, §3 Fig. 1 and §4, pp. 23:9–10](https://julesjacobs.com/pdf/lambdabar.pdf#page=9) | Linear target typing of the channel abbreviations. The helper views_dual factors out the existing proof. No configuration semantics. | [SessionDuality.Macros](../proofs/Metatheory/SessionMacros.lean), fork_typed, send_typed, tellL_typed, tellR_typed, receive_typed, ask_typed, close_typed. |
| [Jacobs](https://julesjacobs.com/pdf/lambdabar.pdf), Thms 2 and 12 | Global progress and the stronger configuration invariant have distinct conclusions. Neither selects a fair scheduler. | Open |
| [Lindley and Morris](https://homepages.inf.ed.ac.uk/slindley/papers/talking-bananas.pdf), Thms 2 and 10 | Structural sessions and CPS simulation in their calculus. Reactive productivity in layer 2 needs its own correspondence. | Open |
| [Parrow et al., CONCUR 2015](https://doi.org/10.4230/LIPIcs.CONCUR.2015.198), Thms 6 and 9, Lemma 8 | [Nominal laws](#nominal-observations-and-bisimulation), bounded conjunctions with finite support and induction on alpha classes. | [NominalModal.Frame.sound, distinguish and complete](../proofs/Metatheory/NominalModal.lean) |
| [Wilke, Example 1](https://lat.inf.tu-dresden.de/teaching/ws2007-2008/seminar/wilke.pdf), formulas 0, 1 and 2 | Absence of an infinite path, finite reachability and infinitely many visits on one path. Arbitrary binary relation. | [Wilke.Paths](../proofs/Metatheory/WilkePaths.lean) |
| [Wilke](https://lat.inf.tu-dresden.de/teaching/ws2007-2008/seminar/wilke.pdf), Thm 1, equations (38)–(42), free atoms only | Constants, positive and negative atoms, conjunction, disjunction, box and diamond. Decidable equality on atoms. No branching bound. | [Wilke.Basic.accepts_iff_sat and wins_iff_sat](../proofs/Metatheory/WilkeBasic.lean) |
| Same theorem, bound case of (40), (43) and Lemmas 4–5 | Positive recursion at arbitrary depth. [Return segments](#recursive-run-segments) separate well-founded from cyclic returns. | [Wilke.Segments.runs_iff](../proofs/Metatheory/WilkeSegments.lean). [Flat acceptance agrees](#structural-compilation). |
| [Wilke, equations (52)–(53)](#positive-automaton-substitution) | Finite control, a positive hole and disjoint addresses. | [Wilke.Composition.substitution](../proofs/Metatheory/WilkeComposition.lean) proves both directions. |
| [Wilke, equations (57)–(62)](#recursive-unfolding) | Recursive entry, a positive body and one disjoint copy. | [Wilke.Unfold.unfold_iff and fixed](../proofs/Metatheory/WilkeUnfold.lean) prove the fixed point equation. |
| [Wilke, Lemma 5](#recursive-unfolding) | A finite body positive in the distinguished proposition. | [Wilke.Extrema.least_iff and greatest_iff](../proofs/Metatheory/WilkeExtrema.lean) select the two extremal solutions. |
| Wilke, equations (54)–(56), branch cases after (63) | Finite control graph with rerouted returns. Legal paths through a fresh entry initialised to priority zero. | [Wilke.Priority.reaches_iff, dominates, recurrent and finite_returns](../proofs/Metatheory/WilkePriority.lean) |
| [Wilke, Theorem 1, (44)](#structural-compilation) | Structural construction by Lemmas 2, 3 and 5. Positive indexed formulas, separate free references and atoms. | [Wilke.Compiler.accepts_iff_sat, accepts_iff_segments and wins_iff_sat](../proofs/Metatheory/WilkeCompiler.lean) |
| [Wilke, equation (69) and Thm 3](https://lat.inf.tu-dresden.de/teaching/ws2007-2008/seminar/wilke.pdf#page=24) | A finite automaton accepts a pointed Kripke structure iff Player 0 has a winning strategy in the associated parity game. Worlds may be infinite in number. | [Wilke.step_iff and accepts_iff](../proofs/Metatheory/Wilke.lean) |

Example 1 gives the statements. The Lean proof uses intersection of prefixed predicates and
union of postfixed predicates. In the recurrent case, each visit resets a finite distance to
the next visit, following the [progress argument for Büchi games, §IV](https://www.logic.rwth-aachen.de/pub/graedel/CGLP15.pdf)
for existential choices. There is no uniform bound on that distance. The result concerns satisfaction,
not the implementation of iteration or a lower bound on expressive power.

For the fixed-point-free fragment the compiler indexes subformulas, redirecting repeated occurrences
to the first matching entry. Section 2.2.3 permits additional children. The constructed run uses all
true state/subformula pairs and constant priority zero. The proof extracts the required witnesses
in the reverse direction. Zero priorities would not implement recursive least fixed points.

The two directions of Theorem 3 compare run trees with strategy trees. Child indices keep occurrences distinct.
The forward direction discards moves outside the game graph and retains every required response.
At a leaf Player 0 must have no obligation to move. On infinite branches the greatest recurring priority
must be even. The proof assumes neither a positional strategy nor a total transition relation.
It supplies neither a solver nor an interpretation of K7PL labels and fairness.

## Continuous stream functions

[C2](../spec/Spec/C2/AlgebrasCoalgebrasAndFixedPoints.lean) compares a finite computation inside
a productive process with a well-founded input tree inside a stream producer. The
[journal metadata](https://lmcs.episciences.org/713) and [Crossref](https://doi.org/10.2168/LMCS-5(3:9)2009)
list Ghani, Hancock and Pattinson. The [PDF](https://lmcs.episciences.org/713/pdf) prints Hancock,
Pattinson and Ghani. The bibliography follows the journal record.

[Lean](../proofs/Metatheory/StreamProcessors.lean) uses discrete alphabets and total input streams.
An output coordinate is continuous when at each input some finite prefix fixes its value.
The length may depend on the input and coordinate. For any finite output prefix the maximum
of the finitely many lengths suffices.

* Theorem 2.1, p. 7. If a function has no representing tree, some one-symbol derivative
  also lacks one. Otherwise attach the chosen trees below a read node. Repeated choice
  gives a stream whose derivatives all lack trees. Continuity supplies a prefix after
  which the derivative is constant, represented by a leaf. This classical contradiction
  supplies an existence result without an executable synthesis procedure.
* Sections 3.1–3.3, pp. 8–11. Present the unfold by its coalgebra and seed. The tree
  for the head returns a value and an unread suffix. The fold ρ decorates each leaf with
  the tail function precomposed by the consumed prefix. Tree induction verifies both
  coordinates. Induction on the requested output index gives the right inverse of
  Theorem 3.1 extensionally. Every producer of this shape also yields continuous
  coordinates. No construction of a terminal object in Lean is claimed.
* Negative control. On 0,1,2,… a one-read tree produces 0. Applying the unadjusted tail
  to the remaining stream would next give 2 instead of 1. This test isolates input reuse.
  A blocked mailbox, delivery after restart and the cost of each input lie outside the model.
  The transfer to typed actor reactivation remains *à surveiller dans la littérature*.

From `proofs` run `lake build Metatheory.StreamProcessors && lake env leanchecker --fresh Metatheory.StreamProcessors`
with Lean 4.34.0. Expect no axioms for `continuous_run` and `skipped_symbol`, only `Quot.sound`
for `fast_forward`, and `propext`, `Classical.choice`, `Quot.sound` for `discrete` and `complete`.

## Handling and delimitation

[ETAPS](https://etaps.org/2001/PROGRAM/PLOTKIN.html) names Plotkin as invited speaker.
[The paper](https://homepages.inf.ed.ac.uk/gdp/publications/Op_Sem_Comp_Lam.pdf) also credits Power.
Neither replaces the handler homomorphism in [C2](../spec/Spec/C2/AlgebrasCoalgebrasAndFixedPoints.lean).
Compare [Eff](https://doi.org/10.1016/j.jlamp.2014.02.001) for first-class handlers,
[Koka](https://arxiv.org/pdf/1406.2061) for duplicate labels and
[Links](https://www.dhil.net/research/papers/liberating_effects-tyde2016.pdf) for extensible rows.
These choices concern values and effect interfaces. They do not specify journal order.
[Scoped handlers](https://arxiv.org/pdf/2304.09697) separate two continuations and handle forwarding.
[Hefty algebras](https://www.casperbp.dk/store/hefty-algebras.pdf) make elaboration modular.
[Bosman et al., §§2.2 and 3.1](https://arxiv.org/pdf/2304.09697#page=7) give the sequencing rule.
The [typed tree transcription](../proofs/Metatheory/ScopedForwarding.lean) leaves the body untouched.
It checks sequencing in the ordered list interpretation of return, choice and once.
Pruning the first choice yields two pairs. Including the continuation in the body yields only one.
[Figures 7 and 8](https://arxiv.org/pdf/2304.09697#page=20) compare the same increment and inner choice.
At state zero, forwarding by bind prunes a suspended function. Running it gives both booleans at state one.
Generalized forwarding runs the function inside the scope. Only true at state one survives.
These are specialized handler clauses. Row typing, arbitrary relays and the preservation of each elaboration
under a graded temporal bound remain open.

## Scoped transformers and their limits

[C3](../spec/Spec/C3/TypingRules.lean) proposes a K7PL construction.
[Gordon, §§3 and 5](https://arxiv.org/pdf/1808.02010) separates partial operations and iteration.
[Kozen](https://www.cs.cornell.edu/~kozen/Papers/ka.pdf) supplies the regular language comparison.
Neither establishes the equations for these K7PL annotations.
The [executable comparison](../tools/ci-controller/tests/scoped_transformers_test.ts) checks finite cases.

| Question | One contract | Other contract | Discriminating evidence |
| --- | --- | --- | --- |
| What does composition preserve? | Monotone maps compose and include the identity. | Monoid endomorphisms also preserve sequencing. | Squaring ab gives abab, splitting first gives aabb. Reversal preserves finite powers but reverses products. |
| How to check a handler? | Parse a finite generator expression and compute a representative. | Recognise an arbitrary function extensionally. | The latter needs an effective presentation. No decision procedure for arbitrary code follows. |
| Does erasure descend? | A sufficient condition excludes mixed word equations. | Check each generator, including inequalities. | Erasing a respects ab = ba but can break a = b or a ≤ b. An alphabet bound does not bound repetitions. |
| What does ω preserve? | Exact nesting distinguishes even lengths from all lengths. | A common upper bound forgets parity. | The word a is in (a*)² but not (aa)*. An increasing power chain would make positive multiples cofinal, excluding this exact language. |
| What counts as a cost? | Exact first-success cost needs branch information. | A bound needs an overhead argument. | Both [1,3] and [3,1] total 4. With overhead 2 the latter costs 5. Precharge at the call site or extend the interface to charge the handler. |
| Which projection? | Conservative erasure retains time. | Observation restricts levels before aggregation. | Repeating ab twice with public (2,1) and secret (3,2) yields aa at cost 10 or 4 respectively. Only the former governs admission. |

For a finite alphabet and finite exponents the pair algorithm starts at (1,∅).
Composition multiplies exponents, unions masks and resets the mask at zero. An induction on the remaining
generator list gives termination and agreement on free words. An independent time unit recovers the exponent.
For positive exponents singleton words recover the mask. This last separation argument fails without probes.
Tests compare all 781 expressions of length at most four over five generators with direct execution on five words,
and all triples of thirteen representatives for associativity. These checks do not replace the argument.
Watch for a normal form covering both ordered quotients and nested unbounded repetition with temporal profiles.

[C4](../spec/Spec/C4/OperationalSemantics.lean) propagates the body's step before the return clause.
A zero-demand tick would exceed the annotation if admitted. Skipping needs a result without the body.
Requiring execution instead excludes that instance or charges an unavoidable step.
At demand two a single execution can meet a bound but fail exact replay.
No rule or status changes here. Check admission, trace transformation and the result type before transfer.
The C3 composition target remains under review even though the unrestricted language instance fails.

### Grouping before iteration

[Kozen](https://www.cs.cornell.edu/~kozen/Papers/ka.pdf), introduction, interprets product as relational
composition and star as reflexive transitive closure. [Kiefer and Ryzhikov](https://arxiv.org/pdf/2408.05762),
§1, explain eventual periodicity of positive Boolean matrix powers.
The following comparison is original to the C3 audit. Here ω denotes arbitrarily many finite repetitions.

Run `deno test tools/ci-controller/tests/scoped_transformers_test.ts`.
On all 512 labelled relations R on three states, traverse the positive powers until the first repeated matrix.
Right multiplication by R then repeats the same suffix. Compare the union including identity with a graph search.
For each distinct power compare (Rⁿ)* with R*. The former keeps only paths grouped into blocks of n steps.
The reverse nesting (R*)ⁿ retains R* for positive n. Grouping by zero yields the identity separately.

| First positive n with different reachability | Relations | Witness or boundary |
|---|---:|---|
| 2 | 111 | An isolated edge disappears after squaring. |
| 3 | 2 | Either orientation of the three-cycle. Its square reverses the cycle, its cube is identity. |
| None | 399 | Includes all 333 relations with R contained in R², including all 64 reflexive ones. |

Using R* as an upper bound covers all tested groupings but admits spurious destinations on both failing rows.
Requiring growth from the first positive power excludes 66 passing relations in this model.
The test forgets labels, multiplicities and time. It cannot certify exact replay, a graded quotient or
a reduction under a scoped handler. Neither contract is selected.

### A decidable ordered quotient for scoped annotations

The [finite experiment](../tools/ci-controller/tests/transformer_quotient_test.ts) is an original
comparison for C3. Use [Brown's free left regular band](https://pi.math.cornell.edu/~kbrown/scan/2000.0013.pdf#page=3)
on a and b. Retain the first occurrence of each letter, in order. The empty word, a, b, ab and ba
are all the elements. Concatenation followed by this reduction is associative because deleting
later duplicates in either factor leaves the same first occurrences. Erasing a letter commutes
with this reduction. The order distinguishes ab from ba as different singleton languages, but
aa and a already coincide. The comparison discards multiplicity and cannot validate exact journals.

Take all 32 subsets under inclusion, with set product and finite iteration including zero.
Pair these with two independent time bounds from 0 to 10 and an overflow value 11.
Use the product order. Saturate addition and multiplication. Iteration sends any positive
coordinate to overflow. The annotation is a bound even for an empty language.
Each transformer has a table of 4,608 outputs. Enumerate erasures of a and b, iteration,
and powers from 0 through 11. The test checks powers 11 and 12 on every input. Right multiplication
by the same language preserves their equality at all later powers. Time has also saturated or stayed zero.
The iteration loop adds elements until the finite set stops growing.

Start from identity. Append each generator in that order, retaining the first exact table at
each breadth. The [short-lex convention](https://ems.press/content/serial-article-files/44785?nt=1#page=5)
compares length before generator order. This direct enumeration uses no rewriting optimisation.
There are finitely many tables. Appending a generator to equal tables gives equal tables, so
discarding a later duplicate loses no extension. Every retained word is the least for its table.
A generated expression normalises by table lookup. A supplied total table is a member exactly
when lookup succeeds. This procedure accepts neither opaque functions nor arbitrary programs as input.

Run `deno test tools/ci-controller/tests/transformer_quotient_test.ts`. Expect 49 tables, longest
representative of length three. All 2,401 products stay inside. Associativity is associativity
of function composition. The tests verify identity, replay of each representative, monotonicity on
order covers and commutation of erasure with each generator. Grouping by positive powers before
iteration preserves closure here, unlike the free-language and three-cycle witnesses above.

Repeating ab twice with times 2 and 3 then erasing b keeps a with times 4 and 6.
Observation keeps a with times 4 and 0. The latter function lies outside this generated monoid.
A budget of five would admit the wrong computation if charged from that observation.
[Scoped handling](#handling-and-delimitation) still acts on values and continuations. A table cannot
choose the first successful result, type a forwarded continuation or justify the C4 body step at zero demand.
The full ordered presentation, its unbounded iteration and the operational transfer remain open.

## Expansion inputs and compiler phases

The [canonical figure](../spec/figures/tikz/compilation-pipeline.tex) labels parsing as 1, with no separate
expansion node. The [drawing](../spec/figures/sources/compilation-process.drawio) and the
[C6 phase descriptions](../spec/Spec/C6/CompilationProcess.lean) separate parsing (0) from expansion (1).
The drawing is not the Verso source. The C6 crosswalk keeps figure ordinals local and uses the named
operations for cross-references. The wiring graph check differs from C5 fragment compatibility.
Configuration resolution does not discharge type unification. Optimisation and link-time purge
have separate preservation obligations.
Separate passes expose the intermediate tree. A fused implementation needs a way to inspect the same boundary.
Checking a macro definition, authorising its execution and typing the generated program are distinct actions.

[C3](../spec/Spec/C3/OpenStructuresEffectsAndMetatheory.lean) leaves confinement open.
[C5](../spec/Spec/C5/WhatAMacroDeclares.lean) retains the external-effect-free target.
[Mokhov et al., §6.3](https://www.microsoft.com/en-us/research/wp-content/uploads/2018/03/build-systems-a-la-carte.pdf)
discuss untracked inputs. The [K7PL comparison](../tools/ci-controller/tests/expansion_inputs_test.ts)
holds the source and compiler fixed. A closed macro can generate an emission but cannot read an external input.
A second profile expands from a recorded value. Changing it from a to b leaves the source-only cache stale.
Recording the input recovers the first tree, and including the value in the key matches a fresh expansion.
No profile is selected. Prove confinement or input completeness, determinism and integrity independently.
No test here establishes reproducible binaries or makes an effectful L2 computation terminate.

## Resources and differentiation

[C3](../spec/Spec/C3/GradedSystem.lean) distinguishes Boudol's 1993 multiplicities from the 2003 derivative.
[Boudol's own abstract](https://www-sop.inria.fr/members/Gerard.Boudol/rr2025.html) supports explicit multiplicity
and substitution. The multiset rules used here are those of Dominici et al. The Lean lists enumerate summands,
including repetitions. They do not implement a quotient, general differential reduction or graded typing.

The [experiment](../tools/ci-controller/tests/resource_differential_test.ts) uses exact small integers.
For x(z) = az, u(z) = hz and fixed y, the two terms denote h(ay) and a(hy).
All 729 triples in {−4,…,4}³ check the quadratic remainder, two linearity tests and a finite change bound.
The identity (a+h)²−a² = h(2a+h) gives the bound on a bounded interval without a limit argument.
Doubling a from 2 to 4 doubles directional response at h = 1, y = 3 with identical demand.
The derivative at zero misses a finite step. No global sensitivity constant follows on the unbounded line at y = 1.

Under [single-level cost](../src/K7pl/GradeBudget.lean), assuming independent arithmetic operands,
the source, direct derivative and factored product have (work, depth) of (2,2), (5,3) and (3,3).
Reducing four products and one addition to three products presupposes exact commutative arithmetic.
A budget of three rejects the direct computation and admits the factored one.
No claim about machine latency, floating point, alias safety, parallel scheduling or durable effects follows.
Watch for a compositional treatment combining differential application, ordered effects and partial budgets.

## Pattern matching and occurrence selection

[C5](../spec/Spec/C5/UniversalSExpressions.lean) separates filtering, whole-value capture and synchronisation.
Jay and Kesner's 2009 account of Jay (2004) is the source for that earlier attribution.
Their [2006 paper](https://link.springer.com/chapter/10.1007/11693024_8) allows computed patterns.
The Lean example transcribes the conditional and a waiting case. Their Theorem 3.1 concerns pure pattern reduction.
[Ma and Maranget](https://lmcs.episciences.org/770/pdf) add payload patterns to joins.
Neither result chooses a K7PL mailbox occurrence or gives a right to use a captured value twice.

[C4](../spec/Spec/C4/SystemScale.lean) gives a relation parameterised by payload matching and a closed instance.
The [executable comparison](../tools/ci-controller/tests/pattern_selection_test.ts) checks two request keys,
two payload bits and both result clauses. Of sixteen ordered input pairs, eight share a key.
Each of those eight has one substitution. The others have none. Removing a clause or adding a narrower
overlapping guard breaks coverage or uniqueness respectively. The whole-result binding shares its occurrence.
The test assumes a fixed immutable snapshot, unique identifiers and pure guards.

[Competing tuples](../proofs/Metatheory/ProcessBoundaries.lean) survive exhaustive coverage.
Picking the first tuple changes with traversal order. A lexicographic minimum is invariant under the tested
permutation but needs stable identifiers and a global comparison. Fairness is a separate property.
Two independent removals rejoin at the empty mailbox. Journals 01 and 10 do not rejoin under exact equality.
No K7PL selection policy, global confluence, linear capture typing or atomic implementation follows.
The general payload relation, undecided guards and refinement of removal remain open.

## Contextual calculus and trains

[Lambek](https://doi.org/10.1016/0003-4843(74)90003-5) was received in 1973 and published in March 1974.
The κ and ζ decomposition is [Hasegawa's](https://www.kurims.kyoto-u.ac.jp/~hassei/papers/ctcs95.html).
The [Lean instance](../proofs/Metatheory/ContextualCalculus.lean) uses ordinary function equality.
The context extension is a product here. Proposition 3 requires the projection from C × 1 to C
to be invertible for every C in the general calculus. No transfer of Proposition 5 to L3 follows.

[Typed examples](../spec/Spec/C5/SpecialisedNotations.lean) and [executable comparison](../tools/ci-controller/tests/contextual_trains_test.ts)
use a single integer input, unbounded integer arithmetic, and stacks of integers.
[Bahr and Hutton, §2.2](https://people.cs.nott.ac.uk/pszgmh/ccc.pdf) formulate correctness over a saved stack.
The C5 elaboration and right-first instruction order below are original experiments.

| Construct | Target instructions in execution order | Stack contract |
| --- | --- | --- |
| Literal or input | Push literal or load input | S → S × ℤ |
| Absolute value, negation | Compile operand then apply unary instruction | S × ℤ → S × ℤ for the instruction |
| Subtraction | Compile right then left, pop left first | (S × ℤ) × ℤ → S × ℤ for the instruction |

The intended invariant is run(compile(t), x, S) = S followed by eval(t,x).
The binary step depends on preserving the already pushed right operand when compiling the left.
Types alone accept a reversed subtraction. On input 5 it can turn 4 into −4.
Assembly fills a missing left operand from the context. A bare dyad with no right operand is outside this fragment.
Every nonempty word sequence of length at most five over three literals and three operations is tried.
A separate recurrence over residual heights checks how many leave one result.
The accepted trees must survive symbolic readback and evaluation on −4 through 4 above a two-element suffix.
This is bounded evidence. The two evaluators share assembly. Neither validates the full parser or arbitrary stacks.

For the [mean](../spec/Spec/C5/InPractice.lean), compare fixed addition, dispatch over a closed set of operations
and the point where a general function would enter as data. C6 already specifies a specialisation budget.
Dispatch requires a closed set and a representation of captured environments. The test only covers closed operators.
Compare serial and split reductions, dividing last, overflow and the empty case.
Preserve the complete journal target. A numerical tolerance would need its own observation contract.
Watch for a transfer covering C5 modifiers, typed arities, stack bounds and reproducible parallel reduction.

## Categorical machine

[C6](../spec/Spec/C6/VerificationAndTestStrategies.lean) separates classical elimination from a product machine.
The [bounded compiler](../tools/ci-controller/tests/cartesian_machine_test.ts) implements Curien's p. 10 convention.
The source has identity, two projections, pairing and sequential composition in execution order.
At each depth, take the three atoms and both binary constructors on all pairs from the previous depth.
For all 885 terms up to depth two on four inputs, compare source inference with independent target stack typing.
On success compare the whole value and saved suffix with direct evaluation. A flipped projection can pass typing.
Pairing the identity with itself requires contraction. A shared pointer does not grant two linear uses.
Keep environment passing and binder elimination under comparison. Neither route proves a Wasm lowering.
The representation of products, stack bounds, effects and a usage-preserving translation remain à surveiller dans la littérature.

## Fields and receivers

[C5](../spec/Spec/C5/SpecialisedNotations.lean) reserves ς for the self binder of Abadi and Cardelli.
Selecting a method substitutes the receiver. Updating a field does not implement that calculus.
[C3](../spec/Spec/C3/OpenStructuresEffectsAndMetatheory.lean) keeps the graded-row design as a K7PL construction.
[Morris and McKinna](https://jgbm.github.io/pubs/morris-popl2019-rows.pdf) parameterise concatenation by a row theory.
[Leijen](https://www.microsoft.com/en-us/research/publication/extensible-records-with-scoped-labels/) retains repeated labels.
[Tests](../tools/ci-controller/tests/graded_rows_test.ts) enumerate one label, absence and two values.
Check neutral element and associativity on triples for both biases and disjoint union with propagating conflict.
Biased union is total on this carrier. Its occupancy is Boolean disjunction, losing payload order and ownership.
Partial numerical addition agrees off collisions. Keeping both values requires a separate lookup and disposal rule.
A default can manufacture a field. An explicit option preserves absence on this example.
The [counter](../spec/Spec/C5/InPractice.lean) needs an independent frame condition even for total lenses.
A transfer preserving dependent fields, consumed values and allocation-free fusion remains à surveiller dans la littérature.

## Indexed traversal

[C1](../spec/Spec/C1/GerminalAxiomatics.lean) separates process π and dependent Π.
[Xi and Pfenning](https://www.cs.cmu.edu/~fp/papers/popl99.pdf) separate index variables.
[Atkey](https://bentnib.org/quantitative-type-theory.pdf) zeroes usage for formation.
These are different constraints. Their combination here is a K7PL design.
In [C3](../spec/Spec/C3/ValueConstraints.lean), substitution in the
[indexed application](../spec/Spec/C3/TypingRules.lean) changes both size and grade while the argument factor stays one.
The [experiment](../tools/ci-controller/tests/indexed_grade_test.ts) compares indexed and literal instantiation
with the actual step count for lengths 0 through 32. It rejects missing indices and inspection of the live vector.
A repeated capture costs n uses. Threading a token and returning it avoids duplication at the cost of a dependency chain.
The generation check rejects stale tokens. Neither policy is installed in the kernel.
[Kura et al.](https://arxiv.org/pdf/2601.14846#page=5) give a separate loop example.
Compare 289 integer pairs against its tick bound. A source bound is not a solver budget.
[C6](../spec/Spec/C6/WhatTheSolverReturns.lean) separates reconstruction and retention of runtime lengths.
No external solver is used. Erasure preserving runtime indices and joint substitution through effects
remain à surveiller dans la littérature.

## Destination obligations

[C3](../spec/Spec/C3/GradedSystem.lean) keeps destinations strictly linear.
[Bagrel and Spiwack](https://arxiv.org/pdf/2503.07489#page=11) use a flat order on finite scope ages.
Their [Coq artifact, version 1.1.0](https://zenodo.org/records/14982363) covers preservation and progress
for the core calculus (Theorems 6.1 and 6.2). No Coq rerun or Lean port of those theorems is claimed.
[Bagrel's thesis](https://arxiv.org/abs/2601.08529) continues the scope approach.
A finite age shift at scope entry does not compare the ranks of two nodes.
[Pony](../spec/Spec/C4/ActorScale.lean) controls aliases.
The [arena bound](../proofs/Memory/CapabilityOwnership.lean) assumes uniqueness and bounds live writers.
Neither guarantees eventual initialisation or a constant-time finalisation witness.

The original [two-hole experiment](../tools/ci-controller/tests/destination_fill_test.ts) compares physical state
with an independent grade count per (generation, slot). Initial debt is one per slot. Filling consumes that unit.
Publication requires zero residual debt and initialised cells. It ends the trace.
Enumerate every word of length zero through four over two valid writes, stale generation, bad slot and publish.
Only two of 781 traces publish successfully. An empty prefix is legal. No fairness assumption forces a later write.
The test scans the cells. It provides no constant-time bound or simulation of an allocator.
A rank chain can leave a hole open. Once-only local writes can still form a cycle.
[C4](../spec/Spec/C4/MemoryModels.lean) compares atomic publication with replay of an old snapshot.
A transfer preserving allocation identity, strict grades and the whole journal remains à surveiller dans la littérature.

## Strata and provenance

[C2](../spec/Spec/C2/AdjunctionsAndEnrichment.lean) retains the compiler stratification decision.
For each finite predicate, the number of reachable predicates including itself is constant within its component.
A negative edge without a return path strictly reduces this number. Equal numbers on unrelated components are harmless.
The [Lean criterion](../proofs/Metatheory/Stratification.lean) implements the component numbering of Lemma 1.
The compiler still needs a faithful dependency graph. This does not prove termination of arbitrary strata.

The [reference solver](../tools/case-study-iii/strata.ts) enumerates level vectors on at most six predicates.
For n predicates, n levels suffice by compressing distinct assigned levels in increasing order.
A second procedure returns a concrete negative cycle. The [tests](../tools/ci-controller/tests/strata_test.ts)
compare the two on all 256 signed graphs on two predicates, including both signs on one pair.
A negative self-edge fails. Exhausting a budget before a verdict returns unknown and publishes no facts.
The unit is one candidate assignment, not a K7PL solver certificate, an SMT call or elapsed time.

Use [the diamond](../spec/Spec/C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean) from the integration study.
Both modes count 4 initial edges, 1 new fact and 0 more. Naïve scans 9 rows and tries 4 joins.
Delta scans 5 and tries 2. Insertion and deletion recompute snapshots from scratch.
Enumerate positive edge products separately, through length four on five acyclic vertices.
With a direct edge, all Boolean facts are present initially but two additional derivations remain.
On a self-loop the count increases through all eight tested depths.
[Green et al., §5](https://www.cs.ucdavis.edu/~green/papers/pods07.pdf) address infinite sums.
No annotation is assigned to negation. A cost transfer covering negative updates, cyclic provenance
and physical column access remains à surveiller dans la littérature.

## Fair refinement

[C2](../spec/Spec/C2/RefinementSystem.lean) distinguishes the refinement functor,
[translation erasure](../spec/Spec/C4/UnderlyingProcessCalculus.lean) and implementation refinement.
Back and Morgan motivate stepwise development. It needs composable intermediate contracts.
An end-to-end comparison needs its own observation map and still has to cover all implementations allowed by the target.
[Abadi and Lamport, R1–R4](https://lamport.azurewebsites.net/pubs/abadi-existence.pdf) separate state obligations
from supplementary properties. Forward simulation from source to target is a different direction.

The [C6 example](../spec/Spec/C6/VerificationAndTestStrategies.lean) maps six states to three by dropping phase.
The abstract actions increment modulo three or stutter. Initial states project to zero.
[Tests](../tools/ci-controller/tests/fair_refinement_test.ts) check all edges and 18 rooted closed walks
of lengths one through four for the always-ready machine. Repeating three services projects to 0,1,2,0 forever.
In the gated machine, repeating two internal turns projects to a constant path. Service is only intermittently enabled.
Strong fairness excludes this witness. It cannot repair a hidden service whose occurrences all project to stutters.
The hidden case distinguishes labels on identical state pairs. The Lean rule uses state actions.
Transferring that case requires retaining the action or proving that membership depends only on the pair.
The Lean implication assumes the eventual settling premise on the fixed trace. No scheduler is verified.
A compositional transfer preserving fairness through joins, cancellation and recovery remains à surveiller dans la littérature.

## Ordered join and cut

[C4](../spec/Spec/C4/UnderlyingProcessCalculus.lean) instantiates bifunctoriality and identities in a strict monoidal
fragment. The [three drawings](../spec/figures/tikz/join-cut.tex) keep the same ordered input ports, branch and client.
The slides preserve direction throughout, as required by [Selinger, Theorem 3.1 and Caveat 3.2](https://arxiv.org/pdf/0908.3347#page=11).
Compact closure and wire crossings are not assumed. The scalar calculation above has a different boundary.

The [finite check](../tools/ci-controller/tests/string_diagrams_test.ts) runs all 24 sequential orders of four boxes
for each fixed branch. Only fgJC and gfJC yield the central wiring. They differ under a complete preparation log.
Swapping equally valued ports, sharing an occurrence, missing an input or changing a key breaks the fixture.
This is an original comparison. It does not derive a semantics of the join, establish a scheduler or prove replay.
A transfer requires a typed interpretation of the boxes, preservation of independent composition and an observation
map accounting for the two orders. Causal equivalence alone cannot establish the complete log target.

## Classical resource discipline

[Selinger and Valiron](https://doi.org/10.1017/S0960129506005238) give quantum data an operational semantics
alongside an affine discipline. Their [author manuscript](https://mathstat.dal.ca/~selinger/papers/qlambda-mscs-2up.pdf)
distinguishes unitary evolution and measurement. [C1](../spec/Spec/C1/GerminalAxiomatics.lean) uses this contrast
to separate the classical resource rules of L1 and L2 from claims about quantum states. The two scope checks
carry no direct quantum demonstration and confer no quantum interpretation on the planar example in C4.

## Join search and receive

[Fournet and Gonthier, §§2–3](https://www.cs.rpi.edu/courses/spring03/dci/joincalculus.pdf) give reaction sites
and joint consumption. [Ma and Maranget, p. 5](https://lmcs.episciences.org/770/pdf#page=5) admit partial matches.
[C4](../spec/Spec/C4/SystemScale.lean) distinguishes static coverage on a declared tuple domain from availability.
Requiring a fallback can change which messages remain. A restricted domain needs a separate reachability argument.

The [snapshot experiment](../tools/ci-controller/tests/pattern_selection_test.ts) extends the Boolean partition check.
For all queues up to length four over two tags, keys and bits, compare both searches with enumeration.
The 4,681 queues assign identities by position before reversing traversal. The minimum survives this reversal.
Neither approach orders concurrent insertions. For two equal-key successes 2 and 1 followed by tick 3:

| Policy | Pair | Predicate calls | Pair comparisons | Validation visits | Filter visits | Residual ID |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| First by clause, then positions | (2,3) | 3 | 0 | 4 | 3 | 1 |
| Minimum by stable pair ID | (1,3) | 18 | 1 | 5 | 3 | 2 |

On misses of lengths 1, 2, 4, 8 and 16 both scan every ordered position pair twice. This measures the specified
loops, not a lower bound. Validation and filtering implement one abstract update without interleaving.
With keys 0, 1, 1 a plain two-name reaction admits both pairs, the keyed join only the second.
Two [selective receives](https://www.erlang.org/doc/system/expressions.html#receive) can instead hold the first
result indefinitely. This models queue selection without timeout or rollback. No runtime or delegation policy follows.

### Cold index versus scanning

The [same experiment](../tools/ci-controller/tests/pattern_selection_test.ts) compares two
implementations of the minimum pair policy. The original C4 comparison uses unique occurrence IDs,
two exhaustive result clauses and no expiry guard. A fresh index keeps the least tick ID per key.
For any result, replacing a matching tick by that minimum cannot increase the pair. Filtering by
expiry after this replacement could lose the only eligible tick. Reject duplicate occurrence IDs.
All 4,681 small queues and their reversals agree with enumeration under the declared partition.

Run `deno test tools/ci-controller/tests/pattern_selection_test.ts`. Put n results before n ticks
with IDs descending within each block. Only the last result has a true payload. Vary n over
1, 8, 32 and 128. Count calls of the same predicate. The first-hit policy has a different contract.

| Workload at n = 128 | First hit | Minimum scan | Minimum with index | Tick keys | Validation visits for minimum |
|---|---:|---:|---:|---:|---:|
| Disjoint keys | 131072 | 131072 | 0 | 128 | 0 |
| Only the last pair matches | 32768 | 131072 | 1 | 128 | 384 |
| One shared key | 32641 | 131072 | 128 | 1 | 384 |
| One tick per result in reverse key order | 32641 | 131072 | 128 | 128 | 257 |

Each indexed selection additionally visits 512 entries, checks 256 IDs for uniqueness, retains 256 IDs,
looks up 256 keys and writes 128 tick entries. A successful removal filters another 256 positions.
On the shared key the first hit consumes tick 255 and the minimum consumes 128. Fewer predicate calls
do not establish lower latency, atomicity across rings or robustness to concurrent arrivals.
No selection rule is adopted.

## Sorted substitution

[Borgström et al., Def. 2.5, Ex. 2.6 and Thm. 2.11](https://arxiv.org/pdf/1510.01044#page=9)
require a well-sorted substitution on each successful match. The [Lean fragment](../proofs/Metatheory/SortedNames.lean)
uses variables as input patterns and local indices under restriction and input. Free-name substitutions preserve
sorts by construction. The induction handles parallel agents but no communication step.

The [C4 tests](../tools/ci-controller/tests/sorted_match_test.ts) distinguish a high binder and low payload on a
high channel. The two capacity checks pass but the substitution is illegal. Use the single-variable filter instead
and the reaction disappears. This is a counterexample to the unchecked matching rule, not to the framework.
The tests also exhibit capture and exercise a simultaneous swap within each of eight sorts.
Full equivariance, the match support law on compound patterns, reachability of mismatches in translated processes
and the [remaining instance conditions](#sort-obligations) are open.

## Binary cut and FIFO

[BinaryCut](../proofs/Metatheory/BinaryCut.lean) specializes the principal choice cases of
[Caires and Pfenning](https://www.cs.cmu.edu/~fp/papers/concur10.pdf#page=12) to finite sums and unit.
The closed cut has no free context and offers unit. The live predicate excludes the sole inactive pair.
[Jacobs](../proofs/Metatheory/SessionDuality.lean) concerns a different encoding.

The [bounded comparison](../tools/ci-controller/tests/binary_cut_test.ts) checks all 13 tree/path pairs through
height two, counting 53 reachable states across initial pairs at capacity one and 61 at capacity two.
The abstract provider prepends the queue to the remaining choices. Each deposit stutters, each read implements
a principal step and each abstract step has a nonempty lift of length at most two. The check also validates
terminal correspondence and a decreasing measure of twice the pending length plus the queue length.
Thus the tested closed FIFO systems have no nonterminal dead end. At capacity zero without rendezvous lifting fails.

The three-party receive cycle has dual endpoints but no enabled first output. An external dependency and an enabled
timeout differ. A single-slot channel can create opposite waits in distinct phases without deadlocking.
The [C3 obligation](../spec/Spec/C3/ValueConstraints.lean) therefore compares phase-sensitive dependencies with
a separate capacity invariant. Neither is adopted. No theorem transfers to arbitrary K7PL mailboxes, closure or replay.

## Progress in a closed batch

[C4](../spec/Spec/C4/OperationalSemantics.lean) compares two finality predicates under a closed environment.
The [session discussion](../spec/Spec/C4/SystemScale.lean) distinguishes duality, a local step,
a global step, mutual blocking, starvation and termination under fairness.
[Padovani and Zavattaro, ECOOP version, definitions 1–3](https://drops.dagstuhl.de/storage/00lipics/lipics-vol333-ecoop2025/LIPIcs.ECOOP.2025.24/LIPIcs.ECOOP.2025.24.pdf#page=7)
use irreducibility and a condition on opportunities to terminate. An irreducible configuration may
still fail the batch contract. [C6](../spec/Spec/C6/VerificationAndTestStrategies.lean) uses fairness of
specific transitions. Transferring one assumption to the other requires a separate argument.
[Lahav et al.](https://people.mpi-sws.org/~viktor/papers/oopsla2021-fairness.pdf) distinguish thread
and memory fairness. A transport receipt, a matching guard and an external input are distinct events.

Run `deno test tools/ci-controller/tests/closed_batch_test.ts` with Deno 2.9.8.
The [original fixture](../tools/ci-controller/tests/closed_batch_test.ts) checks a queue and an in-flight
occurrence. A complete handoff meets only the journal policy. Missing, duplicated or misdirected records
fail. Losing both messages and all records makes both predicates accept, so conservation during execution
remains necessary. The fixture checks identities and destinations, not persistence or recovery.
On the separate three-state graph the progress fixed point contains all states, inevitable service only
the final one. The loop alternately enables and disables service without taking it.
Weak fairness of service allows the loop. Strong fairness excludes it.
Both policies stay under study. The source-to-profile relation and the global lifecycle remain open.

## Graded session uses

[Marshall and Orchard, §§5.1–5.2](https://arxiv.org/pdf/2203.12875#page=6) distinguish the channel modality
from server replication. [Zalakain and Dardha](https://eprints.gla.ac.uk/248913/) thread leftover contexts.
[Saffrich et al.](https://doi.org/10.1145/3763173) split an ordered prefix from a continuation.
The [bounded experiment](../tools/ci-controller/tests/graded_sessions_test.ts) implements the stated signature
constraints on two words. It runs neither Granule nor a K7PL type checker.

| Resource | Send then end | Send then receive then end | Residual after first use |
| --- | --- | --- | --- |
| Borrowed prefix | One send | Ordered send before receive | End or receive, never a second endpoint |
| Channel with two exact uses | Single action allowed | Outside SingleAction | One use on the admitted protocol |
| Server with at most two uses | Dual starts by receiving | Same | One distinct optional client slot |
| Server with exactly two uses | Dual starts by receiving | Same | One required client slot |

The last two rows count client slots, not completed interactions. The two-client comparison enumerates all six
shuffles. A common cursor over two consecutive request/reply rounds allows only 0011 and 1100. Separate cursors
allow all six. This counts protocol orders only. Priority, cancellation, capacity and recovery obligations remain.
A natural-number debit on its own cannot represent a protocol continuation. No grade placement has been adopted.

The [Lean signatures](../proofs/Metatheory/GradedFork.lean) check the natural instance of forkNonLinear
and the two-client offer in §5.2. The offer admits both replication signatures and fails SingleAction.
[Section 5.3](https://arxiv.org/pdf/2203.12875#page=8) puts the grade on a multicast payload.
The Sends premise permits termination, sends and selections with admissible branches. It rejects the offer.
The broadcaster has a triple-use integer and yields three separate receiving endpoints.
The sum 126 assumes three deliveries of 42. Neither delivery nor promotion is checked.
Section 6 leaves type safety for the extended language open.

### Leftovers and protocol order

[Zalakain and Dardha](https://eprints.gla.ac.uk/248913/1/248913.pdf), author manuscript pp. 8–13,
Definitions 6 and 8–11 and Theorem 1. In [Leftovers](../proofs/Metatheory/Leftovers.lean)
all entries use the graded algebra of natural numbers. The pair counts input and output separately.
A pointwise debit implements variable lookup. Output also debits the transmitted variable.
An input exhausts the received variable and restriction exhausts a balanced pair. Parallel
typing passes the left remainder to the right premise. Induction reconstructs the consumed
vector and a derivation for every new remainder. Cancellation identifies that vector with
the specified demand. Thus from typing with input d+r and output r, derive typing of the
same process with input d+z and output z. Commuting the two debits gives the parallel
swap case of Theorem 4. This leaves the other congruences, heterogeneous partial algebras
and subject reduction (Theorem 5) outside the transcription.

Local application. Two clients each send a unit with zero payload usage and receive a unit
on the same channel. `two_clients` types their parallel composition with demand (2,2)
above any remainder. The following comparison tests static filters on candidate words.
There are four choices at each position, a client in {0,1} and a direction in {send,receive}.
All filters see the same 256 words. None counts executions of a server.

| Requirement | Accepted | Distinguishing case |
|---|---:|---|
| Two sends and two receives pooled | 96 | Six placements of the sends and sixteen choices of clients. One client may spend both rounds. |
| One pair per client | 24 | All permutations of four distinct events, including receive before send. |
| Request then reply on each independent endpoint | 6 | Both sends may precede both receives. |
| Also alternate directions on one common cursor | 2 | Only 0011 and 1100 survive. |

These observations favour retaining one continuation per active client for overlapping rounds.
An activation bound alone cannot provide that identity. Paired leftovers can check the aggregate
balance independently. The single-action signature excludes this protocol. Relating residual
resources to the same continuations after cancellation and restart remains *à surveiller dans la littérature*.
No K7PL sharing policy or grade placement follows from the count.

With Lean 4.34.0 run `cd proofs && lake build Metatheory.Leftovers && lake env leanchecker --fresh Metatheory.Leftovers`.
Expect `propext` and `Quot.sound` for framing and swap, only `propext` for the two clients.
From the root run `deno test tools/ci-controller/tests/graded_sessions_test.ts` for the four tests,
including reuse of a slot and a reversed client.

## Role projection and recovery

[Honda, Yoshida and Carbone](https://www.doc.ic.ac.uk/~yoshida/multiparty/multiparty.pdf#page=6) require
identical views for an uninvolved role in Definition 4.1. The [Lean projection](../proofs/Metatheory/RoleProjection.lean)
takes linear inputs as a precondition. It reproduces both published examples, then checks the three local types of
the extended [C3 example](../spec/Spec/C3/ValueConstraints.lean) and rejects a missing denial notice at the journal.
Only the example is extended. The language and the original protocol remain unchanged.
[Endpoint projection, Thm. 3](https://arxiv.org/pdf/1510.03271v3#page=14) relates programs under projectability.

[Finite exploration](../tools/ci-controller/tests/role_projection_test.ts) uses the displayed locals as scripts,
one reliable slot per channel and a fixed verdict per run. It explores both verdicts and every enabled interleaving.
In each case the only final state has all scripts complete and all slots empty. There are no loops.
At each pending notice, restart with an empty slot strands the journal. A single move completes. A duplicate leaves
an orphan. The drain alternative assumes that the departing reader can finish. No durable protocol is verified.

[Crash-stop sessions](https://arxiv.org/pdf/2311.11851) add explicit failure handling.
[Parallel monitors, rule ADAPT](https://arxiv.org/pdf/1606.05938#page=10) address changing participation.
The joint transfer to a recovered mailbox, durable log and ownership of in-flight endpoints is
_à surveiller dans la littérature_. The nested payload and single-owner checks compare two unresolved variants.
A restored sender snapshot can conflict with an accepted transfer. Neither option establishes locality.

## Traces, refusals and divergence

[Brookes, Hoare and Roscoe, Examples 2–4](https://www.cs.ox.ac.uk/people/bill.roscoe/publications/4.pdf#page=8)
give the one-event offers and unions used in [InitialRefusals](../proofs/Metatheory/InitialRefusals.lean).
The ten computed rows concern initial refusals only. [C4](../spec/Spec/C4/UnderlyingProcessCalculus.lean)
separates CCS restriction, scope extrusion and CSP hiding. The earlier CCS results retain their original scope.

The [finite checker](../tools/ci-controller/tests/process_refinement_test.ts) uses the models in
[the FDR2 manual, chapter 1](https://www.cs.ox.ac.uk/projects/concurrency-tools/download/fdr2manual).
It explores pairs of silent closures to exhaustion. Each implementation trace must occur in the specification.
For each stable implementation state, check its largest refusal against some stable specification state.
Downward closure covers the smaller refusals. In FD a reachable internal cycle on the specification side
allows all continuations. A new implementation divergence before that boundary fails the check.

| Specification | Implementation | Traces | Stable failures | Failures/divergences |
| --- | --- | --- | --- | --- |
| Offer either message | Commit silently to one arm | pass | fail, can refuse b | fail |
| Commit silently to one arm | Offer either message | pass | pass | pass |
| Direct a | Hidden retry loop with stable exit to a | pass | pass | fail at empty trace |
| Hidden retry loop with stable exit to a | Direct a | pass | pass | pass by saturation |

These original actor profiles have no termination event, fairness or deadlines. The tests execute a local
comparison, without invoking FDR. They do not model general K7PL mailbox selection or establish adequacy.

## Catalyst substitution

[Laneve and Victor, §2.2, Table 1 and the catalyst example](https://user.it.uu.se/~victor/tr/solos-final.pdf#page=6)
pair tuples `xx` and `yz`. The two scopes bind x and y. With z free and distinct, the least equivalence
containing x=y and x=z identifies all three. The substitution takes x and y to z and fixes every other name.
[Lean, FusionCatalyst.catalyst](../proofs/Metatheory/FusionCatalyst.lean) checks agreement in both directions,
the exact domain, avoidance of the bound names and the residual equality on any list of free occurrences.
If x is fresh for the residual, replacing y alone has the same effect there. An occurrence of x would separate
the two substitutions. This transcribes the name calculation only. Reduction modulo scope extrusion, capture
avoidance under binders, session ownership and behavioural equivalence remain separate obligations.

## Spatial boundaries

Cardelli and Gordon, *Anytime, Anywhere*, §3.2 give satisfaction for void, location and composition.
Two inert siblings and two nested locations have no reductions in isolation, yet only the latter
satisfy the specified nesting. The empty trace projection here drops spatial observations.
Levi and Sangiorgi's admission mechanism is cross-checked against the entry rule reproduced by
[Merro and Hennessy](https://profs.sci.univr.it/~merro/files/sap.pdf).
With a ready entrant and no matching co-capability, ordinary entry can proceed and safe entry cannot.
With both offers the two can proceed. A corresponding bilateral handoff would add a refusal case
and need a progress contract. The [actor contrast](../spec/Spec/C4/ActorScale.lean) leaves that choice open.

The [K7PL model](../models/K7PLMemoryCapabilities.tla) crosses an ownership boundary only.
The [lifetime profile](../models/TLA07-CapabilityLifetime.cfg) fixes the two cell sets.
At `e8207548`, the six checks accepted two separate guard mutations on copies, retaining the initial
owner (1,737 distinct states) and admitting either cell (25,353). The stale-access counter misses both.
The registered seventh check inspects enabled writes even when recording a repeated triple is idempotent.

```sh
deno test --allow-read tools/ci-controller/tests/capability_transfer_test.ts
deno run --allow-read --allow-write --allow-run=java tools/modal/capability_transfer.ts /path/to/tla2tools.jar
```

The [probe](../tools/modal/capability_transfer.ts) checks the repository jar digest.
TLC exhausts 1,737 distinct states on the unchanged transitions. Allocation and grant expose the widened
range. Adding transfer exposes the initial owner's residual right in the other mutant. On an unmutated copy,
the same path refutes the auxiliary denial of a recipient write. This witnesses availability in one state,
without fairness or eventual write. No extra registered profile or change to the expected negative controls.
The extension to mobile nested arenas, partition and recombination with in-flight aliases remains
à surveiller dans la littérature. The memory hypotheses H1 to H3 stay open.

## Silent steps and deadlines

[Root condition and Table 1](https://swt-bamberg.de/luettgen/publications/pdf/IandC2010a.pdf#page=6)
give the distinction between an empty reply under weak bisimulation and a nonempty reply at the root.
[SilentLaws](../proofs/Metatheory/SilentLaws.lean) checks T1–T3 using the existing
[closed terms](../proofs/Metatheory/SilentChoice.lean). The authors' µ-expressions are process terms.
These proofs do not cover recursion or the [fusion axioms](https://user.it.uu.se/~victor/tr/taufusion.shtml).

[SilentProjection](../proofs/Metatheory/SilentProjection.lean) gives the requested demonstration
for closed stop, prefix and binary choice. A two-output observer sees result and timeout.
It maps both elaboration and tick to τ. The edge equivalence checks both directions, including
the projected continuation. T1–T3 then hold for either internal event and arbitrary finite
continuations in this grammar. A tick leading to timeout is still distinguishable from a result.
Run `cd proofs && lake build Metatheory.SilentProjection && lake env leanchecker --fresh Metatheory.SilentProjection`.

The [finite experiment](../tools/ci-controller/tests/silent_steps_test.ts) retains edges and projects their labels.
It deletes unmatched pairs from the universal relation to a fixed point in both directions. The root test then
requires a real central edge, with silent paths on both sides. For each of two hiding policies it checks T1 on
four labels and five continuations, T2 on five continuations and T3 on four labels and 25 continuation pairs.
The continuations are stop, result, timeout, elaboration then result, and a choice between result and timeout.
All instances pass with the designated silent action. Substituting a visible tick for silence breaks each law
on a fixed witness. Adding a competing timeout also distinguishes a leading silent commitment from its erasure.

| After request | Immediate result | Weak outcome hiding only elaboration | Weak outcome hiding both |
| --- | --- | --- | --- |
| No intermediate step | yes | result | result |
| Pure internal step then result | no | result | result |
| Tick then timeout | no | visible tick before timeout | timeout |

The threshold of one tick is an original diagnostic on the [C4 labels](../spec/Spec/C4/OperationalSemantics.lean),
without a physical clock. The control loop forgets the growing journal. The [modal evaluator](../tools/modal/finite.ts)
finds an infinite silent path only under the coarser projection. Ordinary weak bisimulation then relates the loop
to inaction while the root test separates them. Neither the finite check nor the closed-term transcription licenses
erasure in K7PL. A contextual transfer covering deadlines, replay and silent divergence remains à surveiller dans la littérature.

## Four uses of rho

| Source | Mechanism | K7PL comparison |
| --- | --- | --- |
| [Niehren and Müller, p. 2](https://www.ps.uni-saarland.de/Publications/documents/NiehrenMueller_Free.pdf#page=2) | The trivial constraint instance embeds syntactically into asynchronous polyadic π using replicated inputs. | [Services](../spec/Spec/C4/UnderlyingProcessCalculus.lean) suggest a comparison. The fragment lacks a primitive single-use input. This says nothing about possible encodings. |
| [Cirstea and Kirchner, Part I](https://doi.org/10.1093/jigpal/9.3.339) | A rule forms an abstraction. Application matches modulo a theory. | The [local matcher](../spec/Spec/C4/LocalScale.lean) selects bindings. Recognising a pattern does not turn its branch into a first-class rewrite rule. |
| [Cirstea, Kirchner and Liquori](https://doi.org/10.1007/3-540-45315-6_11) | The typed family extends the lambda cube for those abstractions. | This is a direct lineage from rewriting. An automaton cost annotation supplies neither this typing nor layer termination. |
| [Meredith and Radestock](https://doi.org/10.1016/j.entcs.2005.05.016) | Quoting a process constructs a name. | Installing reactions on fresh names and transforming syntax at compile time are different operations. Neither establishes process quotation. |

The second roadmap check records a conditional exclusion. Reopen it if K7PL gives pattern rules a normative
application semantics as rewrite abstractions. Compare syntactic matching with matching modulo a theory,
including failure and multiplicity, then justify usage preservation and L3 termination. No theorem, test or
new language primitive follows from the four names. The transfer to graded CBPV remains à surveiller dans la littérature.

## Places, links and reaction labels

[Milner, chapter 5](https://doi.org/10.1017/CBO9780511626661.006) separates nesting and connectivity.
[Technical report 523, §§4–5](https://www.cl.cam.ac.uk/techreports/UCAM-CL-TR-523.pdf#page=37)
distinguishes concrete supports and their quotient. Its Theorem 56 uses a restricted category and epi redexes.
[Leifer and Milner, Fig. 2 and Definitions 1–2, 5–7](https://www.pure.ed.ac.uk/ws/portalfiles/portal/17894421/Leifer_and_Milner_2000_Deriving_Bisimulation_Congruences.pdf#page=6)
supply the relative pushout, the idem pushout, the transition rule and the bisimulation test.

The [C4 experiment](../tools/ci-controller/tests/reaction_contexts_test.ts) is an original interpretation.
Represent each leaf by its identity, role, parent A or B and one public port k or l. Each parent is a
distinct region. Moving a deadline from A to B or relinking k to l changes the local redex independently.
Project to bags of the eight role/parent/link combinations. This forgets support and order, not multiplicity.
Two results can meet the same deadline through different concrete matches giving the same abstract remainder.

The RPO below is in the projected category only. Objects are 0 and 1. Agents 0→1 and contexts 1→1 are bags.
Composition adds bags. The only other arrow is the identity on 0. All additive contexts are reactive.
Write r,t for the offers at A,k, s,u at B,k and v for a result at A,l. The rule takes r+t to the empty bag.

For agent a=r+s and redex L=r+t fix F=t+2v and D=s+2v, so a+F=L+D. A factorisation (f,d,h) requires
a+f=L+d, f+h=F and d+h=D. Every tail h is a subbag of both legs. Exhaustion gives 0, v and 2v.
The candidate (t,s,2v) has exactly one mediator k to each competitor (f,d,h). The equations
t+k=f, s+k=d and h+k=2v force k to be 2v, v and 0 respectively. Choosing the full bound instead fails.
Taking the inner square with legs t and s gives an identity tail. Its IPO label is t, its target s.

The test derives each label from the disjoint sum bound, checks the inner IPO and closes successors
before greatest bisimulation. Under r+t alone, r and r+s match, as do their derivatives 0 and s.
Adding each of 16 subbags of r+s+t+u as context preserves the comparison. Adding the rule s+u changes
the system and separates the pair. Even with one rule, r and 2r have equal first labels but different derivatives.
No transport to arbitrary bigraph matching, fresh names, journal equality or K7PL congruence follows.
A support-sensitive transfer to local joins with durable identities remains à surveiller dans la littérature.

## Membranes and local consumption

[Berry and Boudol, pp. 224–225](https://courses.grainger.illinois.edu/cs522/sp2016/TheChemicalAbstractMachine.pdf#page=8)
introduce nested solutions and the reversible airlock. [Fournet and Gonthier, §§2–3](https://www.cs.rpi.edu/courses/spring03/dci/joincalculus.pdf)
locate reactions at the definition. The following movement and permit variants are original comparisons,
not consequences of either calculus. No permission is inferred from exposure through an airlock.

The [probe](../tools/ci-controller/tests/pattern_selection_test.ts) independently enumerates pairs of molecules
R(i,k,b) and T(j,k,d) with distinct identities and equal key. Both truth values have one accepting clause.
A reaction consumes both occurrences. In two sealed solutions the eligible pairs are the union of each
solution's matches. The local matcher scans every ordered pair once per clause at each permitted receiver.
One move counts one occurrence whose site changes. The counts omit transport latency, validation and commit.

| Layout from A holding results 2 and 1, B holding deadline 3 | Moves | Receivers | Pairs | Predicate calls |
| --- | ---: | --- | --- | ---: |
| Single flat chemical solution for comparison | — | No permit test | 2/3 and 1/3 | No scan specified |
| Sealed | 0 | A and B | None | 10 |
| Deadline to A | 1 | A and B | Both | 18 |
| Result 1 to B | 1 | A and B | 1/3 | 10 |
| Both results to B | 2 | A and B | Both | 18 |
| Deadline to A | 1 | B only | None | 0 |

All 256 combinations of binary keys, placements and result payloads at fixed deadline payload agree
between the per-solution chemistry and the two local scans. The probe also denies an unauthorised move,
a duplicate transfer and a repeated transfer to the same site. No interleaving, recovery or delegated
endpoint is modelled. A transfer of atomic local consumption across failure remains à surveiller dans la littérature.

## Actor reception and replay

[Actor scale](../spec/Spec/C4/ActorScale.lean) maps Agha et al. §3.2.1 to a single public address, local
state, pending messages and an external reply address. The identification of transit with deposit is
a profile assumption. Their fairness on configurations does not schedule guarded K7PL joins.
The scope of links, monitors and supervision follows the three cited OTP entries only for comparison.
A selective receive can skip messages. See the [join comparison](../spec/Spec/C4/SystemScale.lean)
for a guard needing two messages. The two unary clauses here cover all admitted tags.

Thati, Ziaei and Agha, §2 of the authors' version of *A Theory of May Testing for Actors*,
supply the name discipline and asynchronous conditional. The following instance is original.
No derivation of their typing judgement or transfer of their testing equivalence is claimed.
A fresh input identity comes from the environment. The test renames identities by position.
There is one receiver, no address extrusion and no competing input at the reply address.

[Probe](../tools/ci-controller/tests/actor_encoding_test.ts) compares all words of length zero through four
over write and read, and every removal order. At each prefix it compares enabled identities, pending
arguments, state and the multiset of available replies after communication and local choice.
It does not compare the order of delivery. Duplicated input permits a stale reply, a missing continuation
strands the next message and channel aliasing permits self-consumption outside the typed profile.
An ordered mailbox rules out reading the initial value after an earlier pending write.
The unbounded starvation path in C4 is a separate argument, outside this finite execution.

For write 0, read 1 and write 2, the two orders 012 and 210 produce replies carrying 0 and 2.
At each cut, independent reconstruction from the last preceding write and the residual batch
agrees with sequential execution. Restart without the prefix restores already consumed occurrences.
The observer reconstructs replies for comparison only. No external send is replayed.
Atomic logging, duplication after a crash, equivalence of complete journals, general simulation,
full abstraction and preservation of fairness remain open.

## Freshness and use

[Expansion](../spec/Spec/C5/SpecialisedNotations.lean) distinguishes finding a representative from
producing an equivariant result. Pitts (2013) supplies the nominal setting. Urban, Berghofer and
Kaliszyk's *Nominal 2* provides infrastructure for induction modulo alpha-equivalence. Pitts (2023),
example 2.11, treats locally nameless lambda terms. His opening and closing operations motivate
the comparison. Its sequential resource check is an original profile, not a result of these sources.

[LocalNames](../proofs/Metatheory/LocalNames.lean) specialises Pitts (2023), Example 2.11 and
Corollaries 2.5 and 2.8, to the four constructors of equation (9). The structural predicates
follow Propositions 4.2 and 4.3. The Lean proofs are direct inductions over arbitrary terms.
For `close_open`, the atom must be fresh. A free occurrence of that atom alone breaks the equality.
For `open_close`, each index must be below the local depth bound. The index at the bound alone
breaks the equality. Both equalities can hold for two uses of the same bound index.
Neither asserts that the syntax is a typed expansion or that the resource is consumed once.

[Probe](../tools/ci-controller/tests/nominal_scope_test.ts) compares a named binder with one index and
free atoms. It substitutes a free occurrence under that binder, tries two fresh representatives
and checks independence after closing. A transposition can move the selected representative
while preserving the closed result up to renaming. Blind replacement can capture. Counting the
support alone cannot distinguish zero, one and two bound uses.
[Scope transport](../tools/ci-controller/tests/scope_transport_test.ts) separately exercises nested indices.

[De Groote and Tourneur](https://eptcs.org/paper.cgi?LFSA2026.5.pdf), Figure 4 and Lemmas 4–5,
pass the residual context of the function to the argument. [LinearNames](../proofs/Metatheory/LinearNames.lean)
represents unavailable slots by none. Each surviving slot retains its type. For every index, the
number of occurrences plus residual availability equals initial availability. Proposition 3 uses
this equality at index zero to check every abstraction. The extra initial-segment condition of
Definition 6 is distinct from this binder property.

For the required demonstration take a body checked with one available input and none remaining.
Opening with a fresh atom introduces exactly one occurrence, leaves no dangling index and closes
back to the identical body. Under a further binder the function sits at index one and the argument
at zero. Reusing the same index on both sides is impossible. The opening check combines the
published results on the common syntax. It is a local representation check, not an attributed
result about graded substitution. The atom stands for a constant on the opened side.
Run `cd proofs && lake build Metatheory.LinearNames && lake env leanchecker --fresh Metatheory.LinearNames`.

[Wood and Atkey](https://bentnib.org/linear-metatheory.html) transport resource annotations
through traversals using semiring matrices. This gives a route for the usage part of the problem.
[Graded substitution](../proofs/Metatheory/GradedSubstitution.lean) assumes names chosen apart.
Neither step identifies the nominal quotient with scoped K7PL syntax. The missing proof must relate opening, closing and substitution to the
typed syntax under nested binders and preserve the usage of each free and bound resource per branch.
This transfer to K7PL must also handle sort-changing transfers and extrusion.
Track the graded, many-sorted correspondence as *à surveiller dans la littérature* beyond the cited results.

## Unfolding a join

[Resource reading](../spec/Spec/C1/GerminalAxiomatics.lean) and [sort rule](../spec/Spec/C4/MetalanguageSortSystem.lean)
separate a tensor, a joint firing and the typing checks. Nielsen, Plotkin and Winskel (1981) relate
occurrence nets and event structures. Esparza, Römer and Vogler (1996), §2.4, give the projection
from a cut to a marking. The following finite instance is original. It uses no prefix algorithm.

[System profile](../spec/Spec/C4/SystemScale.lean) and [executable comparison](../tools/ci-controller/tests/join_unfolding_test.ts)
use one source token per deposit. Each result can match the same single deadline.
A collector specific to each possible winner requires the common acknowledgement and every other result.
Only the matching collector can fire because the winning result cannot be deposited again.
The unfolding has one event per deposit, one per possible join and one per compatible collection.
Joins conflict over the deadline. The conflict extends to their causal successors.
Configurations grow by enabled events. The test compares all projected cuts and labelled edges
to independent forward firing, checks one-safety after each firing and retains both final pasts.

For two results expect 13 markings, 14 configurations and 7 events.
For n from 2 to 6 the common nonfinal count is 2^(n+1) + n·2^(n−1).
Add one final marking versus n final configurations. The 3n+1 events require quadratic collector incidence.
Enumerating configurations retains exponential output cost. This is a count for this family,
not a complexity bound for general reachability or a distributed implementation.
[CausalHistory](../proofs/Metatheory/CausalHistory.lean) records explicit parents but does not infer conflict.
No transfer to dynamic addresses, scheduling, recovery or the full K7PL transition system is proved.

## Deadline and rate

[Time and TCTL](../spec/Spec/C6/VerificationAndTestStrategies.lean) uses Nicollin and Sifakis's
TeCCS/TiCCS naming convention for Moller and Tofts and Wang Yi. The bare acronym is ambiguous.
Compare which actions can prevent delay separately from the time domain. Alur, Courcoubetis and Dill
(1993), §3, supply the bounded modalities. [PEPA](../spec/Spec/C4/SystemScale.lean) uses Hillston's
sequential prefix. The two profiles below are original. Neither changes the K7PL type modalities.

[Service probe](../tools/ci-controller/tests/timed_service_test.ts) checks one request, two phases,
one reset clock, no external blocking and time-divergent paths. The accepting location is persistent.
All residence times in each closed interval are possible independently. Adding the intervals is exact
for this chain and requires no sampling of real time. At 4 the universal non-strict test passes for
[1,2] followed by [1,2]. The strict test fails. For [1,2] followed by [1,3], a finish at 5 refutes
the universal deadline. The existential deadline still holds. An unbounded wait also defeats it
under universal quantification. This is a specialised check, not a general TCTL verifier.

For PEPA, stop the cyclic model at the first service. Compare the analytic survival probability
with forward integration of the transient equations at rates 0.5, 1 and 2. At rate 1 the mean
is 2 and the probability of missing 4 is about 0.0916. The numerical tolerance tests agreement
only. A deployment needs measured rates, a fit check, queueing assumptions and an independent
argument for hard bounds, including scheduling and logging. No runtime guarantee is inferred.

## Transition groups and election

[System scale](../spec/Spec/C4/SystemScale.lean) keeps probabilistic liveness separate from pathwise safety.
Read the [authors' report](https://www.lix.polytechnique.fr/Labo/Catuscia.Palamidessi/papers/Prob_asy_pi/report.pdf)
alongside [the long version](https://arxiv.org/abs/cs/0109002). Sections 2–4, Table 2, Example 2,
Table 3, Proposition 3 and the election theorem supply the scheduler, rules, protocol and claimed tail bound.
A scheduler chooses an enabled group after observing a finite prefix. It cannot refuse all steps,
predict a draw or choose the outcome inside a group. No fairness assumption is added.
A geometric limit would exclude infinite draws if the bound held. A stalled announcement is a separate issue.

[Finite probe](../tools/ci-controller/tests/election_groups_test.ts) abstracts parallel outputs as pending
tokens, folds recursion and boolean tests, and observes output readiness. It keeps both blind draws,
distinguishes commitment from taking an offer and restores the offer on retry. One notice goes to
the first channel taken. The extra notice is an original alternative. For 0 < ε < 1 only the positive
supports matter. The mixed group keeps both the second take and retry. The extra retry group
comes from passing the local alternatives through PAR without COM, then filtering the private
input by RES and normalising as in Example 2. This reading needs independent validation for Table 3.

| Groups at an available second offer | Notice channels | Winner almost surely for all policies | Both ready almost surely for all policies |
|---|---|---|---|
| Mixed and isolated retry | First | No | No |
| Mixed and isolated retry | Both | No | No |
| Mixed only | First | Yes | No |
| Mixed only | Both | Yes | Yes, one notice left |

The permissive model has a scheduler that returns to the start in three steps for either blind outcome.
After two such cycles a third draw is certain, whereas the reported bound at n = 3 is strictly below one.
Under the mixed-only profile a winner can precede its peer's first draw. The latter can miss the notice.
All four graphs exclude two winners. This does not establish a correspondence with all process terms.

[Parker, Lecture 13](https://www.prismmodelchecker.org/lectures/pmc/13-mdp%20reachability.pdf),
slides 6–7, gives the minimum-zero computation and uniqueness of the reachability equations.
Explore every reachable state. Totalise deadlocks by a self-loop. Grow the target set by states
where every group has some positive successor already in the set. Outside the fixed point
a scheduler can stay outside forever. If every reachable state belongs, the constant one vector
solves the unique minimum equations. Otherwise a finite positive path reaches a zero state.
Both goals persist, so this path has not visited the goal. The check is qualitative, without simulation.

Keep the general claim open. Validate group derivability, decision visibility and agreement against
the full semantics. Search for a formal reconciliation of Example 2 and the election proof,
and a linear notification protocol without leftover messages (*à surveiller dans la littérature*).
No scheduler, delivery discipline or change to the safety core is selected.

### Almost-sure election without scheduler fairness

For the requested contrast, take the published [asynchronous PRISM model](https://www.prismmodelchecker.org/casestudies/asynchronous_leader/)
of an Itai–Rodeh variant, process 1 and cyclic renamings. An active participant draws a fair bit.
Receiving a one while holding zero makes it a relay. Counter messages distinguish a sole survivor.
The source discusses fair adversaries. The following independent [finite check](../tools/ci-controller/tests/asynchronous_election_test.ts)
retains all enabled groups in its transition graph, without a fairness filter. Each scheduler
must choose an enabled group after each finite history. Randomising that choice is allowed. The
scheduler cannot see the next coin, suppress an outcome or add idle moves. This is a different
protocol from Table 3 above. The unresolved group and notification questions there remain required.

Run `deno test tools/ci-controller/tests/asynchronous_election_test.ts`. Explore to saturation,
synchronising each sender with its receiver from the same prestate. State and transition counts
match the published table. Matching counts alone cannot certify equivalence of implementations.

| Ring size | Reachable states | Transitions | Leader states | Maximum rank R |
|---|---:|---:|---:|---:|
| 3 | 364 | 654 | 3 | 23 |
| 4 | 3172 | 7144 | 4 | 32 |
| 5 | 27299 | 74365 | 5 | 50 |

Check uniqueness on every state, closure of the goal and absence of deadlocks. Starting at the
goal, apply [Parker's minimum reachability predecessor](https://www.prismmodelchecker.org/lectures/pmc/13-mdp%20reachability.pdf#page=6).
Check the resulting certificate locally. At each positive rank every group has a lower successor.
All groups are deterministic or fair binary draws. Conditional on any unfinished history, the
probability of descending at each step until success within R steps is at least 2^(-R).
By conditioning again after each block, failure after k blocks has probability at most
(1 − 2^(-R))^k, which tends to zero. This argument needs no independence between scheduler choices.
It covers unbounded time on each enumerated graph, without asserting a bound uniform in ring size.

For a pathwise counterexample, repeatedly draw only zeros and transmit preferences then counters
in cyclic order. The test checks a complete cycle back to the initial state without a leader.
Adding a scheduler-controlled idle loop at the start also defeats the probabilistic result.
The proof of the bound is analytical. The finite certificates are checked in TypeScript.
Neither the probability nor the reference model establishes a safety or liveness property of K7PL.

## Reading shared notation

Resolve the notation at its use site before comparing two results.

| Where | Distinguishing question |
|---|---|
| [μ and Π](../spec/Spec/C1/GerminalAxiomatics.lean) | Does μ form an initial algebra, bind a modal variable, capture a continuation or bind protocol recursion? In a machine configuration it denotes arena state. Π forms a dependent product. π names a process calculus. |
| [Substitution](../spec/Spec/C5/SpecialisedNotations.lean) | Does σ substitute terms, Σ form a dependent sum or ς bind a method receiver? |
| [Patterns](../spec/Spec/C5/UniversalSExpressions.lean) | Which payload matches? Which messages must coexist? Which whole value does `@` retain? A capture grants no second use. |
| [CSP and divergence](../spec/Spec/C4/ActorScale.lean) | CSP here denotes communicating processes, not constraint satisfaction. Which events become internal? An infinite λ reduction alone does not answer that question. |
| [Restriction and hiding](../spec/Spec/C4/UnderlyingProcessCalculus.lean) | Can an isolated action proceed? CCS restriction blocks it but permits synchronisation. π binds a private name whose scope may extend. CSP hiding internalises a permitted event. |
| [Boundaries](../spec/Spec/C4/ActorScale.lean) | Does the boundary contain processes (mobile ambient), delimit allocations (arena) or concern rights available without transfer (ambient authority)? |
| [Rates](../spec/Spec/C4/SystemScale.lean) and [time bounds](../spec/Spec/C6/VerificationAndTestStrategies.lean) | A PEPA rate has units of inverse time. A duration bounds elapsed time. The reciprocal of an exponential rate gives a mean, never a deadline. |
| [Coordination](../spec/Spec/C4/SystemScale.lean) | Does a choreography describe interactions or an orchestrator direct them? Projecting a global type, a choreography or an execution yields a local type, participant code or visible events respectively. |

## Name fusion

[Parrow and Victor](https://user.it.uu.se/~victor/tr/fusion.shtml) separate symmetric communication from
binding. The [catalyst substitution](#catalyst-substitution) records the propagation through a residual.
[Victor](https://user.it.uu.se/~victor/tr/symhyper.shtml) distinguishes strong and weak hyperequivalence.
The following examples are K7PL comparisons. They test one necessary strong condition and the name index
of the [session relation](../spec/Spec/C4/MetalanguageSortSystem.lean), without implementing a bisimulation solver.

[The finite probe](../tools/ci-controller/tests/name_fusion_test.ts) compares inaction with
`(u)([a=b]u z | [a=b]output(u,z))`. Both offers use the same guard. The subject u stays private and
fresh outside the substitution domain and range. Equal payloads induce the identity substitution in
[Laneve and Victor, §2.2](https://user.it.uu.se/~victor/tr/solos-final.pdf#page=6).
Of 27 endomaps of a,b,z, nine enable a private step, including the map taking a to b alone.
None of the six permutations do. Inaction cannot match that step. This single witness refutes strong
closure for this pair. It says nothing about a weak match or equivalence of K7PL terms.

Starting from three corresponding pairs, the test independently enumerates the maps on each side.
It counts distinct pairs and both images, then compares this result with equality of the two induced
partitions. Exactly 153 of 729 pairs induce bijections on images. A one-sided collapse fails.
A common collapse can retain the reaction test yet confuse link and ambient time at one level,
or accumulate two unit demands against one linear permission. One demand in the same class removes
only that arithmetic objection. These examples do not assert that a K7PL program can create the aliases.

Keeping fresh pairs excludes collisions. Admitting quotient worlds would require a replacement for
monotone world extension and a proof about scope, sort, exclusive use, continuations and journal equality.
A transfer preserving all five under the K7PL observation policy remains à surveiller dans la littérature.

## Expansion order and demand

[C5 Expand](../spec/Spec/C5/WhatAMacroDeclares.lean) lists argument occurrences in order but
prefixes them with all non-argument effects. The [finite comparison](../tools/ci-controller/tests/expansion_order_test.ts)
checks 1,365 templates of length zero through five over two distinct body events and two argument slots.
Each slot emits its own distinct event in a free monoid. The two words agree exactly when no body event
follows a slot. Unit costs always agree. This criterion does not extend to commuting observations.
An upper bound in a different order requires an actual inequality in that order.

* Retain a body prefix and justify each swap, or restrict admitted templates. The target equation is unchanged.
* Retain the segments at occurrence positions and expose their order per path. This needs a richer interface.
* Two exclusive paths with one use each have maximum one but total syntax count two.
  Two sequential uses have demand two. Scaling each occurrence by the full grade two charges four.
* For zero, one and two demands, evaluation per use emits zero, one and two events respectively.
  Eager evaluation emits one even on discard. Sharing emits none on discard and one on either positive demand.
  These experiments assume an argument returning the same value and isolate effects of evaluating it.
  Reusing a returned linear value is a separate typing obligation.

No K7PL rule, evidence level or evaluation policy changes. Relate the tests to actual admission,
noncommutative sequencing and partial consumption before using Expand for replay.

## Scope transport and strong normalisation

[C5](../spec/Spec/C5/SpecialisedNotations.lean) targets hygiene by construction.
The [Lean transcription](../proofs/Metatheory/Metasubstitution.lean) separates formal parameters and variables.
Under one binder the image of Fin.succ excludes zero. The open template retains x at index one.
Another in-scope function can choose zero and capture x. Scope alone does not force the intended injection.

[Independent finite checks](../tools/ci-controller/tests/scope_transport_test.ts) distinguish these contracts.

| Question | Comparison | Consequence |
| --- | --- | --- |
| Can a template mention the caller? | Fix an assignment closed in object variables, or transport an open assignment along the substitution. | The former restricts expansion. The latter requires lifting past every parameter. |
| Is the displayed equation automatic? | X has no parameters. Assign x and exchange x and y. Instantiating first gives y, keeping the image fixed gives x. | No binder is touched. Specify the action on the global context before claiming interchange. |
| Does hygiene preserve linear use? | A permutation keeps two demands separate. A non-injective renaming can merge them. | Recheck contraction and effect order after transport. Watch for a graded second-order interchange law with partial budgets in the literature. |
| How does a traversal finish? | Direct recursion descends to children. A stack or queue of pending renamings removes exactly one node from the sum of input subtree sizes per step. | Each pending job represents its unprocessed subtree at the current depth. Only its children become jobs. No copying, recursive macro calls or composition of substitutions. |

Tests generate all trees of depth at most two with pairs, binders, a hole and two initial variables.
They check both orders against direct traversal for all four index maps on those variables.
The rank argument concerns those traversal rules on finite trees. It does not show strong normalisation of expansion.

[Abadi et al.](https://doi.org/10.1017/S0956796800000186) make substitutions explicit.
[Melliès](https://link.springer.com/chapter/10.1007/BFb0014062) refutes unrestricted transfer to λσ
even from simply typed terms. [ExplicitLoop](../proofs/Metatheory/ExplicitLoop.lean) reconstructs the
witness using [Schack-Nielsen and Schürmann, Figure 1 and the counterexample](https://researcher.itu.dk/ws/files/108313418/ITU2011150pdf.pdf).
The initial annotated term has type base → base. The existing reducibility proof establishes strong
normalisation under ordinary β. Translation erases annotations and changes zero-based indices to
one-based ones. Under the outer binder a β-step creates a suspended redex. Propagating the closure
first and delaying cancellation of the shift embeds the next redex inside the substitution.
Induction on the previous delays proves that this can be repeated after any finite number of stages.
Accessibility for the explicit reduction would contradict this progress invariant. Only the contextual
rules needed to witness the failure are included. No bound on reduction length is used.
[Scope check](../proofs/Metatheory/ExplicitScope.lean). Does checking every intermediate scope remove
the witness? A substitution from n to m supplies n images in m variables. Shift maps n to n+1.
All twelve reduction rules above preserve the indices, including composition under a closure.
The erased term is closed. If the closed subtype admitted an accessibility proof at that term,
each successor could be lifted back to the subtype by preservation, proving accessibility of
the original witness. This contradicts `fails_preservation`. Thus even checking closedness after
every step leaves the failure intact. This refutes the proposed explanation by scope alone.
K7PL would need its own termination argument for expansion.

Run `cd proofs && lake build Metatheory.ExplicitScope && lake env leanchecker --fresh Metatheory.ExplicitScope`
with Lean 4.34.0. Expect no axioms for `step_scoped` or `source_closed`, and exactly
`propext` and `Quot.sound` for `closed_failure`.

[Kesner, Theorem 3.6](https://arxiv.org/pdf/0905.2539#page=8) proves preservation for λex on pure λ inputs.
Neither reduction system is specified as K7PL's. A future explicit calculus must identify the rules and prove
simulation, confluence and preservation separately. No decision between representations is implied.

## Graded resumptions and control

[C1](../spec/Spec/C1/GerminalAxiomatics.lean) keeps the exclusion of multiple resumptions of one capture.
Parigot binds a continuation name. In [Curien and Herbelin](https://pauillac.inria.fr/~herbelin/publis/icfp-CuHer00-duality%2Berrata.pdf)
the command ⟨μβ.c | μ̃x.d⟩ reduces to c with the context substituted for β or to d with the term substituted for x.
If neither binder occurs and c and d differ, the two priorities select c and d respectively.
Choosing the term first (value) or the context first (name) does not count uses.
[Biernacka, Biernacki and Danvy, §4](https://arxiv.org/pdf/cs/0508048#page=11) capture the inner continuation.
The outer continuation survives. The successor example extends their arithmetic with addition.
None of these particular rules assigns a residual natural number to an alias of the capture.
This is a statement about the cited presentations, not an impossibility of encoding a counter.

The [sequential handler](../tools/ci-controller/tests/graded_resumption_test.ts) is an original comparison.
Given a trusted capture classification and grade n, every alias shares q initially equal to n.
A refused request runs no code. Each admitted request first debits one, even on failure or reentry.
Thus after j admitted requests q = n − j, including requests still in progress. At zero no next call enters.
This argument assumes one sequential counter, no copying of its state and no restart.
The handler reports completion separately from rejection of an extra call. It closes the capture on exit.
Tests range over n = 0 through 8 and zero through n + 2 attempts per grade and policy.

| Choice | Observable difference | Cost or missing condition |
| --- | --- | --- |
| Upper vs exact | One call at grade two completes only under the upper bound. Both refuse a third call. | Exact use detects abandonment on exit. Detection cannot recover an abandoned linear resource. |
| One vs repeated capture use | Two invocations of successor yield 3 and 4. Grade one rejects the second. | Reuse requires a duplicable environment. Two fresh linear captures need separate supplies. |
| Shared vs fresh cell | Increments produce 1,2 vs 1,1. | The shared example deliberately bypasses the restriction. Prove persistence or separate ownership. |
| Spend before entry vs refund on failure | A failed call can already have emitted a write. Reentry sees zero at grade one. | Retrying after a refund needs rollback or duplicate suppression. Spending alone may lose progress. |
| Restart with a fresh capture | Attempts 7,7,8 carry the same payload. Append logs three writes, payload filtering one, stable keys two. | Losing the key table restores the duplicate. Atomic recording and key identity across crashes remain assumptions. |

[De Vilhena and Pottier, §§1, 8](https://cambium.inria.fr/~fpottier/publis/de-vilhena-pottier-sleh.pdf)
give the mutable-cell obstruction and discuss restricting the frame.
[Tang et al.](https://doi.org/10.1145/3632896) constrain control flow by captured resources.
[Birrell and Nelson](https://csis.pace.edu/~marchese/CS865/Papers/p39-birrell.pdf) use call identifiers for duplicates.
The restart experiment does not transfer their protocol to K7PL.
Track the joint rule for residual use, partial budget transport and durable trace equality in the literature.
Prove preservation under substitution, parallel aliases and failure before any language extension.
The experiment neither types a K7PL handler nor grants a second use through the block multiplier of Sc.

## Linear channels as functions

[Jacobs, §4](https://julesjacobs.com/pdf/lambdabar.pdf#page=9) gives local abbreviations.
[C3](../spec/Spec/C3/ValueConstraints.lean) instantiates them at `!1.(End ⊕ !1.End)`.
This worked example is a K7PL comparison. Write `E = 1 ⊸ 1` and `R = 1 ⊸ (E × 1)`.
The receiver after the first message has type `O = 1 ⊸ (E + R)`.
The sender has type `(O × 1) ⊸ 1` before the first send and `(E + R) ⊸ 1` afterwards.

- Sender on c, left path: `close(tellL(send(c,())))`.
- Sender on c, right path: `close(send(tellR(send(c,())),()))`.
- Receiver on p: `let (k,()) = receive(p) in match ask(k) with inL(e) ⇒ close(e) | inR(r) ⇒ let (e,()) = receive(r) in close(e)`.
- Connect the sender abstraction to the receiver by `p = forkGV(sender)`.
  The fork rule reverses its input barrier. Send consumes c and passes the peer's fresh continuation
  alongside the payload. Selection uses another messenger with exactly one injection.
  Receive, ask and close each apply their endpoint to unit. No branch copies the original endpoint.

[Lean](../proofs/Metatheory/SessionMacros.lean) uses named contexts with exchange and disjoint concatenation.
Send is open on its two inputs. The choice terms are closed. The simultaneous encoding swaps under duality.
The typing proofs are local. The [executable instance](../tools/ci-controller/tests/linear_session_test.ts)
uses paired single-use functions, with separate runs for both labels. The right branch requires one more
barrier pair. Both runs close both ends, consume every port and reject reuse of the first sender.

[Caires and Pfenning, Figs. 1–2](https://www.cs.cmu.edu/~fp/papers/concur10.pdf#page=5)
give the separate synchronous derivation in [C4](../spec/Spec/C4/UnderlyingProcessCalculus.lean).
For `1 ⊗ (1 ⊕ (1 ⊗ 1))` apply 1R twice then tensor right for the inner send,
or 1R alone for the short branch. Choose by sum right, then tensor right with a fresh unit channel.
The client starts from 1R for z, adds terminal channels by 1L and eliminates the inner tensor
on the long path. Sum left and outer tensor left leave just x. Cut removes x.
The bound output synchronises with the input, then the label selects exactly one branch.
On the right the last bound output meets one more input. No live prefix remains.
A terminal channel in this derivation is distinct from a GV unit payload and from a K7PL close event.

This covers a worked example at grade one, not a derivation in the effective kernel.
No local proof implies simulation, session preservation, locality with delegation, fairness or
equality of journals. K7PL must also connect the two closure contracts and the two asynchronous steps.

## Graded substitution and modes

[Girard's translation as studied by Hasegawa](https://www.kurims.kyoto-u.ac.jp/~hassei/papers/girard.pdf)
explains C2's arrow. Full completeness at translated simple types does not reflect contextual equivalence
for K7PL processes. [Toninho and Yoshida](https://mrg.cs.ox.ac.uk/publications/interconnectability-of-session-based-logical-processes/main.pdf)
compare session networks in C4. C5 must separately justify every contraction introduced by macro expansion.

[Structural coeffects](https://tomasp.net/academic/papers/structural/) index requirements by variable.
C3 follows Ghica and Smith for scalar application. GrMini locates scaling at promotion instead.
In the Lean transcription, zero entries are implicit, graded variable introduction includes dereliction,
and promotion excludes every linear assumption. Even an occurrence hidden under a zero multiplier
can be captured, so freshness checks free syntax as well as counts. No renaming algorithm, approximation,
patterns beyond a single box binder, or operational preservation is claimed.

[Hanukaev and Eades](https://arxiv.org/pdf/2605.17112), Definitions 2.3, 2.5 and 2.10, Example 2.8,
allow distinct carriers. The [fixed-carrier instance](../src/K7pl/StructuralModes.lean)
and its [proofs](../proofs/Grades/StructuralModes.lean) compare permissions at the identity.
Only bottom and top ideals are needed here. A general left ideal would need right absorption too.
Weakening is constant for these instances. Rel remains a candidate. Exchange is independent.

[Finite controls](../tools/ci-controller/tests/graded_contexts_test.ts) use one common graded name at type A.
GrMini adds 1 to a promoted 2 × 3. C3 App agrees at zero time on compatible usage contexts.
At cost 4 the usage stays 7 but a right budget of 5 falls to 1 before addition and 3 blocks passage.
This component has no counterpart in the selected GrMini rules. In a lexical Unr region two unit demands
can contract, in Lin or Aff they cannot. The same graded entry in GrMini has no lexical switch.
Neither a change of mode nor a permutation of hypotheses exchanges the actions of a session.
Memory ownership still requires separate capabilities. The proposed ordered zone is a contrast only.
The factorisation through usage, temporal transport and addition still needs a proof on its partial domain.
Watch for a substitution result combining both graded promotion and partial budget transport.

## Suspension, demand and sharing

[Levy, §5.2, (9)–(10)](https://pblevy.github.io/papers/ctcs02journal.pdf) gives the two isomorphisms
`D_X(F A,B) ≅ O_(X×A) B ≅ C(X×A,U B)`. Here D denotes stacks, O computations and C values.
Unit at A is `x ↦ thunk(return x)` and counit at B is the stack `let t ← [ ] in force t`.
The target equations are `ε_(FA) ∘ Fη_A = id_(FA)` and `Uε_B ∘ η_(UB) = id_(UB)`.
C4 reduces force after thunk and let after return. That does not supply reindexing,
naturality, η or the two triangles for graded contexts. In particular X × A cannot silently
grant contraction. [Torczon et al., §5, Theorem 5.7](https://cassiatorczon.github.io/Archivos/OOPSLA2024_CBPV.pdf)
compare two semantics. Their grade on a returned result is not C3's effect index.
The C3 Let rule consumes its bound result once. An unused result alone cannot erase an effectful Let.

[Matrix and controls](../tools/ci-controller/tests/cbpv_capture_test.ts). Form `s = thunk(return x)`
by Var, Ret and Th at demand 1 in every row. For the usage calculation take a client with parameter
`z` instantiated by s. Compare `return ()`, `force z` and
`let a ← force z in let b ← force z in return (a,b)`. Each returned name is used once.
Apply the client's demand to the single captured entry by App, with neutral effects.
This tests usage eligibility, keeping the other grade coordinates and well-formedness premises fixed.

| Captured usage | No demand | One force | Two forces without sharing |
| --- | --- | --- | --- |
| Lin [1,1] | reject weakening | admit | reject contraction |
| Aff [0,1] | admit | admit | reject contraction |
| Unr [0,ω] | admit | admit | admit |

[McDermott and Mycroft, Fig. 3](https://www.cl.cam.ac.uk/~dm606/extended-call-by-push-value.pdf)
give a separate need binder. Replacing later demands by a return after the first evaluation
leaves two accesses to the same result. A cache alone cannot license a second linear access.
Watch for a transfer combining sharing, affine results and durable replay. L2 still needs a cell
semantics, a resource invariant and productivity under its own scheduling assumptions.

In [Pédrot and Tabareau, Definitions 5–7](https://doi.org/10.1145/3371126), compatibility
quantifies over functions for thunkability and over computations for linearity.
In the ordered writer experiment, t emits a and returns 1. The left side runs t once, the
right side emits a once per force. Even at demand one, emitting b in the client before forcing
changes ab to ba. This separates traces in the experiment only. A writer log does not produce
the boolean discriminator required by Definition 3. Checking consistency still requires a proof
for K7PL conversion, substitution and dependent elimination.

## Lambda observations and evaluation order

[C1](../spec/Spec/C1/GerminalAxiomatics.lean) compares three source relations. The
[experiments](../tools/ci-controller/tests/lambda_observations_test.ts) use indices, head reduction
and weak left-to-right call by value. For the selected divergent terms, the deterministic evaluator
returns to the same term. A search bound raises an error and never certifies divergence.

* [Sangiorgi and Xu, Definition 2.1](https://lmcs.episciences.org/4785) compares trees at every
  depth up to bound names. The experiment computes only finite trees of finite order.
* [Lassen, LICS 2005](https://lics.siglog.org/2005/Lassen-EagerNormalFormBisi.html) introduces
  eager normal-form bisimulation. The conference record supplies pages and venue and lists no DOI.
  [Durier, Hirschkoff and Sangiorgi, Definition 3](https://arxiv.org/pdf/2202.03187v1#page=6)
  supplies the clauses used here. The tests expose the first distinguishing clause or a pair
  of loops. They do not decide bisimilarity. Theorem 43 uses an η extension and internal π.

| Pair with I = λu.u and Ω = (λx.x x)(λx.x x) | Böhm | Lévy–Longo | Eager, without η |
| --- | --- | --- | --- |
| Ω and λx.Ω | Equal | Different orders | Loop versus value |
| (λz.I) Ω and I | Equal | Equal | Loop versus value |
| (λz.I) Ω and Ω | Different | Different | Both diverge |
| λf.(λz.I)(f I) and λf.I | Equal | Equal | Open call versus value under the binder |

Only the last pair is simply typed. A free function at the head of an open body is observable by
the eager relation. Closing that example with the identity yields the same value on both sides.
None of the four rows establishes the contextual theory of K7PL.

The proposed L3 observer replaces mere convergence in Definition 2 with the resulting tag at a
binary sum of units, holding type, budget and pure closing context fixed. This is a K7PL choice
under study. Applying identity and tag exchange to the right injection separates them. C3 assigns
one use to the scrutinee and one use to the payload in each branch. The effect is neutral.
With identity branches the case expression agrees on both tags with direct return but takes one
extra elimination. Step count is distinct from a resource grade. This experiment executes the
two closed inputs only. The C3 derivations and general transfer through erasure remain to be checked
in Lean, including products and sums. A scope index alone gives no normalisation argument for
explicit substitutions or macro expansion.

## Polymorphism, grades and observations

[Girard, §11.1](https://www.paultaylor.eu/stable/Proofs%2BTypes.html) quantifies over types.
[C3](../spec/Spec/C3/TypingRules.lean) quantifies over a computation body, carries its effect
and uses a type variable fresh for the context. The simple arrow proofs do not cover Gen or Inst.
[Reynolds, §§3 and 8](https://www.cs.cmu.edu/~crary/819-f09/Reynolds83.pdf) supplies the
relational interpretation. His §8 discusses limits of the set interpretation of polymorphism.
No set model of impredicative System F or graded abstraction theorem is assumed here.

The [tests](../tools/ci-controller/tests/parametric_observations_test.ts) separate three claims.

* For the diagonal, related inputs yield pointwise related pairs. All 16 relations between two
  two-element sets are exercised. Substituting a constant component fails on some related inputs.
  The two occurrences still demand two units. Neither the relation nor a resource budget entails
  the other. The full grade product and admissibility remain to check.
* When both copies remain hidden, releasing one component can reveal the original bit.
  Comparing the copies gives a constant only on the diagonal. This example does not license a
  Boolean comparison at arbitrary type or a declassification rule. On two Boolean inputs precisely
  the two constant truth tables meet the hidden-input, public-output premise.
* A round-robin policy need not read secrets to expose a delay. A single silent step changes
  the public word from ab to ba with a second branch. Both branches keep their separate results.
  No K7PL typing derivation or actual timing channel is inferred from this schedule.

[Zdancewic and Myers, §§2.3–2.4](https://www.cs.cornell.edu/andru/papers/csfw03.pdf#page=4)
compare pairs of low-equivalent initial memories, one location at a time, allowing repeated
values and prefixes. The prefix comparison is not transitive. The experiment adapts their
observation to two distinct resources. [C2](../spec/Spec/C2/RefinementSystem.lean) keeps equality
of the ordered public journal as a separate goal. For independent writes, both linearisations have
the same causal order and final flags. Their first durable prefixes restore different flags.
Adding one edge removes one schedule. The proof must justify any such edge in the source semantics,
relate the allowed orders to recorded commitments and prove replay at each prefix and at completion.
The same-input conjecture does not by itself quantify over changes to secrets.

Metadata follow [Reynolds's publication list, item 15](https://www.cs.cmu.edu/~jcr/shortvita.pdf)
and [Myers's CSFW record](https://www.cs.cornell.edu/andru/pubs.html). Neither entry supplies a DOI.

## Five observations in C4

The [separation tests](../tools/ci-controller/tests/process_observations_test.ts) concern predicates
and small graphs. The witnesses do not assert that a blocked well-typed K7PL session is reachable.

| Relation | Quantification and witness | Condition for using it elsewhere |
| --- | --- | --- |
| [Replay](../spec/Spec/C4/SystemScale.lean) | One complete history and initial state. Retaining the last input sends both `ab` and `b` to b. | Fix the observation on states. Reproducing one result gives no test on all residual inputs. |
| [Nerode](../spec/Spec/C4/LocalScale.lean) | All multiset extensions. Acceptance requiring both letters separates those histories on the empty extension. Permuting `ab` to `ba` preserves every multiset extension but changes the last input. | [Yadav and Tiwari, Props. 6 and 25](https://downloads.hindawi.com/journals/mpe/2022/2798898.pdf) concern fuzzy multiset languages. Prove the graded response factors through the chosen quotient or retain order. [Van Heerdt et al., Thm 5.9](https://arxiv.org/pdf/1904.08802#page=11) requires a Nerode equivalence and categorical hypotheses. |
| [Polymorphic tests](../spec/Spec/C4/UnderlyingProcessCalculus.lean) | [Pierce and Sangiorgi, report §6.1](https://repository.upenn.edu/bitstreams/39bbdf70-e982-4121-ae00-848b473b9224/download) quantify over ground typing extensions and well-typed parallel observers. A reserved time listener need not be an admissible client. | Specify the interface, allowed observers and whether barbs are immediate. Show how closing contexts correspond to these tests. |
| [Session relation](../spec/Spec/C4/MetalanguageSortSystem.lean) | Protocol, observation level and growing name correspondence. Conditional End accepts a closed/blocked pair. Matching the possibility of closure rejects it but accepts two blocked sides. | Keep both readings. Prove progress for actual closure on both sides, stability under world extension and adequacy for typed tests. Prefix comparability alone fails transitivity via the empty word. |
| [Bisimulation](../spec/Spec/C4/OperationalSemantics.lean) | Every related pair must match transitions. The two depth-two graphs have the same finite traces. Only one retains both successors after the same a. | [Hennessy and Milner](../proofs/Metatheory/HennessyMilner.lean) use finite images per observation. Prove that the chosen action map and silent transitions support the intended tests. |

## Status of the process translation

This review covers the two commitments in [C1](../spec/Spec/C1/GerminalAxiomatics.lean)
and the [C4 process translation](../spec/Spec/C4/UnderlyingProcessCalculus.lean).
A partial construction has clauses or a scoped experiment. A conditional statement records its
premises even when its proof is pending. An open property still needs a witness or proof.
The proved results above are about their stated models. None establishes a K7PL encoding.
These assessments leave the specification's evidence fields unchanged.

| Property and affected artefact | Assessment | What would establish it |
| --- | --- | --- |
| Compositional embedding of the three layers, C1 | Partial | Give a context for each source form and show that the embedding preserves composition and separates distinguishable behaviours for each layer. |
| Translation domain, C4 `eq:metalangage`, `eq:traduction-temps`, `eq:traduction-fils` | Partial | Derive the link, parallel emissions and payload arities in the grammar or specify their extension. Supply the operation implementation, binding convention, remaining constructors and administrative states. |
| [Substitution](../spec/Spec/C4/OperationalSemantics.lean), `thm:commutation_traduction` | Open | Prove structural congruence with capture avoidance and graded use for each reading. [One private reduction](#return-and-private-communication) leaves the initial observation question intact. |
| Typing, `thm:traduction_metalangage` | Open | Derive every target sequent including reserved channels. Justify sequential reuse at finite grades and replication for unrestricted clients. |
| [Sort closure and confinement](../spec/Spec/C4/MetalanguageSortSystem.lean), `thm:cloture_sortage`, `thm:confinement_sortes` | Open | Match substitution and binding conditions, distinguish the program and the handler, then prove reduction preserves access restrictions including joins and transfers. |
| Linear use and journal order, `thm:chaine_fils` | Open | Prove the per-level prefix invariant and full journal equality. Relate cross-level causality and durable commit to those observations. [Finite checks](#transfers-and-observable-prefixes) distinguish result delivery from receipt. |
| [Refinement and erasure](../spec/Spec/C2/RefinementSystem.lean), `thm:raffinement` and its corollaries | Conditional | Fix categories, identity and cut equations. Show agreement with phase 8 erasure, precision in each fibre and non-interference for the chosen observations. Check [link-time removal](../spec/Spec/C6/WhatTheSolverReturns.lean) separately. |
| L1 capacity discipline and parallel safety | Open | Relate linear endpoints to actual ranges, transfer of ownership and disjoint writes. A channel type alone cannot establish physical separation. |
| L2 actor productivity, isolation, atomic joins and replay | Partial construction, guarantees open | Relate the guarded body to the actor transition and prove productive handling under explicit input and fairness hypotheses. Relate each selected tuple to a single removal and each replay to causal identities, including recovery. |
| L3 termination and deductive iteration, [`thm:image_fix`](../spec/Spec/C4/OperationalSemantics.lean) | Open | Type the finite lattice and its iteration, prove value agreement and exclude divergent administrative steps. Do not impose global termination on L2. |
| Session preservation, [session relation](../spec/Spec/C4/MetalanguageSortSystem.lean) | Partial clauses, preservation open | Match residual protocols, time, cancellation and ownership in both delegation variants. Establish locality and graph simulation separately before transferring deadlock freedom. |
| Forward simulation, `thm:simulation` | Open | Relate configurations including arena and trace. Each source step requires a *nonempty* target path modulo structural congruence. A zero-step weak match cannot discharge this goal. |
| Reverse simulation and bisimulation | Open | Match every relevant target derivative. Exhibit both directions on the same relation for bisimulation. Allowing extra target reductions in weak correspondence changes the obligation. |
| Interpreter fidelity, `thm:fidelite_interprete` | Conditional finite forward claim, full goal open | Prove the hypotheses including terminal observation agreement and interpreter adequacy. Exclude extra target observations for full fidelity. |
| Contextual equivalence and full abstraction | Open | Fix independently justified closing contexts and observations on both sides. Prove preservation and reflection separately. [Figure 2](../proofs/Metatheory/FullAbstraction.lean) separates this goal from path matching. |
| Modal preservation and reflection, [C6](../spec/Spec/C6/VerificationAndTestStrategies.lean) | Open | Interpret the common action classes, fair paths, clocks and fresh names. A hidden step can change a next-step test. |
| System representation and invariant transfer | Conditional | Construct the proposed behaviour functor and its interpretation. Cover reachable source states and map each source error to a target error before relying on a target invariant. |

The five criteria below assess the same partial translation. Success, divergence, reductions,
typed equivalence and modal truth have separate witnesses. A failed control on a candidate
reading does not rule out other translations.

## Translation criteria

| Gorla criterion | Status in K7PL | Missing evidence |
| --- | --- | --- |
| Compositionality | Open. Partial clauses for return, let, tick and operation | Provide a target context per constructor and free-name set, including all binders and administrative forms. |
| Name invariance | Open. The value renaming lemma concerns only source syntax. Equations (6) and (7) above distinguish renaming from identification in a reference calculus with sum. They do not refute invariance for K7PL. | Define the name policy. Check equality up to renaming for injective substitutions and target equivalence for noninjective ones. Account for the private time channel. |
| Operational correspondence | Open. C4 sketches the forward direction. Lemma 3.14 above characterizes the weak variant. | Exhibit the target preorder, prove its simulation clauses and relate complete configurations. For each intermediate target derivative, obtain a further path to a related state. Neither direction is verified for K7PL. |
| Divergence reflection | Open | Exclude spurious infinite administrative execution or exhibit a counterexample. |
| Success sensitivity | Open | Define and compare reachability of distinguished success. A local return and global success can differ. |

These obligations are distinct from preserving typing and from both directions of full abstraction. The weak output congruence used in the join comparison cannot silently stand in for timed replay in C6.

### Reference translation into asynchronous π

[Van Glabbeek, §§3–4](https://arxiv.org/pdf/1802.09182#page=3) reports all five criteria for Boudol's
sum-free monadic translation. The target comparison is identity with bound names identified up to
renaming. [C4](../spec/Spec/C4/UnderlyingProcessCalculus.lean) uses it as a reference only.
The translation in Lean embeds free names under each binder with `some` and reserves `none`
for the innermost binder. Input and restriction therefore extend a substitution without capture.
The reduction proof instantiates the common syntax twice. The target forbids congruence under
output and requires a zero continuation to send. Swapping adjacent restrictions exchanges indices.
Extrusion weakens the moved process by one binder. Symmetric unfolding is a congruence law,
so unfolding alone cannot witness divergence. The path in Lemma 3 counts communications only.
The intermediate terms keep both private names in scope until the last exchange. This is equivalent
to removing the first unused restriction early by structural congruence.

| Criterion | Published argument | Scope of local verification |
| --- | --- | --- |
| Compositionality | Fixed contexts in §3, including guarded continuations on input and output | [Context theorem](../proofs/Metatheory/BoudolContexts.lean) for scoped arguments, including binding contexts. Fresh names use two new binders. No named-syntax correspondence inferred. |
| Name invariance | Lemma 1, identity name policy | Both statements transcribed. No auxiliary name becomes free. |
| Operational correspondence | Lemma 3 and Theorem 1 | Completeness proved. The three-step path is existential. The chosen path ends in two private moves. [Literal completion](#literal-completion-and-final-congruence) fails locally. [Soundness on classes](../proofs/Metatheory/ReferencePaths.lean) holds. Representatives allow final congruence. |
| Divergence reflection | Theorem 2 uses inert reductions | [Theorem 2 on representatives](../proofs/Metatheory/ReferencePaths.lean) reflects every infinite target reduction from a translation. Structural changes alone do not count. |
| Success sensitivity | Lemmas 10 and 11, Theorem 3 | [Reachable success](../proofs/Metatheory/ReferencePaths.lean) agrees in both directions. The path may be empty. No inevitability follows. |

[Static contexts](../proofs/Metatheory/ExposedSteps.lean) expose one reacting pair up to
congruence, even when the derivation unfolds replication. The scoped proofs below follow
[van Glabbeek, pp. 3–6](https://arxiv.org/pdf/1802.09182#page=3).

* [Lemma 4](../proofs/Metatheory/CommunicationForm.lean). `normal_step` supplies both endpoint
  congruences and the synchronisation. [Collection](../proofs/Metatheory/StaticRestrictions.lean)
  and [plain form](../proofs/Metatheory/PlainResidual.lean) expose the residual without opening
  guards or replications. [Trimming](../proofs/Metatheory/LiveRestrictions.lean) uses one
  injection for the redex and its derivative. A name outside the image of the surrounding
  scope must occur free before the step. A closed communication can consume its last occurrence.
* [Lemma 5](../proofs/Metatheory/PreparedReduction.lean). `preparation` puts expansions first.
  [Parallel rounds](../proofs/Metatheory/ExpansionConfluence.lean) join finite expansion paths.
  [Transport](../proofs/Metatheory/ExpansionTransport.lean) factors a structural conversion into
  expansions, [rearrangement without copying](../proofs/Metatheory/RigidStructure.lean) and folds.
  The folds can follow the communication. Expanding a replication of restricted zero exposes
  a restriction, so the proof collects and trims the residual again before applying Lemma 6.
* [Lemma 6](../proofs/Metatheory/ReplicationReflection.lean). Every finite sequence of forward
  replication expansions of an encoding lifts to the source with the exact translated result.
  The unit law fails the corresponding expansion test on zero.
* [Observation 2](../proofs/Metatheory/CommunicationNames.lean). Both structural relations preserve
  free names. A step can lose names. A neighbour extruded under a fresh binder can reduce
  without acquiring that private name, so its reduction lifts back to the original scope.
* [Lemma 7, target prefixes](../proofs/Metatheory/PrefixOrigins.lean).
  [Counts](../proofs/Metatheory/PrefixCounts.lean) and [roles](../proofs/Metatheory/HandshakeShapes.lean)
  identify the transmitted private name and its unique exposed waiting input. Neither the residual
  nor the two guarded bodies use this name freely before substitution.
  The local bookkeeping does not establish uniqueness of an inverse translation.
* [Private delivery](../proofs/Metatheory/PrefixDelivery.lean). For every first target step,
  `first_private` gives two private moves in a common target context. They deliver the payload
  to a translated continuation. The parallel neighbour remains unchanged. This existence result
  does not force the scheduler to choose those moves.
* [Lemma 7, source context](../proofs/Metatheory/SourceRecognition.lean).
  [Allocation](../proofs/Metatheory/SourceAllocation.lean) separates source names from auxiliary names.
  [Pairing](../proofs/Metatheory/OutputLayout.lean) associates each offer with its private wait.
  [Closing the restrictions](../proofs/Metatheory/RecloseOutputs.lean) restores the translated neighbour.
  [Occurrence recovery](../proofs/Metatheory/SourceOccurrences.lean) retains multiplicities even for
  identical offers. `source_context` supplies both prefixes in one context and `recognition`
  discharges the premise of [first-step recovery](../proofs/Metatheory/FirstCommunication.lean).
* [Lemma 8 and Observation 4](../proofs/Metatheory/ReferencePaths.lean). For every first target
  step, `first_reaction` recovers a source step and two private moves ending at its exact translation.
  This endpoint guarantee concerns the chosen continuation of the first step.
* [Lemma 9](../proofs/Metatheory/PrivateOverlap.lean). In one parallel tree,
  [occurrence selection](../proofs/Metatheory/ParallelOccurrences.lean) keeps positions even
  for identical prefixes. Freshness makes a competing choice on the private subject unique.
  Distinct subjects yield a common residual and a square.
  [Replication](../proofs/Metatheory/RigidPeak.lean) can be removed from the conversion between
  the two redex presentations of an asynchronous process. The processes may still contain replications.
  [Normalisation](../proofs/Metatheory/PlainPeak.lean) yields two plain bodies under live restrictions.
  The private side retains its binder with a weakened neighbour. Both endpoints are preserved up to congruence.
* [Observation 1](../proofs/Metatheory/ScopeMatching.lean). `scope_bijection` matches plain
  bodies under live restrictions. It fixes the outer interface, maps the two sets of bound
  names onto one another and preserves multiplicity. Without trimming, restricted zero and
  zero over the empty type are congruent but the required injection can fail (`vacuous_scope`).
  The following proof machinery is local to the scoped syntax.
  [Opening](../proofs/Metatheory/OpenComponents.lean) splits available names between siblings.
  [Live names](../proofs/Metatheory/LiveNames.lean) cannot receive the unused-name marker.
  [Uniform transport](../proofs/Metatheory/ScopeRenaming.lean) applies even after a last use disappears.
* [Matching occurrences](../proofs/Metatheory/ParallelMatching.lean). `Match.select` transports
  both choices with their remaining components. The two derivatives are congruent or join in one
  step on each side. This argument concerns asynchronous terms. It does not instantiate
  `commute_shared` on arbitrary raw terms.
* [Asynchronous class paths](../proofs/Metatheory/AsyncPaths.lean). `reachable_async` holds
  for every class reachable from an encoding. `restrict_private` gives the same private paths
  from any asynchronous class. The auxiliary relation tests this property at the start of
  a private step. Neither the target step relation nor the quantification over target paths changes.
* [Lemma 9 and Corollaries 1–3](../proofs/Metatheory/PrivateCommutation.lean).
  `private_square` and `private_commutes` discharge the matching premise for the local
  private relation. One or more private moves preserve the finite path bound. An infinite
  target path remains possible after a private step. This makes no scheduling claim.
  In [Definition 5](https://trustworthy.systems/publications/full_text/vanGlabbeek_18.pdf#page=5)
  freshness is tested after substitution. The local rule transmits an outer name and weakens
  the receiver body under the private binder. If the receiver ignores its argument,
  post-substitution freshness alone need not separate the payload from the private subject.
  [Negative control](../proofs/Metatheory/PrivateFreshness.lean). A hidden channel sent to itself
  with a zero receiver body and zero neighbour reduces to zero. Every local private step needs
  an exposed output with distinct names, even up to congruence. This example has none.
  [Reachability control](../proofs/Metatheory/ReachabilityBoundary.lean). The induction for Theorem 1
  retains a private path to a translated class. Without a private step this path must be empty.
  A further reduction must then allow private completion by Lemma 8. Zero allows no private move.
  Thus no finite path from a translation ends at this entire process, even up to congruence.
* [All subterms](../proofs/Metatheory/HandshakeSorts.lean). A separate local invariant uses
  the three sends in the Boudol clauses. A source channel carries a request name, a request
  channel a reply name and a reply channel a source name. Inputs bind the expected role.
  Substitution pulls the assignment back along the name map, even for a non-injective map.
  Restriction chooses a role existentially, so exchange swaps the two witnesses and extrusion
  leaves the outer assignment unchanged. Every output has different subject and payload roles.
  `no_self_subterm` checks this recursively, including below input and replication, for every
  representative congruent to any finite derivative, including the initial translation.
  Even an unrestricted source sending x on x satisfies the result after translation.
  The negative control fails the role test. Arbitrary target contexts, the paper's metavariable
  conventions and K7PL aliasing remain outside this result. Reproduce with Lean 4.34.0 from
  `proofs` using `lake build Metatheory.HandshakeSorts && lake env leanchecker --fresh Metatheory.HandshakeSorts`.
  Expect `Quot.sound` for the map and translation, plus `propext` for congruence, reduction and exclusion.
* [Theorems 1–3](../proofs/Metatheory/ReferencePaths.lean). `complete_paths` translates finite paths.
  `sound_classes` gives completion on classes and `sound_modulo` permits final congruence on terms.
  `reflect_divergence` and `reachable_success` use the scoped translation without a recognition premise.
* [Weak correspondence](../proofs/Metatheory/ReferenceCorrespondence.lean).
  [Peters and van Glabbeek](https://doi.org/10.4204/EPTCS.190.4), Definitions 3.10 and 3.12,
  Lemmas 3.14 and 4.3 and the weak variant following Lemma 4.4. The comparison is equality on classes
  or structural congruence on representatives. For the latter, `reference_witness` provides a mixed
  preorder respecting reachable success and reflecting divergence. These unlabelled results supply
  neither trace fidelity nor a K7PL simulation.

[Path lifting](../proofs/Metatheory/ProcessPaths.lean) distinguishes a class from its representatives.
A zero-step class path can relate distinct congruent terms. A nonempty path can absorb the final
congruence into the last communication. Under both class premises, `conditional_sound` allows
final congruence. Immediate success respects congruence, so `conditional_success` does not need
literal equality. Infinite paths lift from any chosen initial representative, preserving actual
steps. No unfolding alone counts as divergence.

#### Literal completion and final congruence

The [published comparison](https://arxiv.org/pdf/1802.09182#page=3) uses identity in §4.3.
The [negative control](../proofs/Metatheory/LiteralCompletion.lean) is local to `Step.via` and
`encode`. It does not concern a K7PL program. Take a source communication whose sender continues
as one output and whose receiver stops. The following two observations hold for the same source.

* `chosen_endpoint` reaches the literal translation of that output. The swapped representative
  belongs to the same target class.
* `reachable` chooses a parallel swap under the restriction at the third communication.
  Each active subject then has just one polarity. `terminal` rules out another reduction,
  even after structural rearrangement. `outside` excludes every literal translation by
  constructor inversion. Thus `literal_fails` refutes completion from every target derivative
  to an exact translation in this model, including the premise of `may_iff_of_soundness`.

The exact objective remains under study. Selecting representatives would require proving
behaviour preservation and compatibility with translation. Comparing classes instead loses
syntactic order and requires observation invariance. Neither contract is adopted for C4.

Arity, multiplicity and timing are independent. In an asynchronous untyped term two inputs can
compete for one message. A common payload type does not prevent that race. In the linear context
of [Caires and Pfenning](https://www.cs.cmu.edu/~fp/papers/concur10.pdf#page=7) cut partitions
resources, while a shared service offers separate sessions. A K7PL finite grade requires evidence
for successive uses of one resource. Neither two independent channels nor unrestricted replication
implements that bound by itself. The reference translation assumes symmetric unfolding of replication.
C4 still needs the target laws for its directed unfolding, time links and atomic joins.

The [finite experiments](../tools/ci-controller/tests/encoding_controls_test.ts) reduce the example
with one sender and one receiver. They check the three payloads in sequence, the first visible
success and the common final state. A separate race leaves one of the two clients blocked.
The names reserved for the handshake are fresh by construction in that experiment only.

Each row below changes the translation on purpose. The tests use syntax with fixed private names,
identity comparison and a success marker outside prefixes. They reproduce defects to look for when
the K7PL clauses become executable. A mutant can violate more than one condition.

| Criterion | Fault injected | Observation that rejects it |
| --- | --- | --- |
| Composition | Erase both 0 and 0 ∣ 0, distinguish them under the same prefix | Identical holes and free-name sets give different success observations. No fixed context can do this. |
| Names | Always send on x | Swapping x and y before translation leaves x. Swapping afterwards gives y. |
| Operational completeness | Keep only unguarded success | One source communication exposes success. Its image before the step is inert and cannot reach the image afterwards. |
| Divergence reflection | Add a private replicated echo server with a token | From the image of 0 a communication restores the exact state. The same step can repeat indefinitely. |
| Success sensitivity | Delete success | Immediate success has an inert image with no reachable success. |

### Return and private communication

The [commutation target](../spec/Spec/C4/OperationalSemantics.lean) retains structural congruence.
Both the [single thread](../spec/Spec/C4/UnderlyingProcessCalculus.lean) and
[family of threads](../spec/Spec/C4/MetalanguageSortSystem.lean) bind `x′` at input.
Neither clause specifies how this binds the source occurrences of `x` in the continuation.
The two readings remain under comparison. Each needs its own account of capture and graded use.

The [experiment](../tools/ci-controller/tests/private_return_test.ts) projects
`let x ← return b in return x` to its result. Direct substitution exposes output on `z` immediately.
The private reading replaces the uses of `x` by a fresh input binder. One communication then
substitutes `b` for that binder and exposes the same output. Omitting the first replacement
leaves `x` in the payload. This control exposes an underspecified convention in the clauses.
The test rejects capture and mismatched channels. Repeated entries in a flat payload exercise
substitution after a single receive. They give no permission to duplicate a linear resource.

A structural account must explain the difference in immediate observability and deal with an
unused private output. The experiment omits the time thread, typed contexts and success.
It settles neither commutation nor any of the five criteria.

### Transfers and observable prefixes

[C4 time threads](../spec/Spec/C4/MetalanguageSortSystem.lean) require an ordered complete journal per level.
The result-first and journal-first observations matter separately for recovery. Compare delivery synchronised
with completion against a distinct durable commit after delivery. In the latter case replay must account for
a crash between the two. Receipt alone does not establish durable storage.

[Wadler, Fig. 2, AxCut](https://www.research.ed.ac.uk/files/18383989/Wadler_2012_Propositions_as_Sessions.pdf)
eliminates a cut with a link by substitution. [Caires and Pfenning, Prop. 4.2](https://www.cs.cmu.edu/~fp/papers/concur10.pdf#page=8)
construct a synchronous mediator by induction on a protocol. The following two readings are K7PL experiments.
Neither imports a preservation theorem. Ordinary substitution still requires equal sorts.

The [time-thread test](../tools/ci-controller/tests/time_thread_test.ts) explores right-nested sequences
of one to three unit computations, each a return or a tick at one of two levels. Each private result
activates the next computation. All interleavings of enabled reductions are explored without stuttering.
A receiving handler learns the next port from the current event. The oracle uses source positions to
detect loss, duplication or reordering even when two ticks carry the same payload. Observers see only
the final result `z` and the level of each receipt. Hidden moves are excluded from the observed trace.

- A specialised cut fuses a forwarding edge and the next edge at a private port of the same level.
  Unlike ordinary substitution, it may connect a time root to a link. Check confinement under every context.
- A relay consumes an actual event and offers it unchanged upstream. A candidate mediator needs
  one input right on the private link and one output right on the upstream port, both at that level.
  Its input is outside the translated program's receive rule. Type preservation, lifetime of idle relays,
  latency and progress remain open. No new typing rule is adopted.

For every tested sequence both readings have the same observed prefixes and final traces. At every
prefix the recorded positions form a prefix of each source word. At all terminal states with listeners,
all events have arrived. Free trailing transfers can remain. These endpoints are not a termination test.

| Control | Expected trace or failure |
| --- | --- |
| One tick at level 0 | Both `z0` and `0z`. The prefix `z` refutes completeness on result delivery. |
| Level 0 followed by level 1 | Both `01z` and `10z`. Separate level words lose the cross-level order. |
| Two idle transfers | A cut can compose them. The relay waits for data. The internal steps differ. |
| Listener disabled | `z` is terminal with an outstanding event. |
| Return then tick, only equal-sort cuts permitted | The root cannot consume the event behind the private link. |

This compares receive histories on a finite projection. It excludes general operations, failures,
persistence, elapsed time and typed contexts. À surveiller dans la littérature, a sorted forwarding
result covering distinct root and link sorts with observable journal prefixes.

### Transfer questions under literature review

The following scoped searches examined primary results on 2026-12-27 and 2026-12-28. Each last column gives the condition
for resuming the search. These links support comparisons, not a proof of transfer or a claim of absence.

| Affected claim and search terms | Mechanism inspected | À surveiller dans la littérature |
| --- | --- | --- |
| [C2 refinement](../spec/Spec/C2/RefinementSystem.lean) and C4 process translation | [Melliès and Zeilberger, POPL talk](https://www.lix.polytechnique.fr/Labo/Noam.ZEILBERGER/talks/POPL.2015.01.15.pdf#page=13) and [Zeilberger, §3.2](https://www.lix.polytechnique.fr/~zeilberger/oplss16/refinements-notes.pdf#page=46) distinguish derivations as arrows from their endpoints. Composition and identities require equations beyond typability. | A process interpretation of graded derivation composition as cut, including time links. Check that the chosen equality is a congruence and that interfaces agree before treating grade changes as vertical. |
| C2 `eq:anamorphisme` and C3 `eq:regles-nu` | [Program Fusion with Paramorphisms](https://www.fing.edu.uy/inco/proyectos/fusion/papers/parafusion.pdf), eq. (5), gives the functorial step. Forcing the coalgebra yields a function, not an argument for `Out`. | Apply it to the seed and map continuations. Track the linear use of the seed and the admissibility of the limit at ω. Watch the literature for a transfer to these graded CBPV copatterns. |
| C2 `thm:progression_polarisee` and C4 actor reactivation | Abel and Pientka treat typed observations. Ghani et al. separate finite input demand from infinite production. | An adequacy result from typed depths to finite execution between emissions, under the stated input and scheduling assumptions. |
| C2 `req:sedimentation_graduee`, mixed μ/ν containers, graded truncations | The container, stream and approximation results above | A result combining mixed fixed points, finite observations and grade transport across modes. |
| C1 conservative extension of effects | [Hyland, Plotkin and Power, §3 after Thm 3](https://doi.org/10.1016/j.tcs.2006.03.013) give a nonfaithful coprojection. Existence of a sum cannot justify conservativity. | Which hypotheses on each graded extension keep the original morphisms distinct under the chosen observations? |
| C1 structural embeddings and C3 composition, adjunction, exchange | [Mixed linear and graded logic](https://doi.org/10.4230/LIPIcs.CSL.2025.32) decomposes a graded modality. [Gaboardi et al.](https://cs-people.bu.edu/gaboardi/publication/GaboardiEtAlIicfp16.pdf) study distributive laws. | Compare unit, associativity, exchange and naturality against the actual composition operators. Establish which embeddings preserve the observed behaviour. |
| C4 `thm:simulation` and `thm:fidelite_interprete`, full abstraction, restricted names | [Milner](https://www.pure.ed.ac.uk/ws/files/15366259/Functions_as_processes.pdf) separates evaluation regimes. [Fournet and Gonthier](https://doi.org/10.1145/237721.237805) compare asynchronous calculi. [Abstraction](https://doi.org/10.1145/143165.143235) requires an explicit preservation relation. | A fully abstract encoding for the combined observations including joins, guarded sessions, private effects and causal time. |
| [C3 session payloads](../spec/Spec/C3/ValueConstraints.lean) and [C4 name relation](../spec/Spec/C4/MetalanguageSortSystem.lean) | [Honda, Vasconcelos and Kubo](https://di.fc.ul.pt/~vv/papers/honda.vasconcelos.kubo_language-primitives.pdf) separate Link, Com, Label and Pass. [Van den Heuvel and Pérez, §4.1](https://arxiv.org/abs/2401.14763) distinguish shared-channel locality from full locality. | The owner deferred the choice. Test a channel in a pair under the no-delegation variant. For controlled transfer, track the sender, message and recipient through cancellation and replay. No transfer or locality proof is claimed. |
| [C3 channel borrowing](../spec/Spec/C3/GradedSystem.lean) and [C4 progress](../spec/Spec/C4/SystemScale.lean) | [Saffrich et al., §§3.3 and 4.4](https://doi.org/10.1145/3763173) introduce priorities in BGV and omit them in the mechanised checker. | [Bounded comparison](#graded-session-uses) checked. Grade placement remains open. A typing decision for the fragment without priorities cannot discharge the wait graph simulation or locality. |
| C3 endpoint duality and C4 cut | Jacobs treats binary choice and also describes an n-ary encoding. [Keizer et al.](https://arxiv.org/abs/2011.05712), §4.2, define coalgebraic duality by a greatest fixed point. | Relate the two accounts under temporal modalities, graded usage and cancellation. Require preservation of continuation types after a cut. |
| C3 `thm:deadlock_acyclique` and C4 `thm:progres` | [Horne, Def. 11 and Thm 12](https://doi.org/10.4230/LIPIcs.CONCUR.2020.12) uses race freedom and multiparty compatibility. Caires and Pfenning use closed contexts and liveness. | Identify when every relevant stuck configuration implies a wait cycle. Address conjunctions, external input, timeout, cancellation and pending messages in the asynchronous model. |
| [C4 memory](../spec/Spec/C4/MemoryModels.lean) and [C6 lowering](../spec/Spec/C6/WhatTheSolverReturns.lean) | [Perceus](https://www.microsoft.com/en-us/research/publication/perceus-garbage-free-reference-counting-with-reuse/) uses reference counting in a linear calculus. C1 excludes this mechanism even for local sharing. | Show that reuse cannot invalidate a live borrow, an in-flight message or a restored state. A usage bound is not a runtime reference count. |
| C4 actor mailboxes, failure and reclamation | [Orca §5.4](https://doi.org/10.1145/3133896) uses causal order for reference counts. Erlang/OTP 29.2.1 covers [selective receive](https://www.erlang.org/doc/system/expressions.html), [links and monitors](https://www.erlang.org/doc/system/ref_man_processes.html) and [supervision](https://www.erlang.org/doc/system/sup_princ.html). The URLs follow the current release. The three notices record 2026-12-27 and the same version was checked again on 2026-12-28. | A reclamation argument for in-flight capabilities under failure and replay without tracing or reference counting. |
| C4 actor encapsulation, reactive progress, isolation | [Agha and Varela](https://osl.cs.illinois.edu/media/papers/agha-2004-worldwide_computing_middleware.pdf) separate state and messaging. [Strong progress](https://www.cs.cmu.edu/~fp/papers/progress20.pdf) uses validity on circular proofs. | A transfer respecting mailboxes, failure, private arenas and environmental inputs. |
| C4 `thm:determinisme_rejeu`, partial orders and SPSC | [Replay with partial-order dependencies](https://www.pnnl.gov/publications/scalable-replay-partial-order-dependencies-message-logging-fault-tolerance) and [SPSC queues](https://arxiv.org/abs/1012.1824) address different mechanisms. | Combine admissible tuple selection, atomic removal across rings, memory visibility and a bound on search. |
| C3 `Slice`/`Par` and C4 `thm:surete_spatiale`, fractional permissions and splitting | [Bornat et al.](https://www.eis.mdx.ac.uk/staffpages/r_bornat/papers/fractional_permissions.pdf) separate concurrent reads from exclusive mutation. | Relate unique root issuance, permission composition and historical write supports. Existing snapshots are experiments. |
| C4 labels and C6 modal tests | Hennessy and Milner require finite images per observation. | Check this for each observation, particularly if it hides fresh names or groups internal steps. A finite set of rules does not bound the number of distinct successors. Watch for a nominal treatment compatible with occurrence identity. |
| C4 residuals and C6 nominal observations | [Parrow et al., §3](#nominal-observations-and-bisimulation) require alpha-conversion and equivariant satisfaction. | Establish joint renaming of residuals, observations, traces and fairness classes under allocation, retirement and replay. |
| C6 modal transport, alternation and fairness | Wilke and Lamport above treat different models. | A transition-to-state interpretation that preserves the selected properties, action identity and fair paths despite silent steps. |
| C2 `thm:terminaison_strates` and C7 stratification experiment | [Apt, Blair and Walker](https://ir.cwi.nl/pub/10404/10404D.pdf) treat stratified programs. | Connect their model to layer 3 finite height, layer 2 requests and layer 1 disjoint column access. |

## Sort obligations

| Obligation | Evidence class and status |
| --- | --- |
| Sort assignment and four compatibility predicates | Specified in C4. The Lean model copies the send and receive rows, parameterized by the level relation. It does not derive the sort assignment from translation. |
| Substitution and usage preorders | Counterexample checked. Given two operation labels at the same level, both predicates give identical incoming and outgoing roles. The sorts are distinct. Equality-based substitution rejects the pair. This refutes the claim that discrete substitution forces identity preorders. It does not refute the possibility of a psi instance. |
| Name binders | [Sorted substitution](#sorted-substitution) holds for a binary fragment. Prefix compatibility alone fails the match condition. |
| Conjunctive input | Componentwise sort checks are preserved by sort equality. Simultaneous matching, repeated binders and capture avoidance remain open. |
| Equivariance, nominal support, assertion composition, entailment, pattern variables and matching | Open for the full target. Omitting explicit assertions in the language still requires an interpretation satisfying the framework's laws. |
| Atomic join and transfer | K7PL extensions. Provide a justified encoding or reprove the affected results before using congruence. |

## Recursive run segments

[Wilke, Lemma 5](https://lat.inf.tu-dresden.de/teaching/ws2007-2008/seminar/wilke.pdf#page=19)
cuts a run at successive occurrences of the binder. [Lean](../proofs/Metatheory/WilkeSegments.lean)
represents an open body by the worlds allowed at its exits. The occurrence graph for ν may revisit
an entry. The tree for μ requires a subtree at each exit. Tree induction works even when no uniform
finite return bound exists. Negative atoms are allowed, negative recursive references are excluded.
The proof of positivity covers nested mixed binders on arbitrary Kripke structures.

For the body X at a single world, a loop witnesses νX.X. A tree for μX.X would require a smaller
tree at every return. Equivalently the empty set is prefixed and excludes the world.

[Wilke, pp. 376–378](https://lat.inf.tu-dresden.de/teaching/ws2007-2008/seminar/wilke.pdf#page=19)
uses the largest recurrent priority. The [Lean construction](../proofs/Metatheory/WilkePriority.lean)
reads the component test after adjoining the new entry and redirecting references to it.
This reading follows the branch argument after (63). The entry would be absent in the original graph.
Start its old priority at zero. A nonempty path back distinguishes a cycle from an isolated state.
If the maximum is four, the μ priority is five when that maximum lies in the entry component.
It is three when four is reachable but has no path back and the entry still cycles.
The component test is an executable reference implementation. It recomputes subproblems.

The recurrence theorem projects a legal path to the transition graph. Once the entry is visited,
any state before a later return belongs to its component. Thus the entry priority dominates all
recurring priorities. On finitely many visits the old priorities suffice on a suffix.
Extra children in an accepting run need pruning before applying the legal-path result.
### Positive automaton substitution

[Wilke, Lemma 4](https://lat.inf.tu-dresden.de/teaching/ws2007-2008/seminar/wilke.pdf#page=18)
replaces each positive test of one proposition with a jump to another automaton.
[Run graphs](../proofs/Metatheory/WilkeRuns.lean) retain distinct occurrences even at equal labels.
Their local transition obligations and parity on every path are equivalent to acceptance by a tree.
Removing a finite prefix justifies starting the graph at any occurrence. No bound on branching is required.

[Composition](../proofs/Metatheory/WilkeComposition.lean) uses disjoint finite addresses.
For the forward implication, restrict to each component. At a positive call the guest subtree
certifies membership of that world in the guest language. Conversely, choose an accepting guest
run for each such world. A branch either remains in the host or stays in one guest after a finite prefix.
The guest reads the original model. It has no return edge to the host.
A local control maps an unsupported negative test to rejection. If the guest rejects everywhere,
the negated semantic test holds but that implementation rejects. This is a limit of the chosen clause.

### Recursive unfolding

[Equations (54)–(62)](https://lat.inf.tu-dresden.de/teaching/ws2007-2008/seminar/wilke.pdf#page=19)
give the entry a jump to the body and redirect positive tests to the entry.
[Unfolding](../proofs/Metatheory/WilkeUnfold.lean) maps a disjoint copy of the body back onto the
original states. It preserves transitions and priorities. One extra jump leaves parity unchanged.
Lemma 4 then gives the fixed point equation for either binder. This bounds acceptance between
the least and greatest solutions. For the identity body every region is a solution.
The equation alone cannot select the correct extreme.

[The two extrema](../proofs/Metatheory/WilkeExtrema.lean) discharge the other directions of (56).
For μ, suppose an accepted entry lies outside a prefixed region. If no such entry can be reached
after its initial jump, the remaining subgraph witnesses membership in the body over that region.
This contradicts closure. Therefore every bad entry has another bad entry at positive distance.
[The recurrence formula](../proofs/Metatheory/WilkePaths.lean) supplies a single path returning
infinitely often, which the odd entry forbids. This reads the well-founded argument contrapositively.

For ν, take a postfixed region and one body run per world in it. The limit in (63) is represented
by a graph with one entry per chosen run. Retain the required transitions. A branch either returns
infinitely often or remains in one chosen body run after a finite prefix. Both cases satisfy parity.
These arguments allow infinitely branching models and assume no effective enumeration of worlds.

### Structural compilation

[Theorem 1, (44)](https://lat.inf.tu-dresden.de/teaching/ws2007-2008/seminar/wilke.pdf#page=17)
equates the formula language with acceptance by a finite alternating tree automaton.
The [structural transcription](../proofs/Metatheory/WilkeCompiler.lean) follows the proof by constructors.
Disjoint copies implement the two Boolean cases. Prefixing lifts modal obligations to successors.
An empty successor set satisfies the box and defeats the diamond. Reindexing preserves each child language.
An inner binder shifts old references and introduces a new positive hole. Negative tests can only
come from original atoms. Lemma 5 applies at every depth, including mixed μ and ν.

The result is extensional. The construction may copy repeated operands. It does not claim
identity of state numbers, minimal index or equality of run witnesses. The formula, segment
semantics, flat acceptance and winning strategy existence agree for each valuation and world.
The pointed structure can be infinite. No solver, finite strategy representation or time bound follows.

For Example 1, Formula 2, the outer variable occurs with index one under the inner binder.
The compiled automaton accepts exactly when one infinite path visits the atom arbitrarily late.
For the identity body the least machine always rejects and the greatest always accepts.
This is compatible with the general separation result below. It does not prove that result.

Run the following inspection after building Metatheory. Each tuple gives the number of states,
the start address and the priority vector in address order. The two identity cases have two states
and entry priorities one and zero. The two nested cases have three states and entry priorities
one and zero. Formula 2 has nine states, entry eight and nonzero priorities one and two at
addresses six and eight. These addresses describe this compiler only. This execution inspects
the output representation. The theorem quantifies over all formulas of the fragment.

```sh
(cd proofs && lake env lean --stdin <<'LEAN'
import Metatheory.WilkeCompiler
open K7PL.Proofs.Metatheory.Wilke
open Compiler Segments
def inspect (p : Formula Unit) :=
  let a := (compile p).a
  (compile p |>.size, a.start.val, (List.finRange _).map a.priority)
#eval inspect (.mu (.ref 0))
#eval inspect (.nu (.ref 0))
#eval inspect (.mu (.nu (.ref 1)))
#eval inspect (.nu (.mu (.ref 1)))
#eval inspect (recurrence ())
LEAN
)
```

## Nominal observations and bisimulation

[Parrow et al., CONCUR 2015, §3, pp. 201–203](https://drops.dagstuhl.de/storage/00lipics/lipics-vol042-concur2015/LIPIcs.CONCUR.2015.198/LIPIcs.CONCUR.2015.198.pdf#page=4)
compare logical equivalence with strong bisimilarity including static predicates.
[NominalModal](../proofs/Metatheory/NominalModal.lean) checks the arguments under a nominal
interface. The premises are explicit in `Frame.Laws`. The paper uses countably many names,
finite permutations, finite supports and an infinite cardinal bounding states, actions and
predicates. The proof uses injections of states and permutations into the index bound.
The permutation bound follows in the paper's setting by coding finite lists of swaps.
The Lean interface takes these injections as data and requires conjunction only for the
bounded families used here, stable under permutations fixing a state's support.

* Theorem 6 (`sound`) uses structural induction on generated formulas. A diamond opens at
  a representative fresh for **both** states. Symmetry supplies the reverse match. The
  induction hypothesis applies to the renamed body.
* Lemma 8 (`distinguish`) orients a separating formula by negation. Conjoin its orbit
  under permutations fixing the first state's support pointwise. Equivariance keeps
  every conjunct true there and the identity preserves failure at the other state.
  Closure follows by composition. The meet law supplies a formula supported by that
  same finite set, independently of the second state.
* Theorem 9 (`complete`) takes logical equivalence as the relation. If no successor
  matches, choose one separator per candidate using Lemma 8. This second family has
  a common support. Conjoining it and taking the diamond contradicts agreement.
  Definition 2 requires freshness for the responding state alone. On the initiating
  side `convert` must rename the residual and formula together before using Definition 4.

Two controls delimit the premises. In `support_control`, swapping two names preserves the
family of all name indices. For every finite list a swap outside it still moves a member.
Requiring a common finite pointwise support in the first conjunction loses this example.
In `Control.empty_image`, both states pass every static test. Only true can move to false.
The diamond of truth distinguishes the pair even with an empty set of possible matches.
This instance uses trivial permutations and no binders.

From `proofs` run `lake build Metatheory.NominalModal && lake env leanchecker --fresh Metatheory.NominalModal`
with Lean 4.34.0. Expect only `propext` for `sound`. The four other audited results also
use `Classical.choice` and `Quot.sound`. The construction of nominal alpha classes, their
induction principle and residual conversion remain interface obligations. No finite
decision procedure, weak congruence, or equivariant K7PL transition system follows.

## Scope of the property logic

[C6](../spec/Spec/C6/VerificationAndTestStrategies.lean) keeps both alternation options under review.
The finite procedure assumes decidable state tests and step classes. It makes no claim that a finite
description of a program produces a finite graph.

- [Parrow et al., §4](https://doi.org/10.4230/LIPIcs.CONCUR.2015.198) distinguish fresh and universal names.
  For the separate nominal target, compare a fresh location with a reused identifier after recovery.
  Test equivariance of enabledness and service after renaming the whole configuration and its trace.
  [Dam](https://www.csc.kth.se/~mfd/Papers/pspcl.pdf) restricts the positive decision result to finite control.
  Prove the quotient adequate before applying it to dynamically created processes.
- The separate isolation study must state which resources a decomposition may share.
  Compare identical traces with different ownership of an in-flight capability.
  [Caires and Lozes, preprint Theorems 5.4 and 6.1](https://www.it.uu.se/profundis/Year3/wp2/CairesLozesTCS.pdf)
  give a negative result for a specific spatial language. Establish composition and decidability
  for the proposed operators before integration.

## Finite modal experiment

[C6](../spec/Spec/C6/VerificationAndTestStrategies.lean) contrasts a single linear path with existential
and universal path quantification. [Emerson and Halpern](https://doi.org/10.1145/4904.4999) introduce CTL*.
The comparison of EF and AF uses total structures. The experiment below instead allows terminal states
and checks inevitability on maximal paths, including finite ones.

[Carreiro et al., p. 15:15](https://staff.fnwi.uva.nl/y.venema/papers/2020/carr-powe2020.pdf#page=15)
separate existence of a path with infinitely many visits from the alternation-free fragment in general.
[The two formulas](../proofs/Metatheory/CarreiroRecurrence.lean) agree on arbitrary pointed structures.
The innermost diamonds in Carreiro et al. can choose different successors. The inner search
region carries the restart condition. Wilke places that condition directly at the visit.

The Lean argument for strict inclusion uses the following topological route in place of the
paper's Büchi and co-Büchi argument. This assembly and its choice of codes are local.

1. [ModalChains](../proofs/Metatheory/ModalChains.lean) implements the free-variable test below
   Definition 3.10. Independent opposite binders are allowed. A common stage for both successors
   gives the chain laws on the full binary tree. No infinite branching rule is assumed.
2. [AnalyticDiagonal](../proofs/Metatheory/AnalyticDiagonal.lean) follows
   [Elements of set theory, §4.6](https://people.clas.ufl.edu/zapletal/files/notesset.pdf),
   Lemma 4.6.2 and the diagonal preceding Theorem 4.6.3. Codes are sequences of natural numbers.
   Convergence means eventual equality at each coordinate. A projection existentially hides
   a witness sequence of a sequentially closed pair relation. Projections are closed under
   countable unions and intersections. The complement of the universal diagonal is not a projection.
3. [BranchCoding](../proofs/Metatheory/BranchCoding.lean) specialises the obstruction of
   [Example 2.3](https://www.mimuw.edu.pl/~niwinski/Prace/lobo_d.pdf#page=3).
   Compare the unary blocks of [Hummel, Proposition 2.4](https://cgi.cse.unsw.edu.au/~eptcs/paper.cgi?GandALF2012.19.pdf=).
   The mark at a block boundary tests every completed prefix, including the empty one.
   A final infinite right run contributes no further visits. The root is also a boundary.
4. [AlternationFree](../proofs/Metatheory/AlternationFree.lean) derives simultaneous projections
   for satisfaction and its complement by finite iteration and countable closure. Recurrence
   would give the forbidden complement. See also the weak automaton bound in
   [Facchini, Proposition 5.4](https://theses.fr/2010BOR14210.pdf). No Borel rank is computed here.

`Diagonal.no_uniform_recurrence` excludes one uniform alternation-free formula over a single
proposition with free references initially false, already on a fixed countable state type.
It does not settle the fragment needed on reachable K7PL profiles or identify a finite witness.

The [evaluator](../tools/modal/finite.ts) runs four fixed-point queries on one finite graph.
No terminal loops are added. It recomputes the inner least fixed point for each outer approximation
in [Wilke, Example 1](https://lat.inf.tu-dresden.de/teaching/ws2007-2008/seminar/wilke.pdf).
Use `p` for an observation of service and `D` for existential predecessor.

| Query | Formula | States where it holds |
| --- | --- | --- |
| Possible service | `μY.(p ∨ D Y)` | 0, 1 |
| Inevitable on maximal paths | `μY.(p ∨ (D true ∧ [*]Y))` | 1 |
| Invariant observation | `νX.(p ∧ [*]X)` | none |
| Some infinite path sees service infinitely often | `νX.D(μY.((X ∧ p) ∨ D Y))` | 0, 1 |

State 0 can stay, visit 1 or enter terminal 2. State 1 satisfies `p` and returns to 0.
The cycle 0,1 witnesses recurring service. Staying in 0 avoids service forever.
Moving to 2 also avoids service, this time on a finite maximal path.
A separate terminal state satisfying `p` passes inevitability and fails recurrence.

The [tests](../tools/ci-controller/tests/modal_profiles_test.ts) independently explore paths and return cycles
from each start on all directed graphs over three states, including loops, with all Boolean valuations.
Agreement over that domain checks the implementation. It does not establish an alternation lower bound.

A second experiment repeats `0 → 1 → 0` using only `skip`. With identity projection, enabling `serve`
only from 0 satisfies weak fairness and violates strong fairness. Adding `serve` from 1 to 0 makes
both fail. Existentially forgetting labels now counts every `skip` as `serve` and both tests pass.
A constant projection also makes both pass by disabling every counted step.
These controls use periodic runs. They do not instantiate an actor scheduler or prove fair-path transport.

### Representing labelled fairness by state pairs

[LabelledFairness](../proofs/Metatheory/LabelledFairness.lean) connects the triples in C6 to
[Lamport §5.3, equations 17–18](../proofs/Metatheory/ActionFairness.lean). Fix the edge relation,
action class and projection. Erasing labels existentially preserves enabledness. For occurrence
on every legal edge, `erase_iff` gives the precise additional condition. Parallel edges that change
the projection must agree on membership. This characterises pointwise occurrence, a stronger
requirement than equal fairness verdicts on one path. The skip cycle above violates it.

Alternatively store the incoming label, initially absent, and inspect the destination's label.
Keep the original projection. Every enabled labelled edge supplies a successor with that label,
and every counted pair supplies a labelled edge. The recorded trace has exactly the original
occurrences. Thus `weak_record` and `strong_record` preserve and reflect both tests even on
aperiodic paths. No step is deleted or inserted. This representation costs at most n(k+1)
states for n original states and k labels. It does not derive the C4 transition relation,
justify collapsing silent steps or turn step counts into elapsed time.

Run `cd proofs && lake build Metatheory.LabelledFairness && lake env leanchecker --fresh Metatheory.LabelledFairness`
with Lean 4.34.0. Expect no axioms for `erase_iff` and exactly `propext` and `Quot.sound` for the
five other declarations. From the root run `deno test tools/ci-controller/tests/modal_profiles_test.ts`.
The [finite control](../tools/ci-controller/tests/modal_profiles_test.ts) compares both verdicts
on every two-edge cycle of all 256 two-state graphs over serve and skip, including self-loops.
On a repeating cycle the previous edge supplies the initial label. Its value has no effect on enabledness.

## Scheduler profile and differential replay

The [scheduler](../models/K7PLScheduler.tla) and [fair profile](../models/TLA03-FairScheduler.cfg)
keep both fibres ready and disallow suspension, termination and stalls. Each run toggles just
one program counter and adds the fibre to the persistent service set. Stuttering is allowed.
Consequently the changed counter identifies the running fibre even after its first service.
This observation is specific to these actions. In particular it does not repair label erasure in general.

The [replay](../tools/modal/scheduler.ts) checks every state and edge in the pinned TLC dump.
It rejects missing actions, unexpected labels or inconsistent service history. Each fibre has three
reachable local states. With both fibres there are nine global states, eighteen run edges and nine
stutters. A return to counter zero does not reset service history.

For each fibre f, look for a path satisfying `G(f ∉ served)` under the selected fairness assumptions.
In the original graph each RunStep is continuously enabled and changes the full state.
Thus weak fairness here requires `GF RunStep(f)`. Compute enabledness before restricting the graph.
Use the level construction in [Duret-Lutz, §5.4](https://www.lrde.epita.fr/~adl/dl/adl/duret.14.ijccbs.draft.pdf).
Wait for A, then B, mark a completed round, then reset on the next step. With no requirements
every level is accepting. The recurrent-visit formula above checks for a path with infinitely many
completed rounds. First check existence on the whole graph to exclude vacuous success.
Then search the subgraph avoiding service of each fibre. This restriction is valid for this search
because it starts at the initial state and service is never withdrawn.

| Assumptions | Fair path exists | Can avoid A forever | Can avoid B forever | TLC on EventuallyEachServed |
| --- | --- | --- | --- | --- |
| Both | yes | no | no | holds |
| A only | yes | no | yes | not run |
| B only | yes | yes | no | not run |
| Neither | yes | yes | yes | counterexample |

In modal notation on the product, write `u` for the fibre still unserved, `r` for the accepting level
and `D` for existential predecessor. On the subgraph induced by `u` the counterexample query is
`νZ.D(μY.((r ∧ Z) ∨ D Y))`, evaluated from the initially unserved state at level zero.
The TLA+ property on the original behaviours is `F servedA ∧ F servedB`.

For example, run A once and then stutter forever. B remains ready without service.
Alternating A and B indefinitely meets both obligations. The negative control below changes only fairness
in a temporary copy. The registered starvation control instead permits stalls and tests `NoStall`.
The [unit tests](../tools/ci-controller/tests/modal_scheduler_test.ts) also remove one assumption at a time.
This bounded comparison covers the scheduler model. A fibre step still needs a correspondence to C4,
and service of a fibre does not imply service of a particular message.

Run from the root with `TLC_JAR` set to the absolute path of the CI-pinned TLC 1.7.4 jar.

```sh
set -eu
printf '%s  %s\n' 936a262061c914694dfd669a543be24573c45d5aa0ff20a8b96b23d01e050e88 "$TLC_JAR" | sha256sum -c -
tmp=$(mktemp -d)
cp models/K7PLScheduler.tla models/TLA03-FairScheduler.cfg "$tmp/"
(
  cd "$tmp"
  sed 's/FairPerFibre = TRUE/FairPerFibre = FALSE/' TLA03-FairScheduler.cfg > NoWF.cfg
  java -cp "$TLC_JAR" tlc2.TLC -workers 1 -config TLA03-FairScheduler.cfg -dump dot,actionlabels fair.dot K7PLScheduler
  code=0
  java -cp "$TLC_JAR" tlc2.TLC -workers 1 -config NoWF.cfg -dump dot,actionlabels relaxed.dot K7PLScheduler > relaxed.log || code=$?
  test "$code" = 13
  grep -F 'Temporal properties were violated' relaxed.log
)
for dump in fair relaxed; do
  deno run --allow-read="$tmp" tools/modal/scheduler.ts "$tmp/$dump.dot"
done
deno test tools/ci-controller/tests/modal_scheduler_test.ts
```

## Finite call-graph experiment

The [Deno implementation](../tools/case-study-iii/reachability.ts) takes directed edges as a set. A fact (x,y) joins each base edge (y,z). The naïve loop scans all known facts. The delta loop scans only the previous additions. Both freeze the upper read index before writing. A single append-only pair table suffices, with a separate membership bitmap represented by one byte per pair. This refutes a need for two full physical copies in this algorithm. It does not establish a legal K7PL borrow, grade conversion or aliasing discipline.

| Synthetic graph on 32 vertices | Final pairs | Strict rounds after seeding | Scanned facts, naïve / delta | Join attempts, naïve / delta |
| --- | ---: | ---: | ---: | ---: |
| Chain 0 to 31 | 496 | 30 | 10416 / 496 | 9920 / 465 |
| Chain plus 31 to 0 | 1024 | 31 | 16896 / 1024 | 16896 / 1024 |
| Star from 0 to all others | 31 | 0 | 31 / 31 | 0 / 0 |

Counts include the final stability check. Each run reserves 9216 bytes for two 32-bit columns and the byte index, excluding adjacency lists, runtime overhead and input. The counts describe the algorithm. They exclude hardware timing and runtime allocation overhead. The star shows why a strict saving cannot be claimed for every graph. The [tests](../tools/ci-controller/tests/case_study_iii_test.ts) compare additions round by round for all 512 three-vertex directed graphs, including loops. An independent Warshall implementation checks the final sets. This finite test does not certify the TypeScript implementation against Lean.

### Read windows and locality

For the same datasets compare two implementations of the frozen range.
A view aliases the append-only columns without copying their contents. A snapshot copies both 32-bit
columns of that range once per round, including the final stability check.
Count consecutive probes of the membership index, including seeds and failed inserts.
Adjacent means an absolute byte stride of one. Same row means equal source vertex.
Neither measures cache hits. On the cycle adjacent addresses can straddle rows.

| Graph | Adjacent pairs | Same row pairs | Total snapshot bytes | Largest snapshot in bytes |
|---|---:|---:|---:|---:|
| Chain | 0 / 0 | 1 / 0 | 83328 / 3968 | 3968 / 248 |
| Cycle | 527 / 32 | 0 / 0 | 135168 / 8192 | 8192 / 256 |
| Star | 30 / 30 | 30 / 30 | 248 / 248 | 248 / 248 |

Each cell gives naïve / delta. Views copy zero payload bytes. The two representations produce the same
rounds, access counts and locality counts on all three-vertex graphs. The snapshot tests also check
eight bytes per scanned pair and the largest copied range, including the empty graph.
Run `deno run tools/case-study-iii/reachability.ts` to print the twelve rows.
### Access rights on a recorded call graph

[Grade discipline](../spec/Spec/C3/GradedSystem.lean) separates exclusive writing and duplicable reading.
The following original [TypeScript experiment](../tools/case-study-iii/reachability.ts) counts metadata
traffic separately from copying. It converts the write domain of the paired columns to a temporary
readable interval and its writable complement. The first implementation writes two 32-bit bounds at
entry and clears them at release. The second additionally toggles a byte for each row in the interval.
An empty scan borrows nothing. A shared token expires on release, even if the bounds recur.
[Controls](../tools/ci-controller/tests/case_study_iii_test.ts) reject overlapping writes, out-of-range reads,
foreign tokens and stale aliases. Both representations agree with the unguarded runs on all 512 small graphs.

Run from the root with CPython 3.12.16 and Deno 2.9.8. The [extractor](../tools/case-study-iii/call_graph.ts)
takes named calls between the checker and its check modules from an actual execution. It drops anonymous
frames, module initialisers and external names. It merges calls with the same qualified spelling.
This dynamic projection of the repository checker does not predict K7PL application call frequencies.

```sh
trace=$(mktemp)
python3 -m trace --trackcalls scripts/check_spec.py > "$trace" &&
deno run --allow-read="$trace" tools/case-study-iii/call_graph.ts "$trace"
```

The sorted graph digest was `616f1ccfe1fdf9fe818d2d1149d26932c926b94108a66b5e29787a197e49d778`.
A changed checker or interpreter may change the graph. The 89 named vertices and 188 distinct edges
gave 447 positive pairs. Seed and additions were 188, 174, 62, 19, 4 and 0. Independent graph searches
verify each result. A locality pair spans consecutive index probes, including seed insertions.

| Evaluation | Read checks | Join attempts | Adjacent pairs | Same row pairs | Metadata bytes written, bounds / tagged |
|---|---:|---:|---:|---:|---:|
| All facts | 1864 | 2109 | 374 | 1866 | 80 / 3808 |
| Delta | 447 | 482 | 109 | 522 | 80 / 974 |

Both issue 447 paired write checks, reserve 71,289 table bytes and copy zero payload bytes.
The guards reserve another 8 or 7,929 bytes in typed arrays. Five loans write 80 bytes of bounds.
Tagging adds two bytes per scanned pair. Counts exclude object storage, outgoing lists, runtime checks,
cache effects and timing. Measuring this conversion does not establish a K7PL typing derivation,
constant-time reclamation or safe concurrent borrowing.

## Verification by artifact

### Evidence added after the integration review

Start at the [previously checked revision](https://github.com/AntheaLiles/k7pl/commit/0673037254aa673f538ad4bab95e9d680e42cc7b).
Its [formal job](https://github.com/AntheaLiles/k7pl/actions/runs/52752999504/job/163282014419) predates these changes.
[Run 52814110961](https://github.com/AntheaLiles/k7pl/actions/runs/52814110961) tested
[1df65424](https://github.com/AntheaLiles/k7pl/commit/1df654241e22e23d30c4bbd211ef82e0321629d4)
against `4e4a401e` in merge tree `8da4b074`.
The [formal audit](https://github.com/AntheaLiles/k7pl/actions/runs/52814110961/job/163625813257)
matched 270 declaration sets including the seven new Lean modules through GradedFork.
The [controller job](https://github.com/AntheaLiles/k7pl/actions/runs/52814110961/job/163491126807)
ran all four test files selected below among 519 passing tests.
The [model job](https://github.com/AntheaLiles/k7pl/actions/runs/52814110961/job/163625621965)
covered the 48 registered profiles.
[Export validation](https://github.com/AntheaLiles/k7pl/actions/runs/52814110429/job/163483042440)
passed without publication. These jobs do not cover the later compiler proof or the dynamic checker trace.
Use the [PR checks](https://github.com/AntheaLiles/k7pl/pull/352/checks) only after matching the tested head.
For a merge run, verify the second parent. Record a job result only for the files that job runs.
The links below give the assumptions, primary sources, limits and negative controls for each change.

| Local evidence | Expected observation | Remaining obligation |
|---|---|---|
| [Recursive segments](#recursive-run-segments) | Wilke.Segments.runs_iff handles nested positive binders | [Flat compilation](#structural-compilation) checked separately. [General separation](../proofs/Metatheory/AlternationFree.lean) uses infinite trees. Profile transfer stays open. |
| [Private moves](#reference-translation-into-asynchronous-π) | Lemmas 4–6, Observation 2 and private delivery after any first target step. [Final swap](#literal-completion-and-final-congruence) excludes a literal endpoint from one derivative | [Source recovery](../proofs/Metatheory/SourceRecognition.lean) and [class completion](../proofs/Metatheory/ReferencePaths.lean) hold. [Self-payload outputs](../proofs/Metatheory/HandshakeSorts.lean) are excluded throughout reachable terms. Justify the comparison for K7PL |
| [Scopes](#scope-transport-and-strong-normalisation) | ExplicitLoop.closed_failure retains the typed counterexample even on closed terms | Justify the actual expansion rules independently of scope |
| [Opening](#freshness-and-use) | LinearNames.fresh_use checks one fresh occurrence under binders | Relate the representation to graded and sorted substitution |
| [Silent actions](#silent-steps-and-deadlines) | SilentProjection.laws checks both projections | Validate the observation policy for deadlines and replay |
| [Scoped choice](#handling-and-delimitation) | Figures 7 and 8 yield two answers and one respectively | Check row typing and cost transport |
| [Session signatures](#graded-session-uses) | Channel, server and payload grades give different client types | Compare residual typing and choose where the grade resides |
| [Ordered quotient](#a-decidable-ordered-quotient-for-scoped-annotations) | Compare all generated maps on the finite carrier | Restore multiplicity and handle unrestricted iteration |
| [Rings](#almost-sure-election-without-scheduler-fairness) | Check ranks and a losing path on each finite graph | Resolve the separate Table 3 discrepancy and arbitrary size |
| [Selection](#cold-index-versus-scanning) | Compare two policies and scanner versus index | Check concurrent updates and fairness |
| [Access rights](#access-rights-on-a-recorded-call-graph) | Reproduce the graph digest and permission traffic for both loops | Check typed borrowing and native costs |

Use the [pinned declarations](../proofs/axiom-audit-contract.json) for the exact names and dependencies.
The following local selection fails on any unsuccessful command. Recreate the checker trace separately
with the command in the access-rights section. A controller test on a fixture does not run that trace.

```sh
set -e
(cd proofs && lake build Grades Structural Memory Metatheory && lake env leanchecker --fresh Metatheory)
(cd tools/ci-controller && deno test tests/asynchronous_election_test.ts tests/transformer_quotient_test.ts \
  tests/pattern_selection_test.ts tests/case_study_iii_test.ts)
```

### Local checks at e2c9401b

The [tested revision](https://github.com/AntheaLiles/k7pl/commit/e2c9401bffa9b704c44b33817800fd8162168cc0)
adds 27 audited declarations in six modules since `f5ce679c`. Each link gives the source,
assumptions, reproduction details and limits. In a checkout with the proof dependencies,
run the following from the root with Lean 4.34.0.

```sh
set -e
cd proofs
for name in HandshakeSorts ExplicitScope LabelledFairness Leftovers StreamProcessors NominalModal
do
  lake build "Metatheory.$name"
  lake env leanchecker --fresh "Metatheory.$name"
done
```

| Module | Declarations | Result and control |
|---|---:|---|
| [HandshakeSorts](#reference-translation-into-asynchronous-π) | 5 | No self-payload output even below a guard. The separate final swap still obstructs literal completion. |
| [ExplicitScope](#scope-transport-and-strong-normalisation) | 3 | The infinite reduction stays closed. Scoping alone cannot supply the termination measure. |
| [LabelledFairness](#representing-labelled-fairness-by-state-pairs) | 6 | Remembering the incoming edge preserves the two fairness tests. Erasing labels can change both. |
| [Leftovers](#leftovers-and-protocol-order) | 3 | Framing and exchange for natural pairs. A pooled budget accepts words rejected by each client's protocol. |
| [StreamProcessors](#continuous-stream-functions) | 5 | Finite observations of a pointed producer. Skipping input separates reuse from advancing the stream. |
| [NominalModal](#nominal-observations-and-bisimulation) | 5 | Strong equivalence under nominal laws. A family supported by the empty set need not have uniformly supported members. |

The local Lake project used the repository sources, the proof library's strict options and no external
dependencies. All six modules passed fresh kernel checks. For the larger local comparison take the imports
of `proofs/Metatheory.lean` except Tarski, CallGraph, Stratification, AnalyticDiagonal, BranchCoding,
ModalChains and AlternationFree, then add Memory.SnapshotJoin and Memory.SnapshotWitness.
The [log parser](../tools/ci-controller/src/axiom_report.ts) returned 410 distinct records.
Each set matched its [contract entry](../proofs/axiom-audit-contract.json). This leaves 84 entries
unchecked locally, including the K export and the Mathlib-dependent proofs.
The complete CI audit must still check all 494 entries.

The controller suite passed 522 tests with Deno 2.9.10. The Python suite passed 146 tests,
the bibliography freshness suite passed eight and `python3 scripts/check_spec.py` succeeded.
The [chapter test](../tools/ci-controller/tests/bibliography_usage_test.ts) checks literal references.
For the finite models, use the [CI-pinned TLC jar](../.github/workflows/k7pl-semantics.yaml)
with Java 21 and a new evidence directory.

```sh
deno run --allow-read --allow-run=sha256sum,java --allow-write --allow-env \
  tools/ci-controller/src/tla_model_check.ts --tlc-jar "$TLC_JAR" --evidence "$EVIDENCE_DIR"
```

All 21 positive profiles completed exploration. The 27 negative profiles each violated the
invariant named in the [registry](../models/TLC-PROFILES.json). These results cover the finite
configurations at the linked revision. They establish neither runtime refinement nor Veil parity.

### Integration check at 096d431e

[Impact analysis](https://github.com/AntheaLiles/k7pl/actions/runs/52948715496/job/163941193468),
[formal semantics](https://github.com/AntheaLiles/k7pl/actions/runs/52948715496/job/163941635882)
and [wiki validation](https://github.com/AntheaLiles/k7pl/actions/runs/52948714658/job/163932698091)
all checked out merge `b18d111be8fbce218286cb09e0a67cbbd48768e0`, head `096d431e` on
`4e4a401e`. CI passed, including K export and the exact audit of 428 declarations.
Wiki publication was skipped. Later proof additions require their own run.

### Earlier evidence by job

The verification links below apply only to [the inspected head](https://github.com/AntheaLiles/k7pl/commit/7ade9cb4640e1084f2452eb1678289142c5f8808)
tested against `4e4a401e0cc6c33d68d214bcdc346005ba3d7e98` in
[run 52642488699](https://github.com/AntheaLiles/k7pl/actions/runs/52642488699).
GitHub tested the merge tree `813b4c8c`. Read the statement, assumptions and limits at each linked
example above. These jobs check the following evidence classes, not every scientific argument in the prose.

| Evidence | Log and scope | Boundary |
|---|---|---|
| Lean modules | [Formal build](https://github.com/AntheaLiles/k7pl/actions/runs/52642488699/job/162915290324) records the build of each changed leaf module in Grades, Memory, Structural and Metatheory. Look up the declaration in the `AXIOM-AUDIT` lines. | Exact dependency audit passed for 235 declarations across the formal chain. This is not a count of theorems about K7PL. |
| Deno experiments | [Controller tests](https://github.com/AntheaLiles/k7pl/actions/runs/52642488699/job/162914705724) ran every changed test module under `tools/ci-controller/tests`. Search for its filename and the test name. The whole suite passed 508 tests. | A fixture's finite domain and interpretation still apply. The test job does not run every stand-alone experiment. |
| TLC | [Registered models](https://github.com/AntheaLiles/k7pl/actions/runs/52642488699/job/162914950263) matched all 48 expected outcomes, including negative controls. Use the profile identifier from the [snapshot record](../models/CHAPTER-COVERAGE.md#472-tla-08-snapshotoverlay-extension). | Results concern the configured bounds. Stand-alone mutations outside the manifest require their own run. |
| Specification | [Fast checks](https://github.com/AntheaLiles/k7pl/actions/runs/52642488699/job/162914950506), [Verso](https://github.com/AntheaLiles/k7pl/actions/runs/52642488699/job/162915386587) and [PDF](https://github.com/AntheaLiles/k7pl/actions/runs/52642488699/job/162917868092) succeeded. | Compiling an example does not validate its mathematical interpretation. See the [statement audit](calculi-foundations-evidence-audit.md#4-initial-bibliography-and-ci-correction) for the reader discrepancy. |

To reproduce the selection without a second file inventory, run in a checkout containing both commits.

```sh
base=4e4a401e0cc6c33d68d214bcdc346005ba3d7e98
reviewed=7ade9cb4640e1084f2452eb1678289142c5f8808
git diff --name-only "$base" "$reviewed" -- 'proofs/*/*.lean' 'tools/ci-controller/tests/*_test.ts'
git diff --name-status "$reviewed" HEAD -- proofs tools/ci-controller tools/case-study-iii models spec
```

The second command identifies later changes to review separately, including imported code.
The newer inert-path proof, closed-batch and citation checks and window measurements have local evidence.
No entry above transfers the old CI verdict to them. The analytical examples, kernel-dependent
proofs and uninstantiated source correspondences retain their stated limits.

## Reproduction

Use the repository pins Lean 4.34.0 and Deno 2.9.8. From the repository root with the pinned Lake dependencies,
build the four maintained domains and run the complete controller suite, including
[the citation audit](../tools/ci-controller/tests/bibliography_usage_test.ts),
[capability controls](../tools/ci-controller/tests/capability_transfer_test.ts) and
[model inventory tests](../tools/ci-controller/tests/tla_model_check_test.ts).

```sh
(cd proofs && lake build Grades Structural Memory Metatheory)
(cd tools/ci-controller && deno fmt --check && deno lint && deno task test)
```

For targeted checks, the fork series comprises [independent paths](../proofs/Metatheory/Interleaving.lean),
[frontiers](../proofs/Metatheory/ForkTrace.lean), [linear extensions](../proofs/Metatheory/ForkLinearization.lean)
and [prefixes](../proofs/Metatheory/ForkPrefix.lean). See the [fork analysis](calculi-l1-1-transition-system.md)
for the hypotheses on snapshots and writes. Run the following selections as appropriate.

```sh
(cd proofs && lake build Grades.ValueSubstitution Metatheory.CausalHistory Metatheory.ProcessBoundaries Metatheory.FiniteModal Metatheory.CallGraph Metatheory.ActionFairness Metatheory.Tarski Metatheory.OperationalCorrespondence Metatheory.DivergenceWitness Metatheory.FullAbstraction Metatheory.Boudol Metatheory.ProcessReduction Metatheory.STLC Metatheory.LambdaConfluence Metatheory.LambdaNormalization Metatheory.ParametricSecurity Metatheory.GradedSubstitution Metatheory.Handlers Metatheory.Metasubstitution Metatheory.LinearSubstitution Metatheory.PatternBranch Metatheory.ContextualCalculus Metatheory.CartesianMachine Metatheory.LensComposition Metatheory.IndexedCost Metatheory.DestinationModes Metatheory.Stratification Metatheory.FairRefinement Metatheory.StringDiagrams Metatheory.SortedNames Metatheory.BinaryCut Metatheory.RoleProjection Metatheory.InitialRefusals Metatheory.FusionCatalyst Metatheory.FireTriangle Metatheory.SessionDuality Metatheory.SessionMacros Metatheory.HennessyMilner Metatheory.SilentChoice Metatheory.SilentLaws Metatheory.NameIdentification Metatheory.Wilke Metatheory.WilkeBasic Metatheory.WilkePaths)
(cd proofs && lake env leanchecker --fresh Metatheory.OperationalCorrespondence)
(cd proofs && lake env leanchecker --fresh Metatheory.DivergenceWitness)
(cd proofs && lake env leanchecker --fresh Metatheory.FullAbstraction)
(cd proofs && lake env leanchecker --fresh Metatheory.Boudol)
(cd proofs && lake env leanchecker --fresh Metatheory.ProcessReduction)
(cd proofs && lake build Metatheory.InertPaths && lake env leanchecker --fresh Metatheory.InertPaths)
(cd proofs && lake build Metatheory.PrivateSteps && lake env leanchecker --fresh Metatheory.PrivateSteps)
(cd proofs && lake build Metatheory.ProcessPaths Metatheory.StaticRestrictions Metatheory.BoudolContexts)
(cd proofs && lake env leanchecker --fresh Metatheory)
(cd proofs && lake env leanchecker --fresh Metatheory.STLC)
(cd proofs && lake env leanchecker --fresh Metatheory.LambdaConfluence)
(cd proofs && lake env leanchecker --fresh Metatheory.LambdaNormalization)
(cd proofs && lake env leanchecker --fresh Metatheory.GradedSubstitution)
(cd proofs && lake env leanchecker --fresh Metatheory.LinearSubstitution)
(cd proofs && lake env leanchecker --fresh Metatheory.PatternBranch)
(cd proofs && lake env leanchecker --fresh Metatheory.ContextualCalculus)
(cd proofs && lake env leanchecker --fresh Metatheory.CartesianMachine)
(cd proofs && lake env leanchecker --fresh Metatheory.LensComposition)
(cd proofs && lake env leanchecker --fresh Metatheory.IndexedCost)
(cd proofs && lake env leanchecker --fresh Metatheory.DestinationModes)
(cd proofs && lake env leanchecker --fresh Metatheory.Stratification)
(cd proofs && lake env leanchecker --fresh Metatheory.FairRefinement)
(cd proofs && lake env leanchecker --fresh Metatheory.StringDiagrams)
(cd proofs && lake env leanchecker --fresh Metatheory.SortedNames)
(cd proofs && lake env leanchecker --fresh Metatheory.BinaryCut)
(cd proofs && lake env leanchecker --fresh Metatheory.RoleProjection)
(cd proofs && lake env leanchecker --fresh Metatheory.InitialRefusals)
(cd proofs && lake env leanchecker --fresh Metatheory.FusionCatalyst)
(cd proofs && lake env leanchecker --fresh Metatheory.SilentLaws)
(cd proofs && lake env leanchecker --fresh Metatheory.LocalNames)
(cd proofs && lake build Metatheory.GradedFork && lake env leanchecker --fresh Metatheory.GradedFork)
(cd proofs && lake env leanchecker --fresh Metatheory.Handlers)
(cd proofs && lake build Metatheory.ScopedForwarding && lake env leanchecker --fresh Metatheory.ScopedForwarding)
(cd proofs && lake env leanchecker --fresh Metatheory.Metasubstitution)
(cd proofs && lake env leanchecker --fresh Metatheory.FireTriangle)
(cd proofs && lake env leanchecker --fresh Metatheory.SessionDuality)
(cd proofs && lake env leanchecker --fresh Metatheory.SessionMacros)
(cd proofs && lake env leanchecker --fresh Metatheory.ParametricSecurity)
(cd proofs && lake env leanchecker --fresh Metatheory.NameIdentification)
(cd proofs && lake env leanchecker --fresh Metatheory.WilkePaths)
(cd proofs && lake env leanchecker --fresh Metatheory.WilkeBasic)
(cd proofs && lake build Metatheory.WilkeSegments && lake env leanchecker --fresh Metatheory.WilkeSegments)
(cd proofs && lake build Metatheory.WilkePriority && lake env leanchecker --fresh Metatheory.WilkePriority)
(cd proofs && lake build Metatheory.WilkeRuns && lake env leanchecker --fresh Metatheory.WilkeRuns)
(cd proofs && lake build Metatheory.WilkeComposition && lake env leanchecker --fresh Metatheory.WilkeComposition)
(cd proofs && lake build Metatheory.WilkeUnfold && lake env leanchecker --fresh Metatheory.WilkeUnfold)
(cd proofs && lake build Metatheory.WilkeExtrema && lake env leanchecker --fresh Metatheory.WilkeExtrema)
(cd proofs && lake build Metatheory.WilkeCompiler && lake env leanchecker --fresh Metatheory.WilkeCompiler)
(cd proofs && lake build Metatheory.AlternationFree Metatheory.CarreiroRecurrence)
(cd proofs && lake env leanchecker --fresh Metatheory.AlternationFree)
(cd proofs && lake env leanchecker --fresh Metatheory.CarreiroRecurrence)
(cd proofs && lake env leanchecker --fresh Metatheory.Wilke)
deno run tools/modal/finite.ts
deno test tools/ci-controller/tests/modal_profiles_test.ts
deno test tools/ci-controller/tests/graded_contexts_test.ts
deno test tools/ci-controller/tests/scoped_transformers_test.ts
deno test tools/ci-controller/tests/expansion_inputs_test.ts
deno test tools/ci-controller/tests/resource_differential_test.ts
deno test tools/ci-controller/tests/pattern_selection_test.ts
deno test tools/ci-controller/tests/contextual_trains_test.ts
deno test tools/ci-controller/tests/cartesian_machine_test.ts
deno test tools/ci-controller/tests/graded_rows_test.ts
deno test tools/ci-controller/tests/indexed_grade_test.ts
deno test tools/ci-controller/tests/destination_fill_test.ts
deno test tools/ci-controller/tests/strata_test.ts
deno test tools/ci-controller/tests/fair_refinement_test.ts
deno test tools/ci-controller/tests/string_diagrams_test.ts
deno test tools/ci-controller/tests/sorted_match_test.ts
deno test tools/ci-controller/tests/binary_cut_test.ts
deno test tools/ci-controller/tests/graded_sessions_test.ts
deno test tools/ci-controller/tests/role_projection_test.ts
deno test tools/ci-controller/tests/process_refinement_test.ts
deno test tools/ci-controller/tests/silent_steps_test.ts
deno test tools/ci-controller/tests/reaction_contexts_test.ts
deno test tools/ci-controller/tests/actor_encoding_test.ts
deno test tools/ci-controller/tests/nominal_scope_test.ts
deno test tools/ci-controller/tests/join_unfolding_test.ts
deno test tools/ci-controller/tests/timed_service_test.ts
deno test tools/ci-controller/tests/election_groups_test.ts
deno test tools/ci-controller/tests/name_fusion_test.ts
deno test tools/ci-controller/tests/expansion_order_test.ts
deno test tools/ci-controller/tests/scope_transport_test.ts
deno test tools/ci-controller/tests/graded_resumption_test.ts
deno test tools/ci-controller/tests/linear_session_test.ts
deno test tools/ci-controller/tests/cbpv_capture_test.ts
deno test tools/ci-controller/tests/parametric_observations_test.ts
deno test tools/ci-controller/tests/lambda_observations_test.ts
deno test tools/ci-controller/tests/encoding_controls_test.ts
deno test tools/ci-controller/tests/process_observations_test.ts
deno test tools/ci-controller/tests/private_return_test.ts
deno test tools/ci-controller/tests/time_thread_test.ts
deno run tools/case-study-iii/reachability.ts
deno test tools/ci-controller/tests/case_study_iii_test.ts
python3 scripts/check_spec.py
python3 -m unittest scripts.ci.test_specbib_fresh
```

At `915c6d6` the five modules in the earlier command added 28 audited declarations. For the current declarations, compare the emitted axiom sets with the [exact contract](../proofs/axiom-audit-contract.json). Expect all tests to pass, the observations above and no specification or generator drift. [Causal histories](calculi-l1-1-transition-system.md#510-nested-occurrences-and-message-dependencies) are a separate L1.1 candidate. The complete CI audit and its evidence links are recorded in the PR.
