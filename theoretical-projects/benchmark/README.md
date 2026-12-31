<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Measured performance and genealogy of inspirations

This study keeps the notes that prepare a benchmark of K7PL's three original axes (parallel low-level
performance, memory safety without a garbage collector or reference counting, resilience by durable
execution and isolation), and the genealogy of the languages K7PL draws on. No measure has been taken,
no threshold is set and no comparison language is chosen. Nothing here is normative and nothing is
decided. Every proposal waits for the author, and nothing enters `spec/` before every dossier is done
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

Where the protocol recommends an option, the recommendation is the assistant's. The author answered A-P1 to
A-P3 on 31 December 2026 ([their answers](#answers-of-the-author-31-december-2026)); the others are open.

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

The author answered the three publication questions in the arbitration questionnaire on 31 December 2026.
Each answer is quoted as given. Answers are dated preferences until the global lot ratifies them
(VOC-2026-10-26-002).

| Id | Answer, as given | What this branch did |
|---|---|---|
| A-P1 | Set aside for now. | Nothing. The records, the data and their copyright line stay as they are. The author asked, under D-P2 of #362, for a study of copyright for assistant-prepared texts; it is in #360. |
| A-P2 | Other: « Dataset and databases should be ETALAB licence. » | Applied to the 21 CSV files of [`genealogy-data/`](genealogy-data/): `REUSE.toml` declares them `etalab-2.0`, `LICENSES/etalab-2.0.txt` holds the text, and [`LICENSE.md`](../../LICENSE.md) and the root `README.md` list the licence. Interpretation, not confirmed: the answer may also cover other datasets of the repository, such as the bibliographic data under `CC0-1.0`; they are unchanged. |
| A-P3 | Other: « Was a misunderstanding from the AI Agent. The file format don't matter to me, it could be csv, json, yaml, event an xml based format as long as the goal is reached. » | Recorded. No SQLite base or other work file is expected. The CSV tables stay the data of record, checked by `scripts/check_genealogy_data.py`. |

## Remaining actions

- DONE: A-P2 applied: the genealogy data is under `etalab-2.0`; `LICENSES/etalab-2.0.txt` comes from
  `reuse download`.
- HUMAN ACTION REQUIRED: A-P1, set aside until the study of copyright for assistant-prepared texts in #360
  is reviewed; then the method questions, before the discriminants and thresholds.
- FUTURE: re-extract the assertions and the anchors at the head of #352 that is merged, with anchors by
  label rather than by line.
- FUTURE: no measure can be taken before K7PL has an executable fragment; the protocol's pilot needs one.
- FUTURE: if the annex goes ahead, a check that each anchor still points at its statement.
