<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Bootstrap and tooling

This study gathers two notes on how K7PL could build, check and document itself, and on how its tools
should talk to people and to other tools. Nothing here is normative and nothing is decided. Every
proposal waits for the author. On 31 December 2026 the author changed the order of work (CF-1 in #356):
the theoretical and empirical anchors first, then the Lean migration of #350, then #335 updated to the new
state of `spec/`.

## Status and provenance

Observed facts.

- The author shared both notes on 31 December 2026, then an archive of notes prepared with third-party
  assistants, which also holds [the card of the tooling work stream](tooling-workstream-card-2026-12-27.md),
  dated 27 December 2026. None was in the repository before.
- [The bootstrap evaluation](evaluation-2026-12-26.md) is dated 26 December 2026. Its author is not
  recorded.
- Both records were first kept verbatim in French. At the author's request of 31 December 2026 (B-9), they
  are now reworded in English; each keeps the SHA-256 of the text as received, and the French text remains
  only in the history of this draft branch.
- The note on tool design is undated and was written by another assistant. It is not kept verbatim.
  [The tooling sources](tooling-sources.md) keep what could be traced to a source and list the rest.
- Heads read on 31 December 2026: `main` at `4e4a401e`, #352 at `36e0db34`, #350 at `f33cf131`.

Each claim below is marked as observed in the repository, verified against a bibliographic record, a
proposal of a note, or open.

## What the evaluation proposes

These are the evaluation's answers, summarised. They are proposals, not findings of this study.

1. **DSLs in the manner of Racket's `#lang`.** Yes, without denaturing K7PL, under five conditions:
   1. expansion produces kernel code that the ordinary checker verifies, with no side semantics;
   2. a DSL declares its grades, effects and layer at its interface, as a macro does;
   3. graded hygiene holds; it is a conjecture today, so graded DSLs stay under an explicit reservation;
   4. each language comes with its editor information and documentation when it is defined;
   5. composing DSLs is a question of its own, not assumed free.
2. **Writing `spec/` in K7PL itself.** Possible once K7PL has a stable kernel, an elaborator, modules and
   rendering, on the model of Lean and Verso or Racket and Scribble. A first step of high value comes
   earlier: generate the normative tables (symbols, constructors, rules) from one checked source, and
   make the prose that cites them a checked view.
3. **Proving K7PL in K7PL.** Not in the strong sense: a consistent theory that interprets enough
   arithmetic does not prove its own consistency (Gödel), and Löb's theorem sharpens the limit. Three
   weak senses remain, to be kept apart:
   - the checker is proved correct against the formal rules, in Lean first;
   - consistency is proved relative to another system, fragment by fragment, layer 3 first;
   - untrusted tools (solver, elaborator, optimiser) emit certificates that a small kernel checks,
     in the LCF style.
4. **The related questions.** Three levels for the compiler: self-hosting, diverse double compiling,
   verified compilation. For the solver, the certificate format comes before any solver written in
   K7PL. Then the build system and packages, CI, the language server and formatter, and generated
   documentation. Test oracles should *not* be bootstrapped, because their value is their
   independence. The evaluation ends with a register of the residual trusted base: each bootstrapped
   stage names what stays outside it.

## Repository facts rechecked

The evaluation counts the repository at its date. Recounted on 31 December 2026.

| Claim of the evaluation | `main` `4e4a401e` | #352 `36e0db34` | Status |
|---|---|---|---|
| `lexicon/`: 14 K files, 528 lines | 14 files, 528 lines | 14 files, 528 lines | holds; also 14 files at #350 `f33cf131` |
| `spec/`: 68 Lean files | 68 (`spec/Spec.lean` and `spec/Spec/`) | 68 | holds; `spec/formal-chain/` adds 5 |
| about 153,000 words of Verso prose | 156,323 words by `wc -w`, code included | 170,828 | holds on `main` within the method's margin |
| one ordinary Lean file, 298 lines, the only one importing Mathlib | `spec/Spec/C3/EffectiveKernel.lean`, 298 lines | same | holds |
| 84 qualified statements: 70 proof sketch, 13 none, 1 literature | 80: 66 proof sketch, 13 none, 1 literature | 81: 66, 14, 1 | differs by 4; the evaluation's method is not known |
| no statement with an established Lean proof | no `evidence` value names Lean | same | holds for the evidence field; #352 adds Lean proofs under `proofs/` that no field cites yet |
| 14 TikZ figures | 14 | 15 | holds on `main` |
| bibliography of 265 entries | 265 (`wiki/references.json`) | 391 | holds on `main` |
| 53 typing rules | 53 in `wiki/STATUS.md` | not recounted | holds on `main` |
| about 2,900 lines of formal Lean and 136 theorems | 2,923 lines and 136 theorems (`proofs/`, `src/`, `EffectiveKernel.lean`) | not recounted | holds on `main` |
| about 45,000 lines of tooling | 44,343 (`tools/`, `scripts/`, `.github/`) | not recounted | holds on `main` |
| no occurrence of bootstrap, auto-hébergement, métacirculaire, tour de langages, `#lang`, DSL, réification | 0 each in `spec/Spec` | 0 each | holds |

Not rechecked: the seven rules of the executable fragment, the eleven commitments and their routes, and
the line counts of the readers.

## The two inconsistencies the evaluation reports

**Phase numbering.** The evaluation finds macro expansion numbered both Phase 0 and Phase 1, a
Phase 1.5 next to a numbering without fractions, and the solver loop numbered both 5–6 and 7–8.

- On `main`, `spec/Spec/C6/CompilationProcess.lean` gives the figure's numbering (`ConfigAnalysis` 1.5,
  `ConstraintSolve` 5, `Optimize` 6) and the text's numbering (Phase 0, Phase 1) with no
  correspondence between them. Observed.
