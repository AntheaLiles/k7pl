<!--
SPDX-FileCopyrightText: 2027 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Settling research questions by sedimentation (working protocol)

On 1 January 2027 the author asked that the questions choosing between theories, provenances, references and
mechanisms be settled by research and comparison, following the sedimentation method, instead of being put to
them:

> « Il y a de nombreuses questions me demandant de faire des choix entre des théories, des provenances, des
> références et des mécanismes => toutes ces questions doivent faire l'objet d'un travail de recherche et de
> comparaison et suivre la méthodologie de sédimentation. »

This file is the working protocol that applies that request. It is not normative and decides nothing by itself.
It gathers what the specification and the wiki already say about the method. The few steps it adds are marked
*working hypothesis*. A result reached through it is recorded as « settled by sedimentation ». It stays a dated
position until the global lot ratifies it (VOC-2026-10-26-002), and the author can reopen it with a note.
Nothing in `spec/` changes, and #350 and #352 are not touched.

## What the method already says

| Element | Source |
|---|---|
| Three fragments. Cartesian, layer 3: contraction and weakening, initial algebras μF, termination. Affine, layer 2: weakening alone, terminal coalgebras νF, productivity and controlled effects. Linear, layer 1: no structural rule, capabilities under ⊗, unique resources and supervision | `spec/Spec/C1/GerminalAxiomatics.lean:827-853`, table `tab:sedimentation` (`main` `4e4a401e`) |
| The direction goes from the most constrained to the freest. The functors are inclusions, not retractions: « on monte vers le libre en oubliant une contrainte, on ne descend pas vers le pur en capturant quelque chose ». The burden of proof is that adding an operation destroys nothing already acquired | `GerminalAxiomatics.lean:810-825` |
| The recourse reading: « Ce qui n'entre par aucune des trois portes de terminaison ne disparaît pas du langage, il descend en couche 2 comme effet ou comme processus » | `GerminalAxiomatics.lean:864-868` |
| The axis of sedimentation is the axis of polarity; layer 1 is neither μ nor ν | `GerminalAxiomatics.lean:871-878` |
| The inclusion holds on the resource axis and inverts on the effects and concurrency axes: « Une image qui ne vaut que sur un axe doit dire lequel » | `spec/Spec/C1/ReadingGuide.lean:178-183` |
| A layer is correct when its composition with the layer below implements the interface it exposes to the layer above | `GerminalAxiomatics.lean:726-731` |
| Targeted imports « s'instruisent un à un et ne sont versés au texte qu'au fur et à mesure » | `ReadingGuide.lean:193-196` |
| Prevalence: postulates, then axiom, then demonstrations. An axiom moves only on infeasibility | `wiki/method.md:22-34` (`main`) |
| Parameterise, do not add: a preference, not a decided rule | `wiki/method.md:45-60` (`main`) |
| Sedimentation tests the compatibility of published theories across the three layers. To transfer a result, match all its hypotheses and its conclusion to the relevant layer, and report changed hypotheses. Do not assert nonexistence, invent a connecting theorem or impose a new restriction merely to make a source theorem applicable. An inconclusive search is marked « à surveiller dans la littérature » | `wiki/calculi-foundations-execution-plan.md:115`, `:133-149` on #352 `ee7cc707` (read, not changed) |
| A decomposition tested layer by layer against the same facts, with the first separating trace recorded | [Datalog study](datalog-layer-integration.md#sedimentation-tests) |
| Citation rule of 27 December 2026: standard or norm, then reference article or book; a repository or a website only dates an implementation; without a reference, the mention stays to establish | `wiki/decisions.md:847-863` on this branch |
| F-X1: a calculus node enters the genealogy only through an edge its designers attest. F-X3: the genealogy shows how languages inspired K7PL. F-L4: inspirations are cited where elements are borrowed | `theoretical-projects/benchmark/README.md:678-702` on #361 `be9d1b43` |
| The author's method: « on recherche, on énumère, on objective puis on choisis » | `wiki/decisions.md:1803` on #335 |

## Which questions it takes

A question is taken when it asks to choose between:

- **theories**: which calculus, logic or model anchors a construct, and in which layer;
- **provenances**: where a mechanism, a notation or a language in the genealogy comes from, and whether an edge holds;
- **references**: which source, edition or entry supports a claim, and where it is cited;
- **mechanisms**: how a construct works, such as how memory is given back, who restarts an actor, or what an
  n-ary operator computes.

A question stays with the author when it asks for:

- a word or a surface form;
- a value or an ambition;
- publication, consent or copyright;
- the organisation, order or pace of the work;
- where a passage sits or how it is typeset;
- an audience.

A card that mixes the two is split: the mechanism is settled here, and the word stays on the questionnaire.

## Steps

1. **Pose the question as a property.** Name what must hold, the layer or layers concerned, and the axis:
   resources, effects, concurrency or polarity. A question that cannot be posed as a property is not taken.
2. **Research and enumerate.** List the candidates the options name and those the literature adds. Give each its
   primary source, checked under the citation rule, with an exact locator.
3. **State each candidate's hypotheses.** These are the structural rules it uses (contraction, weakening,
   exchange), its effects, its polarity, its determinism, and what it needs from its environment.
