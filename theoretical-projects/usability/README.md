<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Usability of the language

This study keeps the notes that frame an evaluation of K7PL's usability with people: who is tested, on
which surfaces, with what training, against which criteria written before testing. Nothing is measured,
nothing is normative and nothing is decided. Every proposal waits for the author.

A usability study measures people using the language. The questionnaire of #335 records one respondent's
preferences, the author's, as dated choices ratified in a global lot (VOC-2026-10-26-002). The two are
different objects, and [a section below](#how-the-proposals-relate-to-the-questionnaire-of-335) sets each
proposal against the questionnaire.

## Status and provenance

Observed facts.

- The author shared the notes on 31 December 2026, in an archive of notes prepared with a third-party
  assistant. Both are dated 27 December 2026. Neither was in the repository before.
- The synthesis crosses four reports (33,345 words, by its own count), which are not in the archive. The
  facts it labels « documenté » cannot be traced from the note alone. The author confirmed on
  31 December 2026 that no other file will come, and asked to move forward without them (F-P2).
- Heads read on 31 December 2026: `main` at `4e4a401e`, #350 at `85bac3e0`, #352 at `ee7cc707`, #335 at
  `31e10576`, #356 at `7afe72ff`, #358 at `ceb89d3a`.

The copyright line of these files follows the repository's convention for authored material; the author
confirms it for texts an assistant prepared (question F-P1).

**Two words with two senses.** In ecological interface design (EID), the sense the notes use,
« ecological » means that the constraints of the work domain are made perceptible. The « grille écologique
provisoire » of #335 records which community reads a word, and how. And the notes' SRK levels (skill, rule,
knowledge, after Rasmussen) are not K7PL's layers L1, L2 and L3.

## Records

| Record | Original title | Words | Role |
|---|---|---|---|
| [usability-workstream-card-2026-12-27.md](usability-workstream-card-2026-12-27.md) | « K7PL, utilisabilité du langage » | 188 | The card that opens the work stream |
| [usability-framing-synthesis-2026-12-27.md](usability-framing-synthesis-2026-12-27.md) | « K7PL, utilisabilité du langage, synthèse de cadrage » | 9,012 | The framing: what can be evaluated now, a matrix of configurations, training as a variable, a gated sequence, eight arbitrations |

## What the notes propose

These are the notes' proposals, summarised. They are not findings of this study.

1. **Evaluate only what has a usable surface now.** Grades, effects, sessions, junctions, arenas, a REPL
   and a language server have none. What can be evaluated is narrow: prefix reading, lexical classes and
   sigils, the layer delimiters, the seven refusals of the reader, the entry documentation, and prediction
   on the arithmetic subset.
2. **Name the object tested**: the raw language, the language with a language server, or the language
   with its compiler, as rows of a matrix, each with the conclusions it allows and forbids.
3. **Training is a variable**, measured as dose, content, delay and retention, not a "zero training" claim.
4. **Three shifts from EID**: constraints perceptible before the error, the three SRK regimes evaluated
   separately, and degraded or unanticipated situations.
5. **Measurable propositions transposed from the myths of BASIC, COBOL and Lisp**, and ten transposable
   mechanisms, ranked.
6. **A sequence of seven gates** with a stop rule: no global score.

## Repository facts rechecked