- On #352, commit `a52aff8b` of 30 December 2026 adds a note that maps one to the other:
  « `ConstraintSolve` (5) et `Optimize` (6) correspondent aux phases 7 et 8 », and expansion is
  « phase 1 dans ce récit ». The other mentions of phases in chapters 6 and 7 follow the text's
  numbering. Observed.
- Status: resolved on #352, still present on `main` until #352 merges. Nothing to ask.

**The effect of an expansion.** The evaluation finds an empty effect in a sandbox stated in one place,
and an optional confinement that nothing imposes in another.

- On `main`, chapter 6 runs macros « dans le bac à sable du chapitre 3 » with « aucun effet sur le
  monde extérieur », and chapter 5 states that $\varepsilon_{\mathrm{exp}} = \mathbf{1}$ « est un lemme
  du bac à sable ». In the same chapter 5, Terra and Racket « n'imposent pas à K7PL un mécanisme de
  confinement ». Chapter 3 already lists the confinement of macros among « des stratégies possibles, non des
  mécanismes imposés » (`spec/Spec/C3/OpenStructuresEffectsAndMetatheory.lean:139-141`), and chapter 5 says that a
  confined profile « n'est toutefois pas imposé ici » (`spec/Spec/C5/SpecialisedNotations.lean:304-306`). Observed;
  corrected on 1 January 2027, when this section placed the chapter 3 sentence on #352 only.
- On #352, chapter 6 speaks of « le confinement visé » and adds that chapter 3 « laisse le mécanisme
  de contrôle ouvert ». Chapter 3 keeps its sentence on « des stratégies possibles ». Chapter 5 turns the empty effect into a target that « demande un lemme
  sur le confinement et la projection observée ». It also studies a second profile that allows
  declared reads, which « demande un jugement séparé ». Observed.
- Status: on `main` the contradiction runs between chapters 3 and 5 on one side and chapters 5 and 6 on the
  other. It is gone on #352, but the choice is open. It is question B-1 below.

