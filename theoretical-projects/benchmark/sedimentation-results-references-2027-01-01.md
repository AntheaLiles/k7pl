<!--
SPDX-FileCopyrightText: 2027 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# References for the families: questions settled by sedimentation (research record, 1 January 2027)

On 1 January 2027 the author asked that the questions choosing between theories, provenances, references and
mechanisms be researched and compared instead of being put to them:

> « Il y a de nombreuses questions me demandant de faire des choix entre des théories, des provenances, des
> références et des mécanismes => toutes ces questions doivent faire l'objet d'un travail de recherche et de
> comparaison et suivre la méthodologie de sédimentation. »

This record applies the [working protocol of #356](https://github.com/AntheaLiles/k7pl/blob/4dc3f279/theoretical-projects/sedimentation-protocol.md) to the family and benchmark questions on references: F-G5, F-G6, F-S6, A-T10 and the source part of F-C5. An assistant did the research on 1 January 2027, reading only; its report is
kept below as written, with local paths replaced by the commits they name.

The outcomes are positions reached by the protocol, not decisions. Each stays a dated position until the global lot
ratifies it (VOC-2026-10-26-002), and the author can reopen it with a note. A narrowed question goes back to the author
in its narrower form. Under F-X4 no correction of the genealogy data is applied before every family is answered: the
corrections below are proposals. Nothing in `spec/` changes. The questions of the same research on the references of the calculi (CALC-01, CALC-08 to CALC-10, CALC-13) are recorded on #356.

## 0. Heads, rule and reading

**Heads read** (checked on 1 January 2027): `main` `4e4a401e`; #352 `ee7cc707`;
#356 `4dc3f279`; #361 `be9d1b43`; #335 `67aaf413`. Paths below are relative to the
repository root of the head named. `theory-sources.md` locates its mentions at #352 `36e0db34`
(`#356:theoretical-projects/theory-sources.md:16-17`); between `36e0db34` and `ee7cc707` only
`spec/Spec/C4/UnderlyingProcessCalculus.lean` changed (checked with `git diff --stat`), so those locators still
hold at `ee7cc707` outside that file.

**The rule.** Citation rule of 27 December 2026, `#356:wiki/decisions.md:847-863` (quoted as « A claim about a
language or a system cites its standard or norm where one exists, otherwise its reference scientific article or
book. » … « The levels, in order: standard or norm, reference article or book, versioned official manual, labelled
community or author specification, to establish. ») and `#356:theoretical-projects/theory-sources.md:28-33`.

**The working hypothesis for references**, `#356:theoretical-projects/sedimentation-protocol.md:98`: « A reference
is the primary source that states the exact result used, cited where it is used. » For provenances, `:96-97`:
« The edge holds when a designer attests it (F-X1) and K7PL borrows the element (F-L4). »

**Reading used throughout (interpretation).** The rule fixes the *level* of a source (norm, then article or book,
and so on). The working hypothesis fixes its *grain* (the exact result) and its *place* (the sentence that uses
it). Neither text names historical priority as a criterion. A question of the form « A, B or both » is therefore
answered sentence by sentence: a source enters where a sentence uses a result that source states, and only there.

**A pipeline fact that bears on several questions.** `scripts/biblio/biblio.py:10-11` (identical on `main` and
#352): « The full Zotero library (abstracts, local file paths, uncited entries) stays out of the repository; only
the bibliographic metadata of the works the specification cites is kept. » No orphan-entry check was found in CI
(searched in the earlier part of this work; not re-run today).

**Checks.** Every DOI below was fetched from `api.crossref.org` on 1 January 2027 and, where stated, from OpenAlex.
« Read » means the text (author copy or open version) was read; « record » means only the metadata was checked.

---

### F-G5 — Rows in #356 for resolution, Horn clauses, Codd, CLP and CCP, linear logic programming, anti-unification?

- Kind: reference (which theories get a `theory-sources.md` row).
- Property (step 1): `theory-sources.md` « answers one question for every theory the specification evokes »
  (`#356:theoretical-projects/theory-sources.md:9-10`). A row exists for a theory a sentence of `spec/` evokes;
  a source with no mention can be recorded only « for the genealogy », as McCarthy 1978 is
  (`theory-sources.md:341`: « none in `spec/` … proposed, retained, for the genealogy »).
- Candidates (step 2), each checked in Crossref or OpenAlex:
  - Robinson 1965, « A Machine-Oriented Logic Based on the Resolution Principle », *JACM* 12(1), 23-41, DOI
    10.1145/321250.321253 (Crossref). Record.
  - Horn 1951, DOI 10.2307/2268661 (OpenAlex). Record.
  - Codd 1970, DOI 10.1145/362384.362685 (OpenAlex). Record.
  - Jaffar and Lassez 1987 (CLP), DOI 10.1145/41625.41635; Saraswat and Rinard 1990 (CCP), DOI 10.1145/96709.96733
    (OpenAlex). Records.
  - Hodas and Miller 1994, « Logic Programming in a Fragment of Intuitionistic Linear Logic », *Information and
    Computation* 110(2), 327-365, DOI 10.1006/inco.1994.1036 (Crossref). Record; its role attested by the cited
    paper, read: Hughes and Orchard, LOPSTR 2020, LNCS 12561, 151-170, DOI 10.1007/978-3-030-68446-4_8, abstract:
    « adapting Hodas and Miller's input-output model of linear context management to a graded modal linear type
    theory »; §1: « Hodas and Miller described an input-output context management scheme for linear logic
    programming [20] ».
  - Anti-unification: Plotkin, « A note on inductive generalization » (OpenAlex W7248963280, zbMATH record, vol. 5,
    pp. 153-163, dated 1969, no DOI) and Reynolds, « Transformational systems and the algebraic structure of
    atomic formulas » (OpenAlex W7249169460, zbMATH record, vol. 5, pp. 135-151, dated 1969, author recorded as
    « J. F. Reynolds »). Records only; the year printed on the volume and the author initials were not reconciled
    here.
- Where the specification evokes them (searched on both heads for unification, anti-unification, Horn, Codd,
  relational model, Prolog, constraint and logic programming, Datalog):
  - anti-unification: #352 `C5/WhatAMacroDeclares.lean:30-32`, `main` `:31-33`: « l'_ordre d'instance_ sur les
    termes, calculable par filtrage dans un sens et par anti-unification dans l'autre
    {cite "hoekstraCombinatorNdimensionalArray"}[] ». The key is Hoekstra's 2024 master's thesis (a Smalltalk
    array library), a secondary source for this result.
  - linear logic programming: #352 `C3/OpenStructuresEffectsAndMetatheory.lean:180-181`, `main` `:174-175`: « K7PL
    retient le schéma soustractif de gestion des ressources, dérivé du modèle de contexte entrée-sortie de la
    programmation logique linéaire {cite "hughesResourcefulProgramSynthesis2021"}[] ».
  - unification appears only inside type inference (e.g. #352 `C6/CompilationProcess.lean:105-112`), already
    covered by the Hindley–Milner / Damas–Milner row (`theory-sources.md:163`).
  - resolution, Horn clauses, Codd, CLP, CCP: no mention on either head. The `logic` keyword is glossed
    « il guide le _narrowing_ / la résolution de contraintes, sans pouvoir ajouté »
    (`C5/UniversalSExpressions.lean:329-330`), which does not name CLP.
- Hypotheses (step 3): option « add them as proposed sources » assumes F-L3's « All, where they applies » extends
  to sources with no mention; option « only those the specification evokes » assumes the file's scope.
- Deposit and ascent: working-hypothesis reading; each row sits at the sentence that uses the result.
- Prevalence (step 6): the file's scope and the working hypothesis select the two evoked theories. For
  anti-unification, the primary source of the least general generalisation is Plotkin / Reynolds, not the thesis
  now cited. For the I/O model, the primary source is Hodas–Miller 1994, while the mechanism K7PL retains
  (subtractive management in graded synthesis) is Hughes–Orchard's, correctly cited. The others have no mention;
  under the McCarthy 1978 precedent they could be recorded « for the genealogy » in #361's data, which is where
  the logic report already places them (`language-family-logic-query-research-2026-12-31.md:460-462`); CLP's
  place also depends on F-G1 (narrowing), which is the author's.
- Evidence status (step 7): mentions observed; records checked; Plotkin 1970 and Reynolds 1970 only as zbMATH
  records, not read.
- Outcome (step 8): **Settled** — « only those the specification evokes »: proposed rows for anti-unification
  (Plotkin; Reynolds) and for the input-output model of linear logic programming (Hodas and Miller 1994). Deciding
  step: 6 (file scope and working hypothesis). Timing stays with F-X4: « no proposed row is applied before every
  family is answered » (`#361:theoretical-projects/benchmark/README.md:779-780`).
- Against #352: not applicable to #352's text; *observation:* #352 cites a secondary source at the anti-unification
  sentence. Replacing or adding a key is a change to `spec/`, the author's.

---

### F-G6 — Read Formulog and Flix as neighbours, and Tantow et al.?

- Kind: reference and provenance (reading status; neighbour versus filiation). Where a rule lives is dossier 4 of
  #335 and is not touched here.
- Property (step 1): a language enters the genealogy as a filiation only if its designer attests the edge (F-X1)
  and K7PL borrows the element (F-L4); otherwise it is at most a comparator. A claim in the project's notes about
  the Lean ecosystem must match the primary literature.
- Candidates (step 2):
  - Formulog: Bembenek, Greenberg and Chong, « Formulog: Datalog for SMT-based static analysis », *PACMPL* 4, 2020, DOI 10.1145/3428209 (Crossref, OpenAlex). Abstract read:
    « Formulog extends the logic programming language Datalog with a first-order functional language and
    mechanisms for representing and reasoning about SMT formulas ».
  - Flix: Madsen, Yee and Lhoták, « From Datalog to Flix », PLDI 2016, 194-208, DOI 10.1145/2908080.2908096 (Crossref, OpenAlex). Abstract read: « Flix is
    inspired by Datalog and extends it with lattices and monotone functions … semi-naive evaluation ». The
    holding key `madsenFixpointsMassesProgramming2020` corresponds to Madsen and Lhoták, « Fixpoints for the masses », *PACMPL* 4, 2020, DOI
    10.1145/3428193 (Crossref). Records plus abstracts.
  - Tantow, Gerlach, Mennicke and Krötzsch, « Verifying Datalog Reasoning with Lean », ITP 2025, LIPIcs 352,
    36:1-36:19, DOI 10.4230/lipics.itp.2025.36 (DataCite DOI; Crossref answers « Resource not found »; OpenAlex
    W7082644430). **Read in full** (CC-BY PDF). It builds « a certificate checker for Datalog, written and
    verified in Lean 4 » (36:2), formalises least-model and proof-theoretic semantics « and prove[s] their
    equivalence » (36:2), and says « we are not aware of any solution for Datalog » (36:2). Future work, 36:16-17:
    « (1) negation in rule bodies, stratified or under a general semantics »; « Stratified negation has already
    been integrated in certified reasoners [6, 7], but certificate checkers for stratified Datalog do not yet
    exist. » Reference [6] is Benzaken, Contejean and Dumbravă, ITP 2017, a Coq/ssreflect certification of
    standard and stratified engines. On provenance (36:16): « our work provides the necessary ingredients to
    obtain a fully formalized theory of data provenance for Datalog ».
- The note under test: « Moteur Datalog stratifié avec provenance absent de l'écosystème : développement propre »,
  as quoted in `#361:…/language-family-logic-query-research-2026-12-31.md:107-108` (notes archive,
  `k7pl-opportunites-lean-veille.md:49`).
- Hypotheses (step 3): Formulog and Flix are not attested by K7PL's designer as sources, and K7PL borrows nothing
  named from them (the report: « neither is read or cited. Listed for the author, not as filiations », `:338-340`).
- Deposit and ascent: working-hypothesis reading for provenance: no attested edge, so no filiation; a comparator
  row carries no layer.
- Prevalence (step 6): Formulog (Datalog + SMT) and Flix (Datalog + lattices) match « deductive extension plus
  solver » by their own abstracts; reading them as neighbours is supported, reading them as filiations is not.
  Tantow et al. does **not** contradict the note: it is a verified checker for positive Datalog, not an engine,
  and it states that no checker for stratified Datalog exists yet. It qualifies the note: a Lean formalisation of
  Datalog semantics exists, and stratified certification exists outside Lean (Coq).
- Evidence status (step 7): Tantow read; Formulog and Flix abstracts only. The note is a project statement,
  now consistent with the literature found.
- Outcome (step 8): **Settled** — « yes » and « yes »: Formulog and Flix as neighbours (comparators, not
  filiations); Tantow et al. read, with the result above. Deciding step: 6. Watch trigger for the note: a Lean
  checker or engine for stratified Datalog (Tantow et al.'s stated future work). *Hypothesis, not settled here:*
  their Lean formalisation of the least-model / proof-theoretic equivalence is a candidate for the checklist item
  « Transcribe applicable published proofs in Lean 4 » (`#356:theoretical-projects/datalog-layer-integration.md:77`);
  any dependency question belongs to #350.
- Against #352: not applicable.

---

### F-S6 — If SNOBOL's place is confirmed, rows for Kleene 1956, Thompson 1968, Gimpel 1973, Griswold–Hanson–Korb 1981?

- Kind: reference.
- Property (step 1): as in F-G5: a row for each theory a sentence evokes; a source with no mention only « for the
  genealogy » (`theory-sources.md:341`).
- Candidates (step 2), all checked in Crossref:
  - Kleene, « Representation of Events in Nerve Nets and Finite Automata », *Automata Studies* (AM-34), 3-42,
    1956, DOI 10.1515/9781400882618-002. Record; text not read (closed; OpenAlex has no full text).
  - Thompson, « Regular expression search algorithm », *CACM* 11(6), 419-422, 1968, DOI 10.1145/363347.363387.
    Abstract read: « The compiler accepts a regular expression as source language and produces an IBM 7094
    program as object language. » The ACM PDF was refused; the body was not read.
  - Literature-added: McNaughton and Yamada, « Regular Expressions and State Graphs for Automata », *IRE TEC*
    EC-9(1), 39-47, 1960, DOI 10.1109/tec.1960.5221603. Record.
  - Gimpel, « A theory of discrete patterns and their implementation in SNOBOL4 », *CACM* 16(2), 91-100, 1973,
    DOI 10.1145/361952.361960. Record.
  - Griswold, Hanson and Korb, « Generators in Icon », *TOPLAS* 3(2), 144-161, 1981, DOI 10.1145/357133.357136.
    Record.
- Where the specification evokes them (both heads): « l'étoile de Kleene résumant les chaînes d'accès »
  (`C6.lean:45`); R-expressions, `main` `C4/LocalScale.lean:28-37`, #352 `:36-45`: « `@linear` pour un automate
  fini déterministe … `@polynomial` pour un automate non déterministe … Un motif utilisant une classe de
  caractères, une répétition ou une composition simple se résout en un DFA minimal ». No mention of SNOBOL, Icon,
  generators in Griswold's sense, Gimpel or Griswold on either head. Existing rows: finite automata, subset
  construction, Myhill–Nerode (`theory-sources.md:245`, Rabin–Scott, Nerode); Brzozowski derivatives (`:248`,
  at `C6.lean:44`).
- Hypotheses (step 3): the regex → automaton step the `@linear` sentence uses is Kleene's theorem (standard
  attribution; not checked in the text). The polynomial cost of non-deterministic matching without backtracking,
  which `@polynomial` asserts, is usually attributed to Thompson's construction; Thompson's body was not read, so
  the fit is a hypothesis.
- Deposit and ascent: working-hypothesis reading.
- Prevalence (step 6): Kleene and Thompson are evoked whatever F-S1 says, so their rows do not depend on SNOBOL's
  place. Gimpel and Griswold–Hanson–Korb have no mention; their rows can only be « for the genealogy », and only
  if F-S1 confirms SNOBOL's place.
- Evidence status (step 7): records checked; Thompson abstract read; Kleene and Gimpel texts not read.
- Outcome (step 8): **Settled** — « yes, as proposed sources », split by ground: Kleene 1956 and Thompson 1968 as
  rows at the existing mentions (independent of F-S1; Thompson's fit to `@polynomial` to be confirmed by reading);
  Gimpel 1973 and Griswold–Hanson–Korb 1981 « for the genealogy », conditional on F-S1. Deciding step: 6. Timing:
  F-X4 (all rows at once after every family).
- Against #352: not applicable.

---

### A-T10 — Entries known only by a citation key, once the bibliography is resolved

- Kind: reference (identification of keys).
- Property (step 1): every key the resynthesis lists as « Clé de citation signalée » resolves to a record of
  `wiki/references.json`.
- Candidates (step 2): (a) close A-T10 with a pointer to the records; (b) keep it open until every record is
  complete.
- Checks (step 2), re-run today: the 66 keys of `#361:…/identities-keys-families-research-2026-12-31.md:492-560`
  are all defined on #352; 65 on `main` (`bancilhonRamakrishnan1986` missing); 45 carry a DOI. Of the incomplete
  records: `fordPackratParsingSimple` = Ford, ICFP 2002, 36-47, DOI 10.1145/581478.581483 (Crossref);
  `nowackiTrackingBorrowsRegular` = PACMPL 10(OOPSLA2), 2077-2103, 2026, DOI 10.1145/3839521 (Crossref);
  `CASTELLAN-PI` = arXiv 2011.05248, « Game Semantics: Easy as Pi », 2020 (OpenAlex W3106075330; the bibliography
  title adds a subtitle). Not found in OpenAlex or by web search: `EFFCOST` (Azevedo de Amorim, « The
  Compositional Essence of Effectful Cost Analyses… », record type `online`, cited at #352
  `C1/GerminalAxiomatics.lean:575`, `C4/SystemScale.lean:864`) and `PCPR18AdjointLogic` (Pruiksma, Chargin,
  Pfenning, Reed, « Adjoint Logic », nLab-hosted PDF, cited at #352 `C4/MemoryModels.lean:98`). `SPIRV` version
  1.12 not checked against the Khronos registry.
- Hypotheses (step 3): identification and record quality are separate properties.
- Deposit and ascent: working-hypothesis reading.
- Prevalence (step 6): identification holds for all 66. Record quality is a change to `wiki/references.json` and
  the generated `tools/SpecBib.lean`, which needs the author's consent; under the rule, the two unfound items stay
  at their current level (author manuscript) until a published version is found.
- Evidence status (step 7): identification re-verified; records of the three identified items checked.
- Outcome (step 8): **Settled** — close A-T10 for identification, with a pointer to the records. Deciding step: 2.
  HUMAN ACTION REQUIRED (separate): complete the three identified records; find or keep at author-manuscript
  level `EFFCOST` and `PCPR18AdjointLogic`; check the SPIR-V version.
- Against #352: #352 carries all 66; `main` lacks one.

---

### F-C5 (source part) — Dennis and Van Horn 1966, Miller 2006, or both?

- Kind: reference; the part « what K7PL's capabilité is » is settled in the [concatenative and process record](sedimentation-results-concatenative-process-2027-01-01.md#f-c5-meaning--is-k7pls--capabilité--an-object-capability-a-linear-token-or-both), not here.
- Property (step 1): each capability sentence cites the primary source that states the result it uses.
- What the specification uses (facts, identical text on both heads unless noted):
  - the definition, `spec/Spec/Refs/GlossList.lean:86-89`: « Valeur de couche 1 qui autorise un accès et dont la
    détention est la seule voie vers cet accès, la perdre revenant à perdre le droit. »
  - non-duplication: `C1/Postulates.lean:292-295` (#352) « l'absence de diagonale dans _C_, qui interdit de
    _dupliquer_ une capacité, et l'unicité de son introduction »; the lemma « Deux accès concurrents n'ont pas de
    dérivation » (`C2/SixMetatheorySchemas.lean:259-271`, `thm:lemme_capacite`, `proofsketch`, « Le résultat
    demeure conditionnel »); `WriteCap` « porte un grade linéaire strict » (`C3/GradedSystem.lean:404-406` on
    `main`, `:457-459` on #352); #352 `C1/GerminalAxiomatics.lean:890`: « En couche 1, une capacité linéaire
    exige un usage. En couche 2, une capacité affine peut rester inutilisée. »
  - ambient authority: `C4/MemoryModels.lean:33` (both, cited to Choudhury and Krishnaswami); #352
    `C4/ActorScale.lean:132`: « L'autorité ambiante concerne les droits disponibles sans transfert explicite. »
    (no key).
  - #356 row: « Linear capabilities and the capability lemma … Walker, Crary and Morrisett 2000; Dennis and Van
    Horn 1966 | proposed » (`theory-sources.md:214`, mentions at `36e0db34`, checked valid at `ee7cc707`).
- Candidates (step 2):
  1. Dennis and Van Horn, « Programming semantics for multiprogrammed computations », *CACM* 9(3), 143-155,
     1966, DOI 10.1145/365230.365252 (Crossref; OpenAlex W4249212548). ACM PDF refused; an OpenAlex full-text
     match confirms « capability » and « capability list » in the paper; definitions not read.
  2. Miller, *Robust Composition: Towards a Unified Approach to Access Control and Concurrency Control*, PhD
     thesis, Johns Hopkins University, May 2006, no DOI (OpenAlex W2157514610, which wrongly lists the advisor
     J. S. Shapiro as first author; the title page reads « by Mark Samuel Miller » and « Advisor: Jonathan S.
     Shapiro, Ph.D. »). **Read** (author-hosted copy, erights.org). p. 57: « we offer a new look at the original
     capability model proposed by Dennis and van Horn [DH65]—here called object-capabilities ». p. 67: Alice
     « may send a message to Bob containing a copy of her reference to Carol as an argument ». §9.2.5, p. 68:
     « only connectivity begets connectivity—all access must derive from previous access ». Its [DH65] is the
     1965 MIT technical report MIT/LCS/TR-23. The thesis contains no « ambient authority » (full-text search)
     and no linear capability.
  3. Literature-added (already on the #356 row): Walker, Crary and Morrisett, « Typed memory management via
     static capabilities », *TOPLAS* 22(4), 701-771, 2000, DOI 10.1145/363911.363923 (Crossref). Abstract:
     « The central novelty of the language is the use of static capabilities to specify the permissibility of
     various operations, such as memory access and deallocation. » OpenAlex full text matches « unique
     capabilities ». Its conference version: Crary, Walker and Morrisett, POPL 1999, 262-275, DOI
     10.1145/292540.292564 (Crossref).
- Hypotheses (step 3): DVH: capabilities as protected names of objects held in a list (record-level attribution).
  Miller: object capabilities are references, copied by introduction. WCM: static capabilities, with unique ones
  tracked by the type system.
- Deposit and ascent: working-hypothesis reading.
- Prevalence (step 6): access by holding alone is the original capability model, which Miller attributes to
  Dennis and Van Horn (p. 57). The article is the level the rule selects, not the 1965 report. Miller's own
  results (introduction-only connectivity, revocation, confinement, E) are used by no sentence on either head.
  Miller's capabilities are copied freely (p. 67), so the thesis cannot be the source of the non-duplication the
  postulate and the lemma use. WCM 2000 is the candidate for the linear part, as the #356 row already proposes.
  No candidate conflicts with a postulate as a *reference*; the meaning part is not decided here.
- Evidence status (step 7): Miller read; DVH and WCM records and abstracts; DVH definitions not read; the
  capability lemma is a proof sketch, conditional by its own note.
- Outcome (step 8): **Settled** — « Dennis and Van Horn 1966, as #356 proposes », with Walker, Crary and Morrisett
  2000 for the linear part, as the same row proposes. Miller 2006 is not a reference for any current sentence; it
  is the designer's attestation for the E → object capabilities edge in #361's genealogy data (thesis abstract
  and p. 57). Deciding step: 6. Watch trigger: a sentence that uses an object-capability result would bring Miller
  in at that sentence. #352's ambient-authority sentence (`C4/ActorScale.lean:132`) has no source in Miller's
  thesis; its source stays to establish.
- Against #352: #352 holds no Dennis and Van Horn or Miller key; nothing to compare.

## Sources that could not be checked

- Plotkin 1970 and Reynolds 1970: only zbMATH-derived OpenAlex records dated 1969, no DOI; texts not read.
- Dennis and Van Horn 1966, Thompson 1968 bodies: ACM PDF refused (403); Kleene 1956 text closed. Records and
  abstracts only.
- Miller 2006: no DOI, so not checkable in Crossref; OpenAlex record has a wrong first author.
- `EFFCOST`, `PCPR18AdjointLogic`: not found in OpenAlex or by web search. SPIR-V 1.12: Khronos registry not
  checked.

## Summary

| ID | outcome | option or position | deciding step | residual question |
|---|---|---|---|---|
| F-G5 | Settled | only those the specification evokes: anti-unification (Plotkin; Reynolds) and the I/O model (Hodas–Miller 1994); others for the genealogy in #361 | 6 | timing under F-X4; CLP's place depends on F-G1 (author) |
| F-G6 | Settled | yes (Formulog, Flix as neighbours, not filiations) and yes (Tantow read: no contradiction, a qualification) | 6 | watch: a Lean checker or engine for stratified Datalog |
| F-S6 | Settled | yes, as proposed sources: Kleene and Thompson at existing mentions (independent of F-S1); Gimpel and Griswold–Hanson–Korb for the genealogy, if F-S1 confirms | 6 | F-S1 (author); read Thompson's body to confirm the `@polynomial` fit |
| A-T10 | Settled | close for identification (66 of 66 defined on #352, 65 on `main`) | 2 | HUMAN ACTION REQUIRED: complete 3 records; `EFFCOST`, `PCPR18AdjointLogic` unfound; SPIR-V version |
| F-C5 (source) | Settled | Dennis and Van Horn 1966, as #356 proposes, with Walker–Crary–Morrisett 2000 for linearity; Miller 2006 as genealogy attestation only | 6 | meaning of « capabilité » (concatenative and process record); source of « autorité ambiante » to establish |
