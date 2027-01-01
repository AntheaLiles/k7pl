<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Governance attached to artefacts

This study keeps the notes on how K7PL records its decisions, links its artefacts and could be taken over
by someone else, and the umbrella plan of the five work streams the archive belongs to. Nothing here is
normative and nothing is decided. Every proposal waits for the author, and nothing enters `spec/` before
every dossier is done (VOC-2026-11-14-013 in the wiki of #335).

## Status and provenance

Observed facts.

- The author shared the notes on 31 December 2026, in an archive of notes prepared with a third-party
  assistant. They are dated 26 and 27 December 2026. None was in the repository before.
- The reports they draw on (a forge report, a governance inventory, a report of 218 URLs) are not in the
  archive.
- The archive held two byte-identical copies under other names; they are not committed.
- Heads read on 31 December 2026: `main` at `4e4a401e`, #350 at `85bac3e0`, #352 at `ee7cc707`, #335 at
  `31e10576`, and the branches of #356, #357 and #358. GitHub settings were read through the REST API;
  Projects could not be read.

Each claim below is marked as observed in the repository, a proposal of a note, or open. The copyright
line of these files follows the repository's convention for authored material; whether it holds for texts
an assistant prepared is question G-26, set aside until
[the study of copyright for assistant-prepared texts](ai-assistance-and-copyright.md) is reviewed.

## Records

| Record | Original title | Words | Role |
|---|---|---|---|
| [forge-alm-reorganisation-2026-12-26.md](forge-alm-reorganisation-2026-12-26.md) | « Réorganisation de la gouvernance K7PL : forge, objets de recherche et ALM de la spécification » | 2,777 | First proposal: eight object types living in issues. Withdrawn by the revision |
| [artefact-attached-governance-2026-12-26.md](artefact-attached-governance-2026-12-26.md) | « Gouvernance K7PL attachée aux artefacts : révision ancrée » | 2,697 | Current proposal: decisions and comments attached to the artefact they affect |
| [artefact-attached-governance-synthesis-2026-12-26.md](artefact-attached-governance-synthesis-2026-12-26.md) | « Gouvernance K7PL attachée aux artefacts : synthèse opérationnelle » | 1,937 | Operational summary of the revision |
| [takeover-and-human-factor-2026-12-27.md](takeover-and-human-factor-2026-12-27.md) | « K7PL, reprise et facteur humain » | 190 | Opens the take-over work stream |
| [muse-work-plan-2026-12-27.md](muse-work-plan-2026-12-27.md) | « Plan de travail Muse sur K7PL : cinq chantiers hors PR #350, #352 et #335 » | 1,031 | Umbrella plan of the five work streams |

One file is not a record: [the study of copyright for assistant-prepared texts](ai-assistance-and-copyright.md),
written by the assistant on 31 December 2026 at the author's request (D-P2 of #362).

## What the notes propose

These are the notes' proposals, summarised. They are not findings of this study.

1. **The artefact is the primary place.** A decision on a statement is written in or just under the
   statement; the forge holds the review, and Projects are only views. The revision reports this as the
   author's need; no repository record states it (G-01).
2. **A generated index, stable inline identifiers, and a check of both link directions** between an
   artefact and the decisions about it. The revision presents the back-link maintained by tooling as an
   original construction, on a negative claim it does not source.
3. **A definition of done for each kind of artefact**, carried by PR forms and required checks.
4. **A migration in stages**, with a pilot on one chapter and one model family, and a later retirement of
   the duplicate records, `wiki/questions.md` and `wiki/decisions.md` among them.
5. **A take-over test**: a third party enters the project without the author's oral account of its
   history, and the entry time is measured.

## The questionnaire record chain

Every note proposes to break `wiki/questions.md` and `wiki/decisions.md` up, or to retire them:

- the first proposal moves them into forge objects (its step 2);
- the revision moves them « vers les artefacts affectés » or archives them read-only (its step 3);
- the synthesis reduces the wiki to a generated view or an archive (its stages B and C).

None of them mentions the questionnaire, its VOC identifiers, #335, or the rule that answers are dated
preferences ratified only in the global lot (VOC-2026-10-25-001, VOC-2026-10-26-002). The safeguard they
name, adapting the CI consumers before a file moves, does not protect this chain: no CI component reads
either file (`tools/ci-controller/src/documentation_architecture.ts` does not require them, and
`.github/ci/components.yaml` does not list them). The chain is documentary. On #335, `wiki/decisions.md`
cites 51 VOC identifiers and `wiki/research.md` 34, each pointing to a verbatim answer in
`wiki/questions.md` (262 identifiers, the last VOC-2026-11-14-013).

Splitting the files would move dated preferences into artefacts as if they were decisions, and writing a
decision under a statement touches `spec/`, which is frozen. #350 carries the same risk:
`wiki/migration-baseline.md` proposes to move closed questionnaire material to git history, and its
Phase 8 rewrites `wiki/decisions.md` (G-08, G-22).

## Repository facts rechecked

| Claim of the notes | Where checked (`main` `4e4a401e` unless stated) | Result |
|---|---|---|
| 108 Markdown files on `main`, 114 on the migration branch | `git ls-files '*.md' \| wc -l` | 108 confirmed, but it counts every tracked file, 37 of them under `.claude/` and 5 codes of conduct; 115 on #350 |
| `wiki/questions.md` about 79,700 words, `wiki/decisions.md` about 21,300 | `wc -w` | 79,696 and 21,260 on `main`; 121,771 and 23,564 on #335 |
| One issue ever | REST issues list | Confirmed: #122, closed |
| Labels from Dependabot only | REST labels list | Differs: 13 labels (9 GitHub defaults, 3 from Dependabot, `accessibility`) |
| Three draft PRs open (335, 350, 352) | REST pulls list | Superseded: six open before this study; #335 and #352 are no longer drafts |
| Owner account type | REST repository | `User`, not an organisation |
| CODEOWNERS for code and tooling | every head read | Not found, and contradicted: the owner decided "no CODEOWNERS file" on 2026-10-20 (`wiki/decisions.md:591,604`) |
| The aggregate blocking gate | ruleset 24138119 | Already in place: the required check is `CI OK` |
| Provenance commit trailers | `git log --format='%(trailers:only,unfold)'` | Already used: Co-Authored-By and Claude-Session on 237 commits, Signed-off-by on 17 |
| 84 qualified statements, none established | directives in `spec/Spec` | 84 directives: 80 with `state` and `evidence`, 4 legacy ones with `status` only; no `established`, no `lean-proof`, no `formalArtifact` |
| 245 labels | `label :=` and `tag :=` in `spec/` | Not reproduced: 191 labels and 126 tags |
| 40 TLC profiles | `models/TLC-PROFILES.json` | Confirmed; each already carries a `label` |
| Proof done means `lake check --paranoid` | `.github/workflows/verify.yaml` on #350 | Superseded: #350 runs `lake check` and four of the five bundled checkers; nanoda is left out by the author's decision of 2026-12-31 |
| Models done means equal TLC states with `trust false` | `models/veil/` on #350 | On #350 only, and the TLC and Veil comparison is still open; TLC stays the oracle |
| Decisions as separate versioned records | `wiki/decisions.md:8-44` | The project merged its ADR files into one register on 2026-10-25, with its own status vocabulary, which the notes do not cite |

## The five work streams

The work plan names five streams. Where each is recorded:

| Stream | Notes | Recorded in |
|---|---|---|
| Measured performance | the protocol, the method synthesis, the genealogy annex and workbook, the language register, two Word documents, the stream card | `theoretical-projects/benchmark/` (#361) |
| Usability of the language | the framing synthesis, the stream card | `theoretical-projects/usability/` (#363) |
| Take-over and the human factor | the three governance notes, the stream card | this directory |
| Tool specification | the stream card, and the note on tool design already in #358 | `theoretical-projects/bootstrap/` (#358) |
| Editorial, site and PDF | the editorial synthesis, the stream card, an exchange on Verso | `theoretical-projects/editorial/` (#362) |

## Questions for the author

The author set G-26 aside on 31 December 2026 ([their answer](#answers-of-the-author-31-december-2026));
the others are open.

| Id | Question | Options in the notes | Raised by |
|---|---|---|---|
| G-01 | Which design is retained, and where do live objects sit? | life cycle in the forge, normative content in the repository / maximal transfer to the forge / the artefact as primary place, Projects as views | All three governance notes |
| G-02 | GitHub account | a dedicated organisation with issue types and fields / the user account with controlled labels | First proposal, revision |
| G-03 | Grain of stable identifiers | statement, section, profile, register entry / finer, down to table requirements | Synthesis, first proposal, revision, take-over card, work plan |
| G-04 | Where a decision on a statement is written | in or just under the statement / a separate record naming the statement | Revision, synthesis |
| G-05 | Format of decision records | a traceability header / the existing conventions of `wiki/decisions.md` | Revision, synthesis |
| G-06 | Status vocabulary | the existing ones (`wiki/decisions.md`, statement `state` and `evidence`) / a new one | Revision |
| G-07 | Arbitration procedure for a single maintainer | a 72-hour public notice for cross-cutting decisions / other | Revision, synthesis |
| G-08 | Disposition of `wiki/questions.md` and `wiki/decisions.md` | a pointed read-only archive / retroactive migration into closed issues / split into the artefacts / a generated view. Each option splits or retires the record chain | All three governance notes |
| G-09 | When to start an export mirror of the forge | from the first stage / when the duplicate records end | First proposal, synthesis |
| G-10 | Pace | a pilot during #350 / wait for the cutover | First proposal, revision |
| G-11 | Link the 310 merged PRs to the artefacts they changed | in validated batches / not at all | All three governance notes |
| G-12 | Release frequency | not specified | Revision |
| G-13 | Preferred citation | not specified; `CITATION.cff` and the Zenodo DOI exist | Revision |
| G-14 | Pilot chapter and pilot model family | not specified; identifiers on statements touch `spec/` | Take-over card, synthesis |
| G-15 | Take-over test: who plays the third party, what is measured, the gate | not specified | Take-over card, work plan |
| G-16 | Order in which the five streams start | the plan recommends performance first, and the take-over pilot before any reorganisation | Work plan |
| G-21 | CODEOWNERS | adopt / keep the decision of 2026-10-20 | This study |
| G-22 | Who rewrites `wiki/questions.md`, `wiki/decisions.md` and `wiki/roadmap.md`, and when | #335, which writes them now / #350 Phase 8 / this governance work. One writer per file at a time | This study |
| G-23 | Convention for pending proof obligations | Lean's `proof_wanted`, unused in the repository / the existing obligations and `evidence` | This study |
| G-24 | Claim the tool-maintained back-link as original | claim it, with its limits / not; the negative claim behind it has no source | This study |
| G-25 | Commit trailers for decisions, reviews and discharged obligations | add them / keep the current ones | This study |
| G-26 | Publication: keep these records, which address the author by first name and name another of the author's projects, and confirm the copyright line | keep / keep the study only | This study |

G-17 to G-20 (thresholds, usability public and tasks, scope of the diagnostic contract, first statement
wired to Lean) are carried by the studies of their streams: A-T1 in #361, F-ARB-16 and F-ARB-04 in #363,
B-7 in #358, D17 in #362.

## Answers of the author, 31 December 2026

The author answered in the arbitration questionnaire on 31 December 2026. Each answer is quoted as given.
Answers are dated preferences until the global lot ratifies them (VOC-2026-10-26-002).

| Id | Answer, as given | What this branch did |
|---|---|---|
| G-26 | Set aside for now. | Nothing. The records and their copyright line stay as they are. |
| D-P2 of #362 | « I don't know so yes please explore the copyright for assistant-prepared texts and prepare a specific AI disclosure in the LICENSE file […] » (quoted in full in the study) | [The study of copyright for assistant-prepared texts](ai-assistance-and-copyright.md) and a draft section « Assistance by AI systems » in [`LICENSE.md`](../../LICENSE.md#assistance-by-ai-systems-draft), both awaiting review. The repository has no `LICENSE` file; `LICENSE.md` is the licence document. |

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
| G-23 | Narrowed | `proof_wanted` comes from Batteries, not Lean core. At both pins it emits a private placeholder, with no axiom and no `sorry` (read in the source, not compiled). It complements the `evidence` field, where `formalArtifact` is allowed only with `lean-proof`; it does not replace it. Adopting it belongs after #350 | (a) the existing obligations and `evidence` only; (b) after #350, `theorem_wanted` or `proof_wanted` for formalised unproved statements, with a new `evidence` value; (c) as (b), in a separate `Wanted/` directory, as Mathlib does |
| G-24 | Settled | Not claimed as original: prior art exists (Doorstop, Sphinx-Needs back links, Rust's tracking issues for unstable features, `leanblueprint checkdecls`, and the traceability literature since Gotel and Finkelstein 1994) | — |

The twenty other questions of this study stay with the author: organisation, conventions and publication.

## Remaining actions

- HUMAN ACTION REQUIRED: G-01, then G-08 and G-22, before any record is moved.
- HUMAN ACTION REQUIRED: legal review of [the copyright study](ai-assistance-and-copyright.md) and of the
  draft section « Assistance by AI systems » of [`LICENSE.md`](../../LICENSE.md#assistance-by-ai-systems-draft);
  then G-26 and the other set-aside publication questions.
- FUTURE, if the author retains the artefact-attached design: a generated index of decisions, a check of
  both link directions, and per-artefact PR forms, each as its own PR, none of which moves
  `wiki/questions.md` or `wiki/decisions.md` before the global lot.
- Settled by sedimentation on 1 January 2027 (G-24): the negative claim that no project attaches decisions at the
  grain of a statement is dropped, not sourced; prior art exists (see the
  [research record](sedimentation-results-2027-01-01.md#g-24--may-the-tool-maintained-back-link-be-claimed-as-original)).