## The tooling work stream card

[The card](tooling-workstream-card-2026-12-27.md) opens a work stream on development tools. These are its
proposals, summarised; they are not findings of this study.

- **Ambitions**: diagnostics that cross layers and name grade, effect, session, layer and arena; a REPL per
  layer; a playground with replayable profiles; debugging of actors and junctions; visualisation of
  transition systems and counterexamples; memory profiling without a garbage collector or reference
  counting.
- **Order**: a contract for diagnostics first (codes, structure, causal chain, examples per layer), then the
  tools in order of dependency. No compiler is assumed; MLIR and LLVM wait for triggers; an embedded DSL
  comes before a standalone language server; MCP stays a local exposure outside the assurance case.
- **Next actions**: arbitrate the scope of the contract (layers and macros included or deferred), inventory
  the existing diagnostics, write a contract v1 with examples, and review it adversarially.

Observed against the repository:

- The author has already decided the shape of a message: each code carries the three levels of annex A
  (signal, rule, knowledge), and the compiler prints a short message with the code, each code having an
  explanation page with examples (Q-ERR-002 D, VOC-2026-10-26-031). Messages are translated through a
  catalogue keyed by code (Q-ERR-003 A). Annex A is recomposed once it is implemented, not before
  (VOC-2026-10-26-033). All three are in the wiki of #335 at `31e10576`.
- #335 schedules a dossier on diagnostics and the dialogue with tools. The card's contract would be its
  material, not a separate decision.
- The existing diagnostics are the seven refusals of the readers (`ERR-TOP-001` to `003`, `ERR-DLM-001` to
  `004`) and the 58 codes of annex A. No compiler emits a diagnostic about grades, effects or sessions.
- The card's graded hygienic macro rests on graded hygiene, which the evaluation calls a conjecture (B-2).

## Questions for the author