| Claim of the notes | Where checked | Result |
|---|---|---|
| Seven refusal codes: three layer inclusions, four delimiters | `src/K7pl/Frontend/LayeredText.lean:66-80` at `85bac3e0`; `lexicon/syntax/codes.k:19-20` on `main` | Confirmed: `ERR-TOP-001` to `003`, `ERR-DLM-001` to `004`; the K readers on `main` emit them too |
| Each code has a stable French text, a span, sometimes a related span | `LayeredText.lean` at `85bac3e0`; `spec/CHANGELOG.md:54`; wiki of #335 (VOC-2026-10-27-021) | In part: the related span is set only for `ERR-DLM-003`; the text of `ERR-DLM-004` is still a proposal; no validation is recorded for `ERR-TOP-001`; the Lean tree reader reports unbalanced delimiters as uncoded English strings |
| The messages name structure, layer and repair | `lexicon/syntax/codes.k:28-34`; wiki of #335 (VOC-2026-10-26-010) | In part: only the `ERR-TOP` messages name a layer, by the author's choice |
| The nesting rule of the delimiters | `LayeredText.lean:182-196` at `85bac3e0`; `lexicon/syntax/refusals.k:39-57` | Confirmed: six of the nine pairs are admitted |
| Its edge cases are still open | `spec/Spec/C5/UniversalSExpressions.lean:89` and `:142` on `main`; `wiki/frontend-parser-contract.md:107-113` on #350; #352 `582c3780` | Superseded: `main` contradicts itself on `( )` inside `[ ]`; #352 settled it on 29 December, after the note |
| The layer delimiters are the most mature surface | the two rows above | Not measured: the two rows above give the state of the nesting rule and of its edge cases |
| 6 `.k7` files | `git ls-files '*.k7'` | Differs: 21 on `main` and #350, of which 14 layer fixtures and 1 lexical |
| No `.k7` file defines a function, handler, actor, session, arena or grade | `tests/layers/`, `tests/examples/` | Confirmed |
| The fixtures' comments give the answer away | `tests/layers/nested.k7:6`; `tools/layer-check/README.md` | Confirmed: they are the oracle of `tools/layer-check`, so material for participants needs a separate copy |
| No REPL and no language server | `src/Main.lean`, `lakefile.lean` at `85bac3e0` | Confirmed; there is no command-line reader for participants either |
| A REPL and four services of a language server in « annexe B » | `spec/Spec` on the three heads | Not found: only annex A exists |
| 48 codes specified | `ERR-XXX-nnn` under `spec/Spec/AnnexA*` | Differs: 58, plus `WRN-LEX-001` and `HEY-LEX-001` |
| A grade has four coordinates | `spec/Spec/C3/GradedSystem.lean:48-50` | Confirmed: usage, monotony, level, budget |
| « s-expressions graduées » | `git grep` on the four heads | Not found: the specification says « S-expressions universelles » |
| The effect example has three listings | `spec/Spec/C5/InPractice.lean` | Differs: four listings |
| P3 freezes the surface | `wiki/frontend-parser-contract.md:8` on #350; wiki of #335 (VOC-2026-11-14-013) | Differs: P3 is « engineering analysis; not a normative amendment »; the surface is decided in #335 and written into `spec/` after every dossier |
| Confusing the kinds of layers is the most frequent error | `wiki/understanding.md:76-79` | Present, as an unmeasured assertion, not a usability result |
| The cohorts and the EID scope are settled by the author | `git grep -i cohort` on every head | Not recorded |

Not rechecked: the four reports, and the team split the notes report.

## Stale or contradicted points

1. **The decision point is misplaced.** The notes argue that the surface is « encore réversible pendant
   que P3 la fige ». P3 decides nothing normative. The surface is decided through the questionnaire of
   #335, ratified in the global lot (VOC-2026-10-26-002), glyphs after the lemmas (VOC-2026-11-03-018), and
   written into `spec/` only once every dossier is done (VOC-2026-11-14-013).
2. **Chapter 5 is to be rewritten.** The author answered Q-FRM-107 A (VOC-2026-11-14-007): layer 2 is where
   one computes, layer 3 is for the highest computing power. Material drawn from the current chapter 5
   would test a reading the author has rejected.
3. **The design of diagnostics is decided.** Q-ERR-002 D (VOC-2026-10-26-031): each code carries signal,
   rule and knowledge, the compiler prints a short message and the code, each code has a page with
   examples. Q-ERR-003 A keeps a catalogue keyed by code. A test of diagnostics would test that design.
