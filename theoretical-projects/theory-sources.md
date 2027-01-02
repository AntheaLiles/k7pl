<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Sources of the theories evoked in the specification

This inventory continues the [theory inventory](notation-and-theory-coverage.md#theory-inventory) of
[#356](https://github.com/AntheaLiles/k7pl/pull/356). It answers one question for every theory the
specification evokes: which source supports the mention, and where none does, which primary source could.
It is not normative. It changes nothing in `spec/` or in the bibliography.

## Scope and method

- Specification read: `spec/Spec/` at the head of [#352](https://github.com/AntheaLiles/k7pl/pull/352),
  commit `36e0db34`. Line numbers refer to that commit. The inventory was first built at `1df65424`.
  Between the two commits only `C4/UnderlyingProcessCalculus.lean` and
  `C6/VerificationAndTestStrategies.lean` changed. Their line numbers were mapped through the diff, and
  the 97 added lines were read for new theories.
- Bibliography read: `wiki/references.json` at the same commit.
- Citations: every `{cite "…"}` was extracted, with comma-separated keys split. All 391 entries are cited
  at least once. No cited key is missing from the bibliography.
- Uncited theories: six read-only audits covered the chapters, the annex and the conclusion. Each listed the
  theories evoked, how they are evoked, and the keys present at each mention. Every location below was
  then checked against the text of the commit.
- Proposed sources: each was checked for existence in OpenAlex on 30 and 31 December 2026 with a title,
  author and year match. A match marked *likely* or *uncertain* still needs a look at the record.
- Citation rule of 27 December 2026: a claim about a language or a system cites its standard or norm
  where one exists, otherwise its reference article or book. A repository or a website only dates the
  state of an implementation. Without a normative or scientific reference the mention stays to establish,
  with no invented reference. The rule is recorded in [decisions](../wiki/decisions.md). The levels used
  below are, in order: standard or norm, reference article or book, versioned official manual, labelled
  community or author specification, to establish.

| Status | Meaning |
|---|---|
| cited | A bibliography key stands at the mention. |
| cited elsewhere | The bibliography holds a related entry, cited at another mention. |
| proposed | No key stands at the mention. A primary source is proposed and exists in OpenAlex. |
| to watch | No source is identified. The item stays open in the literature. |

A source that exists is not a source that fits. Relevance is proposed here, never decided. A published
result holds under its own hypotheses and never establishes a K7PL property by itself. Adding an entry to
the bibliography is a change to the specification: it waits for the author and for the writing phase,
once every dossier is done (VOC-2026-11-14-013).

## Summary

| Measure | Count |
|---|---|
| Bibliography entries, all cited | 391 |
| Entries grouped under 58 theories | 337 |
| Entries that are not theories, in 7 groups | 54 |
| Entries without DOI or URL | 20 |
| Theories evoked with at least one uncited mention | 140 |
| Of which with a proposed source | 127 |
| Of which cited elsewhere only | 10 |
| Of which to watch in the literature | 3 |
| Distinct proposed sources checked in OpenAlex | 170 |

## Theories with cited sources

Each bibliography entry is assigned to one theory. The last column gives the row of the
[#356 inventory](notation-and-theory-coverage.md#theories-treated-in-352) that covers the theory, or the
closest [area not yet inventoried](notation-and-theory-coverage.md#areas-not-yet-inventoried). The
assignment is proposed.

| Theory | Entries | Chapters | Row in #356 or closest area | Keys |
|---|---|---|---|---|
| λ-calculus, computability and observational equivalence | 5 | C1 | λ-calculus | `barendregtGeneralized1991`, `churchUnsolvableProblem1936`, `lassenEager2005`, `loaderNotes1998`, `wadlerPLFA2022` |
| System F and parametricity | 2 | C1, C2, C3 | Simply typed λ and System F | `girardProofsTypes1989`, `reynoldsTypesAbstraction1983` |
| Dependent types, erasure and indistinguishability | 20 | C1, C2, C3, C4, C6 | Dependent Π | `ABEL-VEZZOSI`, `abelGradedModalDependent2023`, `allaisBuiltinTypesViewed2023`, `atkeyPolynomialTimeDependent2024`, `choudhuryDependentDependencyCalculus2022`, `choudhuryGradedDependentType2021`, `DANIELSSON-ERASED`, `doreDependentMultiplicitiesDependent2025`, `felicissimoDefinitionalProofIrrelevance2025`, `HUANG`, `johannDeepInductionInduction2020`, `kuraCategoryTheoreticFrameworkDependent2026`, `liuConsistencyDependentCalculus2025`, `moonGradedModalDependent2021`, `sannierDependentCoeffectsLocal2026`, `seflProgrammingDependentAdditive2025`, `tejiscakDependentlyTypedCalculus2020`, `THEOCHARIS`, `vakarFrameworkDependentTypes2015`, `xiPractical1999` |
| Linear logic and its categorical models | 19 | C1, C2, C3, C4, C5, C6 | Linear logic and linear λ | `ALLAIS-MCBRIDE`, `bentonLinearLcalculusCategorical1993`, `BERNARDY`, `biermanWhatCategoricalModel1995`, `bluteStorageTensorialStrength1996`, `chirimarReferenceCountingComputational1996`, `gaboardiWhatModelSemantically2014`, `girardLinearLogic1987`, `hanukaevUnificationGradedSubstructural2026`, `haringtonCategoricalModelsLinear2025`, `hasegawaGirardTranslationLogical2000`, `herlihyModularSubstructuralConstraints2026`, `kanovichSubexponentialsNoncommutativeLinear2019`, `lemayCoderelictionsFreeExponential2021`, `licataFibrationalFrameworkSubstructural2017`, `PCPR18AdjointLogic`, `polakowNaturalDeductionIntuitionistic1999`, `SCHALK`, `vollmerMixedLinearGraded2024` |
| Resource and differential λ-calculi | 4 | C2, C3 | Resource and differential λ | `bluteDifferentialCategories2006`, `boudolMultiplicities1993`, `dominiciStandardization2012`, `ehrhardDifferentialLambda2003` |
| Graded types, coeffects and modes | 22 | C1, C2, C3, C4, C5, C6 | Graded λ, coeffects and modes | `acetoAxiomatizingTropicalSemirings2001`, `atkeySyntaxSemanticsQuantitative2018`, `bianchiniCoeffectsSharingMutation2022`, `bianchiniMultiGradedFeatherweightJava2023`, `brunelCoreQuantitativeCoeffect2014`, `choudhuryRecoveringPurityComonads2020`, `deamorimReallyNaturalLinear2014`, `demuijnck-hughesWiringCircuitsEasy2023`, `erikssonGradedModalType2025`, `fujiiFormalTheoryGraded2016`, `fukiharaGeneralizedBoundedLinear2021`, `gaboardiCombiningEffectsCoeffects2016`, `ghicaBoundedLinearTypes2014`, `hughesProgramSynthesisGraded2024`, `hughesResourcefulProgramSynthesis2021`, `liepeltSameCoeffectDifferent2026`, `lorenzenOxidizingOCamlModal2024`, `munch-maccagnoniResourcePolymorphism2018`, `orchardQuantitativeProgramReasoning2019`, `petricekCoeffects2014`, `sergeyModularHigherOrder2017`, `xieConaturalNumbersForm2025` |
| Call-by-push-value | 6 | C1, C3, C4 | CBPV | `levyAdjunctionModels2005`, `levyCallByPushValue1999`, `mcdermottExtendedCallbypushvalueReasoning2019`, `pedrotFireTriangleHow2020`, `sainatiTypingStrictness2026`, `torczonEffectsCoeffectsCallbypushvalue2024` |
| Monads, algebraic effects and handlers | 20 | C1, C2, C3, C4, C6 | Algebraic effects and handlers | `bauerProgrammingEffects2015`, `bergerMonadsAritiesTheir2012`, `brachthauserEffectsCapabilitiesEffect2020`, `deamorimSeparatedSharedEffects2023`, `devilhenaSeparationLogicEffect2021`, `gordonPolymorphicIterableSequential2021`, `hillerstromLiberatingEffects2016`, `hylandCombiningEffects2006`, `jakefecherAlgebraicEffectsOwnership2024`, `leijenKoka2014`, `moggiNotionsComputationMonads1991`, `orchardEmbeddingEffectSystems2014`, `phipps-costinContinuingWebAssemblyEffect2023`, `plotkinAdequacyLecture2001`, `plotkinAlgebraicOperations2003`, `plotkinHandlersAlgebraicEffects2009`, `schusterCompilingEffectHandlers2020`, `schwinghammerCoherenceSubsumptionMonadic2009`, `tangSoundlyHandlingLinearity2024`, `xieGeneralizedEvidencePassing2021` |
| Scoped and higher-order effects | 6 | C1, C2, C3, C5 | Algebraic effects and handlers | `bachpoulsenHeftyAlgebrasModular2023`, `bosmanCalculusScoped2024`, `lindleyScopedEffectsParameterized2024`, `matacheScopedEffectsScoped2025`, `pirogSyntaxScopes2018`, `vanderrestHeftyAlgebrasModular2025` |
| Control operators and continuations | 6 | C1, C3 | λμ and control | `biernackaOperationalFoundation2005`, `cairesLinearityControlEffects2017`, `curienDualityComputation2000`, `danvyAbstractingControl1990`, `downenClassicalCorecursionMechanics2023`, `parigotLambdaMuCalculus1992` |
| Explicit substitutions and syntax with binders | 6 | C3, C5 | Explicit substitutions (λσ) | `abadiExplicitSubstitutions1991`, `abelPOPLMarkReloadedMechanizing2019`, `allaisTypeScopeSafe2018`, `fioreFormalMetatheorySecondorder2022`, `kesnerSafeComposition2009`, `melliesTypedExplicitSubstitutions1995` |
| Nominal techniques | 4 | C4, C5 | Nominal calculus | `bojanczykAutomataTheoryNominal2014`, `pittsLocallyNameless2023`, `pittsNominalSetsNames2013`, `urbanNominal2013` |
| Pattern calculus | 2 | C5 | Pattern calculus | `jayFirstClassPatterns2009`, `jayPurePattern2006` |
| Rewriting and ρ-calculi | 4 | C4 | ρ-calculi | `cirsteaRewritingCalculus2001`, `cirsteaRhoCube2001`, `meredithReflective2005`, `niehrenConstraintsFree1995` |
| Combinatory logic and categorical machines | 4 | C5, C6 | Combinatory logic | `cousineauCategoricalAbstractMachine1987`, `curryGrundlagen1930`, `lambekFunctionalCompleteness1974`, `schoenfinkelBausteine1924` |
| κ-calculus | 1 | C5 | κ-calculus | `hasegawaDecomposing1995` |
| Object calculi | 1 | C5 | ς object calculus | `abadiPrimitiveObjects1996` |
| Rows, extensible records and lenses | 3 | C3 | ς object calculus | `fosterLensCombinators2007`, `leijenScopedLabels2005`, `morrisRows2019` |
| Destination calculus | 2 | C3 | Destinations and ownership | `bagrelDestinationCalculusLinear2025`, `bagrelDestinationCoq2025` |
| Refinement types and refinement systems | 2 | C2, C3, C6 | area: Value constraints, abstract interpretation, decision procedures, certificates | `knothLiquidResourceTypes2020`, `melliesFunctorsAreType2015` |
| Refinement calculus and refinement mappings | 3 | C2, C6 | Refinement calculus | `abadiRefinement1991`, `backCorrectRefinement1981`, `morganSpecifications1994` |
| Coherence, monoidal categories and string diagrams | 6 | C2, C4 | Chord diagrams | `delpeuchVicaryPlanar2022`, `HASEGAWA-TRACED`, `joyalStreetGeometry1991`, `kellyCoherenceClosedCategories1971`, `kellyLaplaza1980`, `selingerGraphical2011` |
| Containers and indexed containers | 3 | C1, C2 | area: Induction, coinduction, well-founded descent, guarded productivity | `altenkirchIndexedContainers2009`, `altenkirchIndexedContainers2015`, `damatoFormalisingInductiveCoinductive2025` |
| Initial algebras, final coalgebras and recursion schemes | 14 | C2, C3, C4 | area: Induction, coinduction, well-founded descent, guarded productivity | `ABEL-COALG`, `abelWellfoundedRecursionCopatterns2016`, `agdadevelopersAgdaSizedTypes2026`, `birdGeneralisedFoldsNested1999`, `downenStructuresStructuralRecursion`, `erwigInductiveGraphsFunctional2001`, `fuDependentlyTypedFolds2018`, `ghaniStreamProcessors2009`, `hinzeHistoDynamorphismsRevisited2013`, `hinzeUnifyingStructuredRecursion2016`, `kidneyFormalisingGraphAlgorithms2025`, `kurzApproximationNestedFixpoints2015`, `matthesRecursionNestedDatatypes2008`, `yangFantasticMorphismsWhere2022` |
| Lattice fixed points | 1 | C2, C6 | Modal μ-calculus | `tarskiLatticeFixpoint1955` |
| Modal μ-calculus and temporal logics | 8 | C1, C3, C4, C6 | Modal μ-calculus | `carreiroPowerWeak2020`, `damProofSystemsPiCalculus2003`, `emersonSometimesNotNever1986`, `janinExpressiveCompleteness1996`, `kozenPropositionalMuCalculus1983`, `lamportTemporalLogicActions1994`, `mendlerObservational2010`, `wilkeAlternatingTreeAutomata` |
| Modal λ-calculi | 1 | C1 | none | `kavvosManyWorldsModal2016` |
| Automata, categorical and coalgebraic automata | 13 | C1, C3, C4, C5 | area: Recognisers and transducers on words, trees and nested structures | `boccaliBicategoriesAutomataAutomata2023`, `colcombetAutomataCategoryGlued2017b`, `colcombetAutomataMinimizationFunctorial2020`, `heerdtCategoricalFrameworkLearning2022`, `heerdtTreeAutomataAlgebras2019`, `jiaDerivativebasedParserGenerator2021`, `kupkeCoalgebraicAutomataTheory2008`, `liFuzzyFiniteAutomata2005`, `loregianAutomataCoalgebrasCategories2024`, `pradicImplicitAutomataLcalculi`, `prattTransitionCancellationConcurrency2003`, `urbatAutomataLearningAlgebraic2020`, `yadavGeneralCategoricalFramework2022` |
| Parsing expression grammars | 2 | C4 | area: Recognisers and transducers on words, trees and nested structures | `fordPackratParsingSimple`, `fordParsingExpressionGrammars` |
| π-calculus and encodings | 10 | C1, C4, Concl. | π-calculus | `durierEager2022`, `gorlaEncodability2010`, `laneveSolos2003`, `milnerCalculusMobileProcessesI1992`, `milnerCalculusMobileProcessesII1992`, `milnerFunctionsProcesses1992`, `petersAnalysingEncodability2015`, `pierceBehavioralEquivalencePolymorphic2000`, `sangiorgiTrees2018`, `vanGlabbeekValidity2018` |
| CCS and behavioural equivalences | 4 | C1, C4 | CCS; τ (silent action) | `hennessyAlgebraicLaws1985`, `milnerCalculusCommunicatingSystems1980`, `milnerObservationalCongruence1989`, `parkConcurrencyAutomata1981` |
| CSP | 3 | C4 | CSP | `brookesTheory1984`, `fdrManual2010`, `hoareCommunicatingProcesses1978` |
| Fusion calculus | 3 | C4 | Fusion calculus | `parrowFusion1998`, `parrowTauFusion1998`, `victorHyperequivalence1998` |
| Psi-calculi and nominal transition systems | 2 | C4, C6 | Psi-calculi | `borgstromSortedSemanticFramework2016`, `parrowModalNominal2015` |
| Ambient calculi and spatial logics | 4 | C4, C6 | Ambient calculi | `cairesEliminationQuantifiers2006`, `cardelliAnytimeAnywhere2000`, `cardelliMobileAmbients2000`, `leviControllingInterference2000` |
| Bigraphs and reactive systems | 3 | C4 | Bigraphs | `leiferReactiveCongruences2000`, `milnerBigraphicalStructure2009`, `milnerBigraphicalSystems2001` |
| Chemical abstract machine, join-calculus and multiset rewriting | 4 | C1, C4 | Join-calculus; CHAM | `berryChemicalAbstractMachine1992`, `cervesatoLogicalMeetingPoint2004`, `fournetReflexiveCHAMJoincalculus1996`, `maAlgebraicPatternMatching2008` |
| Actor model | 8 | C4 | Actor model | `aghaFoundationActorComputation1997`, `clebschDenyCapabilities2015`, `clebschOrca2017`, `erlangExpressions`, `erlangProcesses`, `erlangSupervisorBehaviour`, `hewittUniversalModularActor1973`, `thatiMayTesting2002` |
| Binary session types | 20 | C3, C4, C6 | Session calculi; Graded sessions | `cairesLinearSessionAbstract2026`, `cairesSessionTypesIntuitionistic2010`, `castellanTwoSidesSame2019`, `dasParallelComplexityAnalysis`, `ekiciFormalisingAsynchronousSession2026`, `heuvelComparingSessionType2024`, `hondaLanguagePrimitives1998`, `hondaTypesDyadicInteraction1993`, `horneSessionSubtypingMultiparty2020`, `jacobsSelfDualDistillationSession2022`, `keizerSessionCoalgebrasCoalgebraic2021`, `lindleyTalkingBananasStructural2016`, `marshallReplicate2022`, `PADOVANI`, `saffrichBorrowingSessionTypes2025`, `thiemannLabeldependentSessionTypes`, `toninhoInterconnectabilitySessionBasedLogical2018`, `VAN-DEN-HEUVEL`, `wadlerPropositionsSessions2012`, `zalakainLeftovers2021` |
| Multiparty session types and choreographies | 3 | C4 | Multiparty sessions | `barwellCrashStop2025`, `cruzFilipeCore2018`, `hondaMultiparty2008` |
| Petri nets and event structures | 2 | C1, C4 | Petri nets | `esparzaImprovement1996`, `nielsenPetriNets1981` |
| Timed process calculi and timed automata | 4 | C6 | Timed and stochastic calculi | `alurModelChecking1993`, `mollerTemporal1989`, `nicollinOverview1992`, `wangCalculus1991` |
| Probabilistic and stochastic models | 5 | C4 | Probabilistic calculi; Timed and stochastic calculi | `antonelliCurryHowardMeet2022`, `ehrhardIntegrationCones2025`, `herescuProbabilistic2001`, `hillstonCompositionalApproachPerformance`, `parkerReachability2011` |
| Game semantics and geometry of interaction | 3 | C1, C6 | none | `CASTELLAN-PI`, `castellanGeometryCausalityMultitoken2023`, `oliveiravaleLayeredObjectbasedGame2022` |
| Datalog, deductive databases and provenance | 8 | C2, C4, C7 | Datalog | `abiteboulFoundationsDatabases1995`, `aptDeclarative1988`, `bancilhonRamakrishnan1986`, `DATAFUN`, `greenProvenance2007`, `kaminskiComplexityExpressivePower2022`, `sahebolamriBringYourOwn2023`, `zhaoEvaluatingDatalogSemirings2024` |
| Information flow and noninterference | 13 | C1, C2, C3, C4, C6 | area: Information flow, integrity, declassification, authority, side channels | `algehedSimpleNoninterferenceParametricity2019`, `bowmanNoninterferenceFree`, `chongRequiredInformationRelease2010`, `gouniSecurityReasoningSubstructural2026`, `gregersenMechanizedLogicalRelations2021`, `huntReconcilingShannonScott2023`, `marshallGradedModalTypes2023`, `rajaniGradedModalRelaxed2025`, `sabelfeldModelDelimitedInformation2004`, `smithNewTypeSystem2001`, `stefanAddressingCovertTermination2012`, `zagieboyloUsingInformationFlow2019`, `zdancewicObservationalDeterminism2003` |
| Cost semantics and amortised analysis | 12 | C1, C2, C4, C6 | area: Native parallel cost, locality, cache and communication | `chuHandlingExceptionsEffects`, `CICEK`, `cutlerDenotationalRecurrenceExtraction2020`, `dannerDenotationalSemanticsFoundation2022`, `EFFCOST`, `grodinAbstractionFunctionsTypes`, `grodinAmortizedAnalysisCoalgebra2024`, `kavvosRecurrenceExtractionFunctional`, `mannucciResourceBoundedTypeTheory2025`, `niuCostawareLogicalFramework2022`, `rajaniUnifyingTypetheoryHigherorder2021`, `walchAutomatedAmortisedAnalysis` |
| Weak memory and linearizability | 4 | C4, C6 | area: Weak memory, hardware consistency, provenance, separation, borrowing, reclamation | `kirkhamFoundationsEmpiricalMemory2020`, `lahavMakingWeakMemory2021`, `mevelFormalVerificationConcurrent2021`, `oliveiravaleCompositionalTheoryLinearizability2023` |
| Regions, ownership, uniqueness and memory reclamation | 8 | C3, C4, C6 | Destinations and ownership | `fluetMonadicRegions2006`, `gillTypesafeObservableSharing`, `grabmayerMaximalSharingLam`, `nowackiTrackingBorrowsRegular`, `oconnorCogentUniquenessTypes2021`, `REDDY-GLOBAL`, `REDDY-PASSIVITY`, `reinkingPerceusGarbageFree2021` |
| Full abstraction, secure and verified compilation | 7 | C6 | area: Categorical models of inclusion, conservativity and erasure | `fitzgibbonsRichWasmBringingSafe2024`, `pattersonNext700Compiler`, `RITTER-PITTS`, `sammlerHighlevelBenefitsLowlevel2020`, `vanstrydonckLinearCapabilitiesFully2019`, `wangCompCertELFVerifiedSeparate2020`, `wattWasmRefisabelleVerifiedMonadic2023` |
| Dataflow and streams | 2 | C2, C4 | none | `dilavoreMonoidalStreamsDataflow2022`, `leeProblemThreads2006` |
| Macros, hygiene and staging | 3 | C5 | none | `clingerHygienicMacroTechnology`, `kovacsClosurefreeFunctionalProgramming2024`, `pombrioHygienicResugaringCompositional` |
| Type classes, implicits and coherence | 4 | C5 | none | `BOTTU`, `racordonStateCoherenceLand2025`, `schrijversCOCHISStableCoherent2019`, `VIVIEN` |
| Module systems | 1 | C6 | none | `leroySyntacticTheoryType1996` |
| Arithmetic: division by zero, floating point, error analysis | 4 | C3, C4 | none | `bergstraDivisionZeroCommon2015`, `carlstromWheelsDivisionZero2004`, `ieeeIEEEStandardFloatingPoint2019`, `kellisonBeanLanguageBackward2025` |
| Predicative classification | 1 | C1 | none | `caporasoPredicativeApproachClassification2001` |
| Quantum λ-calculus | 1 | C1 | Quantum calculi | `selingerValironQuantum2006` |
| Semantics and syntax (survey) | 1 | C6 | none | `curienSemanticsSyntax2022` |

## Theories evoked without a citation

A row lists only the mentions that carry no key. *Already in the bibliography* names related entries
cited elsewhere in the specification. The proposed source is the primary publication found for the
theory; its fit to the K7PL use stays to be judged.

### Semantics and metatheory

| Theory | Uncited mentions | Evoked as | Already in the bibliography | Proposed source | Status | Note |
|---|---|---|---|---|---|---|
| Structural (small-step) operational semantics, evaluation contexts | `C4/OperationalSemantics.lean:16, 26`; `C3/TypeGrammar.lean:30`; `C6.lean:33` | foundation | — | [Plotkin 2004](https://doi.org/10.1016/j.jlap.2004.05.001) | proposed | — |
| Labelled transition systems; Kripke structures | `C4/OperationalSemantics.lean:36-59`; `C6/VerificationAndTestStrategies.lean:110, 274, 312` | foundation | — | [Keller 1976](https://doi.org/10.1145/360248.360251); [Kripke 1963](https://openalex.org/W7248470926) | proposed | — |
| Labelled partial-order traces; causality | `C4/OperationalSemantics.lean:32`; `C3/TypingRules.lean:1436`; `C6/VerificationAndTestStrategies.lean:85` | foundation | `nielsenPetriNets1981` (event structures) | [Pratt 1986](https://doi.org/10.1007/bf01379149); [Mazurkiewicz 1987](https://doi.org/10.1007/3-540-17906-2_30) (likely) | proposed | — |
| Type safety: progress, preservation, canonical forms | `C4/OperationalSemantics.lean:27, 533, 635, 659`; `C3/OpenStructuresEffectsAndMetatheory.lean:238`; `C6/WhatTheSolverReturns.lean:465` | used | `loaderNotes1998`, `wadlerPLFA2022` (C1) | [Wright and Felleisen 1994](https://doi.org/10.1006/inco.1994.1093) | proposed | — |
| Substitution lemma; capture-avoiding substitution, α-equivalence, freshness | `C2/SixMetatheorySchemas.lean:34-70`; `C4/OperationalSemantics.lean:27, 220`; `C5/ElaborationTheorem.lean:64` | foundation | `pombrioHygienicResugaringCompositional` (C5, α-equivalence) | [de Bruijn 1972](https://doi.org/10.1016/1385-7258(72)90034-0); [Pierce 2002](https://openalex.org/W1557561422) | proposed | — |
| Logical relations and the fundamental lemma | `C3/TypeGrammar.lean:27`; `C4/OperationalSemantics.lean:808, 934-1019`; `C2/ExponentialComonadAndFragments.lean:209` | foundation | `gregersenMechanizedLogicalRelations2021` (C6), `reynoldsTypesAbstraction1983` (C2) | [Tait 1967](https://doi.org/10.2307/2271658); [Statman 1985](https://doi.org/10.1016/s0019-9958(85)80001-2) | proposed | Plotkin's 1973 report was not found in OpenAlex. |
| Relational parametricity | `C2/RefinementSystem.lean:208`; `C5/SpecialisedNotations.lean:168`; `C6.lean:53` | used | `reynoldsTypesAbstraction1983`, `algehedSimpleNoninterferenceParametricity2019` | [Wadler 1989](https://doi.org/10.1145/99370.99404) | proposed | — |
| Contextual (observational) equivalence | `C1/GerminalAxiomatics.lean:828`; `C2/RefinementSystem.lean:238` | defined | — | [Morris 1968](https://openalex.org/W2141568518) | proposed | — |
| Full abstraction | `Conclusion.lean:92`; `C2/ExponentialComonadAndFragments.lean:30`; `C4/UnderlyingProcessCalculus.lean:243` | named; goal | `petersAnalysingEncodability2015` (C4), `vanstrydonckLinearCapabilitiesFully2019` (C6) | [Milner 1977](https://doi.org/10.1016/0304-3975(77)90053-6); [Plotkin 1977](https://doi.org/10.1016/0304-3975(77)90044-5) | proposed | — |
| Simulation and forward simulation of a translation | `C1/ReadingGuide.lean:120`; `C2/SixMetatheorySchemas.lean:254`; `C4/OperationalSemantics.lean:823`; `C4/UnderlyingProcessCalculus.lean:546`; `C5/SpecialisedNotations.lean:323` | open obligation | `petersAnalysingEncodability2015` (operational correspondence) | [Milner 1971](https://openalex.org/W2162844904); [Lynch and Vaandrager 1995](https://doi.org/10.1006/inco.1995.1134) (likely) | proposed | — |
| Definitional interpreters; environment abstract machine | `C4/OperationalSemantics.lean:802-818` | compared | `reynoldsGEDANKENSimpleTypeless1970` (GEDANKEN, not the interpreters) | [Reynolds 1972](https://doi.org/10.1145/800194.805852); [Landin 1964](https://doi.org/10.1093/comjnl/6.4.308) | proposed | C4 names Reynolds and GEDANKEN at line 817 without a key. |
| Continuation-passing translation; call-by-name and call-by-value | `C4/OperationalSemantics.lean:1263` | used | `danvyAbstractingControl1990`, `biernackaOperationalFoundation2005` (C1) | [Plotkin 1975](https://doi.org/10.1016/0304-3975(75)90017-1) | proposed | — |
| Call-by-push-value as the evaluation order | `C4/OperationalSemantics.lean:514, 1263`; `C4/UnderlyingProcessCalculus.lean:491` | foundation | `levyCallByPushValue1999`, `levyAdjunctionModels2005` | — | cited elsewhere | — |
| Lazy evaluation | `C5/UniversalSExpressions.lean:244` | used | `hudakHistoryHaskellBeing2007` (C1) | [Friedman and Wise 1976](https://openalex.org/W1525140360) | proposed | Henderson and Morris 1976 matched only its proceedings volume. |
| Undecidability of semantic program equivalence | `C6/WhatTheSolverReturns.lean:426` | named | — | [Rice 1953](https://doi.org/10.1090/s0002-9947-1953-0053041-6) | proposed | — |
| Verified compiler correctness | `C1/Postulates.lean:54` | used | `pattersonNext700Compiler`, `wangCompCertELFVerifiedSeparate2020` (C6) | [Leroy 2009](https://doi.org/10.1145/1538788.1538814) | proposed | — |

### Types

| Theory | Uncited mentions | Evoked as | Already in the bibliography | Proposed source | Status | Note |
|---|---|---|---|---|---|---|
| Existential types (pack and unpack) | `C1/Postulates.lean:89`; `C2/RefinementSystem.lean:224`; `C6/CompilationProcess.lean:127` | used | `algehedSimpleNoninterferenceParametricity2019` (C2) | [Mitchell and Plotkin 1988](https://doi.org/10.1145/44501.45065) | proposed | — |
| Iso-recursive types and positivity | `C3/TypeGrammar.lean:40, 117`; `C4/OperationalSemantics.lean:208` | used | — | [Mendler 1991](https://doi.org/10.1016/0168-0072(91)90069-x); [Pierce 2002](https://openalex.org/W1557561422) | proposed | — |
| Bounded quantification | `C3/TypingRules.lean:490` | excluded | — | [Breazu-Tannen et al. 1991](https://doi.org/10.1016/0890-5401(91)90055-7) | proposed | The text names Breazu-Tannen without a key. |
| Hindley–Milner and Damas–Milner inference | `C3/GradedSystem.lean:424`; `C6/CompilationProcess.lean:97` | excluded; compared | `deamorimReallyNaturalLinear2014` (C3, C6) | [Hindley 1969](https://doi.org/10.1090/s0002-9947-1969-0253905-6); [Milner 1978](https://doi.org/10.1016/0022-0000(78)90014-4); [Damas and Milner 1982](https://doi.org/10.1145/582153.582176) | proposed | The text names Damas and Milner without a key. |
| Bidirectional type checking | `C3/GradedSystem.lean:415`; `C6/CompilationProcess.lean:100` | used | `moonGradedModalDependent2021`, `orchardQuantitativeProgramReasoning2019` | [Dunfield and Krishnaswami 2021](https://doi.org/10.1145/3450952) | proposed | Survey. |
| Polymorphic recursion | `AnnexA/LayerBoundariesAndCompositionDiscipline.lean:48`; `C6/CompilationProcess.lean:201` | excluded | — | [Henglein 1993](https://doi.org/10.1145/169701.169692) | proposed | — |
| Formal definition of Standard ML | `C3/TermGrammar.lean:51` | compared | `macqueenHistoryStandardML2020` (C6) | [Milner et al. 1997](https://openalex.org/W1546727036) | proposed | — |
| Behavioural subtyping (Liskov substitution) | `C3/OpenStructuresEffectsAndMetatheory.lean:303` | used | — | [Liskov and Wing 1994](https://doi.org/10.1145/197320.197383) | proposed | The text names Liskov without a key. |
| Representation independence | `C3/ValueConstraints.lean:469` | used | — | [Mitchell 1986](https://doi.org/10.1145/512644.512669) | proposed | — |
| Phase distinction | `C2/RefinementSystem.lean:188` | used | `niuCostawareLogicalFramework2022`, `THEOCHARIS` | [Harper, Mitchell and Moggi 1990](https://doi.org/10.1145/96709.96744) | proposed | — |
| Precision order and the gradual guarantee | `C1/Postulates.lean:112`; `C2/AdjunctionsAndEnrichment.lean:466`; `C3/GradedSystem.lean:155` | foundation | — | [Siek et al. 2015](https://doi.org/10.4230/lipics.snapl.2015.274) (likely) | proposed | — |
| Typed holes | `C5/UniversalSExpressions.lean:223`; `C7/CaseStudyIIInteractiveDevelopmentAndLibrary.lean:34` | foundation | — | [Omar et al. 2017](https://doi.org/10.1145/3009837.3009900) | proposed | — |
| Universes and Martin-Löf type theory | `C6/WhatTheSolverReturns.lean:393` | compared | `tejiscakDependentlyTypedCalculus2020`, `felicissimoDefinitionalProofIrrelevance2025` | [Martin-Löf 1984](https://openalex.org/W569543113) | proposed | Line 398 says “la même source” without a key. |
| Homotopy type theory and univalence | `C1/ReadingGuide.lean:192` | excluded | `ABEL-VEZZOSI` (C3) | [Univalent Foundations Program 2013](https://doi.org/10.48550/arxiv.1308.0729) | proposed | — |
| Cubical type theory | `C1/ReadingGuide.lean:201`; `C2/AlgebrasCoalgebrasAndFixedPoints.lean:239` | named | — | [Cohen et al. 2018](https://doi.org/10.4230/lipics.types.2015.5) (uncertain) | proposed | OpenAlex match rated uncertain; authors and year agree. |
| Refinement and liquid types | `C1/Introduction.lean:40`; `C3/ValueConstraints.lean:24`; `C4/OperationalSemantics.lean:714` | foundation | `knothLiquidResourceTypes2020`, `melliesFunctorsAreType2015` | [Freeman and Pfenning 1991](https://doi.org/10.1145/113446.113468) (likely); [Rondon, Kawaguchi and Jhala 2008](https://doi.org/10.1145/1375581.1375602) | proposed | C3 names Rondon, Kawaguchi and Jhala without a key. |
| Typestate | `C1/GerminalAxiomatics.lean:653`; `C3/ValueConstraints.lean:63`; `C5/SpecialisedNotations.lean:201` | used | `coblenzCanAdvancedType2020` (empirical study) | [Strom and Yemini 1986](https://doi.org/10.1109/tse.1986.6312929) | proposed | — |
| Units of measure | `C1/Postulates.lean:79`; `C3/ValueConstraints.lean:86` | used | — | [Kennedy 1997](https://doi.org/10.1145/263699.263761) | proposed | — |
| Uniqueness types | `C3/GradedSystem.lean:430` | used | `oconnorCogentUniquenessTypes2021` (C6) | [Barendsen and Smetsers 1993](https://doi.org/10.1007/3-540-57529-4_42) | proposed | C3 names Clean at line 432. |
| Row types and row polymorphism | `C1/ReadingGuide.lean:189`; `C6/CompilationProcess.lean:133` | used | `morrisRows2019`, `leijenScopedLabels2005` (C3) | [Wand 1987](https://openalex.org/W1549804464); [Rémy 1989](https://doi.org/10.1145/75277.75284) | proposed | — |
| Lenses | `C5/SpecialisedNotations.lean:303` | used | `fosterLensCombinators2007` (C3) | — | cited elsewhere | — |
| Pre- and postconditions (design by contract) | `C5/UniversalSExpressions.lean:326` | used | — | [Meyer 1992](https://doi.org/10.1109/2.161279); [Findler and Felleisen 2002](https://doi.org/10.1145/581478.581484) | proposed | — |
| Applicative idiom brackets | `C5/UniversalSExpressions.lean:242` | used | — | [McBride and Paterson 2008](https://doi.org/10.1017/s0956796807006326) | proposed | — |
| Type-and-effect systems | `C1/GerminalAxiomatics.lean:477`; `C4/OperationalSemantics.lean:530` | foundation | — | [Lucassen and Gifford 1988](https://doi.org/10.1145/73560.73564); [Wadler and Thiemann 2003](https://doi.org/10.1145/601775.601776) | proposed | — |
| Narrowing | `C3/ValueConstraints.lean:26`; `C5/UniversalSExpressions.lean:329`; `C7/CaseStudyIIInteractiveDevelopmentAndLibrary.lean:36`; `C6/CompilationProcess.lean:139`; `C6/WhatTheSolverReturns.lean:260` | used | — | [Antoy, Echahed and Hanus 1994](https://doi.org/10.1145/174675.177899) (likely) | proposed | Set aside by F-G1 (sedimentation, 1 January 2027): functional-logic narrowing is not the narrowing `spec/` uses. See [the sources settled by sedimentation](#sources-settled-by-sedimentation-1-january-2027). |
| Property-based testing | `C3/OpenStructuresEffectsAndMetatheory.lean:183`; `C6/CompilationProcess.lean:311`; `C6/WhatTheSolverReturns.lean:135` | used | — | [Claessen and Hughes 2000](https://doi.org/10.1145/351240.351266) | proposed | A testing method, kept because the text uses it as a hypothesis. |

### Categories

| Theory | Uncited mentions | Evoked as | Already in the bibliography | Proposed source | Status | Note |
|---|---|---|---|---|---|---|
| Symmetric monoidal closed categories; tensor–hom adjunction | `C1/Postulates.lean:49`; `C2/AmbientCategory.lean:24-38` | foundation | — | [Eilenberg and Kelly 1966](https://doi.org/10.1007/978-3-642-99902-4_22); [Mac Lane 1971](https://doi.org/10.1007/978-1-4612-9839-7) | proposed | — |
| Monoidal coherence (Kelly–Mac Lane) | `C1/ReadingGuide.lean:102`; `C2/AmbientCategory.lean:26` | foundation | `kellyCoherenceClosedCategories1971`, `bentonLinearLcalculusCategorical1993` (C2) | [Mac Lane 1963](https://openalex.org/W7249051542) | proposed | — |
| Categorical semantics of typed terms | `C1/ReadingGuide.lean:142`; `C2/AmbientCategory.lean:43`; `C6.lean:59` | foundation | — | [Lambek and Scott 1986](https://openalex.org/W7249244418) | proposed | — |
| Yoneda lemma, opposite and free categories | `C2/AdjunctionsAndEnrichment.lean:63`; `C4/SystemScale.lean:451`; `C6/WhatTheSolverReturns.lean:312` | used | — | [Mac Lane 1971](https://doi.org/10.1007/978-1-4612-9839-7) | proposed | — |
| Seely and Lafont categories | `C2/ExponentialComonadAndFragments.lean:33, 584` | foundation | `SCHALK`, `biermanWhatCategoricalModel1995` | [Seely 1989](https://doi.org/10.1090/conm/092/1003210) | proposed | — |
| Linear/non-linear adjunction | `C1/GerminalAxiomatics.lean:117`; `C2/ExponentialComonadAndFragments.lean:561` | compared; foundation | `haringtonCategoricalModelsLinear2025`, `bentonLinearLcalculusCategorical1993` | [Benton 1995](https://doi.org/10.1007/bfb0022251) | proposed | C2 names Benton without a key at line 561. |
| Kleisli and Eilenberg–Moore constructions | `C1/GerminalAxiomatics.lean:123`; `C2/ExponentialComonadAndFragments.lean:35`; `C2/AlgebrasCoalgebrasAndFixedPoints.lean:79` | used | `fujiiFormalTheoryGraded2016` | [Kleisli 1965](https://doi.org/10.1090/s0002-9939-1965-0177024-4); [Eilenberg and Moore 1965](https://doi.org/10.1215/ijm/1256068141) | proposed | C2 line 79 says “la même source” without a key. |
| Monoidal comonads and their coalgebras | `C2/ExponentialComonadAndFragments.lean:658-666` | foundation | — | — | to watch | The text cites only “la littérature”. To watch in the literature. |
| Preorder-enriched categories | `C1/ReadingGuide.lean:106`; `C2/AdjunctionsAndEnrichment.lean:96` | foundation | — | [Kelly 1982](https://openalex.org/W1507692549) | proposed | — |
| *-autonomous categories | `C3/ValueConstraints.lean:245-246` | excluded | — | [Barr 1979](https://doi.org/10.1007/bfb0064579) | proposed | — |
| Initial algebras, Lambek's lemma, catamorphisms | `C1/ReadingGuide.lean:188`; `C2/AlgebrasCoalgebrasAndFixedPoints.lean:26-44`; `C4/LocalScale.lean:188` | foundation | `allaisTypeScopeSafe2018`, `fioreFormalMetatheorySecondorder2022` (C5) | [Lambek 1968](https://doi.org/10.1007/bf01110627); [Goguen et al. 1977](https://doi.org/10.1145/321992.321997); [Meijer, Fokkinga and Paterson 1991](https://doi.org/10.1007/3540543961_7); [Hutton 1999](https://doi.org/10.1017/s0956796899003500) | proposed | — |
| Final coalgebras, anamorphisms, actors as coalgebras | `C2/AlgebrasCoalgebrasAndFixedPoints.lean:167, 250`; `C4/UnderlyingProcessCalculus.lean:409` | foundation | `abelWellfoundedRecursionCopatterns2016`, `keizerSessionCoalgebrasCoalgebraic2021` | [Rutten 2000](https://doi.org/10.1016/s0304-3975(00)00056-6) | proposed | — |
| Presheaf semantics of binding | `C5/SpecialisedNotations.lean:240` | named | `fioreFormalMetatheorySecondorder2022` | [Fiore, Plotkin and Turi 1999](https://doi.org/10.1109/lics.1999.782615) | proposed | Fiore and Szamozvancev are cited at C5/SpecialisedNotations.lean:137. |

### Linear and substructural

| Theory | Uncited mentions | Evoked as | Already in the bibliography | Proposed source | Status | Note |
|---|---|---|---|---|---|---|
| Substructural fragments: linear, affine, relevant, cartesian | `C1/ReadingGuide.lean:180`; `C3/GradedSystem.lean:89-156`; `C4/OperationalSemantics.lean:424` | foundation | `girardLinearLogic1987`, `hanukaevUnificationGradedSubstructural2026` | [Anderson and Belnap 1975](https://openalex.org/W1593617641) | proposed | Relevant logic is excluded from the normative scope. |
| Cut elimination | `C4/OperationalSemantics.lean:1232`; `C4/SystemScale.lean:804` | used | `licataFibrationalFrameworkSubstructural2017`, `kanovichSubexponentialsNoncommutativeLinear2019` | [Gentzen 1935](https://doi.org/10.1007/bf01201353) | proposed | — |
| Implicit computational complexity: bounded linear logic, safe recursion, LFPL | `C1/GerminalAxiomatics.lean:483-501` | compared; not claimed | `ghicaBoundedLinearTypes2014`, `atkeyPolynomialTimeDependent2024`, `caporasoPredicativeApproachClassification2001` | [Girard, Scedrov and Scott 1992](https://doi.org/10.1016/0304-3975(92)90386-t); [Bellantoni and Cook 1992](https://doi.org/10.1007/bf01201998); [Hofmann 2003](https://doi.org/10.1016/s0890-5401(03)00009-9) | proposed | C1 names LFPL at line 501; Hofmann is not cited. |
| Ordered (non-commutative) contexts | `C4/UnderlyingProcessCalculus.lean:531` | obstacle | `polakowNaturalDeductionIntuitionistic1999` (C3) | — | cited elsewhere | — |
| Fractional permissions | `C1/Postulates.lean:103`; `C4/ActorScale.lean:214` | foundation | — | [Boyland 2003](https://doi.org/10.1007/3-540-44898-5_4) | proposed | — |
| Linear capabilities and the capability lemma | `C1/Postulates.lean:294`; `C2/SixMetatheorySchemas.lean:259`; `C3/TypingRules.lean:1199`; `C4/MemoryModels.lean:26` | foundation | `vanstrydonckLinearCapabilitiesFully2019` (C6) | [Walker, Crary and Morrisett 2000](https://doi.org/10.1145/363911.363923); [Dennis and Van Horn 1966](https://doi.org/10.1145/365230.365252) | proposed | Confirmed by F-C5 (sedimentation, 1 January 2027): Dennis and Van Horn for the origin, Walker, Crary and Morrisett for linearity; Miller 2006 only attests the genealogy. A source for « autorité ambiante » stays to establish. |
| Separation logic | `C1/Postulates.lean:279`; `C2/AmbientCategory.lean:57` | foundation | `devilhenaSeparationLogicEffect2021`, `mevelFormalVerificationConcurrent2021` | [Reynolds 2002](https://doi.org/10.1109/lics.2002.1029817) | proposed | — |
| Region-based memory management | `C1/Postulates.lean:135`; `C4/MemoryModels.lean:158-211` | foundation | `fluetMonadicRegions2006` (C4 ActorScale) | [Tofte and Talpin 1997](https://doi.org/10.1006/inco.1996.2613) | proposed | — |
| Hash-consing and observable sharing | `C4/MemoryModels.lean:197, 213` | used | `gillTypesafeObservableSharing` | [Filliâtre and Conchon 2006](https://doi.org/10.1145/1159876.1159880); [Claessen and Sands 1999](https://doi.org/10.1007/3-540-46674-6_7) | proposed | — |

### Grades, effects, cost

| Theory | Uncited mentions | Evoked as | Already in the bibliography | Proposed source | Status | Note |
|---|---|---|---|---|---|---|
| Ordered semirings and truncated subtraction | `C1/Introduction.lean:40`; `C2/ExponentialComonadAndFragments.lean:60-81`; `C3/TypeGrammar.lean:54` | foundation | `abelGradedModalDependent2023`, `mannucciResourceBoundedTypeTheory2025` | [Golan 1999](https://doi.org/10.1007/978-94-015-9333-5) | proposed | — |
| Effect quantales | `C1/GerminalAxiomatics.lean:331`; `C3/TypeGrammar.lean:50`; `C4/OperationalSemantics.lean:371`; `C5/WhatAMacroDeclares.lean:92` | foundation | `gordonPolymorphicIterableSequential2021` | [Gordon 2017](https://doi.org/10.4230/lipics.ecoop.2017.13); [Abramsky and Vickers 1993](https://doi.org/10.1017/s0960129500000189) | proposed | — |
| Monads as notions of computation | `C1/GerminalAxiomatics.lean:443` | foundation | `moggiNotionsComputationMonads1991` | [Moggi 1989](https://doi.org/10.1109/lics.1989.39155) | proposed | — |
| Indexed and parametric graded monads; effect monoids with suprema | `C3/TypeGrammar.lean:26`; `C3/TypingRules.lean:950`; `C2/SixMetatheorySchemas.lean:179` | foundation | `kuraCategoryTheoreticFrameworkDependent2026`, `orchardEmbeddingEffectSystems2014` | [Katsumata 2014](https://doi.org/10.1145/2535838.2535846); [Orchard, Wadler and Eades 2020](https://doi.org/10.4204/eptcs.317.2) (likely) | proposed | — |
| Algebraic effects and handlers | `C1/GerminalAxiomatics.lean:267`; `C3/TermGrammar.lean:69`; `C4/UnderlyingProcessCalculus.lean:846` | foundation | `plotkinAlgebraicOperations2003`, `plotkinHandlersAlgebraicEffects2009`, `bauerProgrammingEffects2015` (C2) | — | cited elsewhere | — |
| Work–depth cost model | `C1/Postulates.lean:126`; `C2/ExponentialComonadAndFragments.lean:220`; `C3/TypeGrammar.lean:122` | foundation | `mannucciResourceBoundedTypeTheory2025` | [Blelloch 1996](https://doi.org/10.1145/227234.227246); [Blelloch and Greiner 1995](https://doi.org/10.1145/224164.224210) | proposed | — |
| Amortised analysis by the potential method | `C4/OperationalSemantics.lean:700-714`; `C1/Postulates.lean:145` | used | `rajaniUnifyingTypetheoryHigherorder2021`, `grodinAmortizedAnalysisCoalgebra2024` (C2), `okasakiPurelyFunctionalData` (C1) | [Tarjan 1985](https://doi.org/10.1137/0606031) | proposed | — |
| Cost semantics by ticks | `C4/OperationalSemantics.lean:146` | defined | `niuCostawareLogicalFramework2022` | [Danielsson 2008](https://doi.org/10.1145/1328438.1328457); [Sands 1990](https://openalex.org/W13464817) | proposed | — |
| Worst-case execution time | `C1/Postulates.lean:255` | used | — | [Wilhelm et al. 2008](https://doi.org/10.1145/1347375.1347389) | proposed | — |
| Interval arithmetic | `C4/MemoryModels.lean:51` | used | — | [Moore, Kearfott and Cloud 2009](https://doi.org/10.1137/1.9780898717716) | proposed | Moore's 1966 book was not found in OpenAlex. |
| Satisfiability modulo theories and decision procedures | `C3/GradedSystem.lean:421, 467`; `C3/OpenStructuresEffectsAndMetatheory.lean:305`; `AnnexA.lean:43`; `C5/InPractice.lean:158` | used | `fstarUnderstandingZ3` (documentation) | [Nelson and Oppen 1979](https://doi.org/10.1145/357073.357079); [de Moura and Bjørner 2008](https://doi.org/10.1007/978-3-540-78800-3_24) | proposed | — |

### Recursion and automata

| Theory | Uncited mentions | Evoked as | Already in the bibliography | Proposed source | Status | Note |
|---|---|---|---|---|---|---|
| Least fixed points by iteration on finite lattices | `C1/Introduction.lean:44`; `C3/TypeGrammar.lean:76`; `C4/OperationalSemantics.lean:231`; `C4/UnderlyingProcessCalculus.lean:369`; `C6/CompilationProcess.lean:27` | foundation | `tarskiLatticeFixpoint1955`, `DATAFUN` | [Cousot and Cousot 1979](https://doi.org/10.2140/pjm.1979.82.43) | proposed | Kleene's 1952 book was not found in OpenAlex. |
| Well-founded measures and termination | `C2/AlgebrasCoalgebrasAndFixedPoints.lean:53, 98-99, 129, 140`; `C3/GradedSystem.lean:555`; `C5/UniversalSExpressions.lean:52` | foundation | — | [Floyd 1967](https://doi.org/10.1090/psapm/019/0235771) | proposed | — |
| Termination by structural recursion | `C1/Introduction.lean:42` | foundation | `matthesRecursionNestedDatatypes2008` | [Abel and Altenkirch 2002](https://doi.org/10.1017/s0956796801004191) | proposed | — |
| Sized types | `C6/CompilationProcess.lean:64` | used | `abelWellfoundedRecursionCopatterns2016` | [Hughes, Pareto and Sabry 1996](https://doi.org/10.1145/237721.240882) | proposed | — |
| Productivity and guarded recursion | `C1/ReadingGuide.lean:184`; `C4/Introduction.lean:54`; `C4/UnderlyingProcessCalculus.lean:401`; `C5/UniversalSExpressions.lean:48` | foundation | `xieConaturalNumbersForm2025` (C2) | [Sijtsma 1989](https://doi.org/10.1145/69558.69563); [Coquand 1994](https://doi.org/10.1007/3-540-58085-9_72); [Nakano 2000](https://doi.org/10.1109/lics.2000.855774) | proposed | — |
| Topological sorting | `C2/SixMetatheorySchemas.lean:101-106`; `C3/ValueConstraints.lean:380` | used | — | [Kahn 1962](https://doi.org/10.1145/368996.369025) | proposed | — |
| Finite automata, subset construction, Myhill–Nerode | `C1/Introduction.lean:32`; `C3/TypingRules.lean:999`; `C4/LocalScale.lean:38`; `C4/UnderlyingProcessCalculus.lean:602` | foundation | `yadavGeneralCategoricalFramework2022`, `bojanczykAutomataTheoryNominal2014` | [Rabin and Scott 1959](https://doi.org/10.1147/rd.32.0114); [Nerode 1958](https://doi.org/10.1090/s0002-9939-1958-0135681-9) | proposed | C4 names Nerode without a key. |
| Pushdown automata and visibly pushdown languages | `C2/AlgebrasCoalgebrasAndFixedPoints.lean:520`; `C4/LocalScale.lean:39` | used | `jiaDerivativebasedParserGenerator2021` | [Schützenberger 1963](https://doi.org/10.1016/s0019-9958(63)90306-1); [Alur and Madhusudan 2004](https://doi.org/10.1145/1007352.1007390) | proposed | — |
| Context-free grammars | `C6.lean:33` | named | — | [Chomsky 1956](https://doi.org/10.1109/tit.1956.1056813) | proposed | — |
| Brzozowski derivatives | `C6.lean:44` | compared | `nowackiTrackingBorrowsRegular` | [Brzozowski 1964](https://doi.org/10.1145/321239.321249) | proposed | — |
| Regular-expression denial of service | `C4/LocalScale.lean:53` | named | — | [Davis et al. 2018](https://doi.org/10.1145/3236024.3236027) | proposed | Empirical study. |
| Coroutines and asymmetric semicoroutines | `C4/LocalScale.lean:198`; `C7/CaseStudyINativeReactiveArchitecture.lean:48` | used | — | [Conway 1963](https://doi.org/10.1145/366663.366704); [de Moura and Ierusalimschy 2009](https://doi.org/10.1145/1462166.1462167) | proposed | — |
| Truncations of fixed points in the general mixed case | `C2/AlgebrasCoalgebrasAndFixedPoints.lean:191` | open literature item | `damatoFormalisingInductiveCoinductive2025`, `kurzApproximationNestedFixpoints2015` | — | to watch | The specification marks this block `unresolved`. To watch in the literature. |
| Descriptive set theory: analytic sets and a diagonal argument | `C6/VerificationAndTestStrategies.lean:195-198` | proof method of the Lean separation | `carreiroPowerWeak2020` (line 183) | [Kechris 1995](https://doi.org/10.1007/978-1-4612-4190-4) | proposed | The text names no theory. Countable unions and intersections of approximations, projections of closed relations and a diagonal step are the tools of analytic sets. Added in #352 after 1df65424. |

### Syntax and macros

| Theory | Uncited mentions | Evoked as | Already in the bibliography | Proposed source | Status | Note |
|---|---|---|---|---|---|---|
| S-expressions, homoiconicity and quasiquotation | `C5.lean:75`; `C5/UniversalSExpressions.lean:26` | foundation | `kylhekuTxrReferenceManual`, `gerbilSchemeReference` (manuals) | [McCarthy 1960](https://doi.org/10.1145/367177.367199); [Bawden 1999](https://openalex.org/W1532750793) | proposed | — |
| Hygienic macro expansion | `C1/GerminalAxiomatics.lean:691`; `C3/TermGrammar.lean:71`; `C4/Introduction.lean:32` | foundation | `clingerHygienicMacroTechnology`, `pombrioHygienicResugaringCompositional` (C5) | [Kohlbecker et al. 1986](https://doi.org/10.1145/319838.319859) | proposed | — |
| Anaphoric macros | `C5/SpecialisedNotations.lean:198` | used | `clingerHygienicMacroTechnology` | [Graham 1993](https://openalex.org/W1497920889) | proposed | — |
| De Bruijn indices | `C5/SpecialisedNotations.lean:188` | used | — | [de Bruijn 1972](https://doi.org/10.1016/1385-7258(72)90034-0) | proposed | — |
| Multi-stage programming and phase separation | `C5/SpecialisedNotations.lean:112, 120` | compared | `kovacsClosurefreeFunctionalProgramming2024`, `kavvosManyWorldsModal2016` | [Taha and Sheard 2000](https://doi.org/10.1016/s0304-3975(00)00053-0); [Flatt 2002](https://doi.org/10.1145/581478.581486); [Davies and Pfenning 2001](https://doi.org/10.1145/382780.382785) | proposed | C5 names Terra and Racket at lines 119-120. |
| Defunctionalisation | `C1/Postulates.lean:54` | used | `brandonBetterDefunctionalizationLambda2023` (C5) | [Reynolds 1972](https://doi.org/10.1145/800194.805852); [Danvy and Nielsen 2001](https://doi.org/10.1145/773184.773202) | proposed | — |
| Deforestation and fusion | `C6/CompilationProcess.lean:178` | used | — | [Wadler 1990](https://doi.org/10.1016/0304-3975(90)90147-a) | proposed | — |
| Equality saturation | `C6/CompilationProcess.lean:298` | used | — | [Tate et al. 2009](https://doi.org/10.1145/1480881.1480915) | proposed | — |
| Partial evaluation (Futamura projections) | `C6/WhatTheSolverReturns.lean:321` | used | — | [Futamura 1999](https://doi.org/10.1023/a:1010095604496) (likely) | proposed | C6 names Futamura without a key. OpenAlex holds the 1999 reprint of the 1971 paper. |
| Layer 2 as a glue language (Ousterhout) | `C1/ReadingGuide.lean:187`; `C4/Introduction.lean:26` | reading of a role | — | [Ousterhout 1998](https://doi.org/10.1109/2.660187) | proposed | Ousterhout is named without a key. |
| K framework semantics | `C6.lean:33` | named | — | [Roşu and Şerbănuţă 2010](https://doi.org/10.1016/j.jlap.2010.03.012) | proposed | Named as a tool; listed because it carries a semantics. |

### Concurrency and distribution

| Theory | Uncited mentions | Evoked as | Already in the bibliography | Proposed source | Status | Note |
|---|---|---|---|---|---|---|
| Asynchronous π-calculus and Boudol's encoding | `C4/UnderlyingProcessCalculus.lean:84-105`; `C4/SystemScale.lean:881` | used | `vanGlabbeekValidity2018` | [Boudol 1992](https://openalex.org/W2101777639); [Honda and Tokoro 1991](https://doi.org/10.1007/bfb0057019) (likely) | proposed | C4 names Boudol without a key. |
| Barbed congruence | `C4/UnderlyingProcessCalculus.lean:239` | used | `fournetReflexiveCHAMJoincalculus1996`, `pierceBehavioralEquivalencePolymorphic2000` | [Milner and Sangiorgi 1992](https://doi.org/10.1007/3-540-55719-9_114) | proposed | — |
| GV (functional session types) | `C4/UnderlyingProcessCalculus.lean:173`; `C3/ValueConstraints.lean:173` | named | `jacobsSelfDualDistillationSession2022` | [Gay and Vasconcelos 2010](https://doi.org/10.1017/s0956796809990268) | proposed | GV is named without a key. |
| Logical relations for session types | `C4/UnderlyingProcessCalculus.lean:610`; `C4/MetalanguageSortSystem.lean:441-578` | foundation | — | [Pérez et al. 2014](https://doi.org/10.1016/j.ic.2014.08.001) | proposed | — |
| Progress-sensitive noninterference for sessions | `C4/MetalanguageSortSystem.lean:597` | named | — | [Derakhshan, Balzer and Jia 2021](https://doi.org/10.1109/lics52264.2021.9470654) | proposed | The text cites “la littérature récente”. |
| Session types in general | `C1/Postulates.lean:79` | foundation | `hondaTypesDyadicInteraction1993`, `hondaLanguagePrimitives1998` (C3) | — | cited elsewhere | — |
| Join patterns and mailbox types | `C3/TermGrammar.lean:37`; `C4/OperationalSemantics.lean:72`; `C5/UniversalSExpressions.lean:163` | used | `fournetReflexiveCHAMJoincalculus1996`, `maAlgebraicPatternMatching2008` | [de'Liguoro and Padovani 2018](https://doi.org/10.4230/lipics.ecoop.2018.15); [Fowler et al. 2023](https://doi.org/10.1145/3607832) (likely) | proposed | — |
| Chemical abstract machine | `Conclusion.lean:58` | named | `berryChemicalAbstractMachine1992` (C4) | — | cited elsewhere | — |
| Actor model | `C3/TypingRules.lean:282`; `C4/Introduction.lean:58`; `C5/UniversalSExpressions.lean:178` | foundation | `hewittUniversalModularActor1973`, `aghaFoundationActorComputation1997` (C4) | — | cited elsewhere | — |
| Fork–join parallelism | `C3/TypingRules.lean:1413`; `C4/OperationalSemantics.lean:85` | used | — | [Blelloch and Greiner 1995](https://doi.org/10.1145/224164.224210) | proposed | Proposed for its cost semantics of parallel functional programs; relevance to check. |
| Interchange law of sequential and parallel composition | `C3/TypingRules.lean:1253` | used | — | [Hoare et al. 2009](https://doi.org/10.1007/978-3-642-04081-8_27) | proposed | — |
| Fairness | `C2/AlgebrasCoalgebrasAndFixedPoints.lean:301`; `C4/ActorScale.lean:60` | used | `lamportTemporalLogicActions1994` (C6) | [Lehmann, Pnueli and Stavi 1981](https://doi.org/10.1007/3-540-10843-2_22) | proposed | — |
| Safety and liveness | `C3/TypingRules.lean:562`; `C6.lean:34` | used | — | [Lamport 1977](https://doi.org/10.1109/tse.1977.229904); [Alpern and Schneider 1985](https://doi.org/10.1016/0020-0190(85)90056-0) | proposed | — |
| Deadlock and wait-for graphs | `C3/ValueConstraints.lean:224, 283, 352-382` | foundation | `jacobsSelfDualDistillationSession2022`, `toninhoInterconnectabilitySessionBasedLogical2018` | [Holt 1972](https://doi.org/10.1145/356603.356607); [Coffman et al. 1971](https://doi.org/10.1145/356586.356588) | proposed | — |
| Weak memory, release–acquire, happens-before, data-race freedom | `C1/Introduction.lean:41`; `C4/OperationalSemantics.lean:362`; `C4/MemoryModels.lean:24`; `C4/UnderlyingProcessCalculus.lean:462` | foundation | `lahavMakingWeakMemory2021`, `kirkhamFoundationsEmpiricalMemory2020` | [Lamport 1978](https://doi.org/10.1145/359545.359563); [Adve and Hill 1990](https://doi.org/10.1145/325164.325100); [Boehm and Adve 2008](https://doi.org/10.1145/1375581.1375591) | proposed | — |
| Kahn process networks | `C4/SystemScale.lean:205, 221` | conjecture | `leeProblemThreads2006` (secondary) | [Kahn 1974](https://openalex.org/W1597755753); [Kahn and MacQueen 1977](https://openalex.org/W7252380246) (likely) | proposed | C4 names Kahn and MacQueen; only Lee is cited. |
| Linearizability | `C4/SystemScale.lean:743` | excluded | `oliveiravaleCompositionalTheoryLinearizability2023` | [Herlihy and Wing 1990](https://doi.org/10.1145/78969.78972) | proposed | C4 names Herlihy and Wing without a key. |
| Conflict-free replicated data types | `C3/GradedSystem.lean:582`; `C4/SystemScale.lean:240` | used | — | [Shapiro et al. 2011](https://doi.org/10.1007/978-3-642-24550-3_29) | proposed | — |
| Virtual actors | `C4/SystemScale.lean:68` | used | — | [Bernstein et al. 2014](https://openalex.org/W2470389720) | proposed | Technical report. |
| Supervision and failure handling | `C1/Postulates.lean:168`; `C3/TypingRules.lean:1513`; `C6/WhatTheSolverReturns.lean:368` | used | `erlangSupervisorBehaviour` (documentation) | [Armstrong 2003](https://openalex.org/W2138247393); [Nygard 2007](https://openalex.org/W638502264) | proposed | Nygard is a practitioner's book, for the circuit breaker. |
| Crash recovery and write-ahead logging | `C4/MemoryModels.lean:153` | open | — | [Mohan et al. 1992](https://doi.org/10.1145/128765.128770) | proposed | — |
| Deterministic replay | `C1/ReadingGuide.lean:185`; `C1/Postulates.lean:163-229` | foundation | `chassaingDecider` (C5, pattern) | [LeBlanc and Mellor-Crummey 1987](https://doi.org/10.1109/tc.1987.1676929) | proposed | — |
| Composable state machines | `C4/SystemScale.lean:487` | named | — | [Harel 1987](https://doi.org/10.1016/0167-6423(87)90035-9) | proposed | — |
| Model checking | `C1/ReadingGuide.lean:59`; `C4.lean:36` | named; bounded checks | — | [Clarke and Emerson 1981](https://doi.org/10.1007/bfb0025774); [Queille and Sifakis 1982](https://doi.org/10.1007/3-540-11494-7_22) | proposed | — |
| Linear temporal logic and temporal modal types | `C1/Introduction.lean:45`; `C2/AdjunctionsAndEnrichment.lean:141`; `C4/OperationalSemantics.lean:439`; `C6/VerificationAndTestStrategies.lean:137` | foundation | `kozenPropositionalMuCalculus1983`, `dasParallelComplexityAnalysis` | [Pnueli 1977](https://doi.org/10.1109/sfcs.1977.32); [Nakano 2000](https://doi.org/10.1109/lics.2000.855774) | proposed | — |
| Located (spatial) modality | `C3/TypeGrammar.lean:40`; `C4/OperationalSemantics.lean:443` | used | — | [Murphy, Crary and Harper 2008](https://doi.org/10.1007/978-3-540-78663-4_9) | proposed | — |
| Choreographies, nominal techniques, probabilistic calculi | `Conclusion.lean:56-61`; `C1/GerminalAxiomatics.lean:711` | named | `cruzFilipeCore2018`, `pittsNominalSetsNames2013`, `herescuProbabilistic2001` | — | cited elsewhere | — |
| Functional reactive programming | `C7/CaseStudyINativeReactiveArchitecture.lean:24` | borrowed principle | — | [Elliott and Hudak 1997](https://doi.org/10.1145/258948.258973) | proposed | C7 names Elm and React. |

### Security

| Theory | Uncited mentions | Evoked as | Already in the bibliography | Proposed source | Status | Note |
|---|---|---|---|---|---|---|
| Noninterference | `C3/TypeGrammar.lean:26`; `C4/OperationalSemantics.lean:522, 894, 952`; `C4/UnderlyingProcessCalculus.lean:661` | foundation | `algehedSimpleNoninterferenceParametricity2019`, `gregersenMechanizedLogicalRelations2021`, `smithNewTypeSystem2001` | [Goguen and Meseguer 1982](https://doi.org/10.1109/sp.1982.10014); [Volpano, Smith and Irvine 1996](https://doi.org/10.3233/jcs-1996-42-304); [Sabelfeld and Myers 2003](https://doi.org/10.1109/jsac.2002.806121) | proposed | — |
| Lattice model of information flow | `C2/AdjunctionsAndEnrichment.lean:135-136`; `C4/OperationalSemantics.lean:892` | foundation | `marshallGradedModalTypes2023` | [Denning 1976](https://doi.org/10.1145/360051.360056) | proposed | — |
| Timing channels | `C3/TypeGrammar.lean:26`; `C4/OperationalSemantics.lean:1113` | foundation | `stefanAddressingCovertTermination2012`, `zagieboyloUsingInformationFlow2019` | [Agat 2000](https://doi.org/10.1145/325694.325702) | proposed | — |
| Delimited release and declassification | `C3/TypeGrammar.lean:26`; `C4/MetalanguageSortSystem.lean:577` | used | `sabelfeldModelDelimitedInformation2004` | — | cited elsewhere | — |
| Collision resistance of hash functions | `C4/ActorScale.lean:244`; `C7/CaseStudyINativeReactiveArchitecture.lean:55` | hypothesis | — | [Rogaway and Shrimpton 2004](https://doi.org/10.1007/978-3-540-25937-4_24) | proposed | BLAKE3 is named. |

### Data

| Theory | Uncited mentions | Evoked as | Already in the bibliography | Proposed source | Status | Note |
|---|---|---|---|---|---|---|
| Datalog, stratified negation, semi-naïve evaluation | `C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean:35, 76`; `C5/UniversalSExpressions.lean:289`; `C4/OperationalSemantics.lean:1370` | used | `aptDeclarative1988`, `bancilhonRamakrishnan1986`, `abiteboulFoundationsDatabases1995` | — | cited elsewhere | — |

### Other

| Theory | Uncited mentions | Evoked as | Already in the bibliography | Proposed source | Status | Note |
|---|---|---|---|---|---|---|
| Fuzzy logic | `C5.lean:70` | named | `liFuzzyFiniteAutomata2005` (C1) | [Zadeh 1965](https://doi.org/10.1016/s0019-9958(65)90241-x) | proposed | — |
| Leech lattice | `C4/ActorScale.lean:252`; `AnnexA/LayerBoundariesAndCompositionDiscipline.lean:40` | named | — | [Leech 1967](https://doi.org/10.4153/cjm-1967-017-0) | proposed | — |
| Betweenness centrality | `C4/SystemScale.lean:463-465`; `AnnexA/ProtocolsSessionsAndDistributedTopology.lean:42` | named | — | [Freeman 1977](https://doi.org/10.2307/3033543) | proposed | — |
| Edit distance | `C1/GlyphTable.lean:256` | named | — | [Levenshtein 1966](https://openalex.org/W1647671624) | proposed | Year 1965 in Russian, 1966 in translation. |
| ZX-calculus | `C1/GerminalAxiomatics.lean:892` | excluded | `selingerValironQuantum2006` | [Coecke and Duncan 2011](https://doi.org/10.1088/1367-2630/13/4/043016) | proposed | — |
| “Grass” (heterogeneous grade algebras per mode) | `C3/GradedSystem.lean:250` | named | — | — | to watch | Not identified from the text. To watch in the literature. |

## Sources retained by the author from the family reports, 1 January 2027

The author answered, on 31 December 2026 and 1 January 2027, the questions of six reports on the families of
languages K7PL studied (in [#361](https://github.com/AntheaLiles/k7pl/pull/361)). Under F-X5, the sources
these answers retain for `spec/` become proposed rows here, and `spec/` stays unchanged. Each record was checked
in Crossref on 1 January 2027. Mentions are located at `main` `4e4a401e` and at #352's head `ee7cc707`, except where a row points to a row
above, located at `36e0db34`. These rows are outside the counts of the summary.

| Source (checked record) | Mention | Retained by | Status | Note |
|---|---|---|---|---|
| [McCarthy 1960](https://doi.org/10.1145/367177.367199), « Recursive functions of symbolic expressions and their computation by machine, Part I », *CACM* | S-expressions: see the row above, located at `36e0db34` | F-L3, « All, where they applies » | proposed, retained | Already proposed in the S-expressions row. |
| [McCarthy 1978](https://doi.org/10.1145/960118.808387), « History of LISP », *ACM SIGPLAN Notices* | none in `spec/` | F-L3 | proposed, retained, for the genealogy | The edge of the notation: McCarthy took Church's λ-notation, not the calculus. It applies to the genealogy data of #361, where no mention in `spec/` calls for it. |
| [Kohlbecker, Friedman, Felleisen and Duba 1986](https://doi.org/10.1145/319838.319859), « Hygienic macro expansion » | hygiene: see the row above, located at `36e0db34` | F-L3 | proposed, retained | Already proposed in the hygienic macro row. |
| [Church 1936](https://doi.org/10.2307/2371045), « An Unsolvable Problem of Elementary Number Theory », *American Journal of Mathematics* | λ-calculus: #352 `C1/GerminalAxiomatics.lean:851-852` | F-L3 | cited on #352 | Key `churchUnsolvableProblem1936` on #352; absent from `main`. |
| [Gabriel and Pitman 1988](https://doi.org/10.1007/BF01806178), « Endpaper: Technical issues of separation in function cells and value cells », *Lisp and Symbolic Computation* | Lisp-1 and Lisp-2 in chapter 1's table: `main` `C1/GerminalAxiomatics.lean:929-930`; #352 `:1107-1108` | F-L7, « yes », once verified | proposed, retained | The record exists; the paper was not read here. |
| [Henriksen, Serup, Elsman and Henglein 2017](https://doi.org/10.1145/3062341.3062354), « Futhark: purely functional GPU-programming with nested parallelism and in-place array updates », PLDI | Futhark: `main` `C3/ValueConstraints.lean:34-36`; #352 `:48-50` | F-M2 | proposed, retained | The paper says its uniqueness types are « similar to, but simpler than the one of Clean ». |
| [Paszke, Johnson, Duvenaud and Vytiniotis 2021](https://doi.org/10.1145/3473593), « Getting to the point: index sets and parallelism-preserving autodiff for pointful array programming », *PACMPL* | Dex: the same sentence | F-M2 | proposed, retained | — |
| « Finally adding recursive functions to Futhark », [Futhark blog, 5 August 2026](https://futhark-lang.org/blog/2026-08-05-recursion.html) | none: the approach K7PL does not retain, restrictions that add up across targets, is stated nowhere in `spec/` | F-M3 | to establish | The author asks that `spec/` state the approach is not retained, with a citation. The post holds « language restrictions are composed of the union of the restrictions of all supported compiler targets », which the early corpus quotes in French. It has no byline. Under the citation rule a website only dates the state of an implementation, so the reference article above carries the citation; whether it states this approach was not checked. |
| [Gibbons 2017](https://doi.org/10.1007/978-3-662-54434-1_21), « APLicative Programming with Naperian Functors », ESOP | `eq:yoneda-tableau`: `C2/AdjunctionsAndEnrichment.lean:66` on both | F-A3 | proposed, retained | A Naperian functor is representable: an array is a function from an index. |
| [Bernecky 1988](https://doi.org/10.1145/55626.55632), « An introduction to function rank », APL88 | the `rank` train modifier: `C5/UniversalSExpressions.lean:242` on both | F-A4, « All 3 » | proposed, retained | — |
| [Hui 1995](https://doi.org/10.1145/206913.206968), « Rank and uniformity », APL95 | the same | F-A4 | proposed, retained | — |
| [Slepak, Shivers and Manolios 2014](https://doi.org/10.1007/978-3-642-54833-8_3), « An Array-Oriented Language with Static Rank Polymorphism », ESOP | the same | F-A4 | proposed, retained | Remora. |

## Sources settled by sedimentation, 1 January 2027

On 1 January 2027 the author asked that the questions choosing between theories, provenances, references and
mechanisms be researched by sedimentation instead of being put to them (the
[working protocol](sedimentation-protocol.md)). Four family questions settle sources for `spec/`: F-G1
([record](https://github.com/AntheaLiles/k7pl/blob/fd43da2c/theoretical-projects/benchmark/sedimentation-results-array-logic-2027-01-01.md#f-g1--which-reading-of--narrowing-)), and F-G5, F-S6 and the source part of F-C5
([record](https://github.com/AntheaLiles/k7pl/blob/fd43da2c/theoretical-projects/benchmark/sedimentation-results-references-2027-01-01.md)). Under F-X5 the sources they retain become proposed rows here, and `spec/` stays unchanged. Each
record was checked in Crossref or OpenAlex on 1 January 2027, as the research records state. Mentions are located
at `main` `4e4a401e`, with #352's head `ee7cc707` in brackets where its lines differ. The outcomes are positions
until the global lot (VOC-2026-10-26-002). These rows are outside the counts of the summary.

| Source (checked record) | Mention | Settled by | Status | Note |
|---|---|---|---|---|
| [Benhamou and Older 1997](https://doi.org/10.1016/s0743-1066(96)00142-2), « Applying interval arithmetic to real, integer, and boolean constraints », *J. Logic Programming* | narrowing as domain reduction: the gloss, `Refs/GlossList.lean:354-357` (#352 `:353`); `C3/ValueConstraints.lean:24-30`; the `logic` keyword, `C5/UniversalSExpressions.lean:328-330` (#352 `:329`) | F-G1 | proposed | Existence checked only. Which word `spec/` uses for this reading stays the author's. |
| [Apt 1999](https://doi.org/10.1016/s0304-3975(99)00032-8), « The essence of constraint propagation », *TCS* | the same | F-G1 | proposed | Read in full: reduction functions are « (also called relaxation rules or narrowing functions) ». |
| [Tobin-Hochstadt and Felleisen 2008](https://doi.org/10.1145/1328438.1328486), « The design and implementation of Typed Scheme », POPL | the type of each branch of a `match` refined by narrowing: `C6/CompilationProcess.lean:120` (#352 `:139`) | F-G1 | proposed | Occurrence typing; abstract read. |
| [Hodas and Miller 1994](https://doi.org/10.1006/inco.1994.1036), « Logic Programming in a Fragment of Intuitionistic Linear Logic », *Information and Computation* | the input-output model of linear logic programming: `C3/OpenStructuresEffectsAndMetatheory.lean:174-175` (#352 `:180-181`) | F-G5 | proposed | The primary source of the model. The mechanism K7PL retains, subtractive management in graded synthesis, is Hughes and Orchard's, already cited there. |
| Plotkin, « A note on inductive generalization », *Machine Intelligence* 5, pp. 153-163 (OpenAlex W7248963280, no DOI) | anti-unification: `C5/WhatAMacroDeclares.lean:31-33` (#352 `:30-32`) | F-G5 | to establish | The primary source of the least general generalisation; the key cited there is a master's thesis, a secondary source. Record only; the year (1969 or 1970) is not reconciled. |
| Reynolds, « Transformational systems and the algebraic structure of atomic formulas », *Machine Intelligence* 5, pp. 135-151 (OpenAlex W7249169460, no DOI) | the same | F-G5 | to establish | As above. |
| [Kleene 1956](https://doi.org/10.1515/9781400882618-002), « Representation of Events in Nerve Nets and Finite Automata », *Automata Studies* | the Kleene star, `C6.lean:45`; R-expressions and their automata, `C4/LocalScale.lean:28-37` (#352 `:36-45`) | F-S6 | proposed | Record only; the text is closed. That the step from expression to automaton is Kleene's theorem is a standard attribution, not checked in the text. |
| [Thompson 1968](https://doi.org/10.1145/363347.363387), « Regular expression search algorithm », *CACM* | `@polynomial`: `C4/LocalScale.lean:28-37` (#352 `:36-45`) | F-S6 | proposed | Abstract read. Whether the paper supports the polynomial bound is to be confirmed by reading its body. |
| [Gimpel 1973](https://doi.org/10.1145/361952.361960), « A theory of discrete patterns and their implementation in SNOBOL4 », *CACM* | none in `spec/` | F-S6, with F-S1 | proposed, for the genealogy | Record only. Griswold, Hanson and Korb 1981 (« Generators in Icon ») would join it only if F-S2 part c is answered (c). |

F-C5 adds no row: its two sources are already on the row of linear capabilities, whose note now records the
outcome. F-G3 adds none either: Datafun is already cited (`DATAFUN`), and linear logic programming is the Hodas and
Miller row above.

## Names in the text without a key

These authors, works or languages are named in prose at the location given, with no key on the
surrounding lines. The level follows the citation rule of 27 December 2026. It says how strong the proposed
reference is, not whether it fits the passage.

| Named | Location | Proposed source | Level |
|---|---|---|---|
| Kelly and Mac Lane | `C1/ReadingGuide.lean:102` | `kellyCoherenceClosedCategories1971` (cited in C2) | reference article |
| Benton | `C2/ExponentialComonadAndFragments.lean:561` | [Benton 1995](https://doi.org/10.1007/bfb0022251) | reference article |
| Breazu-Tannen | `C3/TypingRules.lean:490` | [Breazu-Tannen et al. 1991](https://doi.org/10.1016/0890-5401(91)90055-7) | reference article |
| Rondon, Kawaguchi and Jhala | `C3/ValueConstraints.lean:24` | [Rondon, Kawaguchi and Jhala 2008](https://doi.org/10.1145/1375581.1375602) | reference article |
| Definition of Standard ML | `C3/TermGrammar.lean:51` | [Milner et al. 1997](https://openalex.org/W1546727036) | reference book; the formal definition of the language, which has no ISO standard |
| Liskov | `C3/OpenStructuresEffectsAndMetatheory.lean:303` | [Liskov and Wing 1994](https://doi.org/10.1145/197320.197383) | reference article |
| Grass | `C3/GradedSystem.lean:250` | to watch | to establish |
| Boudol | `C4/UnderlyingProcessCalculus.lean:84` | [Boudol 1992](https://openalex.org/W2101777639) | reference article (research report) |
| van Glabbeek, § 4.3 | `C4/UnderlyingProcessCalculus.lean:147` | `vanGlabbeekValidity2018` (cited at lines 64 and 107) | reference article |
| Nerode | `C4/UnderlyingProcessCalculus.lean:602` | [Nerode 1958](https://doi.org/10.1090/s0002-9939-1958-0135681-9) | reference article |
| Reynolds, GEDANKEN | `C4/OperationalSemantics.lean:817` | `reynoldsGEDANKENSimpleTypeless1970` (cited elsewhere); [Reynolds 1972](https://doi.org/10.1145/800194.805852) | reference article |
| Kahn and MacQueen | `C4/SystemScale.lean:221` | [Kahn and MacQueen 1977](https://openalex.org/W7252380246) (likely) | reference article |
| Herlihy and Wing | `C4/SystemScale.lean:743` | [Herlihy and Wing 1990](https://doi.org/10.1145/78969.78972) | reference article |
| Ousterhout | `C1/ReadingGuide.lean:187`; `C4/Introduction.lean:26` | [Ousterhout 1998](https://doi.org/10.1109/2.660187) | reference article |
| Terra | `C5/SpecialisedNotations.lean:119` | [DeVito et al. 2013](https://doi.org/10.1145/2491956.2462166) | reference article; the passage cites Terra for compile-time generation of low-level code |
| Racket | `C5/SpecialisedNotations.lean:120` | [Flatt 2002](https://doi.org/10.1145/581478.581486) for phase separation; [Flatt 2016](https://doi.org/10.1145/2837614.2837620) for hygiene | reference article for each mechanism the passage names |
| Damas and Milner | `C6/CompilationProcess.lean:97` | [Damas and Milner 1982](https://doi.org/10.1145/582153.582176) | reference article |
| Futamura | `C6/WhatTheSolverReturns.lean:321` | [Futamura 1999](https://doi.org/10.1023/a:1010095604496) (likely) | reference article |
| Elm | `C7/CaseStudyINativeReactiveArchitecture.lean:25` | [Czaplicki and Chong 2013](https://doi.org/10.1145/2491956.2462161) for the language | reference article for the 2013 language, built on signals; the unidirectional architecture the passage names is documented in the official guide, version and date to establish |
| React | `C7/CaseStudyINativeReactiveArchitecture.lean:25` | none found | to establish; no standard or reference article found, the official documentation would date only a version |

## Citations to check, for the author

These are reading notes, not corrections. Each needs the author's reading of the passage.

| Location | Observation | Question |
|---|---|---|
| `C3/OpenStructuresEffectsAndMetatheory.lean:90` | `johannDeepInductionInduction2020` is titled *Deep Induction: Induction Rules for (Truly) Nested Types*. It is cited for the canonicity that excluding pattern matching on an erased package preserves. | Does this entry support canonicity, or does another source? |
| `C2/AlgebrasCoalgebrasAndFixedPoints.lean:77` | « la même source » has no key. The nearest key before it is `downenStructuresStructuralRecursion` at line 71. | Is that the source meant? |
| `C3/OpenStructuresEffectsAndMetatheory.lean:271` | « la même source » has no key. The nearest key before it is `atkeySyntaxSemanticsQuantitative2018` at line 270. | Is that the source meant? |
| `C6/WhatTheSolverReturns.lean:398` | « la même source » has no key. The nearest key before it is `tejiscakDependentlyTypedCalculus2020` at line 392. | Is that the source meant? |
| `C4/SystemScale.lean:221` | Kahn and MacQueen are named; the key at line 222 is `leeProblemThreads2006`, a later secondary source. | Should the primary source stand beside it? |
| `C2/AlgebrasCoalgebrasAndFixedPoints.lean:191` | The `literature` block is marked `unresolved` by the specification itself. | Kept as an open item to watch. |

## Cited works that are not theories

These entries support facts about languages, tools, standards, histories or human factors. They are
kept apart so that the theory rows above stay readable.

| Group | Entries | Chapters | Keys |
|---|---|---|---|
| Array languages and tacit notation | 8 | C1, C5 | `brownDevelopmentAPL2Syntax1985`, `falkoffEvolutionAPL1978`, `hoekstraCombinatorNdimensionalArray`, `huiAPL19782020`, `iversonNotationToolThought1980a`, `lochbaumBQNChoose`, `lockwoodFIXAPL`, `saalConsiderationsDesignCompiler1978` |
| Human factors of programming | 12 | C5, A | `beckerCompilerErrorMessages2019`, `coblenzCanAdvancedType2020`, `coblenzInterdisciplinaryProgrammingLanguage2018`, `cohenCodeStyleSheets2025`, `dennyDesigningProgrammingError2021`, `dennyErrorMessageReadability2020`, `lopesDejaVuMapCode2017`, `matuteSyntacticCodeSearch2024`, `oliveiraEvaluatingCodeReadability2020`, `oliveiraWhatChallengesDevelopers2025`, `rasmussenSkillsRulesKnowledge1983`, `stefikEmpiricalInvestigationProgramming2013` |
| Compilation and build techniques | 5 | C5, C6 | `appelShrinkingLambdaExpressions1997`, `brandonBetterDefunctionalizationLambda2023`, `leissaMimIRExtensibleTypeSafe2025`, `mokhovBuildSystemsCarte2018`, `sarkarEDUCATIONALPEARLNanopass2005` |
| Data structures | 3 | C1, C3 | `brodalOptimalPurelyFunctional1996`, `okasakiPurelyFunctionalData`, `thompsonDisruptorHighPerformance2011` |
| Language histories and critiques | 8 | C1, C3, C5, C6 | `appelCritiqueStandardML1993`, `berryLessonsDesignStandard1993`, `hickeyHistoryClojure2020`, `hudakHistoryHaskellBeing2007`, `macqueenHistoryStandardML2020`, `reynoldsGEDANKENSimpleTypeless1970`, `stroustrupThrivingCrowdedChanging2020`, `symeEarlyHistory2020` |
| Standards and formats | 11 | C1, C4, C6 | `CAPNPROTO-SPEC`, `DPDK-RING`, `fixTradingCommunitySBE2020`, `groupWebAssemblyCodeMetadata`, `groupWebAssemblySpecAddendum`, `groupWebAssemblySpecification`, `recioRemoteDirectMemory2007a`, `SpecificationsApacheArrow`, `SPIRV`, `UnicodeStandardV17`, `VIRTIO` |
| Languages, tools and patterns | 7 | C5, C6 | `bourMerlinLanguageServer`, `chassaingDecider`, `fstarUnderstandingZ3`, `gerbilSchemeReference`, `kylhekuTxrReferenceManual`, `leinoFineGrainedCaching2015`, `lispFlavoredErlang` |

## Entries without DOI or URL

These entries are cited but carry neither a DOI nor a URL. Each needs a resolvable identifier before the
writing phase, or a note that none exists.

| Key | Authors | Year | Title | Chapters |
|---|---|---|---|---|
| `ABEL-COALG` | Abel | 2016 | Equational Reasoning about Formal Languages in Coalgebraic Style | C2 |
| `ABEL-VEZZOSI` | Abel, Danielsson, Vezzosi | — | Compiling Programs with Erased Univalence | C3 |
| `ALLAIS-MCBRIDE` | Allais, McBride | — | Certified Proof Search for Intuitionistic Linear Logic | C3 |
| `CASTELLAN-PI` | Castellan, Stefanesco, Yoshida | — | Game Semantics: Easy as Pi — Introducing Programming Game Semantics | C6 |
| `cervesatoLogicalMeetingPoint2004` | Cervesato | 2004 | The Logical Meeting Point of Multiset Rewriting and Process Algebra: Progress Report | C4 |
| `CICEK` | Çiçek, Gaboardi, Garg | 2016 | Cost-Analysis: How Do Monads and Comonads Differ? | C1 |
| `DANIELSSON-ERASED` | Danielsson | — | Logical Properties of a Modality for Erasure | C3 |
| `EFFCOST` | Azevedo de Amorim | — | The Compositional Essence of Effectful Cost Analyses: Categorical Foundations and Fibered Logical Relations | C1, C4 |
| `fordPackratParsingSimple` | Ford | — | Packrat Parsing: Simple, Powerful, Lazy, Linear Time | C4 |
| `grabmayerMaximalSharingLam` | Grabmayer | — | Maximal Sharing in the Lam | C4 |
| `groupWebAssemblyCodeMetadata` | Iozzelli | 2026 | WebAssembly Code Metadata Specification | C4 |
| `groupWebAssemblySpecAddendum` | Rossberg | 2026 | WebAssembly Spec Addendum: Legacy Exception Handling | C4 |
| `groupWebAssemblySpecification` | Rossberg | 2026 | WebAssembly Specification | C4 |
| `HUANG` | Huang | 2023 | QTAL: A Quantitatively and Dependently Typed Assembly Language | C2, C3, C6 |
| `nowackiTrackingBorrowsRegular` | Nowacki, Blackshear, Mitchell et al. | — | Tracking Borrows with Regular Expressions | C6 |
| `SCHALK` | Schalk | 2004 | What Is a Categorical Model for Linear Logic? | C2 |
| `SPIRV` | Kessenich, Ouriel | 2018 | SPIR-V Specification | C4 |
| `UnicodeStandardV17` | — | 2025 | The Unicode® Standard | C1 |
| `VIRTIO` | OASIS | 2023 | Virtual I/O Device (VIRTIO) Specification | C4 |
| `VIVIEN` | Vivien, Rémy, Scherer | 2026 | On the Design and Implementation of Modular Explicits | C5 |

## Remaining actions

- [ ] The author judges the fit of each proposed source, then decides which enter the bibliography
  during the writing phase.
- [ ] The author answers the questions of [Citations to check](#citations-to-check-for-the-author).
- [ ] Look again for the items marked *to watch*: Grass, monoidal comonads and their coalgebras, and the
  truncations of fixed points in the general mixed case.
- [ ] Give each entry without DOI or URL a resolvable identifier, or record that none exists.
- [ ] Name a reference for the unidirectional architecture attributed to Elm and React, or date the
  official guide and documentation it rests on, under the citation rule.
- [ ] Confirm the theory assignment against the [evidence matrix](https://github.com/AntheaLiles/k7pl/blob/36e0db34/wiki/calculi-specification-evidence.md)
  of #352 once it merges.
- [ ] Refresh this inventory when the head of #352 moves.