None of them asks to change `spec/` now. The author answered B-9 on 31 December 2026
([their answer](#answers-of-the-author-31-december-2026)); B-1 to B-8 are open.

- **B-1. Confinement of expansion.** Is the confinement of macro expansion a requirement of K7PL, or one
  strategy among those chapter 3 allows? Is the profile with declared reads kept? Conditions 1 and 2
  of the evaluation depend on the answer.
- **B-2. The five conditions.** Do they become the criteria of the dossier on macros, phases and DSLs
  that #335 schedules after dossier 4? Condition 3 rests on a conjecture, graded hygiene.
- **B-3. Weak senses of « proved in itself ».** Should the specification name the three weak senses
  when it is written, each with the specification it is proved against, its axioms and its residual
  base?
- **B-4. Register of the residual trusted base.** Should the specification keep such a register,
  as it keeps its eleven commitments? Each bootstrapped stage would name its residual base, its route
  of reduction, and what never reduces.
- **B-5. Generated normative tables.** Should generating the tables of symbols, constructors and rules
  from one checked source become a tooling task after #350? #350 ports the readers to Lean.
- **B-6. Independent oracles.** Should an independent oracle stay once a migration ends? #350 keeps
  TLC as a migration oracle until the TLC and Veil verdicts agree, then removes it from active CI. The
  evaluation argues that an oracle is worth its independence from the system it checks.
- **B-7. Scope of the diagnostic contract.** Are layers and macros in the first contract, or deferred? The
  card leaves it to the author; the answers Q-ERR-002 D and Q-ERR-003 A already fix the shape of a message.
- **B-8. Order of the tools.** Does the dossier on diagnostics adopt the card's order: the contract first,
  an embedded DSL before a standalone language server, MLIR and LLVM on triggers, MCP outside the assurance
  case?
- **B-9. Publication.** Keep these records in the repository, and confirm the copyright line for texts an
  assistant prepared?

## Sources

Each work was checked in OpenAlex on 31 December 2026 by title, authors and year. The level follows
the citation rule of 27 December 2026, recorded in #356. Only Gorla is already in the bibliography
(`wiki/references.json`), on #352.

| Work | Used by the evaluation for | Record | Level |
|---|---|---|---|
| Gödel 1931, « Über formal unentscheidbare Sätze… » | consistency not provable from inside | [10.1007/bf01700692](https://doi.org/10.1007/bf01700692) | reference article |
| Löb 1955, « Solution of a problem of Leon Henkin » | provable reflection | [10.2307/2266895](https://doi.org/10.2307/2266895) | reference article |
| Thompson 1984, « Reflections on trusting trust » | the compiler attack | [10.1145/358198.358210](https://doi.org/10.1145/358198.358210) | reference article |
| Wheeler 2005, « Countering trusting trust through diverse double-compiling » | diverse double compiling | [10.1109/csac.2005.17](https://doi.org/10.1109/csac.2005.17) | reference article |
| Wheeler, « Fully countering trusting trust… » (thesis 2009, arXiv 2010) | the same, in full | [arXiv 1004.5534](https://arxiv.org/abs/1004.5534) (likely match) | reference thesis |
| Gordon, Milner and Wadsworth 1979, *Edinburgh LCF* | the LCF architecture | [10.1007/3-540-09724-4](https://doi.org/10.1007/3-540-09724-4) (likely match) | reference book |
| Sozeau et al. 2020, « The MetaCoq project » | a checker proved against its specification | [10.1007/s10817-019-09540-0](https://doi.org/10.1007/s10817-019-09540-0) | reference article |
| Sozeau et al., « Coq Coq correct! » (POPL 2020) | the same | [10.1145/3371076](https://doi.org/10.1145/3371076) | reference article |
| Kumar et al. 2014, « CakeML: a verified implementation of ML » | verified compiler and bootstrap | [10.1145/2535838.2535841](https://doi.org/10.1145/2535838.2535841) | reference article |
| Leroy 2009, « Formal verification of a realistic compiler » | CompCert | [10.1145/1538788.1538814](https://doi.org/10.1145/1538788.1538814) | reference article |
| Carneiro, « Lean4Lean: Verifying a typechecker for Lean, in Lean » | the Lean kernel in Lean | [10.4230/lipics.types.2025.2](https://doi.org/10.4230/lipics.types.2025.2) | reference article |
| Klein et al. 2009, « seL4: formal verification of an OS kernel » | a kernel proved against its specification | [10.1145/1629575.1629596](https://doi.org/10.1145/1629575.1629596) | reference article |
| Klein et al. 2014, « Comprehensive formal verification of an OS microkernel » | the assumptions of that proof | [10.1145/2560537](https://doi.org/10.1145/2560537) | reference article |
| de Moura and Ullrich 2021, « The Lean 4 theorem prover and programming language » | Lean 4 implemented in Lean | [10.1007/978-3-030-79876-5_37](https://doi.org/10.1007/978-3-030-79876-5_37) | reference article |
| Flatt, Barzilay and Findler 2009, « Scribble » | Racket's documentation language | [10.1145/1596550.1596569](https://doi.org/10.1145/1596550.1596569) | reference article |
| Tobin-Hochstadt et al. 2011, « Languages as libraries » | `#lang` and hosted languages | [10.1145/1993498.1993514](https://doi.org/10.1145/1993498.1993514) | reference article |
| Flatt 2012, « Creating languages in Racket » | the same | [10.1145/2063176.2063195](https://doi.org/10.1145/2063176.2063195) | reference article |
| Flatt 2016, « Binding as sets of scopes » | hygiene by sets of scopes | [10.1145/2837614.2837620](https://doi.org/10.1145/2837614.2837620) | reference article |
| Tobin-Hochstadt and Felleisen 2008, « The design and implementation of Typed Scheme » | Typed Racket | [10.1145/1328438.1328486](https://doi.org/10.1145/1328438.1328486) | reference article |
| Ballantyne, King and Felleisen 2020, « Macros for domain-specific languages » | friction when DSLs compose | [10.1145/3428297](https://doi.org/10.1145/3428297) | reference article |
| Smith 1984, « Reflection and semantics in Lisp » | the criteria of reflection | [10.1145/800017.800513](https://doi.org/10.1145/800017.800513) | reference article |
| Bengtson et al. 2011, « Psi-calculi » | a metalanguage that inherits bisimilarity | [10.2168/lmcs-7(1:11)2011](https://doi.org/10.2168/lmcs-7(1:11)2011) | reference article |
| Gorla 2010, « Towards a unified approach to encodability and separation results for process calculi » | encodability criteria | [10.1016/j.ic.2010.05.002](https://doi.org/10.1016/j.ic.2010.05.002); key `gorlaEncodability2010` on #352 | reference article |

To establish, with no reference proposed:

- Verso as Lean's hosted documentation language: no article found in OpenAlex. Under the citation
  rule, a dated version of its manual would only fix the state of an implementation.
- Coq written in OCaml and Agda in Haskell: facts about implementations, to date from their manuals.
- The claims of the evaluation about the scope of each proof (what MetaCoq excludes, what CompCert and
  seL4 assume) were not checked against the papers.

## Links with the other work

- #335 schedules a dossier on macros, phases and DSLs and a dossier on diagnostics and the dialogue
  with tools. B-1 and B-2 feed the first; [the tooling sources](tooling-sources.md) feed the second.
- #350 ports the K readers to Lean (`K7pl.Frontend.LayeredText`) and keeps TLC as a migration oracle
  until the TLC and Veil verdicts agree (B-5, B-6).
- #352 reconciles the phase numbering and restates the effect of an expansion as a target.
- #356 records the citation rule used above and compares three interfaces for Datalog. One of them
  embeds rules in the language, which is already a question about a hosted language.

## Answers of the author, 31 December 2026

The author answered the publication question in the arbitration questionnaire on 31 December 2026. The
answer is quoted as given. Answers are dated preferences until the global lot ratifies them
(VOC-2026-10-26-002).

| Id | Answer, as given | What this branch did |
|---|---|---|
| B-9 | « Reword and include them. » | [The evaluation](evaluation-2026-12-26.md) and [the card](tooling-workstream-card-2026-12-27.md) are restated in English, in new wording, with their structure, claims and figures; each keeps the SHA-256 of the text as received. English follows the repository's default for new authored text; this choice of language is the assistant's interpretation. [The tooling sources](tooling-sources.md) were already a synthesis and are unchanged. The copyright line stays as it is until the author reviews the study of copyright for assistant-prepared texts in #360 (asked under D-P2 of #362). |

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
| B-1 | Narrowed | The confined profile reads as layer 3 (no effect); the profile with declared reads reads as layer 2, with a journal and replay; the axis is effects. No postulate excludes either, and nothing is proved for either | (a) confinement required for every expansion, declared reads dropped (changes chapters 3, 5 and 6); (b) confinement by default and declared reads kept as a journaled profile, both instances of one expansion judgement parameterised by ε<sub>exp</sub>; (c) #352's text as it is |

B-2 to B-8 stay with the author: they ask about the organisation of the work, the scope of a contract, tooling and the migration that #350 handles.

## Remaining actions

- [x] B-9: the two records are reworded in English and included.
- [ ] The author answers B-1 to B-8.
- [ ] HUMAN ACTION REQUIRED: the author checks that the rewording keeps the content of the two notes; it
  was written by the assistant from the received texts.
- [ ] Recount the statements by evidence with the evaluation's method, or record that it is unknown.
- [ ] Check against the papers what each cited proof assumes and excludes.
- [ ] Date the Verso, Coq and Agda manuals if those claims are kept.
- [ ] Recheck the facts above once #352 and #350 merge.