4. **The specification holds open empirical questions the notes do not engage.**
   `spec/Spec/C5/EmpiricalDiscussion.lean:20-82` ends on costs « qu'une évaluation propre au langage devra
   mesurer », and `spec/Spec/AnnexA.lean:60-80` states that the SRK transport of the messages « n'est pas
   acquis ».
5. **Position-dependent delimiters are unresolved.** #350 adds a structural reader that defers layer
   legality to a future contextual parser; the author's Q-LEX-005 D keeps a context-free grammar.
6. **Glyphs are a view.** A train is written as words and shown as glyphs; a glyph written in a file is
   rewritten to its word. A test of the readability of glyphs must keep the written word apart from its view.
7. **Interpretation, not a fact**: the repair hint of `ERR-TOP-001` suggests moving the computation into a
   `let` of layer 2. Under #352's strict reading, a pure call is rewritten with brackets, `[f [g x]]`, so
   for a pure call the hint may point to the wrong repair. A measure of the first edit after a message would
   show it.
8. **Between the notes**: the card asks to arbitrate the audience, the synthesis reports it as settled; the
   card proposes a pilot on the existing `.k7` files, the synthesis restricts them to reader conformance.

## How the proposals relate to the questionnaire of #335

| Proposal | Note | Relation |
|---|---|---|
| Matrix of configurations and attribution rules | synthesis, matrix section | Could feed the cards as facts before the global lot; no overlap |
| Prediction before feedback, then a tool-free isomorphic task (rank 1) | synthesis, rank 1 | Could feed criteria 4 and 5 of Q-METH-001, which #335 calls « des arguments qualitatifs à tester, non des mesures » |
| Evaluate only the real surfaces (rank 2) | synthesis, F-ARB-02 | Overlaps: « real » should follow the statuses #335 gives each surface, not P3 |
| Notation tests on the delimiters, micro-variants | synthesis | Could feed the isomorphic micro-variants chosen in F-ARB-07 |
| Readability of glyphs, sigils and trains | synthesis | Against the order: glyphs come after the lemmas |
| Diagnostic triplet on the seven codes (rank 3) | synthesis | Could feed the diagnostics dossier; it should test Q-ERR-002 D; changing the applied messages reopens an applied choice |
| Argumentative diagnostic with ranked causes (rank 5) | synthesis | Partly against Q-ERR-002 D and the Denny factors of annex A; only as a variable the author opens |
| Worked examples and Parsons distractors on grades, effects, sessions, junctions (rank 4) | synthesis | Too early: these surfaces are not settled in #335 |
| Intent and scenario documentation (rank 7) | synthesis | Overlaps: the cards already carry an object, a running scenario and facts |
| Critical incidents and verbalisations (rank 9) | synthesis | Overlaps in spirit; the questionnaire record is itself a trace, of one respondent, not a cohort |
| COBOL false-transparency items | synthesis | Could feed criterion 1 (non-collision) and the ecological grid |
| A pilot on the existing `.k7` files | card | Overlaps #335's proposal to check examples with the repository's readers; the fixtures' comments are an oracle |

## Sources the notes cite

The notes give no DOI or URL. None is verified here; an entry already in the project bibliography
(`wiki/references.json` or `wiki/bibliography-decisions.json` on `main`) is marked *(bib)*.

- Standards: ISO 9241-11:2018; ISO 9241-210:2019.
- Human factors and cognition: Rasmussen 1983 *(bib)*; Vicente 1999 *(bib)*; Vicente and Rasmussen 1992;
  Vicente 2002; Bennett and Flach 2019; Endsley 1995; Norman 1983; Green and Petre 1996 *(bib)*; Blackwell
  and Green 2003; Hart and Staveland 1988; Lichtenstein, Fischhoff and Phillips 1982; Kruger and Dunning 1999.
- Validity and method: Cronbach and Meehl 1955; Messick 1995; Shadish, Cook and Campbell 2002; Flanagan
  1954; Ericsson and Simon 1980; Heathcote, Brown and Mewhort 2000.
