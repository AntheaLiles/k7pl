<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Foundations of the calculi: scope notes and reviews of #352

This directory keeps two sets of notes. The first, of 25 December 2026, situates K7PL against about
thirty-five calculi and proposes how to anchor it in the λ, μ and π poles. #352 took the long study as its
scope. The second, of 27 December 2026, reviews #352 as it stood that day. Nothing here is normative and
nothing is decided. Every proposal waits for the author, and nothing enters `spec/` before every dossier is
done (VOC-2026-11-14-013 in the wiki of #335).

## Status and provenance

Observed facts.

- The author shared the notes on 31 December 2026, in an archive of notes prepared with third-party
  assistants. None was in the repository before.
- The study calculus by calculus is kept **byte for byte, without a header**: #352's
  `wiki/calculi-foundations-roadmap.md` carries 39 pointers « Review, lines a–b » into this exact text,
  under its original name `k7pl-ancrage-calculi-par-calcul.md`. All 39 start lines fall on a heading of this
  copy (MD5 `6715d23d…`, SHA-256 `288afbb9…`). Its licence comes from the annotation of `theoretical-projects/**`
  in `REUSE.toml`.
- The other records carry a header and an English preface, then the note as received.
- Heads read on 31 December 2026: `main` at `4e4a401e`, #352 at `ee7cc707`, #335 at `31e10576`.

The copyright line of these files follows the repository's convention for authored material; the author
confirms it for texts an assistant prepared (question CF-P1).

## Records

| Record | Original title | Date | Role |
|---|---|---|---|
| [anchoring-by-calculus-2026-12-25.md](anchoring-by-calculus-2026-12-25.md) | « K7PL et les fondations des calculi, calcul par calcul » | 25 Dec | One section per calculus: nature, relevance, state of the specification, risk, actions. #352's scope |
| [anchoring-study-2026-12-25.md](anchoring-study-2026-12-25.md) | « K7PL et les fondations des calculi : étude d'ancrage » | 25 Dec | Short form of the above; four levers |
| [triad-anchoring-review-package-2026-12-25.md](triad-anchoring-review-package-2026-12-25.md) | « Lot d'ancrage de la triade λ/μ/π : paquet de revue » | 25 Dec | A first lot of text and bibliography for `spec/`, applied in revised form on #352 |
| [pr352-review-2026-12-27-morning.md](pr352-review-2026-12-27-morning.md) | « Vérification PR #352 : traitement des *-calculi au regard de l'inventaire » | 27 Dec | Review of #352 at `915c6d6c` |
| [pr352-reaudit-2026-12-27-evening.md](pr352-reaudit-2026-12-27-evening.md) | « Réaudit PR #352, état du 27 décembre 2026 au soir » | 27 Dec | Re-audit at `2aa4e435`, three merge conditions |
| [pr352-reaudit-theory-2026-12-27-evening.md](pr352-reaudit-theory-2026-12-27-evening.md) | « Réaudit PR #352, tête 2aa4e435 : apports théoriques depuis 915c6d6c » | 27 Dec | Its theoretical companion |
| [pr352-structuring-adjustments-2026-12-27-evening.md](pr352-structuring-adjustments-2026-12-27-evening.md) | « Ajustements PR #352 un à un : avant, après, perte, gain » | 27 Dec | Twelve adjustments with proposed arbitrations |
| [pr352-atomic-fixes-2026-12-27.md](pr352-atomic-fixes-2026-12-27.md) | untitled list | undated | Twelve atomic fixes, each with an acceptance criterion |
| [sedimentation-results-2027-01-01.md](sedimentation-results-2027-01-01.md) | written by an assistant at the author's request | 1 Jan | The CALC questions and X-2, X-3 researched under the [working protocol](../sedimentation-protocol.md) |
| [categories-automata-types-exchange-2026-12-31.md](categories-automata-types-exchange-2026-12-31.md) | untitled exchange, shared as `deepseek-theory-inventory.md` | 31 Dec | Anchoring in categories, automata and types; interoperation by actor; deadlock freedom. Checked against the specification and the literature ([below](#the-exchange-of-31-december-2026)) |

**Not committed**: the instruction the author sent to ChatGPT after the morning review
(`prompt-relance-chatgpt-pr352.md`, 1,208 words, SHA-256 `81b95bdc8264407fae4aa179d4c1c20417cda54578190630796bf6d1b55b4284`).
It is written as orders to an agent (« Tu travailles… », « N'applique rien avant mon feu vert »), which a
later agent could read as instructions. What it holds is summarised below; committing it as a quoted record
is question CF-P2.

## The anchoring study

These are the notes' proposals, summarised. They are not findings of this directory.

- **Attributions corrected**: the join calculus is Fournet and Gonthier's, fusion is Parrow and Victor's,
  π-μ is Dam's, there are four distinct ρ calculi, ς is not λσ, and τ is not a calculus.
- **Three criteria** to select a calculus: congruence, distributed cost, compatibility with linear and affine
  resources. A list of structural homonyms to disambiguate (it announces eight and lists ten).
- **Four levers**: the μ pole and a property logic; a validation of the λ→π translation; the genealogy of the
  founders; absences stated as such.
- **The review package** turns the levers into a first lot: a text on the triad for chapter 1, a rewrite of
  the temporal modalities of chapter 3, two disambiguations, four citations and 19 bibliography entries.

## Repository facts rechecked

| Claim of the notes | Where checked | Result |
|---|---|---|
| Church, Kozen, « μ-calcul » and Hennessy never appear in `spec/` | `grep -o -i` over `spec/` | True on `main` (0 each); #352 names them (2, 5, 8, 5) |
| Levy is never named | `spec/`; `wiki/bibliography-decisions.json:459-462` on `main` | True of `spec/`; but the decisions file already records Levy 1999 as read on 2026-08-10, without a key in `wiki/references.json` |
| Milner appears 7 times, always as Damas–Hindley–Milner | `spec/Spec/C3`, `C6` on `main` | Confirmed (29 on #352) |
| Honda and Wadler are absent | `spec/` on `main` | Confirmed; the decisions file lists Wadler 2012 as « A SOURCER EXTERNELLEMENT » |
| Plotkin and Power named without a key, Pretnar absent | `spec/Spec/C2/AlgebrasCoalgebrasAndFixedPoints.lean:603-604` on `main` | Confirmed |
| 53 typing rules; eleven commitments | `spec/Spec/C3/TypeGrammar.lean:59`; `spec/Spec/C1/ReadingGuide.lean:85` | Confirmed |
| « jonction » 136, « session » 116, « fusion » 27 occurrences | substring and word counts over `spec/` | Differs: these match substring counts that include « adjonction », labels, keys and « confusion »; as words, 35, 97 and 12. Do not reuse them |
| No weak memory, no linearizability named | `spec/Spec/C4/SystemScale.lean:111`, `:555-559` on `main` | Contradicted: Herlihy and Wing are named, two works are cited |
| Perceus against « sans comptage de références » | `spec/Spec/C6/WhatTheSolverReturns.lean:350-351` against `spec/Spec/C1/Introduction.lean:23` on `main` | True on `main`; #352 excludes reference counting (`:361-364`) |
| Two chapter 1 blocks repeated almost word for word | a search for duplicated sentences over `spec/Spec/C1` | Not found |
| None of the 19 entries is in `wiki/references.json` | key and DOI match | True on `main` (0 of 19); 17 are on #352, Gorla under another key, Walukiewicz 2000 absent |
| « Aucune modification n'est appliquée » | #352 `9548fa78` | Superseded on #352; nothing of it is on `main` |

What #352 did with the review package, observed at `ee7cc707`: the triad text sits after the translation
paragraph of chapter 1 (`spec/Spec/C1/GerminalAxiomatics.lean:851-876`), most sentences hedged (« fonde »
became « retient », « est un fragment nommé » became « ne fixe pas le fragment »); the property logic is an
obligation in chapter 6; a Church 1932 entry was added then removed. #352 also corrected the package: Wadler
2012 is the classical side, Hennessy–Milner gives strong bisimilarity under image-finiteness, the
Fournet–Gonthier equivalence is limited to asynchronous π without sum.

## The exchange of 31 December 2026

The author shared, on 31 December 2026, an exchange with a third-party assistant on the anchoring of K7PL in
categories, automata and types, and on the value of the actor model for interoperation. It is
[kept as received](categories-automata-types-exchange-2026-12-31.md), with the checks in its preface.

Observed facts.

- Most of what it says of the specification holds: interoperation by a message to an actor, the journal of
  messages and capabilities, the rejected homotopic socle, the imports, the definition of an automaton.
- Four claims do not hold. Deadlock freedom is not established, still less mechanised: the theorem is under
  review and rests on a premise that #352 records as still to be established. The model does not rest on
  multiparty session types; the text says its networks are strictly less expressive. The specification does
  discuss choreographies. And it names Lafont categories, not Lafont's interaction nets.
- One inconsistency of `main` comes to light: the same proof sketch says « Phase 2 » and « Phase 1.5 »
  (`spec/Spec/C3/ValueConstraints.lean:285`, `:292`).
- One attribution is wrong: the categorical model of the i/o-typed π-calculus is by Sakayori and Tsukada, ESOP
  2019. Two claims of existence were not confirmed: a Lean 4 port of graded modal type theory with erasure, and
  « CSLibExt ».

## Reviews of #352

The four review notes read #352 at `915c6d6c` (morning) and `2aa4e435` (evening). `2aa4e435` is an ancestor
of `ee7cc707`, 195 commits earlier; those commits change 36 files of `spec/`, 98 of `proofs/` and 9 of
`wiki/`, and no note reviews them. #352 left draft on 30 December 2026.

On 31 December 2026 the author said that #352, like #350, is another assistant's work, and that this work
should not touch it ([the answers](#answers-of-the-author-31-december-2026)). The four records stay as
evidence. Their questions, H-A1 to H-A14 and CF-2, are withdrawn from this study.

Status of the atomic fixes at `ee7cc707`, observed:

| Fix | Subject | Status |
|---|---|---|
| F1 | Regenerate the PR description at the head | Partly: the description is pinned 9 commits behind the head |
| F2 | The equality of the fundamental equation against its commitments | Done (`3c31029f`): the signs are marked « cible » |
| F3 | Title of the progress theorem against its note | Done (`b6778dce`); the statement also changed (H-A14) |
| F4 | « Simulation » in the Peters–van Glabbeek transcription | Done (`a1d285e2`): renamed `CorrespondenceSimulation` |
| F5 | CCS and ambients, silent absences | Done, then exceeded: stated, then compared with sources |
| F6 | Fairness classes tied to the labels of the transition system | Done (`c04f167e`); fairness on K7PL's own system stays open |
| F7 to F10 | Wilke, four DOIs, Levy's pages, the Erlang/OTP reference | Done (`6c222f56`, `3ae744a1`, `6f700d17`) |
| F11 | One generated bibliography count | Done |
| F12 | The head's CI green with its aggregate, the axiom audit read in the run | Partly: `ci-ok` does not depend on the job that runs the proofs' axiom report, so a green `ci-ok` is not evidence that this audit passed |

The three merge conditions of the re-audit: the CI condition is partly met (F12); the description is not at
the head (F1); the two wording fixes are done (F2, F3). The author's validation of the reformulated
equation, which the re-audit also asks for, is not recorded (H-A1).

Still true at `ee7cc707`: no transcription instantiates K7PL (`wiki/calculi-specification-evidence.md:1329`);
`proofs/README.md` documents Tarski and action fairness but neither the operational correspondence nor
session duality; the link from Tarski to the deductive fixed point is an
open obligation (`spec/Spec/C2/AdjunctionsAndEnrichment.lean:403`); the Gorla criteria are not checked one by
one.

**The relaunch instruction**, summarised: it states the non-negotiable ambitions (the three axes, the
fundamental equation, the λ/μ/π triad, strong claims kept as targets), working invariants (the axiom
whitelist, no `native_decide`, generated counts, decisions attached to artefacts, the Verso style), six
corrections, and asks for a list of solo choices and a plan lot by lot before any change. The re-audit
observes that choices were applied, then listed (H-A13).

**One point no note raises**: #352 rewrites `spec/` (36 files against `main`), while VOC-2026-11-14-013 says
nothing is applied to `spec/` before every dossier is done. How the two relate is question CF-1.

## Questions for the author

The last column of the CALC table is what #352 did, an observed fact, not a ratification. The author
answered CF-1, CF-P1 and CF-P2 on 31 December 2026 and withdrew H-A1 to H-A14 and CF-2
([their answers](#answers-of-the-author-31-december-2026)). On 1 January 2027 the CALC questions of theory, provenance,
reference and mechanism went to research instead ([outcomes](#questions-settled-by-sedimentation-1-january-2027));
CALC-06, CALC-07 and CALC-11 stay with the author.

Anchoring (from the three notes of 25 December):

| Id | Question | Options in the notes | Observed on #352 |
|---|---|---|---|
| CALC-01 | How many citations in the triad text of chapter 1? | thirteen in three paragraphs / the four founders, the rest at their sites | eight keys in chapter 1, the others in chapters 2 to 4 |
| CALC-02 | The property logic of chapter 6: a fact or a named obligation? | fact / obligation | obligation |
| CALC-03 | Tree automata and parity games: a stated link or a short pointer? | link / pointer | in chapter 6 |
| CALC-04 | Permanence and eventuality as typed forms of ν and μ | an assumed correspondence of form / an obligation of correspondence | form, the semantic link « reste à établir » |
| CALC-05 | Delay as the next-step operator: bounded to step calendars? | bounded / unbounded | bounded to discrete calendars of L1 and L2 |
| CALC-06 | The acronym LTL in the specification? | acronym / periphrasis | acronym |
| CALC-07 | Where the sentence on the quantum boundary goes | body / note / out of the lot | a note |
| CALC-08 | Plotkin and Power: 2003 alone, or 2001 and 2003? | 2003 / both | 2003 |
| CALC-09 | Levy: the paper, the book, or both? | paper / book / both | the paper |
| CALC-10 | Gorla and Walukiewicz entries now or with their own lot? | now / later | Gorla now, Walukiewicz not entered |
| CALC-11 | Where the third piece of the package goes | after the triad / in the reading guide | after the μ paragraph |
| CALC-12 | The « intuitionistic side » of the session genealogy: explicit or implicit? | explicit / implicit | explicit |
| CALC-13 | The uncertain bibliographic fields the package names (Levy, Girard, Wadler, Amadio–Dam, Plotkin–Power) | field by field | settled on #352 for Levy, Girard and Wadler |
| CALC-14 | Which classical calculus is the reference of the pure fragment? | simply typed / System F / Girard's linear λ / other | simply typed, after erasure |
| CALC-15 | Which fragment of the property logic, in which chapter? | chapter 4 or 6; alternation; name quantification; spatiality | chapter 6, fragment open |
| CALC-16 | Per temporal modality, a guarantee or an estimate; PEPA joined or excluded? | guarantee / estimate; joined / excluded | PEPA as a separate performance model |
| CALC-17 | Graded sessions after Marshall and Orchard: adopted, adapted or excluded; where the grade lives | — | open |
| CALC-18 | Actors: define or exclude links, monitors, strategies and a fault model? | define / exclude | excluded for the two-clause profile |
| CALC-19 | Delegation: an assumed absence or an open choice? | absence / open | open in the specification, ticked out of scope in the roadmap |
| CALC-20 | Multiple continuations: the exclusion only, or graded resumption as a result too? | exclusion / both | exclusion and a comparison |
| CALC-21 | Conditional absences (combinatory logic, fusion, bigraphs, ς, κ): situate or state? | situate / state | mostly situated |
| CALC-22 | The figures: illustration or diagrammatic calculus? | illustration / calculus | illustration by default |
| CALC-23 | Reference counting: where the static guarantee ends | exclude / allow where sharing is graded | excluded |
| CALC-24 | Keep the « explanation by scope index » for avoiding the λσ defect? | keep / reformulate / leave open | open; the index alone does not explain it |

Reviews of #352 (from the notes of 27 December), withdrawn on 31 December 2026, kept for the record:

| Id | Question | Options in the notes |
|---|---|---|
| H-A1 | The form of the fundamental equation, and a qualified statement carrying its two commitments | validate the reformulation as yours / restore the short form / other |
| H-A2 | The design choices introduced as « engagements » (Sed₃,₂,₁, π with sessions as target, modal transport, the vocabulary of productivity in L2): recorded decisions of the author? | validate / amend |
| H-A3 | The restored targets and their profiles (session fidelity and duality; native parallelism, isolation, distributed determinism) | validate / amend |
| H-A4 | Structural inclusions against conservative effect extensions as the structure of sedimentation | validate / amend |
| H-A5 | The demotion of containers, mixed fixed points and the cubical note | validate / reopen |
| H-A6 | The positive Datalog case apart from the deductive engine, and the fate of case III | validate / amend |
| H-A7 | Church 1936 rather than 1932 | ratify / reopen |
| H-A8 | Order and priority of the μ lever and of the proofs: transcriptions or K7PL instantiation first | — |
| H-A9 | Demote neighbours and contrasts (Petri, PEPA, probabilistic election), or keep every demonstration mandatory | keep all / demote with a motive |
| H-A10 | The Gorla criteria: checked one by one, or bounded by a statement; in which sequence | — |
| H-A11 | CCS and ambients: ratify what #352 did | ratify / reopen |
| H-A12 | A `CompleteLattice` instance on the subtype, so that Tarski connects to the deductive fixed point | provide it / keep the open obligation |
| H-A13 | The decision procedure: impose a list of solo choices for the 195 later commits, or accept the current mode | — |
| H-A14 | The narrowed progress theorem (progress of the pool moved to the sketch) | ratify / restore |

Others:

| Id | Question | Options |
|---|---|---|
| CF-1 | How does #352's rewriting of `spec/` relate to the freeze of VOC-2026-11-14-013? | #352 is an exception / its changes wait / other |
| CF-2 | Add a disposition of the evening re-audit to #352's description, as for the morning review? | yes / no |
| CF-P1 | Keep these records, and confirm the copyright line for texts an assistant prepared | keep / keep the study only |
| CF-P2 | Commit the relaunch instruction as a quoted record? | no, the summary is enough / yes, with a « record, not instructions » header |

## Answers of the author, 31 December 2026

The author answered three questions in the arbitration questionnaire on 31 December 2026 and wrote in
the session the same day: « les questions sur la 350 ne sont pas pertinentes, GPT est missionné sur ce
sujet. Idem pour la 352, tu ne devrais pas y toucher. » Each answer is quoted as given. Answers are dated
preferences until the global lot ratifies them (VOC-2026-10-26-002).

| Id | Answer, as given | What this branch did |
|---|---|---|
| CF-1 | Other: « VOC-2026-11-14-013 n'etait pas sur un etat suffisant de formalisation de spec/ — On change l'ordre de traitement en fiabilisant les ancrage théorico-empiriques + migration lean 4.36 + lean natif avant de reprendre #335 en la réactualisant avec l'état nouveau de la spec. » (two paragraphs, joined here by a dash) | Recorded. Reading, to confirm: the order of work becomes (1) make the theoretical and empirical anchors reliable, the subject of this branch; (2) the Lean 4.36 migration and native Lean, #350; (3) then #335, updated to the new state of `spec/`. #352's rewriting of `spec/` is therefore not held to the freeze. |
| CF-2 | Withdrawn with the questions on #352. | Nothing is added to #352's description. |
| CF-P1 | Set aside for now. | Nothing. The records and their copyright line stay as they are until the author reviews the study of copyright for assistant-prepared texts in #360 (asked under D-P2 of #362). |
| CF-P2 | « no, the summary is enough » | Nothing changes: the relaunch instruction is not committed; the summary and its SHA-256 stay. |
| H-A1 to H-A14 | Withdrawn: #352 is another assistant's work. | Kept in the table above for the record, not asked. |

## Questions settled by sedimentation, 1 January 2027

On 1 January 2027 the author asked that the questions choosing between theories, provenances, references and
mechanisms be researched and compared instead of being put to them:

> « Il y a de nombreuses questions me demandant de faire des choix entre des théories, des provenances, des
> références et des mécanismes => toutes ces questions doivent faire l'objet d'un travail de recherche et de
> comparaison et suivre la méthodologie de sédimentation. »

The [research record](sedimentation-results-2027-01-01.md) applies the [working protocol](../sedimentation-protocol.md)
to 21 CALC questions and to X-2 and X-3. Outcomes are positions until the global lot ratifies them
(VOC-2026-10-26-002); the author can reopen any with a note. The last column of the CALC table above stays what #352
did; the table below is what the research found.

| Id | Outcome | Position | Back to the author |
|---|---|---|---|
| CALC-01 | Settled | Each key at the sentence that uses its result, with no closed list; #352 does the same (eight keys in chapter 1) | Where the Hennessy–Milner, Janin–Walukiewicz and Dam passages of chapter 1 sit is placement |
| CALC-02 | Settled | An obligation: Kozen's calculus is the host logic, a definition; the fragment is not stated as a fact | — |
| CALC-03 | Settled | A stated link at the point of use, in chapter 6, limited to the directions used (Wilke, Theorems 1 and 3); the converse cited only if claimed (Emerson and Jutla 1991) | A pointer in chapter 1 is placement |
| CALC-04 | Settled | An obligation of correspondence; the form is an argued assertion on discrete paths, with three unmatched hypotheses named, among them the weaker ◇ of Das, Hoffmann and Pfenning | — |
| CALC-05 | Settled | Bounded to discrete step calendars; the links from step to clock and to stuttering are obligations | « bornés » is wording |
| CALC-08 | Settled | 2003 alone, the journal version of the equivalence between operations and generic effects; #352 does the same | — |
| CALC-09 | Settled | The paper (TLCA 1999); TAC 2005 is already cited for F ⊣ U; the book is not used; #352 does the same | Watch: a sentence using a result found only in the book |
| CALC-10 | Settled | Gorla now, Walukiewicz later; #352 does the same | — |
| CALC-12 | Settled | Explicit, grounded in P1a (the ambient category is symmetric monoidal closed, with no dualising object), not in the absence of delegation that `main` gives | Wording and placement in chapter 1 |
| CALC-13 | Watch | Girard, Wadler and Plotkin–Power fields settled; Levy's book fields are moot; Amadio–Dam cannot be checked and is moot | Trigger: the printed LNCS 1581 gives TLCA's end page, 242 or 243 |
| CALC-14 | Settled | System F is the reference, with the simply typed calculus as its monomorphic instance; Girard's linear λ is the reference of layer 1's discipline, not of the pure fragment | — (termination of layer 3 stays an obligation) |
| CALC-15 | Narrowed | Chapter 6, over the transition system of chapter 4; name quantification and spatiality stay outside the base | Fairness inside the logic or on paths: (a) the full calculus, alternation depth recorded per property; (b) a fragment of depth at most 2; (c) alternation-free, with fairness as a fair-path semantics |
| CALC-16 | Settled | ○, □ and ◇ are guarantees, no rate estimated; PEPA is joined as a separate estimation model, outside the types and the execution | — |
| CALC-17 | Settled | Adapted: the grade sits on the binding of the access point or service; payload grades as `!_r V`; a grade on the channel is excluded, against P2 | — |
| CALC-18 | Narrowed | The fault model must be defined (P4); restart is reconstruction from the journal | Links, monitors and restart strategies: (a) defined in `spec/` as parameters of supervision, journaled; (b) left to the deployment profile |
| CALC-19 | Narrowed | The absence of delegation is not enforced by `main`'s own rules: `Chan S` can be a payload | (a) exclusion, with a payload criterion proved preserved by reduction; (b) controlled linear transfer through transit, failure and replay |
| CALC-20 | Settled | The exclusion only; graded resumption is « à surveiller dans la littérature » (a bounded search found nothing) | — |
| CALC-21 | Settled | Per calculus, by the condition of the 25 December note: κ situated; combinatory logic, fusion, bigraphs and ς stated as absent | — |
| CALC-22 | Settled | Illustration by default; a figure is a calculus only with its theorem, its axis and an execution obligation | — |
| CALC-23 | Settled | Reference counting excluded (P3); the static guarantee ends at grade-bounded uses and destructors fixed by the type | `main` contradicts itself (`C6/WhatTheSolverReturns.lean:350-354`, the word « atomique » in `C4/MemoryModels.lean:141`); correcting it is a `spec/` change |
| CALC-24 | Settled | Reformulate: the λσ defect is avoided because substitution is not reified; the scope index gives freedom from capture, not that avoidance | — |
| X-2 | Settled | Lafont categories only: no designer attests interaction nets (F-X1) and K7PL borrows no element of them (F-L4) | — |
| X-3 | Settled for the mechanism | « Phase 2 » in the text and « Phase 1.5 » in the figure name the same configuration pass; the « Phase 1.5 » of `C5.lean:50` is another check | Which numbering `main` keeps is being rewritten by #352, on which the author asked no question (31 December 2026): recorded, not asked |

Counts: 17 CALC questions and X-2 settled, three narrowed (CALC-15, CALC-18, CALC-19), one watched (CALC-13), and
X-3 settled for its mechanism. CALC-06, CALC-07 and CALC-11 ask about words and placement and stay with the author, as does X-1. The
points marked as placement or wording are the author's when `spec/` is next edited; they are not asked now.

*Contradictions on `main` that the research found* (the author's chapters; nothing changed):

- reference counting: `C6/WhatTheSolverReturns.lean:350-354` and the word « atomique » in `C4/MemoryModels.lean:141`
  against P3, the introduction and the conclusion (CALC-23);
- delegation: stated absent, but `Chan S` can be a payload under `main`'s rules (CALC-19);
- narrowing « sans recherche » (`C3/ValueConstraints.lean:24-30`) against « une recherche de preuve »
  (`C3/OpenStructuresEffectsAndMetatheory.lean:166-176`), and P3 at `C3/ValueConstraints.lean:29` against
  `C1/Postulates.lean:231-237` (F-G1, in #361).

*Observed on #352's bibliography, not acted on* (the author asked that #352 not be touched): Selinger's survey is
dated 2011 where Crossref gives 2010; Delpeuch and Vicary's entry lacks its LMCS DOI; `plotkinAdequacyLecture2001`
is a website entry, while a FoSSaCS 2001 paper exists.

*Sources*: [`theory-sources.md`](../theory-sources.md#sources-settled-by-sedimentation-1-january-2027) receives the
sources the family questions settle (F-G1, F-G5, F-S6, F-C5); the row that proposed functional-logic narrowing is
set aside.

## Remaining actions

Follow the [working list](../notation-and-theory-coverage.md#source-transcriptions-from-352) for
the outstanding source results handed over from #352. All author choices below come at the
[very end of #356](../notation-and-theory-coverage.md#final-decisions). The dated observations
above refer to the revisions examined.

- DONE (1 January 2027): the CALC questions of theory, provenance, reference and mechanism, and X-2 and X-3, are
  researched by sedimentation ([outcomes](#questions-settled-by-sedimentation-1-january-2027)).
- HUMAN ACTION REQUIRED: the narrowed CALC-15, CALC-18 and CALC-19, and CALC-06, CALC-07 and CALC-11, in the
  consolidated questionnaire; CF-P1, set aside until the study of copyright for assistant-prepared texts in #360 is
  reviewed.
- FUTURE: CALC-13, read TLCA's end page in the printed LNCS 1581; X-3, the numbering once #352 has merged.
- PREPARED, not VERIFIED: the bibliographic fields of the 17 entries #352 took from the package; check them
  independently.
- HUMAN ACTION REQUIRED: X-1 of the [exchange of 31 December](categories-automata-types-exchange-2026-12-31.md#questions-for-the-author),
  whether an anchoring lot for categories, automata and types is opened, and where. X-2 (Lafont) and X-3 (« Phase 2 »
  against « Phase 1.5 ») are settled by sedimentation.
- Nothing is to be done on #352 or #350 from this branch (the author, 31 December 2026).
