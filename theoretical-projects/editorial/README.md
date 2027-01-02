<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Editorial work on the specification, its website and its PDF

This study keeps the notes that prepare an editorial work stream on the specification: a policy for its
245 labels, a style charter, an accessibility audit of the website and the PDF, the provenance of the DOI,
and an interactive layer for the website. Nothing here is normative and nothing is decided. Every option
that would write `spec/` waits for the end of the thematic dossiers: nothing is written to `spec/` or
`lexicon/` before every dossier is done (VOC-2026-11-14-013 in the wiki of #335).

## Status and provenance

Observed facts.

- The author shared the notes on 31 December 2026, in an archive of notes prepared with third-party
  assistants. Two are dated 27 December 2026; the third, an answer of the DeepSeek assistant, is undated.
  None was in the repository before.
- The notes read `main` at `cc2898ac`, #352 at `915c6d6c` and #350 at `f33cf131`. Between `cc2898ac` and
  `main` at `4e4a401e`, nothing under `spec/` or `tools/` changed; #352 and #350 have moved.
- The three reports the synthesis crosses (labels and identifiers, style, accessibility and DOI) are not
  in the archive. Its counts that are not rechecked below are secondary.
- Heads read on 31 December 2026: `main` at `4e4a401e`, #350 at `85bac3e0`, #352 at `ee7cc707`, #335 at
  `31e10576`. The local Verso package is `v4.36.0`.

The copyright line of these files follows the repository's convention for authored material; the author
confirms it for texts an assistant prepared (question D-P2).

## Records

| Record | Original title | Words | Role |
|---|---|---|---|
| [editorial-workstream-brief-2026-12-27.md](editorial-workstream-brief-2026-12-27.md) | « K7PL, rédactionnel de la spec, site web et PDF » | 291 | The brief: ambitions, state, targets, invariants, next actions |
| [editorial-site-pdf-synthesis-2026-12-27.md](editorial-site-pdf-synthesis-2026-12-27.md) | « K7PL, synthèse du chantier rédactionnel, site et PDF » | 6,192 | Synthesis of three reports: findings, a sequence of lots, eleven arbitrations and four gates. One paragraph is reworded at the author's request (D-P1) |
| [verso-interactivity-input-disposition.md](verso-interactivity-input-disposition.md) | written here | | Why the DeepSeek note is not committed, and the status of each of its nine proposals |

## What the notes propose

These are the notes' proposals, summarised. They are not findings of this study.

1. **Charter and check first.** Write a style charter and an automatic check (lot S0), purge the
   regressions of #352 (S1), then freeze a label registry and a naming grammar (L0), before any renaming.
2. **A renaming pilot on chapter 5**, after #352 merges, then chapter by chapter: 7, 6, the rest of 5, and
   2 to 4 last.
3. **Style lots by axis and by chapter**, once the names are stable: shorter introductions with a common
   structure, long paragraphs compressed, verbs and vocabulary, titles. The criterion is the information
   each sentence carries, not a shorter text.
4. **Then accessibility and provenance**: an audit of the website against a declared target, a tagged-PDF
   pilot, and a full run of the DOI provenance, behind four gates the author decides.
5. **Link one first statement to a Lean declaration**, with a status computed from the code, and generate
   the graph of obligations rather than edit it.
6. **Visualisers that read traces extracted from Lean**, for automata and actors, never semantics written
   again in JavaScript.

## Repository facts rechecked

| Claim of the notes | Where checked | Result |
|---|---|---|
| 84 qualified statements | statement directives under `spec/Spec` | 80 qualified and 4 of the legacy `thm` form on `main` and #350; 81 on #352 |
| No statement is established, none has `lean-proof` or `formalArtifact` | same directives; `tools/SpecExt/Theorem.lean:237,281-290` | Confirmed on the three heads; the field exists in SpecExt |
| 245 unique labels | `{label …}` and `(label := …)` under `spec/` | 245 on `main` and #350, 247 on #352 |
| Label prefixes are not typed | the directives on `main` | Confirmed: `thm:` also marks 4 requirements, 1 definition and 1 literature result |
| The prefix check covers only figures, tables, listings, formulas and the legacy form | `scripts/spec_checks/structure.py:14` | Confirmed |
| No requirement or definition is referenced or listed | `{num …}` and the `{listof}` pages | Confirmed for the 9 labels |
| 2 `.k7` programs executed in CI | `spec/Spec/CodeArtifacts.lean:115-118`; `.github/workflows/k7pl-semantics.yaml:239` | Confirmed: `add.k7` and `select.k7` run against expected results; 3 more run against the K7OS profile model; the other 16 are only parsed |
| 14 TikZ figures with alternative text and a long description | the figure directives; `spec/figures/tikz/manifest.json` | Confirmed on `main` and #350; #352 adds a fifteenth whose alternative text has 5 words |
| The Blueprint is a flat graph | `spec/formal-chain/BlueprintK7PL/Chapters/Semantics.lean` | Confirmed: 5 definitions, 13 theorems, no `uses` |
| `verso-run` and the current Blueprint set aside until the 4.36.0 pin | `spec/formal-chain/lakefile.lean` at `85bac3e0` | Superseded for the Blueprint: #350 pins `verso-blueprint` at `17844f7c` on Lean 4.36.0. `verso-run` is found nowhere |
| ProofVisualization and Paperproof are removed by #350 | `git diff --name-status 4e4a401e 85bac3e0` | Confirmed |
| The DOI's provenance is not proved | `.github/workflows/zenodo.yaml:20-22`; `wiki/security.md:188` | Confirmed: the repository itself records the origin of the archival record as open |
| The tagged-PDF path in `Float.lean` is inert | `tools/SpecExt/Float.lean:152-170`; no `\DocumentMetadata` anywhere | Confirmed |
| The TeX pin is weaker on #350 | `.github/actions/setup-tectonic/action.yml` on `main`; `.github/actions/setup-luatex/action.yml` on #350 | Confirmed: Tectonic 0.15.0 checked by SHA-256 on `main`, TeX Live from the distribution, unpinned, on #350 |
| 15 « il faut » regressed on #352, with no automatic check | `git grep -i "il faut"` at `915c6d6c` and `ee7cc707`; `scripts/` | Superseded: #352 removed them in `2d442208`; one « il faudrait » remains; no check of the family exists on any head |
| No accessibility work, and no WCAG commitment from Verso | `git grep -il 'wcag\|rgaa\|axe-core\|pdf/ua'`; Verso `browser-tests/` | Confirmed for the repository. Verso `v4.36.0` ships WCAG 2.1 AA and axe-core tests for its literate genre and an accessibility test of the search page; no conformance statement was found |
| Prior decision on label language | `wiki/questions.md:2219-2248` on `main` (VOC-2026-10-27-069) | Confirmed: Q-TRC-001 A, all labels in English, section tags untouched, no correspondence table |

Not rechecked: the paragraph and sentence metrics, the shared sequences, the language heuristic, the
counts of unlabelled sections and near-collisions, the claimed change of section identifiers in Verso
4.36.0, anything on Zenodo, Software Heritage or GitHub settings, and the Blueprint JavaScript API.

## Stale or contradicted points

1. **The freeze is not mentioned.** Lot S0 writes the charter into `spec/README.md`; L0, the pilot and the
   style lots write `spec/Spec/`. VOC-2026-11-14-013 forbids all of them for now (D0).
2. **The notes overlook decided answers.** Q-TRC-002 B already settles how a statement links to Lean
   (fields `subject`, `formalArtifact` and `uses`, checked by the build). The decision of 2026-10-11 on
   interactive navigation suspends the semantic extension and conditions any widening on a user
   comparison registered in advance. Both bound D17 to D19.
3. **Option A of the separator question reopens decided answers silently.** Its reason, alignment with
   Lean names, is contradicted by the examples of Q-TRC-001 A and Q-TRC-003 A, which use hyphens.
4. **The chapter 5 pilot is miscounted.** It has 7 statements, not 5, and the note's own breakdown sums to
   22 labels, not 24.
5. **#352 has moved.** Its counts (247 labels, 625 references, a fifteenth figure) must be redone when it
   merges.
6. **The repository has small gaps the notes touch**: `wiki/understanding.md:185` still says 12 TikZ
   figures, and `CITATION.cff` has no `date-released` although its own header asks for one.

## Questions for the author

All come from the notes, except D0 and the publication questions. The author answered D0 and D-P1 to D-P3 on
31 December 2026 ([their answers](#answers-of-the-author-31-december-2026)); the others are open.

| Id | Question | Options in the notes | Depends on |
|---|---|---|---|
| D0 | May an editorial lot touch `spec/` before every dossier is done? | No, as VOC-2026-11-14-013 says / an explicit exception for editorial lots | — |
| D1 | Charter and check before renaming, or renaming first? | charter and check first (lots S0 and S1) / renaming first | D0; gates D2 to D7 |
| D2 | Statement prefixes | one family `thm:`, fix the 6 wrong labels / prefix equal to the role (57 renames) | D1, Q-TRC-001 |
| D3 | Label language | Q-TRC-001 A applied strictly / a language per family, which reopens Q-TRC-001 | Q-TRC-001 A |
| D4a | Separator | keep the current regime as a written rule / hyphens everywhere (74 renames) | Q-TRC-001, Q-TRC-003 |
| D4b | Chapter segment in labels | keep `cN` / name only | D4a |
| D5 | Old anchors | permanent dated aliases emitted by SpecExt / a break announced in advance | Q-TRC-001, the pilot |
| D6 | History under renaming | the changelog and dated decisions keep old names / everything follows the new name | Q-TRC-001 |
| D7 | The 90 sections without a label | label them all / keep the grain, add lists of requirements and definitions | D4a, D4b |
| D8 | Source lines | one line per paragraph everywhere / wrap at 120 characters in sources | D0 |
| D9 | Bold in mathematics (169 `\mathbf`) | a total ban / an exemption for established glyphs | `spec/README.md`, D0 |
| D10 | Chapter introductions | short, with a common structure / an essay generalised | D0 |
| D11 | The economic metaphor (buy, pay, price) | a lexicon defined once and kept / replaced by the exact relation | D0 |
| D12 | Pilot chapter and order of the chapters | chapter 5 after #352 merges, then 7, 6, the rest of 5, 2 to 4 / other | D1 to D5 |
| D13 | Accessibility target | WCAG 2.2 AA alone / WCAG 2.2 AA with RGAA 4.1.2 as a grid; no claim of legal conformance | D2 to D5 |
| D14 | PDF profile and TeX pin | PDF/UA-2 with PDF 2.0 / PDF/UA-1 with PDF 1.7 / an untagged PDF, the website being the accessible path | #350 |
| D15 | What is archived, and the DOI concept | the PDF / the PDF with its manifest and attestation / with a source snapshot; attach to the current concept after confirmation / a new concept | the open record of the DOI's origin |
| D16 | Publication of limits, and the order of the audits | a public dated page / an internal register; site first / provenance first / both | D13 to D15 |
| D17 | The first statement linked to Lean, and its evidence level | which statement, which evidence | Q-TRC-002 B, #350, D0 |
| D18 | A generated graph of obligations, read by state and evidence | generate it from `uses` / defer | Q-TRC-002 B; the 2026-10-11 decision |
| D19 | Which interactive ideas to pursue, if any | see [the disposition](verso-interactivity-input-disposition.md) | the 2026-10-11 decision, #350 |
| D20 | `verso-run` | a pinned trial / set aside | #350 pins the Blueprint already |
| D21 | Executed examples beyond the 2 programs | which corpus, which runner (`krun` now, Lean once K is retired) | #350's gate on K |
| D-P1 | May the synthesis quote a private statement of a third party, as its line 11 does? | publish the paragraph / keep it withheld / publish it reworded without the quotation | — |
| D-P2 | Keep these records, and confirm the copyright line for assistant-prepared texts | keep / keep the study only | — |
| D-P3 | Commit the DeepSeek note verbatim after all? | no, the disposition is enough / yes | — |

## Answers of the author, 31 December 2026

The author answered four questions in the arbitration questionnaire on 31 December 2026. Each answer is
quoted as given. Answers are dated preferences until the global lot ratifies them (VOC-2026-10-26-002).

| Id | Answer, as given | What this branch did |
|---|---|---|
| D0 | « Spec is not yet stabilized so we shall expect further modification in its content. » | Recorded. The answer picks neither option. Interpretation, not confirmed: an editorial lot must expect the content of `spec/` to keep changing, so renaming or restyling now could be redone. See also CF-1 in #356, where the author reorders the work. |
| D-P1 | « publish it reworded without the quotation » | Applied: line 11 of [the synthesis](editorial-site-pdf-synthesis-2026-12-27.md) is a paraphrase, marked as such. |
| D-P2 | « I don't know so yes please explore the copyright for assistant-prepared texts and prepare a specific AI disclosure in the LICENSE file so we can explain how are used Claude (principal assistant), GPT (scientific reviewing and criticizing, some lean 4 code), Muse (ideation and project overseer), DeepSeek + Kimi + Qwen (independant criticism and review without context aside from open data). » | The study and the draft disclosure are in #360, the governance pull request, because they concern every record. The records stay; their copyright line is unchanged until the author decides. |
| D-P3 | « no, the disposition is enough » | Nothing changes: [the disposition](verso-interactivity-input-disposition.md) stays, and the DeepSeek note is not committed. |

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
| D13 | Watch | WCAG 2.2 AA is common to both options; no claim of legal conformance is made either way | Trigger: the publication of RGAA 5, which DINUM still announced on 1 January 2027 as « publication prévue fin 2026 » |
| D14 | Narrowed | Neither PDF/UA profile can be produced with the current pins (Tectonic, a XeTeX engine; TeX Live 2023 on #350) and the Verso template (memoir, fvextra and ulem are not ready for tagging). PDF/UA-1 is dominated on the evidence found | (a) an untagged PDF now, a PDF/UA-2 pilot after #350; (b) an untagged PDF for good, the website being the accessible path; (c) a PDF/UA-1 pilot |

The twenty other questions of this study stay with the author: conventions, typesetting and order.

## Remaining actions

- DONE: D-P1 applied: line 11 of the synthesis is reworded without the quotation.
- PREPARED in #360: the study of copyright for assistant-prepared texts and the draft disclosure in
  `LICENSE.md` that D-P2 asks for. HUMAN ACTION REQUIRED: the author reviews them; until then the
  copyright line of these records stays as it is.
- HUMAN ACTION REQUIRED: D1 to D21 before any lot is planned.
- FUTURE: every lot that writes `spec/` waits for the end of the dossiers and for #352 and #350 to merge.
- FUTURE: if the author wants the synthesis's figures kept, a counting script regenerates them from the
  repository rather than committing the numbers.
- FUTURE: a check of the « il faut » family under `spec/`, which no head has, can come with the charter.