- Learning and training: Salas et al. 2012; Arthur et al. 1998; Cepeda et al. 2006; Kalyuga et al. 2003;
  Sweller 1988; Sweller and Cooper 1985; Barnett and Ceci 2002; Ericson et al. 2023.
- Usability of programming languages: Coblenz et al. 2021 (the bibliography has their 2018 and 2020
  papers, not this one); Endrikat et al. 2014; Lubin and Chasins 2021; Lister et al. 2004; Mayer et al.
  2012; Hanenberg 2010; Stefik and Siebert 2013 *(bib)*; Sime, Green and Guest 1977; Hofmeister, Siegmund and
  Holt 2017; Rein, Taeumel and Hirschfeld 2019; Good and Howland 2017.

## Questions for the author

All come from the notes except F-P1 and F-P2; where a note recommends an option, the recommendation is the
assistant's. The author answered F-P1 and F-P2, then F-ARB-01, F-ARB-02, F-ARB-07 and F-ARB-11, on
31 December 2026 ([their answers](#answers-of-the-author-31-december-2026)); the others are open.

| Id | Question | Options in the notes | Depends on |
|---|---|---|---|
| F-ARB-01 | Primary target of the evaluation | assisted performance / autonomous understanding / both, measured separately, with no fused score | gates F-ARB-08 and F-ARB-15 |
| F-ARB-02 | Which surfaces are evaluated now | only what exists now / wait for a complete surface / two labelled tracks (real use, expert reading) | the statuses of #335 |
| F-ARB-03 | Training | manipulated (two doses or contents) / fixed and described | F-ARB-13 |
| F-ARB-04 | Task families | discriminating / representative / both, reported separately | F-ARB-02 |
| F-ARB-05 | When degraded or unanticipated situations enter | from the expert pilot / after nominal stabilisation | F-ARB-11 |
| F-ARB-06 | Success criteria written before testing | thresholds by cohort, construct and configuration / descriptive criteria without thresholds | F-ARB-01 to 05 |
| F-ARB-07 | Comparison controls | an external control (Python, Racket, Scratch) / isomorphic micro-variants differing by one trait / none | F-ARB-01 |
| F-ARB-08 | Build a tool for testing | the reader and the existing configurations only / a REPL or language-server mock-up built for the test | F-ARB-01 |
| F-ARB-09 | The matrix of configurations, in place of the four reports' taxonomies | adopt / amend / reject | — |
| F-ARB-10 | The combination of WDA, SRK, ISO 9241-210 and ISO 9241-11, an original construction | validate / reject | F-ARB-16 |
| F-ARB-11 | A probe of constraint awareness (SAGAT transposed) | adopt / reject | F-ARB-05 |
| F-ARB-12 | Retention delays and spacing | calibrate in the pilot | F-ARB-03, F-ARB-06 |
| F-ARB-13 | Training as four measured components (dose, content, delay, retention) | adopt / amend | F-ARB-03 |
| F-ARB-14 | The three transposed propositions (BASIC, COBOL, Lisp) | each: adopt / reject | F-ARB-04, F-ARB-06 |
| F-ARB-15 | The gated sequence and the ranking of the ten mechanisms | adopt / amend | F-ARB-01 |
| F-ARB-16 | Audience and cohorts | confirm the reported framing (two cohorts in sequence, formal experts as the pilot, then non-specialists), then record it / other | — |
| F-P1 | Keep these records, and confirm the copyright line for assistant-prepared texts | keep / keep the study only | — |
| F-P2 | The four underlying reports | add them / record their absence | — |

## Answers of the author, 31 December 2026

The author answered the two publication questions in the arbitration questionnaire on 31 December 2026,
then, from 19:04 UTC, four questions of method. Each answer is quoted as given. Answers are dated preferences until the global lot ratifies them
(VOC-2026-10-26-002).

| Id | Answer, as given | What this branch did |
|---|---|---|
| F-P1 | Set aside for now. | Nothing. The records and their copyright line stay as they are until the author reviews the study of copyright for assistant-prepared texts in #360 (asked under D-P2 of #362). |
| F-P2 | Other: « If not available, do nothing and move forward, else reword and include them. » | The four reports are not available: the author shared the whole archive and said no other file would come. Nothing is added, and the claims that rest on them stay unchecked, as [the repository facts](#repository-facts-rechecked) say. |
| F-ARB-01 | « both, measured separately, with no fused score » | Recorded: assisted performance and autonomous understanding are both measured, never merged into one score. It gates F-ARB-08 and F-ARB-15, still open. |
| F-ARB-02 | « wait for a complete surface » | Recorded: no evaluation before a surface is complete. It matches the FUTURE below: the surfaces are settled in #335 first. |
| F-ARB-07 | « isomorphic micro-variants differing by one trait »; note « That's the true ambition of the "usability" project. It's all about lexicography (hence about lexemes, syntax, sugaring, and so on) » | Recorded: the controls are variants of K7PL that differ by one trait, with no external language as control. The study is one of lexicography: lexemes, syntax and sugar. |
| F-ARB-11 | « adopt » | Recorded: a probe of constraint awareness, transposed from SAGAT. When it enters depends on F-ARB-05, still open. |

## Questions settled by sedimentation, 1 January 2027

At the author's request of 1 January 2027 (« toutes ces questions doivent faire l'objet d'un travail de recherche
et de comparaison et suivre la méthodologie de sédimentation »), the questions of this study that choose between theories,
provenances, references or mechanisms were researched under the
[working protocol of #356](https://github.com/AntheaLiles/k7pl/blob/4dc3f279/theoretical-projects/sedimentation-protocol.md)
instead of being put to the author. The [research record](sedimentation-results-2027-01-01.md) gives the candidates, their
sources and the step that decided. Outcomes are positions until the global lot ratifies them (VOC-2026-10-26-002); the
author can reopen any with a note.

| Id | Outcome | Position | Back to the author |
|---|---|---|---|
| F-ARB-09 | Settled | Amend the matrix of configurations: complete surface, a micro-variant factor, an assisted or autonomous label, the REPL or language server as a conditional configuration. Decided by the author's answers to F-ARB-01, 02, 07 and 11 | — |
| F-ARB-10 | Narrowed | The label « original » fails: Ecological Interface Design (1992) already pairs WDA and SRK, and UCEID (2017, 2018) pairs it with user-centred design | (a) validate the combination as an application, not as original; (b) the ISO 9241-11 measures only, WDA and SRK deferred; (c) reject |
| F-ARB-12 | Narrowed | Spacing is set relative to the declared retention interval, and calibrated in the pilot | (a) a short horizon; (b) short and long; (c) long only |
| F-ARB-13 | Settled | Amend: the treatment parameters (dose, content, delay) are kept apart from the retention outcome; the content is isomorphic across micro-variants | — (F-ARB-03 stays open) |
| F-ARB-14 | Settled | Adopt the three transposed propositions (BASIC, COBOL, Lisp); Lisp's threshold follows F-ARB-06 and the timing follows F-ARB-02 | — |
| F-ARB-15 | Settled | Amend: rank 2 and the gate apply to complete surfaces only, the micro-variant enters rank 1, the constraint-awareness probe is placed, rank 5 becomes a variable, then the ten are re-ranked | — |

F-ARB-03 to F-ARB-06, F-ARB-08, F-ARB-16 and F-P1 stay with the author: the design of the study, its audience and publication.

## Remaining actions

- HUMAN ACTION REQUIRED: F-P1, set aside until the study of copyright for assistant-prepared texts in #360
  is reviewed; F-ARB-16 first among the method questions left, then F-ARB-05, on which F-ARB-11 depends.
- FUTURE: no test with people before the surfaces it uses are settled in #335 and checked with the
  repository's readers; material for participants needs copies of the fixtures without their oracle
  comments.
- FUTURE: the sources above, once a protocol uses them, are verified and entered under the citation rule.