4. **Deposit.** Place each candidate in the most constrained layer whose admitted rules cover its hypotheses. A
   candidate that needs a rule a layer refuses does not sit in that layer. One that enters by no termination door
   descends to layer 2 as an effect or a process.
5. **Test the ascent.** Going up must only forget a constraint. A candidate fails if it needs something captured
   on the way down, such as a retraction or a modality that recovers purity from an impure ambient. Name the
   axis on which the inclusion is tested.
6. **Check prevalence.** A candidate that contradicts a postulate is out. One that contradicts an axiom needs a
   revision of the axiomatics, which is the author's. Compare the rest, in this order:
   - by what is demonstrated, or transcribed from the literature with its hypotheses matched;
   - by the hypotheses left unmatched;
   - by the preference to parameterise rather than add.
7. **Record the evidence status** of the result: definition, argued assertion, formalised property, proved
   property, tested property, or literature result with its hypotheses matched or not. An unmatched hypothesis
   stays an obligation.
8. **Conclude with one of four outcomes.**
   - *Settled*: one candidate survives steps 4 to 6. It is recorded as « settled by sedimentation », with the
     step that decided.
   - *Narrowed*: several survive. The comparison is recorded, and what remains goes back to the author as a
     narrower question.
   - *Watch*: the literature is inconclusive, so the result is « à surveiller dans la littérature », with the
     next trigger.
   - *Not applicable*: the question turns out to be none of the four kinds, and goes back to the author
     unchanged.

*Working hypothesis* for provenances and references, which have no layer of their own:

- A provenance is deposited with the mechanism it brings. The edge holds when a designer attests it (F-X1) and
  K7PL borrows the element (F-L4). Its layer is the layer of the borrowed mechanism.
- A reference is the primary source that states the exact result used, cited where it is used.

*Working hypothesis* for mechanisms outside the language, such as a study design or a platform. There is no
layer to deposit into, so steps 4 and 5 are replaced by the author's stated invariants, used as the constraints.
Steps 1 to 3 and 6 to 8 apply unchanged.

## Questions taken on 1 January 2027

