<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Measured performance and genealogy of inspirations

This study keeps the notes that prepare a benchmark of K7PL's three original axes (parallel low-level
performance, memory safety without a garbage collector or reference counting, resilience by durable
execution and isolation), and the genealogy of the languages K7PL draws on. No measure has been taken
and no threshold is set. The author's answers of 31 December 2026, comparators included, are dated
preferences. Nothing here is normative. Every other proposal waits for the author, and nothing enters `spec/` before every dossier is done
(VOC-2026-11-14-013 in the wiki of #335).

## Status and provenance

Observed facts.

- The author shared the notes on 31 December 2026, in an archive of notes prepared with a third-party
  assistant. They are dated 27 December 2026, or undated and listed among that day's deliverables.
  None was in the repository before.
- The notes read the specification at commit `915c6d6c` of #352 (27 December 2026). It is an ancestor
  of #352's head `ee7cc707`, 219 commits earlier, and not of `main`. Between the two, 36 files of
  `spec/` changed.
- Most work files the notes cite are not in the archive: the SQLite base the notes call the source of
  truth, the register of the 414 assertions, the file of 234 anchors, the coding lots and their report,
  and three protocol drafts. Claims that rest on them cannot be checked here. The author answered on
  31 December 2026 that these files were a misunderstanding of the assistant, and that the file format
  does not matter (A-P3).
- Source files, SHA-256: `k7pl-genealogie.xlsx` `61f8998daf8d6576ed82312fb489dde2dc1c75c1aac0f45603f34bb4b7fdcca0`;
  `k7pl-performance-preparation-benchmark.docx` `44a30ffa305be955d722f9d6c722089fe931f03f032e2ea33e7f01ef70ba4497`.
  Neither binary is committed.
- Heads read on 31 December 2026: `main` at `4e4a401e`, #350 at `85bac3e0`, #352 at `ee7cc707`, #335 at
  `31e10576`.

Each claim below is marked as observed in the repository, a proposal of a note, or open. The copyright
line of these files follows the repository's convention for authored material; the author confirms it
for texts and data an assistant prepared (question A-P1).

**Three senses of « lemme ».** The notes' « lemme constituant », written *constituent* here, is a named
design constituent of K7PL, such as « Arènes et offsets teintés », used as the grain of the benchmark and
as a plain-text key of the data. It is neither a lexical lemma of the questionnaire (#335) nor a lemma of
the specification or of Lean. #335 records the three senses (`wiki/research.md` on its branch).

## Records

| Record | Original title | Words | Role |
|---|---|---|---|
| [benchmark-protocol-2026-12-27.md](benchmark-protocol-2026-12-27.md) | « K7PL, protocole de benchmark » | 22,451 | The protocol: claim, workloads, metrics, execution, statistics, disclosure, threats; discriminants and falsifications of the 80 constituents; comparators; the method arbitrations. Its quotations of `spec/` are not verbatim |
| [performance-method-synthesis-2026-12-27.md](performance-method-synthesis-2026-12-27.md) | « K7PL, performance mesurée, synthèse de méthode » | 8,556 | Method from the literature; its arbitrations are repeated by the protocol |
| [measured-performance-kickoff-2026-12-27.md](measured-performance-kickoff-2026-12-27.md) | « K7PL, performance mesurée des trois axes d'origine » | 239 | Card that opens the work stream |
| [spec-invoked-languages-register-2026-12-27.md](spec-invoked-languages-register-2026-12-27.md) | « K7PL, registre fusionné des langages invoqués par la spec » | 10,355 | 177 entities the specification invokes, each with its potential use in a benchmark |
| [genealogy-annex-proposal-2026-12-27.md](genealogy-annex-proposal-2026-12-27.md) | « K7PL, proposition d'annexe de généalogie des langages » | 6,543 | First proposal of a genealogy annex |
| [genealogy-annex-structure-2026-12-27.md](genealogy-annex-structure-2026-12-27.md) | « K7PL, structure proposée pour l'annexe de généalogie » | 7,217 | Structure: a register of typed relations and derived views |
| [genealogy-annex-pilot-2026-12-27.md](genealogy-annex-pilot-2026-12-27.md) | « Annexe de généalogie de K7PL, version pilote restructurée » | 20,729 | The drafted annex, before the coding campaign |
| [benchmark-preparation-resynthesis-2026-12-27.md](benchmark-preparation-resynthesis-2026-12-27.md) | « K7PL. Préparation du benchmark », a Word document converted to Markdown | 24,708 | Restart point: decisions as reported, data model, file inventory, 600 references |

The research prepared on 31 December 2026 for the questions the author left open is in seven further
files, listed in [their own section](#research-on-the-open-questions-31-december-2026), with one more on the
author's printed conversations. The research of 1 January 2027 that settles the questions of theory, provenance,
reference and mechanism is in four more, listed in
[their own section](#questions-settled-by-sedimentation-1-january-2027).

The notes were written in about this order: the card, the method synthesis, the register, the three
genealogy notes, a coding campaign whose files are not in the archive, the data, the protocol, then the
resynthesis. A second Word document in the archive is the resynthesis without its bibliography; it is
not committed.

## Genealogy data

[`genealogy-data/`](genealogy-data/) holds the 21 base tables of the workbook `k7pl-genealogie.xlsx`
(version 4.1, 27 December 2026), one CSV file per sheet, in UTF-8 with the workbook's French names,
columns and values unchanged. Its own `lisez-moi.csv` and `meta.csv` describe it. The main tables:

| Table | Rows | Content |
|---|---:|---|
| `language.csv` | 194 | 74 inspirations, 116 external antecedents, 3 external witnesses, 1 reference author |
| `constituant.csv` | 80 | the constituents, with description, discriminant and an anchor into `spec/`; the falsification column is empty |
| `language_constituant.csv` | 1,655 | one coded cell per language, constituent and scope: covered 31, partial 855, verified absent 409, unknown 209, not applicable 151 |
| `language_origin.csv` | 254 | the origins of each language, with the type of relation and its evidence |

The others are five lookup tables (memory management, memory model, runtime, data model, paradigm), their
five link tables, the references (`ref.csv`, by level), the sources, the relations of K7PL itself, the
aliases and the twelve arbitrations of the data.

Observed on the data:

- Every count the workbook announces matches, and every join holds: no language, origin or constituent is
  named without existing, and the multi-valued columns of `language.csv` equal their link tables.
  [`scripts/check_genealogy_data.py`](../../scripts/check_genealogy_data.py) checks this, and
  `tests/python/test_genealogy_data.py` checks that the script fails on a broken copy.
- The workbook's other ten sheets (the matrix, its long form, the tree, the influence graph, five
  cross-tables, the summary) were regenerated exactly from the base tables, so they are not committed.
- All 1,655 codes are the judgement of a single coder; 16 cells cite no source and 99 give no relation.
  The check says nothing about whether a code is right.
- The 80 anchors into `spec/` are bare `file:line` pointers taken at `915c6d6c`. Every file and line still
  exists on `main`, but only 57 lines hold the same text there, and 19 on #352.
- `relation_k7pl.csv` names 18 entries that are not languages of `language.csv` (annotated names, or
  mechanisms); it is not a join.

The CSV files are under the Licence Ouverte / Open Licence 2.0 (`etalab-2.0`), through `REUSE.toml`, as
the author asked (A-P2); [`LICENSE.md`](../../LICENSE.md) records the policy. They were exported once
from the workbook with Python's `openpyxl` (values, not formulas) and `csv` modules. The workbook is not committed because it adds only derived views; the resynthesis itself
calls the spreadsheet unfit as the reference base.

## What the notes propose

These are the notes' proposals, summarised. They are not findings of this study.

1. **The claim under test is the conjunction of the three axes**, held together in one language on
   shared workloads. It falls if an axis holds only through a workaround outside the language (a
   library, an external supervisor, an undeclared manual discipline), or if native parallelism requires
   giving up isolation or recovery on the same workload. The protocol writes the falsifications before
   any measure.
2. **A benchmark is an inference apparatus of seven objects**: claim, workload, harness, execution
   protocol, statistics, disclosure, artefact, with a matrix of metric, trap and control per axis.
3. **Comparators**: six for the whole benchmark and eight for local workloads, drawn from Lisp and
   Scheme, OCaml and Haskell, each with its declared bias.
4. **Order**: method first, then discriminants, then thresholds and languages last. A threshold is
   proposed after a pilot, from its measured dispersion, and arbitrated by the author before any
   campaign that claims a result.
5. **The genealogy as a register of typed, sourced relations** with derived views (matrix, forest of
   descents, influence graph), rather than a single family tree, and cells coded on a five-level scale
   with no score.

## Repository facts rechecked

| Claim or assumption of the notes | Where checked | Result |
|---|---|---|
| The ultimate claim is the conjunction of the three requirements | `spec/Spec/C1/Introduction.lean:22`, `spec/Spec/Conclusion.lean:28` on `main` | Confirmed |
| 414 assertions extracted at `915c6d6c` | `git cat-file -t 915c6d6c`; the register is not in the archive | The commit exists on #352's history; the count cannot be checked |
| The specification says Pony has no garbage collector | `spec/Spec/C4/ActorScale.lean:28-29` on `main`; `:123-127` on #352 | True on `main`; #352 rewrote it, citing Orca |
| Layer 1 uses reference counting, in tension with the conclusion | `spec/Spec/C6/WhatTheSolverReturns.lean:351` on `main`; `:364` on #352 | Open on `main`; resolved on #352 |
| Erlang appears only through a citation key or an acronym | `spec/Spec/Refs/AcronymList.lean:100` on `main`; `spec/Spec/C4/ActorScale.lean:105,107` on #352 | True on `main`; #352 names Erlang in prose |
| Eight of fourteen external witnesses never appear in `spec/` | `git grep` on `main`, `915c6d6c` and #352 | Confirmed: Common Lisp, Guile, Bone Lisp, Carp, Janet, Gambit, CHICKEN, SBCL |
| The author's decisions of 27 December (order, citation rule, facets, removal of codes) | `wiki/decisions.md`, `wiki/questions.md`, `wiki/research.md` on `main` and #335 | Not recorded; reported preferences only |
| The three axes were recalled on 1 November 2026 | `wiki/` on `main` and #335 | Not found |
| The protocol quotes the specification | `spec/Spec/C1/GerminalAxiomatics.lean:481`, `spec/Spec/C1/Postulates.lean:236-237` at `915c6d6c` | Differs: mechanical substitutions, see the record's preface |
| The files the anchors point to survive #350 | `git cat-file -e 85bac3e0:<path>` | Confirmed, 26 of 26 |

## Contradictions between the notes

1. **Comparators.** The card names Rust, OCaml with modes, Erlang and Koka; the register's candidates for
   the whole benchmark are C, C++, Haskell, OCaml, Pony, Rust and Standard ML, and the structure note
   names Pony, Rust, Erlang and LFE; the protocol keeps a Lisp and ML frame, where Pony and Koka never
   appear and Rust is an option outside the frame (A-T2, A-T8).
2. **Order.** The card asks for thresholds and languages first; the later notes put them last (A-T1).
3. **Counts drift between notes**: 65 then 74 declared names, 32 then 33 names declared without trace,
   168 or 383 assertions relevant to a benchmark, 5,200 or 5,920 cells to code. The data hold the last
   values; the notes never reconcile the counting rules.
4. **The tag « [Choix d'auteur] »** marks options and proposals of the assistant as well as the author's
   reported choices.

## Questions for the author

Where the protocol recommends an option, the recommendation is the assistant's. The author answered on
31 December 2026 ([their answers](#answers-of-the-author-31-december-2026)). The questions left open are
researched [below](#research-on-the-open-questions-31-december-2026), with a recommendation for each.

Method:

| Id | Question | Options in the notes |
|---|---|---|
| A-M1 | Score cold start, transient and steady state separately? | separately (recommended by the protocol) / steady state only |
| A-M2 | Repetitions | fresh processes / iterations in one process / both |
| A-M3 | Memory budget | swept as a curve (recommended) / fixed |
| A-M4 | Correctness oracle for resilience | an external checker / validation of the outputs / both, by axis |
| A-M5 | Environment | randomised / frozen hygiene / separate named series |
| A-M6 | Configuration | baseline only / baseline and peak, both disclosed |
| A-M7 | Fault testing | deterministic simulation and real execution as separate families / real execution only |
| A-M8 | Workload style | shared abstractions and idiomatic / idiomatic only |
| A-M9 | Statistical constants: noise threshold, confidence level, primary statistic per axis | to be set; harness defaults not to be reused |
| A-M10 | A common control sheet per comparator (live-set budgets, allocations per operation, pauses, warm-up, copies) | as drafted / other |

Thresholds and comparators:

| Id | Question | Options in the notes |
|---|---|---|
| A-T1 | When to fix the thresholds | before the pilot / from the pilot's dispersion, before any campaign that claims a result |
| A-T2 | A comparator outside the Lisp and ML frame? | no / one of Ada, Chapel, Nim, Red, Rust, Zig |
| A-T3 | The falsifications of the 80 constituents | as drafted by the assistant / rewritten by the author, one by one |
| A-T4 | The 31 assertions without a discriminant | an addition by the author / withdraw them from the claims; an addition is specification text, frozen for now |
| A-T5 | Comparators absent from the data (Chez, CHICKEN, Guile, Janet, TXR, Bone Lisp; Clojure and Common Lisp have no cells) | code them under the citation rule / keep a rationale by mechanism |
| A-T6 | Pinned versions and settings, and facts to confirm first (TXR's collector, Janet's collector, Gambit's SMP options) | fix them at measurement time |
| A-T7 | Workloads of Carp and Bone Lisp | bounded to what they can express, with the limit declared |
| A-T8 | Weight of the genealogy's comparators against the external witnesses of each axis | open; Pony is the register's only positive filiation for the whole benchmark |
| A-T9 | Empirical contrasts (accessibility, cost of use) | a usability protocol / the execution benchmark |
| A-T10 | Entries known only by a citation key, once the bibliography is resolved | open |

Genealogy:

| Id | Question | Options in the notes |
|---|---|---|
| A-G1 | Names declared by the author without a trace | include the 33 / only traced filiations |
| A-G2 | Where the annex lives | in the specification / a separate companion document; the first edits `spec/` |
| A-G3 | Published graphs | three separate graphs / the matrix only / one synthesis tree |
| A-G4 | Grain of the rows | 80 constituents / assertions / axes |
| A-G5 | Depth of coding | full on discriminating families and conjunctions / uniform / core only |
| A-G6 | Vocabulary of relations | a closed set of seven types / extended; the data hold 123 free-text types |
| A-G7 | Unit of a column | a versioned entity / the whole language, with the version as an attribute |
| A-G8 | Parentages the author does not claim | coded with an explicit status / only the claimed ones |
| A-G9 | Reliability | double coding with a published weighted kappa / single coding, declared; the first needs a second coder |
| A-G10 | Form of the data | a versioned table register / an OWL ontology / a document frozen per edition |
| A-G11 | A discriminant that does not hold | reopen automatically / keep it with a revised justification |
| A-G12 | Lines that rest on external proofs (amortised analysis, preservation, observational equivalence) | coded as mechanisms when a verified library carries them / described outside the coverage |
| A-G13 | Who signs the annex | the author's narrative, trait by trait / a verifiable register |
| A-G14 | Update rule | a blocking link check at each change of a statement / a periodic review |
| A-G15 | Binarisation for the trait lattice (covered and partial as present, unknown as absent) | as drafted / other |
| A-G16 | Does the genealogy of reading, text and logic languages enter through the annex? | the annex / the declaration and the wiki, as external witnesses |
| A-G17 | Identity of thirteen entries (CLAIRE version, Tea, Cypher or GQL, POSIX or GNU `sed`, ECL, GCC RTL, Analytica, Janus, Red, Oz or Mozart, Verilisp, TRAC, Alef) | name by name |
| A-G18 | The traits assumed for the 33 names declared without a trace | validate or correct, name by name |

Publication and data:

| Id | Question | Options |
|---|---|---|
| A-P1 | Keep these records and data in the repository, and confirm the copyright line for assistant-prepared texts and data | keep / keep the study and data only |
| A-P2 | Licence of the data | CC-BY-4.0, as `theoretical-projects/` today / CC0-1.0, as the bibliographic data |
| A-P3 | The missing work files (SQLite base, assertion register, anchors, coding lots) | add them / record their absence |

## Answers of the author, 31 December 2026

The author answered the arbitration questionnaire on 31 December 2026, in two passes: the publication
questions first, then the method, threshold and genealogy questions. Of the 41 questions, 20 are answered,
3 are set aside (A-P1, A-T10, A-G3) and 18 are left without an answer. For those 18 the author asked the
assistant to research them: « Il y a plein de questions pour lesquelles je n'ai pas de réponse et que tu
devrais rechercher directement ». Each answer is quoted as given. Answers are dated preferences until the global lot ratifies them
(VOC-2026-10-26-002).

| Id | Answer, as given | What this branch did |
|---|---|---|
| A-M1 | « separately (recommended by the protocol) » | Recorded: cold start, transient and steady state are scored separately. |
| A-M2 | « both » | Recorded: fresh processes and iterations within one process. |
| A-M3 | « swept as a curve (recommended) » | Recorded: the memory budget is swept as a curve. |
| A-M4 | « both, by axis » | Recorded: an external checker and the validation of the outputs, chosen axis by axis. |
| A-M7 | « deterministic simulation and real execution as separate families » | Recorded. |
| A-M8 | « shared abstractions and idiomatic » | Recorded. |
| A-M10 | « as drafted » | Recorded: the protocol's control sheet per comparator is kept as drafted. |
| A-T1 | « from the pilot's dispersion, before any campaign that claims a result » | Recorded. Every constant the research proposes for A-M9 is therefore a placeholder until the pilot. |
| A-T2 | Other: « All of them. » | Recorded: Ada, Chapel, Nim, Red, Rust and Zig join the comparators, outside the Lisp and ML frame. The protocol's list of comparators is a record and stays as written. |
| A-T3 | « as drafted by the assistant » | Applied: the `falsification` column of [`genealogy-data/constituant.csv`](genealogy-data/constituant.csv) holds, for each of the 80 constituents, the falsification drafted in the protocol (section « Lemmes constituants, discriminants de la base et falsifications rédigées avant mesure »). Nine cells say that no falsification can be written yet; `lisez-moi.csv` says so too. |
| A-T4 | « withdraw them from the claims; an addition is specification text, frozen for now » | Recorded: the 31 assertions of the protocol's table « Assertions sans discriminant, traitement explicite et addition d’auteur requise » (lines 354 to 392) are withdrawn from the claims the benchmark tests. The protocol stays as written. |
| A-T5 | « code them under the citation rule », with the note « J'aimerais frame les benchmark en faisant "lisp languages", "array languages" etc. » | Recorded. The comparators absent from the data are not coded yet. The families are researched below. |
| A-T6 | « As notes says » | Recorded: versions and settings are pinned at measurement time, once TXR's collector, Janet's collector and Gambit's SMP options are confirmed. |
| A-T7 | « As the note says » | Recorded: the workloads of Carp and Bone Lisp are bounded to what they can express, with the limit declared. |
| A-T8 | « Benchmark shall be progressivelly extended to further languages ordered by type of languages (ie like how wikipedia sort programming language by type) » | Recorded. The research below maps the comparators onto that list. |
| A-T9 | Other: « Both ? » | Recorded as a question back. Recommendation, to ratify: both, split by what is measured. The machine-side costs belong to this benchmark; the human cost of use and accessibility belong to the usability study of #363, which measures people using the language. |
| A-G1 | Other: « Find the missing filiations » | Researched: the 33 names are traced in two reports below. The data is unchanged until A-G18 is answered. |
| A-G2 | Other: « Les benchmarks on va les préparer dans bench/ ils seront progressivement rattachés à leurs statements de la spec. » | Recorded. `bench/` does not exist yet, and nothing in `spec/` changes. |
| A-P1 | Set aside for now. | Nothing. The records, the data and their copyright line stay as they are. The author asked, under D-P2 of #362, for a study of copyright for assistant-prepared texts; it is in #360. |
| A-P2 | Other: « Dataset and databases should be ETALAB licence. » | Applied to the 21 CSV files of [`genealogy-data/`](genealogy-data/): `REUSE.toml` declares them `etalab-2.0`, `LICENSES/etalab-2.0.txt` holds the text, and [`LICENSE.md`](../../LICENSE.md) and the root `README.md` list the licence. Interpretation, not confirmed: the answer may also cover other datasets of the repository, such as the bibliographic data under `CC0-1.0`; they are unchanged. |
| A-P3 | Other: « Was a misunderstanding from the AI Agent. The file format don't matter to me, it could be csv, json, yaml, event an xml based format as long as the goal is reached. » | Recorded. No SQLite base or other work file is expected. The CSV tables stay the data of record, checked by `scripts/check_genealogy_data.py`. |

## Research on the open questions, 31 December 2026

At the author's request, an AI assistant researched the questions left without an answer, and the
filiations the author asked for (A-G1). The research read every branch without changing it. Each report
separates facts, sources with their status (VERIFIED, RECORD-ONLY, NOT VERIFIED), interpretation and
recommendation. **Every recommendation is a proposal**: the author ratifies, amends or rejects it, and it
stays a proposal until then.

| Report | Questions |
|---|---|
| [method-questions-research-2026-12-31.md](method-questions-research-2026-12-31.md) | A-M5, A-M6, A-M9 |
| [genealogy-method-research-2026-12-31.md](genealogy-method-research-2026-12-31.md) | A-G4 to A-G16 |
| [declared-filiations-1-17-research-2026-12-31.md](declared-filiations-1-17-research-2026-12-31.md) | A-G1, A-G18: AWK to Joy |
| [declared-filiations-18-33-research-2026-12-31.md](declared-filiations-18-33-research-2026-12-31.md) | A-G1, A-G17, A-G18: Kap to `sed` |
| [identities-keys-families-research-2026-12-31.md](identities-keys-families-research-2026-12-31.md) | A-G17; A-T10 (set aside, kept for when it reopens); A-T5 and A-T8 |
| [language-study-early-history-research-2026-12-31.md](language-study-early-history-research-2026-12-31.md) | A-G1, A-G18: the early working folder, August to September 2026 ([below](#history-of-the-language-study)) |
| [language-study-later-history-research-2026-12-31.md](language-study-later-history-research-2026-12-31.md) | A-G1, A-G18: what became of it, October to December 2026 ([below](#history-of-the-language-study)) |
| [author-conversations-research-2026-12-31.md](author-conversations-research-2026-12-31.md) | A-G1, A-G18: four conversations of July and August 2026, printed by the author ([below](#history-of-the-language-study)) |
| [language-family-lisp-research-2026-12-31.md](language-family-lisp-research-2026-12-31.md) | The Lisp family ([below](#genealogy-by-family-anchored-in-the-calculi)) |
| [language-family-ml-type-theory-research-2026-12-31.md](language-family-ml-type-theory-research-2026-12-31.md) | The ML and typed functional family, with its anchors in type theory and category theory ([below](#genealogy-by-family-anchored-in-the-calculi)) |
| [language-family-snobol-research-2026-12-31.md](language-family-snobol-research-2026-12-31.md) | The SNOBOL family and the string-pattern lineage ([below](#genealogy-by-family-anchored-in-the-calculi)) |
| [language-family-array-research-2026-12-31.md](language-family-array-research-2026-12-31.md) | The array family ([below](#genealogy-by-family-anchored-in-the-calculi)) |
| [language-family-logic-query-research-2026-12-31.md](language-family-logic-query-research-2026-12-31.md) | Logic, constraint and query languages ([below](#genealogy-by-family-anchored-in-the-calculi)) |
| [language-family-concatenative-process-research-2026-12-31.md](language-family-concatenative-process-research-2026-12-31.md) | Concatenative, process and actor languages, with a short note on the Algol/C lineage ([below](#genealogy-by-family-anchored-in-the-calculi)) |

Recommendations, in one line each:

| Id | Recommendation (proposal) | Left to the author alone |
|---|---|---|
| A-M5 | Separate named series on a common hygiene floor: a frozen series for K7PL's own regression tracking, a randomised and interleaved series for every comparison and claim. Numbers from different series are never compared | A dedicated bare-metal machine |
| A-M6 | Baseline and peak, both disclosed. The baseline is mandatory and is the only configuration that can carry a K7PL claim; a peak result is never published without its baseline. The pilot runs the baseline only | |
| A-M9 | 95 % intervals by hierarchical bootstrap; a three-way verdict (effect, equivalence within ±δ, inconclusive) per metric; δ = 0 for correctness counts; at least 30 fresh processes per configuration for a primary metric. Every value is a placeholder until the pilot (A-T1) | Family-wise or false-discovery-rate control, and the number of primary comparisons per campaign |
| A-G4 | The 80 constituents as rows, with a separate table linking constituents to statements; the axis stays an attribute | The list of constituents |
| A-G5 | Tiered depth: full coding where a benchmark attached to the constituent discriminates, not by family label | The cost trade-off |
| A-G6 | A closed core vocabulary of relations, the original free text kept in its own column, with claimant and strength of evidence in their own columns | Each mapping of the author's own testimony |
| A-G7 | The whole language, with the version pinned per cell; a versioned entity only where a guarantee changes, linked by « specialisation of » | |
| A-G8 | Coded, with an explicit claim status | Whether a given line is claimed |
| A-G9 | Declare single coding now; prepare double coding on a sample with Krippendorff's alpha | A second coder, which research cannot supply |
| A-G10 | A versioned table register with dated frozen releases; no OWL ontology now | Releases and any deposit |
| A-G11 | Reopen automatically; « keep with a revised justification » only as one dated, labelled outcome of the reopened decision | Each resolution |
| A-G12 | Neither option as worded: a distinct value « external proof » for where the mechanism lives, and calculi allowed as entities | |
| A-G13 | Both, signed separately: the narrative by the author, the register attributed line by line | Who signs |
| A-G14 | A blocking mechanical check on the register and on `bench/`; on a change of `spec/`, a report and a periodic review until anchors are labels | Whether spec edits are ever blocked |
| A-G15 | An ordinal scale (two attributes per constituent): unknown stays unknown, not applicable is excluded | |
| A-G16 | Into the register, where they already are; into the benchmark only where a statement with a discriminant exists | The normative status of those claims |
| A-G17 | Eleven of the thirteen identities are stated with a reference that meets the citation rule or a versioned official manual (for example CLAIRE 3, openCypher 9, POSIX `sed`, Oz 3 as implemented by Mozart, TRAC T-64, the concurrent-constraint Janus). Tea and Verilisp cannot be fully established | Tea and Verilisp; the version of each column |
| A-G18 | Of the 33 traits, read against today's heads: 5 confirmed (Forsp, Fortran, Joy, Nim, and Soufflé with a correction on provenance), 20 corrected, 3 with a counterpart only in the wiki of #335 (Kap, REXX, Red), 5 without any counterpart found (Analytica, Logo, GCC RTL, Tea, Verilisp). The [history](#history-of-the-language-study) adds a trace for 10 names | Each trait, name by name |
| A-T5, A-T8 | Frame the benchmark by the type labels of Wikipedia's « List of programming languages by type » (revision 1393671698), as labels only: Wikipedia does not meet the citation rule. Ordering A, axis first: the current Lisp and ML frame, then memory management, system and concurrent languages, array languages, logic, constraint and dataflow, concatenative, text and scripting. Ordering B follows the filiations instead. The page has no label for durable execution or isolation, so axis 3 needs a facet of the study's own | The ordering |
| A-T10 | All 66 keys are defined in `wiki/references.json` of #352 (65 on `main`, where `bancilhonRamakrishnan1986` is missing); all 45 DOIs resolve; 3 incomplete records are identified and 2 are not found (`EFFCOST`, `PCPR18AdjointLogic`) | Reopening the question |

Findings along the way. They are recorded only; nothing else changed.

- **The wiki of #335 holds traces the pilot annex did not read.** AWK, Elixir, Kap, REXX and Prolog appear
  there in answers the author recorded (for example VOC-2026-11-12-001 for AWK and VOC-2026-11-06-001 for
  Elixir), so they are not « déclaration-seule ». The pilot's « Kap et Simula sans trace » is wrong for Kap;
  for Simula it holds by name, but the specification uses its term « semicoroutine ».
- **The data holds contradictions.** The Janus relation in `relation_k7pl.csv` still describes the reversible
  Janus, while the identity reported as chosen, and its coded cells, are the concurrent-constraint Janus. The
  ECL relation hesitates between three languages, and the study uses « ECL » for Embeddable Common Lisp
  elsewhere. `sed` is entered twice. The Red/System revision cited (63) is not the one that could be read (60).
- **The records misquote some sources.** The method synthesis attributes to Mytkowicz et al. (2009) a shift
  of « environ 10 pour cent »; in the paper, 10 % is the median speedup the surveyed papers report, and the
  layout effects it measures go from an average spread of 2 % for link order to « almost 300% » for the
  size of the environment on one program. `10.1145/3798236`, one of the two DOIs given
  for Antoch et al. (2026), returns 404; `10.1145/3839448` resolves. STABILIZER, cited for re-randomisation,
  is unmaintained and requires LLVM 3.1.
- **The specification on `main` is inconsistent about reference counting.** At `4e4a401e`,
  `spec/Spec/C6/WhatTheSolverReturns.lean:350-351` says that layer 1 uses reference counting where sharing
  is graded, while `spec/Spec/C1/Introduction.lean:23` excludes it. At #352's head `ee7cc707`, the C6
  passage reads « La couche 1 doit assurer le partage gradué sans ramasse-miettes ni comptage de
  références » (line 364). Recorded for the author; `spec/` is unchanged.

## Choices of the author on the research, 31 December 2026

From 19:15 UTC on 31 December 2026 the author went through the research recommendations in the arbitration
questionnaire. Thirteen are chosen with the option « the research's recommendation, as above »; five are set
aside. A chosen recommendation is a dated preference until the global lot ratifies it (VOC-2026-10-26-002). The
points the table above leaves « to the author alone » stay open for each of them.

| Id | Answer, as given | What this branch did |
|---|---|---|
| A-M5 | « the research's recommendation, as above » | Recorded: separate named series on a common hygiene floor. Nothing runs before the pilot (A-T1). |
| A-M6 | « the research's recommendation, as above » | Recorded: baseline and peak, the baseline mandatory and the only one to carry a claim. |
| A-M9 | « the research's recommendation, as above » | Recorded: hierarchical bootstrap and a three-way verdict per metric; every value a placeholder until the pilot. |
| A-G4 | « the research's recommendation, as above » | Recorded: the 80 constituents as rows. Applied with the proposed rows, after every family (F-X4). |
| A-G5 | « the research's recommendation, as above » | Recorded: tiered depth of coding. Applied with the rows (F-X4). |
| A-G6 | « the research's recommendation, as above » | Recorded: a closed core vocabulary of relations, the free text kept, claimant and strength of evidence in their own columns. Applied with the rows (F-X4). |
| A-G7 | « the research's recommendation, as above » | Recorded: the whole language, the version pinned per cell. Applied with the rows (F-X4). |
| A-G8 | Set aside for now. | Nothing; asked again in the consolidated questionnaire. |
| A-G9 | Set aside for now. | Settled by F-X3 on 1 January 2027 (see below). |
| A-G10 | Set aside for now. | Nothing; asked again in the consolidated questionnaire. |
| A-G11 | « the research's recommendation, as above » | Recorded: a discriminant that does not hold reopens its decision. |
| A-G12 | « the research's recommendation, as above » | Recorded: a value « external proof », and calculi allowed as entities; F-X1 limits them to the nodes a designer attests. |
| A-G13 | Set aside for now. | Settled by F-X3 on 1 January 2027 (see below). |
| A-G14 | « the research's recommendation, as above » | Recorded: a blocking mechanical check on the register and on `bench/`. FUTURE: written once the register has its form (A-G10). |
| A-G15 | « the research's recommendation, as above » | Recorded: an ordinal scale; unknown stays unknown. |
| A-G16 | « the research's recommendation, as above » | Recorded: reading, text and logic languages stay in the register, and enter the benchmark only where a statement with a discriminant exists. |
| A-G17 | « the research's recommendation, as above » | Recorded: eleven identities stated, among them the concurrent-constraint Janus and ECL of HPCC Systems; Tea and Verilisp stay unestablished. The Janus relation is corrected with the rows (F-X4). |
| A-G18 | Set aside for now. | Nothing; asked again in the consolidated questionnaire, reworded after F-X3. |

## Interoperation figures from an outside exchange

On 31 December 2026 the author shared an exchange with a third-party assistant on interoperation by actor in
K7PL. It is kept, with its checks, on #356 at
`theoretical-projects/calculi-foundations/categories-automata-types-exchange-2026-12-31.md`. It quotes
figures for the transports between an actor and the outside world. They are recorded here as claims to
measure. None is an input of the protocol, and none bears on K7PL, which has no executable fragment.

| Claim of the exchange | Source given | Status |
|---|---|---|
| A read on standard input through a pipe adds about 330 ms of fixed latency, about 12 KB/s against 26 MB/s from a file | « Un benchmark récent », not named | Unsourced. *Interpretation*: a fixed latency of that order suggests a buffering or polling setting of the test, not a property of pipes |
| A Unix domain socket: latency under 10 µs | none | Order of magnitude, unsourced |
| Shared memory: more than 10 GB/s, under 1 µs | none | Order of magnitude, unsourced |
| Cap'n Proto: about 350 ns per message, zero-copy | none | Unsourced; the cost depends on the message and the transport |
| The Ergo framework: 21 million messages per second locally, about 5.5 million over the network | the framework's own pages | Vendor-reported, on 64 cores; the network figure varies between its pages (5 to 5.8 million). No independent measure |

Proposal, for the author. If the protocol measures interoperation, these become hypotheses: the transport
(pipe, socket, shared memory), the data contract (Cap'n Proto for messages, Arrow for columnar batches) and
the message rate between actors, each with a pinned setting and a measured dispersion, under the method of
the [protocol](benchmark-protocol-2026-12-27.md).

## History of the language study

The author pointed to the project's early commits and to earlier conversations (« L'historique de l'étude
des langage est à chercher dans les premiers commits du projet »). Two reports read the whole git history,
read-only; a third read four conversations the author printed to PDF.

Observed facts.

- The study of languages began before the repository. Commit `93468086` (1 October 2026) deposited the
  author's working folder of August and September 2026, with `docs/recherche/corpus.md` (8,236 lines,
  « K7PL — le corpus, et ce qu'il permet de lire »), the method, the journal and the Org manuscript.
- Commit `d84021fd` (6 October) took annex C out of `spec/`, and with it the passage on `stream-sed` and
  `stream-awk` (`72ed0100:spec/Spec/AnnexeC.lean:36-40`). Commit `6f883465` (25 October) deleted the
  corpus and the early folder; the only disposition recorded is `wiki/research.md:653-661` at that commit,
  « It is abandoned as an instrument, with its reason traced ».
- The research of the same morning read today's heads only, so it could not see these traces.
  « Déclaration-seule » stays true of today's heads; it is not true of the history.

Ten of the 33 names have a trace by name in that history. In most of them, the early lesson is not the
mechanism the December declaration assumes.

| Name | Early trace | What the early study took | Against the December hypothesis |
|---|---|---|---|
| AWK, `sed` | `72ed0100:spec/Spec/AnnexeC.lean:36-40`; `93468086:archives/manuscrit-org/K7_Sushi.org:7` | the utilities replaced by stream combinators on R-expressions, « un motif compilé en automate » | same trait; specification text until 6 October. `ed`: no trace |
| Forsp | `93468086:docs/recherche/corpus.md:6880-6882`, sources of 7 August | the minimum of special forms; thunk and force as in CBPV | confirmed, now by a dated reading |
| Elixir | `corpus.md:288` | a sibling language on the same machine as the way to change a syntax after adoption | a second, different lesson |
| Dylan | `corpus.md:6220`, `8106` | a failed attempt to make Lisp readable | a contrast on notation |
| Gambit Scheme | `corpus.md:8106` | the `six` alternative syntax of Gambit-C | a contrast on notation |
| Fortran | `corpus.md:6072`, `8230` | ignored spaces as a notation hazard | a different lesson |
| Prolog | `corpus.md:180` | the case convention separating constructors from variables | a lexical contrast |
| REXX | `corpus.md:6345`, `6607-6621` | Winkler and Flatscher's notation rules for beginners | a different lesson, earlier than the wiki |
| Red (through Rebol) | `corpus.md:5785`, `8212` | Rebol, « minuscule mais puissant », as a case of non-adoption | Rebol only; Red itself has no trace |

The other 23 names have no trace in the history before the study itself, apart from concepts without the
name (Simula's « semicoroutines », Soufflé's Datalog, Scala's capabilities) and Kap, named in the wiki of
#335 since its rebase of 26 December. Nothing in the history lists the 33 names or gives their origin.
The early folder names three objects that could have held it, none of them in the repository: the notes per
language of the « témoin des cent langages » (`corpus.md:8214`), the ordered list of T-57 (`corpus.md:8226`)
and a file `OLD/chantier/litterature-grise.org` (`corpus.md:29`).

The four conversations the author printed on 31 December 2026 are « K7PL - Etat de l'Art » (211 pages,
partial, 27 July to 2 August 2026), « K7PL - Spécification » (19 pages), « Théorie de l'information
algorithmique et K7PL » (6 pages) and « Consolidation des peer-reviews en liste de tâches » (5 pages).
SHA-256: `ca1bb92f108dc581d3458710246042271b7d7251c364adbd942a78db1d310ef7`,
`28fc7f12b528287f5c75d792fdd022eafa2b74130c8b54c80f3c6ced64f1b0c8`,
`f6946b756a9db05b0c50a3bf1e7583e554edd38e1b4b846a249c6caf7acd392e`,
`8f25de6765024888a1d0071f1217a582bffd3144cdf11b11acfa4c3f695b4c33`. The PDFs are not committed; the
[report on them](author-conversations-research-2026-12-31.md) is, with the author's agreement
(« Oui, verse le rapport »). For the 33 names they add one trace: Nim, which the assistant added as an
example.

Proposals, for the author:

- Give the ten names a status of their own, « historical trace », pinned to the commit that holds it, and
  keep the early lesson apart from the declared mechanism.
- Two readings disagree on narrowing: the filiation report reads K7PL's narrowing as a homonym of Curry's,
  while [`theory-sources.md`](https://github.com/AntheaLiles/k7pl/blob/research/notation-and-theory-coverage/theoretical-projects/theory-sources.md)
  of #356 proposes Antoy, Echahed and Hanus (1994) as its likely source.

## Genealogy by family, anchored in the calculi

The author asked for the study to be deepened to every language the project studied, and for the genealogy to
be traced from the foundations of the calculi (« il est tout a fait possible de tracer la généalogie ne
serait-ce qu'au regard de la fondation des calculi »), except the Algol/C lineage, which was not explored in
depth. Six read-only reports cover the families. Each gives the calculus anchor, a dated family tree, every
trace of the study in the history, notes and conversations, and proposed rows for the genealogy data. The
proposed rows are not written into `genealogy-data/`: they wait for the author's choices.

### Lisp

[Report](language-family-lisp-research-2026-12-31.md). The author names as studied: « Common Lisp, Guile, Gerbil,
Chicken, Chez, Janet, TXR, Coalton, LeLisp, Pico Lisp, et beaucoup d'autres ».

Observed facts.

- **Anchor.** McCarthy took only Church's λ-notation from the λ-calculus; the semantic link to the calculus comes
  with Scheme in 1975. The family therefore joins the calculus by two edges, not one. On main, the specification
  anchors Lisp only through representation and macros (S-expressions, quotation, hygiene, Lisp-1 and Lisp-2) and
  cites neither Church nor McCarthy; #352 adds Church 1936; #356 proposes McCarthy 1960, Kohlbecker et al. 1986 and
  Bawden 1999.
- **TXR Lisp** is the most traced member: one of the three Lisps main names for layer 2 (`spec/Spec/C5.lean:80`),
  read in the early corpus, and in two answers of the author on #335 (`@` reserved for pattern matching in the
  manner of TXR, VOC-2026-10-27-044; TXR Lisp to be read again, VOC-2026-11-12-016). It has no row in the data.
- **Coalton** was read in the early corpus only (fixed arity instead of currying, named arguments, escape to the
  host); the quotes match its author's preview of March 2026.
- **Le Lisp** has two holdings in the Zotero library (`93468086:archives/outillage-org/donnees/arcs.json:3098`,
  `3145`), with no reading. **PicoLisp** has no trace in any material.
- **Guile, CHICKEN, Chez Scheme, Janet, SBCL** appear only as benchmark comparators (27 December 2026), apart from a
  Chez holding and Bone Lisp, « seule entrée manquante » of the early ordered list T-57.
- **Three states of the layer-2 claim**: the Org manuscript says the parenthesised syntax of couche 2 owes « plus
  précisément » to TXR Lisp, Gerbil and LFE, « eux seuls » having shown the way
  (`93468086:archives/manuscrit-org/chapitres/c5-syntaxe.org:32`); main says it « s'inspire plus particulièrement
  de » them; on 12 November 2026 the author called couche 2 « un Lisp/Scheme classique, sur le heap »
  (VOC-2026-11-12-017, `wiki/questions.md:7700` on #335).
- **Data.** Lisp, Scheme and Common Lisp have no origin edge, so the data has no Lisp backbone and no link to the
  λ-calculus. Gambit is « aucune trace » against the early corpus. Clojure, CLOS and Lisp have no row in
  `relation_k7pl.csv`.

The report proposes 9 `language.csv`, 15 `language_origin.csv` and 7 `relation_k7pl.csv` rows, with new values for
`statut_trace` (« témoin comparateur du protocole », « fonds sans lecture ») and `type_relation`. Its questions:
what « étudié » covers for Le Lisp and PicoLisp; whether the comparator Schemes count as design studies; whether
C5 should cite McCarthy 1960 and Kohlbecker 1986, which is a change to `spec/` and needs the author's request;
whether « Lisp/Scheme classique » replaces or completes the sentence on TXR Lisp, Gerbil and LFE. It lists what it
could not verify; the bibliographic lookups stopped after 36 queries.

### ML, type theory and category theory

[Report](language-family-ml-type-theory-research-2026-12-31.md). The author's request names Futhark and « yon »
(« l'ancrage en type theory et category theory permettent aussi de réancrer nos études de futhark, yon, et d'autres
langages de même nature »).

Observed facts.

- **Anchor.** The gap between the calculus and the first ML closes through Landin: MacQueen's slides of 2015 say
  LCF/ML is « Based on Landin's ISWIM », with Milner's let-polymorphism as the typing edge. The chain is
  λ-calculus → ISWIM (1966) → LCF/ML. Main cites none of Church, the simply typed λ-calculus, System F, Moggi,
  Girard, Lambek or Levy; #352 keys most of them.
- *Interpretation* of the report: K7PL descends from this family by calculus, not by language. Its anchors are
  the simply typed λ-calculus as a comparison for layer 3 (#352,
  `spec/Spec/C1/GerminalAxiomatics.lean:757-758`), Girard's linear logic and its graded descendants, and
  call-by-push-value as the evaluation regime. The languages are witnesses, sources of mechanisms (Granule for
  the grade, `spec/Spec/C3/GradedSystem.lean:24`; Clean for uniqueness, `:378-379`; OCaml's modes) or
  counter-examples (Standard ML, Haskell).
- **Futhark** is studied far more than the specification shows. Main and #352 name it in one sentence of
  chapter 3 with no citation key, unchanged since the first Verso specification (`72ed0100`). The early corpus
  calls it « le datum le plus proche de notre architecture à trois couches » and holds an argument, marked
  « À écrire au corps », that never reached `spec/` or the wiki: restrictions that add up across targets (« l'UNION
  des restrictions de toutes les cibles supportées ») against restrictions localised by layer
  (`93468086:docs/recherche/corpus.md:5878-5904`). The Futhark paper of 2017
  ([10.1145/3062341.3062354](https://doi.org/10.1145/3062341.3062354)) says its uniqueness types are « similar to,
  but simpler than the one of Clean »: a designer-attested edge Clean → Futhark, on the very mechanism K7PL
  borrows.
- **Dex** treats arrays as « eagerly-memoized functions on typed index sets »
  ([10.1145/3473593](https://doi.org/10.1145/3473593)). *Interpretation*: the same idea as `eq:yoneda-tableau`,
  an array as `Hom(Fin(n), T)`; the specification cites Dex only for bounds checks.
- **« yon »** has no trace in the history, the notes, the conversations or the other reports. Candidates, none
  chosen: Yon, a language self-described as « topos-oriented », first presented in June 2026; the Yoneda reading
  behind `eq:yoneda-tableau`; Yona; or a slip for another name.
- **Data.** Granule and Haskell appear only as memory-prototype witnesses, although the specification takes the
  grade from Granule and the purity argument from Haskell. Futhark, Dex, Clean, Koka, Miranda, Halide and the
  calculus nodes are missing. The Idris relation cites `spec/Spec/C3/GradedSystem.lean:168`, a blank line on
  `main`; the sentence is at `:165`.

The report proposes 14 `language.csv`, 13 `language_origin.csv` and 7 `relation_k7pl.csv` rows, with one new
relation type, « contraste déclaré par les concepteurs ». Its questions: what « yon » means; whether the
Futhark and Dex sentence gets keys, a change to `spec/` that needs the author's request; whether the corpus
argument on Futhark goes further; whether Granule and Haskell are retyped as inspirations; how the calculus
nodes are named across the family reports; which calculus is the reference for the pure fragment (CALC-14);
whether Halide's place in chapter 6, reported in the Spécification conversation and in no repository state, was
dropped on purpose; whether Accelerate, SaC, Lift, Remora and NESL were studied.

### SNOBOL and the string-pattern lineage

[Report](language-family-snobol-research-2026-12-31.md). The author's statement of 31 December 2026: « Toute la
filliation SNOBOL est à inclure aussi car elle fonde l'ambition initiale de la couche 3 ».

Observed facts.

- In the Org manuscript (`93468086`), couche 3 holds « les deux automates de couche 3 — l'un pour le filtrage,
  l'autre pour le calcul » (`archives/manuscrit-org/chapitres/c4-automates.org:19`). The filtering automaton is
  the R-expression, which unifies « le filtrage structurel, PCRE, PEG et les grammaires » (`:21`). Main still
  places it in couche 3 (`spec/Spec/C4/LocalScale.lean:25-26`).
- SNOBOL itself is named in none of the Org manuscript, the early or current specification, #352, or the four
  conversations. Its traces are the corpus of August–September 2026, for syntax lessons from Griswold
  (`93468086:docs/recherche/corpus.md:370-404`), the wiki of #335 from 26 October 2026, for SNOBOL4 string
  literals (an option not kept), and the notes of 27 December.
- No trace in the history anchors the family in string rewriting (Post, Thue, Markov). K7PL anchors it in
  formal languages and automata (Chomsky, Rabin–Scott, Brzozowski, PEG, visibly pushdown languages, the
  ρ-calculus of #352).

Discrepancies, for the author:

- The data gives SNOBOL's layer as « C2 lecture, R-expressions » (`genealogy-data/relation_k7pl.csv:2`), while the
  manuscript and the specification put R-expressions in couche 3.
- On 12 November 2026 the author gave couche 3 the array lineage: « La couche 3 utilise uniquement des opérateurs
  sur la stack issue des travaux historiques CBQN, Uiua, KAP, J, FIXAPL, etc. » (VOC-2026-11-12-016,
  `wiki/questions.md:7596` on #335). The statement of 31 December gives it the SNOBOL lineage.
- Data rows: SNOBOL is dated 1962 but cites the 1971 SNOBOL4 book; `sed` is three nodes; AWK and ed/sed are
  still « aucune trace » against the Sushi annex; the corpus gives a Griswold 1974 DOI that OpenAlex does not
  confirm.

The report proposes 11 `language.csv`, 10 `language_origin.csv` and 5 `relation_k7pl.csv` rows, with two new
relation types. It asks the author which state « l'ambition initiale » refers to, and what K7PL takes from
SNOBOL: first-class patterns, backtracking as a costed class, failure as control, or the syntax lessons.

### Arrays

[Report](language-family-array-research-2026-12-31.md).

Observed facts.

- **Anchor.** The designers themselves link J to combinatory logic: McDonnell and Iverson, « Phrasal forms »
  (APL89, [10.1145/75144.75172](https://doi.org/10.1145/75144.75172)), equate the hook with Curry's S combinator and
  the fork with Backus's construction. Main cites no combinatory-logic or κ-calculus source; #352 adds both
  (`C5/SpecialisedNotations.lean:49-78`, `C6/VerificationAndTestStrategies.lean:62-74`, commits of 28 December
  2026), and #356 lists them (`theory-sources.md:84-85`).
- **Gaps.** More's array theory (1973), Mullin's Mathematics of Arrays (1988), Bernecky's rank operator (1988),
  Remora (2014) and Gibbons (2017) appear nowhere in the history; the `rank` train modifier of main
  (`spec/Spec/C5/UniversalSExpressions.lean:242`) cites no source. Gibbons states, for arrays, the isomorphism that
  main writes as `eq:yoneda-tableau`.
- **Data.** Kap is « zéro de trace » against the wiki of #335 (`wiki/questions.md:7596`); K should descend from
  SHARP APL; FIXAPL has no origin, while its README names APL, BQN and Uiua.

The report proposes 8 `language.csv`, 12 `language_origin.csv` and 6 `relation_k7pl.csv` rows. It offers, for the
author to judge, a reading of the layers by combinators: S, K and I or κ in layer 3, at most BCK in layer 2,
at most BCI in layer 1. Among its 12 questions: whether combinatory logic is the family's calculus node, with
More and Mullin as roots of the family; which source backs `rank`; whether CBQN is an alias of BQN.

### Logic, constraint and query languages

[Report](language-family-logic-query-research-2026-12-31.md).

Observed facts.

- **Anchor.** Eleven nodes: Robinson's resolution, Kowalski's Horn clauses, van Emden and Kowalski's least fixpoint,
  stratified Datalog, Codd, constraint logic programming, concurrent logic and concurrent constraint programming,
  narrowing, linear logic programming, OPS5, influence diagrams. The family meets the others at unification
  (with ML), the Tarski fixpoint, linear logic and the ρ and π calculi.
- **Datalog** is the member the author studied most: a corpus of « 44 entrées, 1471 pages » on 1 August 2026
  (EdA:7143–7166), `fix` made a primitive after Datafun, stratified negation chosen (VOC-2026-10-27-048). It is the
  only member the specification cites normatively. Resolution, Horn clauses, Codd, constraint logic programming
  and concurrent constraint programming have no citation in the specification and no row in #356.
- **Narrowing** has four readings in the materials, none chosen: needed narrowing (#356), a homonym (the earlier
  report of this branch), type narrowing per `match` branch (`C6/CompilationProcess.lean:139-140` on #352, `:120`
  on main), and type- and grade-directed synthesis, the only source cited next to the word. No trace names
  Curry, Hanus or Antoy.
- **Data.** The Janus relation describes the reversible Janus, not the concurrent-constraint one; ECL still mixes
  three languages; Saraswat's model is two entities; Prolog's foundation edges cite an unconsulted standard.
- The rules-and-deduction dossier chosen on 14 November 2026 (VOC-2026-11-14-008) is not yet written.

The report proposes 24 `language.csv`, 13 `language_origin.csv` and 9 `relation_k7pl.csv` rows. Saraswat, Janus,
AKL, Parlog, FGHC, CLAIRE, LAURE, OPS5, SPARQL, RDQL, SquishQL, Cypher, XPath, ECL and Analytica have no trace in
any material.

### Concatenative, process and actor languages

[Report](language-family-concatenative-process-research-2026-12-31.md).

Observed facts.

- **Concatenative.** Main places the layer-3 trains in the « tradition Forth/Factor »
  (`spec/Spec/C4/LocalScale.lean:175-176`), without a calculus source; #352 adds combinatory logic and the
  categorical abstract machine as a contrast. The author kept the execution reading and refused the rest: « pas
  d'effets en couche 3, c'est une couche pure » (`wiki/questions.md:3344` on #335), no triadic `if`, no
  multiple-result `dup`. The early corpus has traces the data lacks: Slap, a linear typed stack language, whose
  fiche says « Ce sont exactement les cinq engagements de K7PL » (`93468086:docs/recherche/corpus.md:5827-5876`),
  colorForth, Koneko and Cognate.
- **Processes.** Main presents CSP as a filiation; #352 reverses it: « Le rendez-vous ne justifie donc ni la dualité
  des sessions ni le transport par anneaux sans verrou » (`C4/ActorScale.lean:70-74` on #352). The join calculus is
  constitutive. Pony is the strongest trace, approved by the author in the Spécification conversation (« Je valide
  tout le reste », Spec:1036–1037). Erlang, Elixir and Go are studied in the wiki of #335 for their lexicon and
  OTP resilience.
- **Data.** Several edges are not supported by the sources they cite: Go's ancestry (in the FAQ, not the
  specification), Pony → E and Pony → AmbientTalk, Alef → CSP; Pony → Erlang is a contrast in its source.
- **Algol/C**, as asked, is only listed: the members that appear in the data and in the history.

The report proposes 12 `language.csv`, 17 `language_origin.csv` and 9 `relation_k7pl.csv` rows. Its questions: is
« acteur » a lineage; which state of CSP the benchmark follows; κ-calculus or Kerby's combinators for the trains;
Dennis–Van Horn, Miller or both for capabilities.

### The calculi backbone

A synthesis of the six reports. *Interpretation*: each edge below is cited in the report named, and the
grouping is a proposal for the author, not a decision.

| Calculus node | Families attached, and by which edge | Report |
|---|---|---|
| λ-calculus (Church 1936) | Lisp, by two edges: McCarthy's notation, then Scheme's semantics; ML, through ISWIM and LCF/ML | Lisp; ML |
| Type theory: simply typed λ, System F, Martin-Löf, the calculus of constructions | ML; the provers (ALF and Agda, Coq and Lean); the pure layer as a point of comparison | ML |
| Linear logic and its graded descendants | Clean, then Futhark, by uniqueness; Granule, by grades; linear logic programming | ML; logic |
| Category theory: cartesian closed categories, κ, monads, Yoneda | Caml, through the categorical abstract machine; effects (Moggi); arrays as functions on an index (Dex, `eq:yoneda-tableau`) | ML; arrays |
| Combinatory logic | J's hook and fork (McDonnell and Iverson); concatenative languages (von Thun, Kerby); the trains of layer 3 | arrays; concatenative |
| Formal languages and automata | SNOBOL's patterns, the R-expressions of the manuscript; no trace of string rewriting | SNOBOL |
| Resolution, Horn clauses, least fixed points | Prolog, Datalog; constraint and concurrent constraint programming | logic |
| Process calculi and actors | CSP, the join calculus, the π-calculus, actors; Erlang, Pony, Go | concatenative and process |

The families meet at four places: unification (logic and ML), the least fixed point (Datalog and the lattices
of layer 3), linear logic (uniqueness, linear logic programming, layer 1), and combinatory logic (arrays and
concatenative languages, both behind the trains). The Algol/C lineage, which the author left aside, is only
listed in the concatenative and process report.

## Answers of the author on the family questions, 31 December 2026 and 1 January 2027

The author answered a questionnaire built from the questions of the six family reports, between 23:53 UTC on
31 December 2026 and 00:14 UTC on 1 January 2027. Of its 50 questions, 25 are answered. Each answer is quoted as
given: the option chosen, then the note. Answers are dated preferences until the global lot ratifies them
(VOC-2026-10-26-002). Nothing in `genealogy-data/` or `spec/` changed with this record.

### A statement of method

The note of F-X3, to which five other answers refer (« Voir la note de F-X3 »):

> « On s'en fiche de justifier chaque trace, ce qui importe c'est que : Par la généalogie nous démontrions comment
> ces langages ont inspirés K7PL. Tout le reste est irrelevant. »

*Interpretation*, confirmed by the author on 1 January 2027 (« La lecture est juste. »): the genealogy documents
how each language inspired K7PL. Whether a study left a trace in the materials no longer decides whether a name has
a row. The questions of traces above (« déclaration-seule », « aucune trace », a trace in deleted history, the
« témoin des cent langages ») stop blocking the data. The questions this settles are listed
[below](#questions-settled-on-1-january-2027).

### Answers across the families

| Id | Answer, as given | What this branch did |
|---|---|---|
| F-X1 | « only the nodes a designer attests (ISWIM for LCF/ML, combinatory logic for J, Clean's uniqueness for Futhark) » | Recorded: a calculus node enters the data only through an edge its designers attest. |
| F-X3 | Other: the note above | Recorded as a statement of method; its reading confirmed on 1 January 2027. |
| F-X4 | « all at once, after every family » | Recorded: the proposed rows wait until every family's questions are answered. |
| F-X5 | « they become proposed sources in theory-sources.md on #356 now; spec/ unchanged » | Applied on 1 January 2027: twelve proposed rows in `theory-sources.md` on #356, commit `245ec19f`. `spec/` is unchanged. |

### Lisp

| Id | Answer, as given | What this branch did |
|---|---|---|
| F-L1 | No option; note « Voir la note de F-X3 » | Recorded: Le Lisp and PicoLisp are inspirations; their trace does not matter. |
| F-L2 | « design studies (inspiration) »; note « Voir la note de F-X3 » | Recorded: Guile, CHICKEN, Chez Scheme, Janet, SBCL and Bone Lisp are design studies, not only comparators. |
| F-L3 | No option; note « All, where they applies » | Recorded: McCarthy 1960 and 1978, Kohlbecker et al. 1986 and Church 1936, each where it applies. |
| F-L4 | No option; note « Voir la note de F-X3, citer les inspirations là où l'on emprunte des éléments. » | Recorded: inspirations are cited where elements are borrowed. |
| F-L5 | « yes, a borrowing »; note « Mais on va réviser cela parce que les noms des X- et R- expressions ne conviennent pas tout a fait. Par contre c'etait un emprunt direct du nom mais pas de la syntaxe. » | Recorded: the name of X-expressions comes from Racket, not their syntax. Renaming X- and R-expressions is a question of vocabulary, for the lemma lots of #335. |
| F-L6 | Note « Voir la note de F-X3, Coalton a servis d'inspiration pour la réflexion de "APL dans un Lisp" » | Recorded: Coalton inspired the idea of « APL dans un Lisp ». The source of « trois degrés d'engagement » stays unknown. |
| F-L7 | « yes » | Recorded: cite Gabriel and Pitman 1988 for Lisp-1 and Lisp-2 once verified. |

### ML, type theory and category theory

| Id | Answer, as given | What this branch did |
|---|---|---|
| F-M1 | No option; note « Yona et Yon langages, Yoneda lemma » | Recorded: « yon » covers the languages Yona and Yon, and the Yoneda lemma. |
| F-M2 | « Henriksen et al. 2017 (Futhark) and Paszke et al. 2021 (Dex) » | Recorded; under F-X5, proposed rows in #356. |
| F-M3 | Other; note « L'approche est spécifiquement non retenue mais il est pertinent de l'expliciter dans la spec avec une citation. Il me semble que c'est déjà le cas. » | Recorded. Observed: `spec/` does not state it yet. Main and #352 name Futhark once, in chapter 3, for in-place update by uniqueness, with no key (`spec/Spec/C3/ValueConstraints.lean:34-36` on main, `:48-50` on #352); « union des restrictions » and « toutes les cibles » occur nowhere. Under F-X5, a proposed row in #356. |
| F-M4 | « both: one witness row and one inspiration row each »; note « Voir la note de F-X3 » | Recorded. |
| F-M5 | « no, they stay out » | Recorded: Lean 4, Coq/Rocq and Agda stay out of the data. |
| F-M6 | « I don't remember »; note « À réévaluer. » | Recorded: Halide's place in chapter 6 is to be evaluated again. |
| F-M7 | « to study now » | Recorded: Accelerate, SaC, Lift, Remora and NESL are to be studied. |

### Arrays

| Id | Answer, as given | What this branch did |
|---|---|---|
| F-A1 | « yes » and « yes » | Recorded: combinatory logic is the family's node, with J's hook and fork as the bridge; More 1973 and Mullin 1988 are its roots. |
| F-A2 | « research it further » | Recorded: the reading of the layers by combinators (S, K, I or κ; BCK; BCI) is to be researched. |
| F-A3 | « yes, as a proposed source in #356 » | Recorded; a proposed row in #356. |
| F-A4 | Other; note « All 3 » | Recorded: Bernecky 1988, Hui 1995 and Slepak et al. 2014 as sources of `rank`; under F-X5, proposed rows in #356. |
| F-A7 | « accept » and « record it as a contrast » | Recorded: the corrected Kap relation is accepted; Kap's atop-by-default train rule is a contrast. |
| F-A8 | « an alias of BQN (alias.csv) » | Recorded. |
| F-A9 | « I don't know » | Recorded: « McDonald » stays unidentified. |

Not answered yet: F-X2 (names of the calculus nodes), F-G1 (narrowing) and F-S1 (the state of the SNOBOL
ambition), all three among the questions asked first; F-A5 and F-A6; the logic questions F-G2 to F-G6; the
concatenative and process questions F-C1 to F-C10; the SNOBOL questions F-S2 to F-S6. Three of them, F-G2, F-G4
and F-C3, were settled on 1 January 2027 without a new answer (see below).

## Questions settled on 1 January 2027

On 1 January 2027 the author confirmed the reading of F-X3 and asked that the questions left in the two
questionnaires be consolidated, with everything the statement of method covers settled without them:

> « La lecture est juste. Tu peux les ajouter. Ensuite, reconsolide les QCM restant des deux questionnaires
> publiés en traitant automatiquement tout ce qui relève de la note de methode (F-X3) »

*Rule applied* (an interpretation, open to the author): a question is settled by F-X3 when its only purpose is to
establish, evidence or justify the study of a language: a trace, a deposit kept as a trace, a reliability measure
of the coding, a proof attached to each line. A question on which language inspired K7PL, in what, or how the data
names it stays with the author, because F-X3 makes it the point of the genealogy. Two more questions repeat an
answer already given and are settled by that answer. The author can reopen any of them.

| Id | Question | Settled by | Settlement |
|---|---|---|---|
| A-G9 | Reliability of the coding | F-X3 | Single coding, declared. No second coder is sought and no double coding is prepared. The research found single coding « recevable pour une généalogie déclarée », not for a claim of comparative coverage; F-X3 makes the genealogy a declared account of inspiration. |
| A-G13 | Who signs the annex | F-X3 | The annex is the author's narrative of how each language inspired K7PL, trait by trait. The data stays a register that names the claimant of each line (A-G6). No line has to carry a trace of study. A language is cited under the citation rule where an element is borrowed (F-L4). |
| F-G4 | Deposit of the Datalog corpus of 1 August 2026 | F-X3 | Its absence is recorded. The question asked for it only as « the main primary trace » of the study of Datalog; no deposit is needed for the genealogy. |
| F-G2 | Janus and ECL in the data | A-G17, chosen on 31 December 2026 | The concurrent-constraint Janus: the relation that describes the reversible Janus is corrected with the rows (F-X4). ECL is ECL of HPCC Systems. |
| F-C3 | Kahn 1974 beside Lee 2006 | F-X5 | Kahn 1974 is already a proposed row of `theory-sources.md` on #356 (Kahn process networks); `spec/` is unchanged. That the project read only its abstract and opening pages no longer bears on the genealogy. Whether the paper supports the sentence of `C4/SystemScale.lean:221` is checked when it is read in full, before a key is written. |

Proposals of the reports that F-X3 drops:
- The new `statut_trace` values « témoin comparateur du protocole » and « fonds sans lecture » (Lisp report) are
  not added. A trace status no longer decides whether a name has a row.
- The « témoin des cent langages », the ordered list of T-57 and `OLD/chantier/litterature-grise.org` are no longer
  sought as leads for the 23 names without a trace.

Questions reworded, still the author's:
- A-G18 now asks by which trait each of the 33 names inspired K7PL; « declared without a trace » is gone.
- F-G3 (second part) and F-C9 ask whether Datafun, Constraint Handling Rules, Mercury and linear logic
  programming, and Slap, colorForth, occam and Squeak, inspired K7PL, not whether they were studied.

The questions left, 22 from the family questionnaire and the rest of the arbitration questionnaire, are gathered in
one consolidated questionnaire. The family questionnaire keeps its 25 answers.

## Questions settled by sedimentation, 1 January 2027

On 1 January 2027 the author asked that the questions choosing between theories, provenances, references or
mechanisms be researched and compared instead of being put to them:

> « Il y a de nombreuses questions me demandant de faire des choix entre des théories, des provenances, des
> références et des mécanismes => toutes ces questions doivent faire l'objet d'un travail de recherche et de
> comparaison et suivre la méthodologie de sédimentation. »

The 22 family questions and three benchmark questions (A-G8, A-G18, A-T10) were researched under the
[working protocol of #356](https://github.com/AntheaLiles/k7pl/blob/4dc3f279/theoretical-projects/sedimentation-protocol.md).
Four records keep the candidates, their sources, the step that decided and the sources left unchecked:

- [concatenative, process and actor family](sedimentation-results-concatenative-process-2027-01-01.md);
- [array and logic families, and the genealogy method](sedimentation-results-array-logic-2027-01-01.md);
- [SNOBOL and the string-pattern lineage](sedimentation-results-snobol-2027-01-01.md);
- [references for the families](sedimentation-results-references-2027-01-01.md).

Outcomes are positions until the global lot ratifies them (VOC-2026-10-26-002); the author can reopen any with a
note. A narrowed question goes back to the author in the narrower form given in the last column.

| Id | Outcome | Position | Back to the author | Source |
|---|---|---|---|---|
| F-X2 | Settled | Nodes are named by calculus and founder; the founder is the authors of the node's `reference` source; short forms go in `alias.csv` | — | [record](sedimentation-results-array-logic-2027-01-01.md) |
| F-A5 | Settled | Yes: More's array theory of 1973, IBM report 320-3016, as Brown 1985 cites it; the strand notation merges into the More 1973 node | — | [record](sedimentation-results-array-logic-2027-01-01.md) |
| F-A6 | Settled, out of scope | Layer 3 nests by type (`Vec n V`) and has no enclose; a box added later would be grounded. The questionnaire card had the labels inverted: APL2 is floating, SHARP APL and J are grounded (Hui and Kromberg 2020). The array report had them right | Watch: a box or ragged nesting proposed for layer 3 | [record](sedimentation-results-array-logic-2027-01-01.md) |
| F-G1 | Settled for the mechanism | Several readings, each named where `spec/` uses it: domain narrowing at three places, its type-level case at one, synthesis directed by types and grades at four. Functional-logic narrowing is not K7PL's, against the « likely » row of `theory-sources.md:184` on #356 | The word in `spec/`: (a) one word with two glossed senses; (b) « narrowing » for domain narrowing, « synthèse » for the other; (c) « narrowing » for synthesis, « réduction de domaine » for the other | [record](sedimentation-results-array-logic-2027-01-01.md) |
| F-G3 | Settled | Merge the two Saraswat entities (« programmation par contraintes concurrentes de Saraswat »); rows for Datafun (layer 3) and linear logic programming (Hodas and Miller, layer 1); none for CHR, Mercury or the ρ comparison | Watch: CHR, if a borrowing is answered | [record](sedimentation-results-array-logic-2027-01-01.md) |
| A-G8 | Settled | The research's recommendation: a coded claim status (« claimed by the author », « not claimed, recognised by a source », « claimed, then set aside ») | Whether each line is claimed stays the author's | [record](sedimentation-results-array-logic-2027-01-01.md) |
| A-G18 | Narrowed | Eleven register lines take the research's trait: AWK, Dylan, Elixir, Forsp, Fortran, Gambit, Kap, Prolog, REXX, Scala, sed | For the 22 other names and ed: (a) the research's trait; (b) another trait; (c) no located trait | [record](sedimentation-results-array-logic-2027-01-01.md) |
| F-C1 | Settled | No « actor » lineage: the actor model stays a calculus node; Pony → Erlang is retyped as a contrast, and Pony → actor model is added | — | [record](sedimentation-results-concatenative-process-2027-01-01.md) |
| F-C2 | Settled | CSP is a contrast: synchronous rendezvous, buffering rejected, duality from ⊸ | Changing `C4/ActorScale.lean:26-29` is a `spec/` change, the author's | [record](sedimentation-results-concatenative-process-2027-01-01.md) |
| F-C4 | Settled | The κ-calculus (Hasegawa), first-order fragment; Kerby as a comparison for the stack reading | — | [record](sedimentation-results-concatenative-process-2027-01-01.md) |
| F-C5, meaning | Settled | A linear static token with no ambient authority, not an object capability in Miller's sense | The gloss in `spec/`: (a) say that it does not designate, and name `EntityRef`; (b) no | [record](sedimentation-results-concatenative-process-2027-01-01.md) |
| F-C5, source | Settled | Dennis and Van Horn 1966, with Walker, Crary and Morrisett 2000 for linearity; Miller 2006 only as a genealogy attestation | The source of « autorité ambiante » stays to establish | [record](sedimentation-results-references-2027-01-01.md) |
| F-C6 | Settled | Validated, located on the call/detach semicoroutine (layer 2); the event list stays partial and quasi-parallelism a contrast | Citing Simula at `C4/LocalScale.lean:193` is a `spec/` change, the author's | [record](sedimentation-results-concatenative-process-2027-01-01.md) |
| F-C7 | Settled | The year of first public appearance, with the event named: Pony 2015 (0.1.0), Forsp 2024 (public repository), Joy 2001 (EuroForth paper) | — | [record](sedimentation-results-concatenative-process-2027-01-01.md) |
| F-C8 | Settled | Pony → E downgraded to a kinship by mechanism, its weak source labelled; Pony → AmbientTalk removed | — | [record](sedimentation-results-concatenative-process-2027-01-01.md) |
| F-C9 | Narrowed | colorForth inspired K7PL; occam and Squeak did not | Slap: (a) an inspiration, a design study; (b) a convergent witness only | [record](sedimentation-results-concatenative-process-2027-01-01.md) |
| F-C10 | Settled | No; Go → Oberon is re-sourced to the Go FAQ, with the family named | — | [record](sedimentation-results-concatenative-process-2027-01-01.md) |
| F-S1 | Settled | The initial ambition is the Org manuscript (`93468086`). Layer 3 holds both lineages: a string recogniser is a pure array or stack operator, while `case` and flows stay in layer 2. SNOBOL's row is C3, not « C2 lecture » | The word on what layer 3 is for. Reading VOC-2026-11-12-016 as excluding R-expressions from layer 3 would change `spec/` | [record](sedimentation-results-snobol-2027-01-01.md) |
| F-S2 | Three parts settled, one narrowed | First-class patterns: yes, in layer 3 for static or graded patterns, SNOBOL4 cited. `@backtrack`: yes, in layer 3 when effect-free and bounded, in layer 2 by recourse otherwise; SNOBOL4 for the mechanism and the lesson of its hidden cost, PCRE for back-references. Griswold's syntax lessons: yes, as references with no layer | Success and failure as control: (a) nothing from SNOBOL or Icon; (b) SNOBOL4 for `↯` only; (c) Icon's generators in layer 2 as well | [record](sedimentation-results-snobol-2027-01-01.md) |
| F-S3 | Settled | SNOBOL4 carries the relation, SNOBOL (1962) is its antecedent; `sed` is one node (POSIX `sed`), with `ed` as its antecedent | — | [record](sedimentation-results-snobol-2027-01-01.md) |
| F-S4 | Narrowed | `↯`: PCRE, on lexical evidence only (fail, cut, commit). `≈`: not known; Levenshtein and Wu–Manber are cited where `≈` is defined | `↯`: (a) PCRE; (b) SNOBOL4; (c) I don't know. `≈`: (a) agrep; (b) TRE; (c) I don't know | [record](sedimentation-results-snobol-2027-01-01.md) |
| F-S5 | Watch | No link from string rewriting (Post, Markov, Thue) to COMIT, SNOBOL or TRAC is attested by a designer in the sources read | Trigger: reading Griswold 1978 (HOPL) or Martini 2026 | [record](sedimentation-results-snobol-2027-01-01.md) |
| F-G5 | Settled | Rows in `theory-sources.md` on #356 only for what `spec/` evokes: anti-unification (Plotkin; Reynolds) and the I/O model of Hodas and Miller 1994; the others serve the genealogy here | The place of CLP follows the word of F-G1 | [record](sedimentation-results-references-2027-01-01.md) |
| F-G6 | Settled | Formulog and Flix read as neighbours, not filiations; Tantow et al. read: a qualification, no contradiction | Watch: a Lean checker or engine for stratified Datalog | [record](sedimentation-results-references-2027-01-01.md) |
| F-S6 | Settled | Kleene 1956 and Thompson 1968 as proposed sources at the mentions that exist; Gimpel 1973 and Griswold, Hanson and Korb 1981 for the genealogy, if F-S1 places SNOBOL, which it now does | Griswold, Hanson and Korb 1981 is on Icon's generators; this branch reads it as useful only if F-S2 part c is answered (c) | [record](sedimentation-results-references-2027-01-01.md) |
| A-T10 | Settled, closed | Identification is complete: 66 of the 66 keys are defined on #352, 65 on `main` | Observed on #352's bibliography, not changed here: three records to complete, two keys not found (`EFFCOST`, `PCPR18AdjointLogic`), the SPIR-V version | [record](sedimentation-results-references-2027-01-01.md) |

*Corrections of the genealogy data the outcomes propose.* None is applied: under F-X4 the rows change all at once,
after every family is answered, and F-C5, F-C9, F-G1, F-S1, F-S2 and F-S4 still hold a part for the author.

- F-X2: name each node by calculus and founder, with the short forms in `alias.csv`.
- F-A5: merge More's strand notation into the More 1973 node.
- F-G3: merge the two Saraswat entities; add Datafun and linear logic programming.
- F-C1: retype Pony → Erlang as a contrast; add Pony → actor model.
- F-C7: give Pony, Forsp and Joy the year of their first public appearance, with the event.
- F-C8: downgrade Pony → E to a kinship by mechanism; remove Pony → AmbientTalk.
- F-C10: re-source Go → Oberon to the Go FAQ.
- F-S1 and F-S3: move SNOBOL's row to C3; make SNOBOL4 the node, with SNOBOL (1962) as its antecedent; make `sed` one
  node, POSIX `sed`, with `ed` as its antecedent.
- A-G8: code the claim status of every line.

*Corrections found in the early corpus* (`93468086:docs/recherche/corpus.md`, a historical state, not changed): the
DOI given for Griswold 1974 does not exist in Crossref (the right one is 10.1145/987424.987426), and Griswold 1978
appeared in *SIGPLAN Notices* 13(8), not in *Computing Surveys*.

*Obligations for `spec/` that the research names* (the author's chapters; nothing changed): a bound on the work of
`@backtrack` when the subject is unbounded; a complexity class for `↯` and `≈`; the double use of `match` on `main`,
for R-expressions and for dispatch.

## Remaining actions

- DONE: A-P2 applied: the genealogy data is under `etalab-2.0`; `LICENSES/etalab-2.0.txt` comes from
  `reuse download`.
- DONE: A-T3 applied: the falsifications drafted in the protocol fill the `falsification` column of
  `constituant.csv`.
- DONE (31 December 2026): the research recommendations for A-M5, A-M6, A-M9, A-G4 to A-G7, A-G11, A-G12 and
  A-G14 to A-G17 are chosen; A-G9 and A-G13 are settled by F-X3.
- HUMAN ACTION REQUIRED: A-G10, set aside (A-G8 is settled by sedimentation on 1 January 2027); the ordering of A-T5 and A-T8; A-T9; and the points the
  research leaves to the author alone for each chosen recommendation.
- HUMAN ACTION REQUIRED (A-G18, narrowed on 1 January 2027): eleven lines take the research's trait; for the 22
  other names and ed, choose the research's trait, another trait or none. The Janus relation follows A-G17 and is
  corrected with the other rows (F-X4).
- DONE (F-X3, reading confirmed on 1 January 2027): whether a trace counts no longer matters; the genealogy
  shows how each language inspired K7PL. Three questions are settled without a new answer (A-G9, A-G13, F-G4),
  two by an earlier answer (F-G2, F-C3).
- DONE (F-X3): the « témoin des cent langages », the list of T-57 and `OLD/chantier/litterature-grise.org`
  are no longer sought.
- DONE: the report on the four printed conversations is committed, with the author's agreement.
- HUMAN ACTION REQUIRED (F-G1): the mechanism is settled by sedimentation (several readings, each named); the word
  in `spec/` is the author's.
- DONE (1 January 2027): the 22 family questions are researched by sedimentation: 18 are settled (F-C5,
  F-G1 and F-S1 leave a word to the author), three are narrowed (F-C9, F-S2, F-S4) and F-S5 is watched.
- HUMAN ACTION REQUIRED: the narrowed parts, in the consolidated questionnaire: the word of F-G1, the gloss of F-C5,
  Slap (F-C9), what layer 3 is for (F-S1), success and failure as control (F-S2), `↯` and `≈` (F-S4). Under F-X4, no
  proposed row is applied before they are answered.
- DONE (F-X5, F-L3, F-L7, F-M2, F-M3, F-A3, F-A4): twelve proposed rows in `theory-sources.md` on #356, commit
  `245ec19f`; `spec/` is unchanged. For F-M3 the approach K7PL does not retain is traced to a post of the Futhark
  blog (5 August 2026); it stays to establish under the citation rule until a reference article is found.
- FUTURE: study Accelerate, SaC, Lift, Remora and NESL (F-M7), the languages Yona and Yon (F-M1), the reading
  of the layers by combinators (F-A2), and Halide's place in chapter 6 (F-M6).
- HUMAN ACTION REQUIRED (F-L5): the new names of X- and R-expressions, in the lemma lots of #335.
- FUTURE (A-T5): code the comparators absent from the data under the citation rule.
- FUTURE (A-G2): create `bench/` when the first benchmark is prepared.
- HUMAN ACTION REQUIRED: A-P1, set aside until the study of copyright for assistant-prepared texts in #360
  is reviewed.
- FUTURE: re-extract the assertions and the anchors at the head of #352 that is merged, with anchors by
  label rather than by line.
- FUTURE: no measure can be taken before K7PL has an executable fragment; the protocol's pilot needs one.
- HUMAN ACTION REQUIRED: say whether the protocol measures interoperation (transport, data contract, message
  rate between actors); the figures of the [outside exchange](#interoperation-figures-from-an-outside-exchange) are unsourced or vendor-reported.
- FUTURE: if the annex goes ahead, a check that each anchor still points at its statement.