The classification covers the 141 questions of the questionnaire page of 1 January 2027, plus the three
questions of the [exchange of 31 December](calculi-foundations/categories-automata-types-exchange-2026-12-31.md#questions-for-the-author),
numbered X-1 to X-3 here. *Taken* means research by this protocol. *Split* means the mechanism is taken and the
word stays with the author. *Author* means the question stays on the questionnaire.

| Tab | Taken | Split | Author |
|---|---|---|---|
| Calculi (#356) | CALC-01 to CALC-05, CALC-08 to CALC-10, CALC-12 to CALC-24; X-2, X-3 | | CALC-06 (a word), CALC-07 and CALC-11 (where a passage sits), CF-P1 (publication); X-1 (organisation) |
| Families (#361) | all 22 | | |
| Benchmark (#361) | A-T10, A-G8, A-G18 | | A-G3 (presentation), A-G10 (tooling), A-P1 (publication) |
| Lexicon (#335) | Q-FRM-210 | Q-FRM-201 to Q-FRM-205, Q-FRM-207 to Q-FRM-209 | Q-FRM-206 (the product is ⊗ already; only its writing is asked) |
| Bootstrap (#358) | B-1 | | B-2 to B-8 (organisation, scope, tooling, and the migration that #350 handles) |
| Platform (#359) | E-6, E-7, E-14, E-16 | | the nine others (values, ambitions, order, publication) |
| Governance (#360) | G-23, G-24 | | the twenty others (organisation, conventions, publication) |
| Editorial (#362) | D13, D14 | | the twenty others (conventions, typesetting, order) |
| Usability (#363) | F-ARB-09, F-ARB-10, F-ARB-12 to F-ARB-15 | | F-ARB-03 to F-ARB-06, F-ARB-08, F-ARB-16, F-P1 (design of the study, audience, publication) |

Four of the platform questions taken (E-6, E-7, E-16, and E-14 in part) depend on questions that stay with the
author: whether any monetary instrument or token exists (E-1, E-5). Their comparison is conditional on those
answers and does not presume them.

## Where the results are recorded

| Tab | Record |
|---|---|
| Calculi | [`calculi-foundations/sedimentation-results-2027-01-01.md`](calculi-foundations/sedimentation-results-2027-01-01.md) on this branch |
| Families, Benchmark | `theoretical-projects/benchmark/` on #361 |
| Lexicon | `wiki/research.md` on #335 |
| Bootstrap, Platform, Governance, Editorial, Usability | the study of each pull request (#358, #359, #360, #362, #363) |

## Outcomes, 1 January 2027

The research ran on 1 January 2027, in eight parts, reading only. Each part's report is kept as written in the
record of its tab, with local paths replaced by commits. The counts are by question; a mixed card counts once, under
the outcome of the part that goes back to the author.

| Tab | Settled | Narrowed | Watch | Record |
|---|---|---|---|---|
| Calculi | 17 CALC, X-2, X-3 (mechanism) | CALC-15, CALC-18, CALC-19 | CALC-13 | [README](calculi-foundations/README.md#questions-settled-by-sedimentation-1-january-2027) |
| Families | 18 | F-C9, F-S2, F-S4 | F-S5 | [#361 at `fd43da2c`](https://github.com/AntheaLiles/k7pl/blob/fd43da2c/theoretical-projects/benchmark/README.md#questions-settled-by-sedimentation-1-january-2027) |
| Benchmark | A-G8, A-T10 | A-G18 | | the same |
| Lexicon | Q-FRM-201, 202, 204, 205, 207 | Q-FRM-203, 208; Q-FRM-209 and 210 in part | | [#335 at `aaf0ca3d`](https://github.com/AntheaLiles/k7pl/blob/aaf0ca3d/wiki/questions.md#statement-of-2027-01-01-choices-of-theory-provenance-reference-and-mechanism-go-to-research) |
| Bootstrap | | B-1 | | [#358 at `4cf1a7af`](https://github.com/AntheaLiles/k7pl/blob/4cf1a7af/theoretical-projects/bootstrap/README.md#questions-settled-by-sedimentation-1-january-2027) |
| Platform | E-6 (on a condition) | E-7, E-14, E-16 | | [#359 at `f1c5debc`](https://github.com/AntheaLiles/k7pl/blob/f1c5debc/theoretical-projects/platform/README.md#questions-settled-by-sedimentation-1-january-2027) |
| Governance | G-24 | G-23 | | [#360 at `09f8f42c`](https://github.com/AntheaLiles/k7pl/blob/09f8f42c/theoretical-projects/governance/README.md#questions-settled-by-sedimentation-1-january-2027) |
| Editorial | | D14 | D13 | [#362 at `feed34d4`](https://github.com/AntheaLiles/k7pl/blob/feed34d4/theoretical-projects/editorial/README.md#questions-settled-by-sedimentation-1-january-2027) |
| Usability | F-ARB-09, 13, 14, 15 | F-ARB-10, F-ARB-12 | | [#363 at `9ee50ac5`](https://github.com/AntheaLiles/k7pl/blob/9ee50ac5/theoretical-projects/usability/README.md#questions-settled-by-sedimentation-1-january-2027) |

No part reached « Not applicable ». Two limits hold for every part: a paper whose content is not quoted was checked
for existence only, and each record lists the sources it could not read.
