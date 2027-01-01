<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Collective platform

This study keeps five notes about a collective platform around K7PL: libraries and corpora to improve
together, challenges, recognition of volunteer work, a personal node, distribution and preservation, and
the platform's own governance. The platform is a separate project, recorded here as K7OS is, as a dated
object of study. Nothing here is normative and nothing is decided. Every proposal waits for the author,
and nothing enters `spec/` before every dossier is done (VOC-2026-11-14-013 in the wiki of #335).

## Status and provenance

Observed facts.

- The author shared the notes on 31 December 2026, in an archive of notes prepared with a third-party
  assistant. All five are dated 28 December 2026. None was in the repository before.
- The notes consolidate research reports that are not in the archive. The intent note says it organises
  eighteen reports (65,695 words); the three consolidations account for fourteen (52,950 words). The
  figures the notes give cannot be traced to those reports here.
- The archive held two byte-identical copies under other names; they are not committed.
- Heads read on 31 December 2026: `main` at `4e4a401e`, #350 at `85bac3e0`, #352 at `ee7cc707`, and the
  branches of #335, #356, #357 and #358. Nothing about the platform exists in any of them.

Each claim below is marked as observed in the repository, a proposal of a note, or open. The copyright
line of these files follows the repository's convention for authored material; the author confirms it
for texts an assistant prepared (question E-17).

## Records

| Record | Original title | Words | Role |
|---|---|---|---|
| [intent-note-2026-12-28.md](intent-note-2026-12-28.md) | « K7PL, note d'intention et pré-spécification de la plateforme collective » | 4,287 | Latest synthesis. Read first |
| [initial-framing-2026-12-28.md](initial-framing-2026-12-28.md) | « K7PL, plateforme collective et compétitive » | 6,186 | First framing. Its monetary design is superseded by the intent note |
| [state-of-art-comparison-2026-12-28.md](state-of-art-comparison-2026-12-28.md) | « Plateforme K7PL confrontée à l'état de l'art, aux projets réels et aux échecs » | 1,498 | Five reports: a sixteen-problem taxonomy, two tests for every mechanism (cost of simulation, critical mass) |
| [author-projects-integration-2026-12-28.md](author-projects-integration-2026-12-28.md) | « Intégration des projets de Cyprien au tableau comparatif » | 1,301 | Five reports testing the author's own proposals |
| [author-notes-integration-2026-12-28.md](author-notes-integration-2026-12-28.md) | « Notes de Cyprien intégrées : adresses abondantes, partage, services, technologies, jetons » | 983 | Four reports built on the author's notes |

The notes were written in this order: initial framing; then the state of the art, the author's projects
and the author's notes; then the intent note.

## What the notes propose

These are the notes' proposals, summarised. They are not findings of this study.

1. **A register of verifiable commitments attached to artefacts.** Identity, artefact, evaluation and
   value are four separate planes. A blockchain, if any, serves only ordering, timestamps and anchoring;
   the intent note excludes a chain of the project's own.
2. **Improve shared libraries rather than multiply them**, with canonical problems on a Pareto front and
   corpora used as proving grounds (Rosetta Code, POSIX test suites, Advent of Code and others).
3. **Recognition without money** (intent note): five non-financial instruments, entry paths for
   newcomers, and a constitution modelled on Debian, Cardano and Apache.
4. **A personal node in native K7PL**, in the manner of Urbit, whose state replays deterministically and
   migrates as a verifiable journal.
5. **Distribution is not preservation.** Volunteer hosting and mirroring, a perennial archive for a chosen
   class of artefacts, and post-quantum signatures.
6. **Gated phases** (0 to 3 in the intent note) and a pilot on a persistent hash table.

## Contradictions between the notes

1. **Money.** The initial framing, the state of the art and the author's notes build on cash bounties,
   credits, a token, a commercial hosting market and revenue share. The intent note excludes every
   monetary instrument (« Aucune phase n'introduit d'instrument financier »). It is the latest note, but it
   does not say the exclusion is the author's decision (E-1).
2. **A chain of the project's own.** Allowed as a third step in the initial framing; excluded by the intent
   note.
3. **Address regime.** The author's notes say a regime is « retenu »; the initial framing lists it as an
   arbitration and the intent note keeps part of it open (E-2).
4. **Prematurity.** The initial framing ranks it first among five risks: « Le risque majeur est la
   prématurité : construire la plateforme avant que le langage soit utilisable par des tiers déplace
   l'effort du cœur vers la périphérie […] ». The intent note has no risk section, and no gate in either
   sequence requires K7PL to run third-party code, although the pilot needs a reference implementation.
5. **Optimism's retroactive funding** is a positive lesson in the initial framing; the later notes report
   it paused in 2026 (unsourced, see [the external claims](external-claims.md#claims-without-a-source)).

## Repository facts rechecked

| Claim or assumption of the notes | Where checked (`main` `4e4a401e` unless stated) | Result |
|---|---|---|
| K7PL rests on three axes: parallel low-level performance, memory safety without GC or reference counting, resilience by durable execution and isolation | `spec/Spec.lean:49-52`, `spec/Spec/C1/Introduction.lean:22-25`; same on #350 and #352 | Confirmed |
| K7PL can run third-party code (native components, a reference implementation for the pilot, Rosetta tasks) | `src/K7pl/Semantics.lean:8-12` ("not the operational semantics of K7PL"), `lib/README.md:13-20`; `tests/examples` holds `add.k7`, `select.k7` and `native-boundary/` | Differs: no K7PL compiler or interpreter exists. The first-ranked risk applies now |
| Node state replays deterministically | `thm:determinisme_rejeu`, `spec/Spec/C4/SystemScale.lean:122`: `state := "under-review"`, `evidence := "proofsketch"`; same on #350 and #352. `theoretical-projects/k7os/R7-failures-linear-resources-persistence.md` keeps the crash-recovery correspondence open | Not established |
| The licence of common libraries is open | `LICENSE.md:39-42`: libraries and components written in K7PL are under CeCILL-C | Differs: a policy exists, and the notes do not mention it |
| Archiving with a DOI and a software archive | `CITATION.cff:13`, `README.md:94-102`: Zenodo DOI and Software Heritage, for specification releases | Confirmed, for the specification only |
| Signed provenance with Sigstore | `CONTRIBUTING.md:188-193`, `.github/workflows/release.yaml`: the specification PDF carries a Sigstore attestation | Confirmed, for the specification PDF only |
| The first execution target (WebAssembly or verified native) is open | `spec/Spec/C4/SystemScale.lean:359-365` imposes none; `spec/Spec/C4/LocalScale.lean:184` | Open, and a choice would touch `spec/` |
| A community exists or is near | `CONTRIBUTING.md:96-97`: "k7pl is carried by a single person" | Not yet |
| Platform results feed back into the specification (challenges that correct it, bounties that change a statement's status) | `.claude/rules/specification.md`: « ne rien modifier sans l'accord de l'auteur » | Differs: only the author changes `spec/` |
| A trademark policy | README, CONTRIBUTING, `LICENSE.md`, `wiki/security.md`, `wiki/publishing.md` | Not found |
| The personal node overlaps K7OS | `theoretical-projects/k7os/README.md`; no Urbit-like system in K7OS's comparison | Not found in K7OS; the notes never mention K7OS |

Naming: in the notes, "Layer 1" means the base layer of a blockchain. In K7PL, layer 1 is the strictly
linear layer `{ }`. Text derived from the notes must keep the two apart.

## Questions for the author

E-1 decides whether E-5, E-6, E-8, E-9 and E-10 survive, and parts of E-2, E-4, E-7 and E-11. The author
answered E-17 and E-18, then E-2, E-4, E-9 and E-11, on 31 December 2026
([their answers](#answers-of-the-author-31-december-2026)); the others are open.

| Id | Question | Options in the notes | Raised by |
|---|---|---|---|
| E-1 | Is every monetary instrument excluded? | « aucune ambition monétaire » (intent note) / instruments introduced by phases (initial framing) | All five |
| E-2 | Regime of addresses and public names | free and abundant / paid at cost / scarce and transferable | Initial framing, state of the art, author's notes, intent note |
| E-3 | Order of work | libraries and corpora first / personal node first / both, bounded | Initial framing; the sequences put the register first |
| E-4 | Licence of the common libraries | permissive / copyleft / dual by class of artefact; the existing CeCILL-C policy is not discussed | Initial framing, intent note |
| E-5 | Place of a token | never / late and conditional / founding | Initial framing, author's notes |
| E-6 | Form of a participation token | bicameral (token and reputation chambers) / sequential (issued against evaluated contribution) | State of the art |
| E-7 | Weight and delegation of votes | contextual reputation / reputation and seniority / share capped at the balance; decay and caps per delegate | Initial framing, author's projects, intent note |
| E-8 | Which decisions use receipt-free voting | open | Author's projects |
| E-9 | Pseudonymity | protected unconditionally / civil identity for highly paid acts | Initial framing, intent note |
| E-10 | First commercial scope | hosting / hosting and support / full application market | Initial framing |
| E-11 | Legal form and country | association / foundation / mission-driven company | Initial framing, intent note |
| E-12 | Class of artefacts kept permanently | open | Author's projects, author's notes, intent note |
| E-13 | When to adopt a distributed forge | open | Author's projects, intent note |
| E-14 | First execution target | WebAssembly / verified native; a choice touches `spec/` | Author's projects, intent note |
| E-15 | Paid maintenance time as a constitutional clause before a first grant | open | Intent note |
| E-16 | Anchoring or settlement layer | criteria only; the intent note says no chain of its own | Initial framing, intent note |
| E-17 | Publication: keep the five records in the repository, and confirm the copyright line for assistant-prepared texts | keep all / keep the intent note only / move to a separate repository | This study |
| E-18 | Where the platform project lives | `theoretical-projects/platform/` / a separate repository | This study |

## Answers of the author, 31 December 2026

The author answered the two publication questions in the arbitration questionnaire on 31 December 2026,
then, from 19:10 UTC, four questions of framing. Each answer is quoted as given. Answers are dated preferences until the global lot ratifies them
(VOC-2026-10-26-002).

| Id | Answer, as given | What this branch did |
|---|---|---|
| E-17 | Set aside for now. | Nothing. The records and their copyright line stay as they are until the author reviews the study of copyright for assistant-prepared texts in #360 (asked under D-P2 of #362). |
| E-18 | « a separate repository » | Recorded. The platform project is to live outside K7PL. The repository does not exist yet; only the author can create it. Until then the records stay on this draft branch, which is not to be merged. |
| E-2 | « free and abundant » | Recorded. E-1, still open, decides part of it. |
| E-4 | « dual by class of artefact; the existing CeCILL-C policy is not discussed » | Recorded: a dual licence by class of artefact. The option carried a remark: the notes never discuss the existing policy, under which libraries and components written in K7PL are under CeCILL-C (`LICENSE.md:39-42`). How the two meet stays open. E-1 decides part of the question. |
| E-9 | « protected unconditionally » | Recorded. E-1 decides whether it survives. |
| E-11 | « association »; note « Selon la loi 1901 en france, tout collectif se proclamant association est ainsi considéré association de fait et est soumis aux même droits et obligations qu'une association déclarée en mairie. » | Recorded: an association under French law. *Check of the note*: under article 2 of the loi du 1er juillet 1901 relative au contrat d'association, an association may form without a declaration, but it has legal capacity only once declared under article 5, with the State's representative in the département, not the town hall. An undeclared association is lawful, but it cannot, for example, hold property or go to court in its own name. E-1 decides part of the question; the country is not answered. |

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
| E-6 | Settled, conditional on E-1 and E-5 | If a participation token exists, the sequential form (issued against evaluated contribution); under the exclusion of E-1, a non-transferable derived right. Decided by the principle « aucune vérité par le solde » of the intent note (`intent-note-2026-12-28.md:33`), an argued proposal rather than an arbitration of the author: the settlement holds only while the author keeps that principle | — (E-1 and E-5 stay with the author) |
| E-7 | Narrowed | The option weighting votes by balance is out, by the same principle and on the same condition | (a) contextual reputation alone; (b) reputation and seniority, never seniority alone. The bound values are the author's |
| E-14 | Narrowed | WebAssembly covers layers 2 and 3; the fibres of layer 1 have no counterpart in the WebAssembly 3.0 core; a verified native target has neither a compiler nor a lowering theorem. Agrees with #352 (« Aucune n'est imposée ici ») | (a) WebAssembly first, for layers 2 and 3; (b) verified native first; (c) no target named in `spec/` until a compiler exists |
| E-16 | Narrowed, after the pilot gate | Under the exclusion of E-1, settlement has nothing to settle; anchoring sits behind a swappable interface | (a) several RFC 3161 time-stamping authorities; (b) a public chain; (c) both behind one interface |

E-1, E-3, E-5, E-8, E-10, E-12, E-13, E-15 and E-17 stay with the author: they ask about values, ambitions, the order of the work and publication.

## Remaining actions

- HUMAN ACTION REQUIRED: answer E-1, then the questions it leaves standing; it also decides whether E-9, and
  parts of E-2, E-4 and E-11, survive.
- HUMAN ACTION REQUIRED (E-11): say in which country the association is formed, and whether it is declared.
- HUMAN ACTION REQUIRED (E-4): say how the dual licence by class of artefact meets the CeCILL-C policy of
  `LICENSE.md:39-42`.
- HUMAN ACTION REQUIRED: create the separate repository E-18 asks for (name, owner, visibility). Then the
  five records and this study move there, and this PR is closed without merging, so the platform
  project leaves `theoretical-projects/`.
- HUMAN ACTION REQUIRED: E-17, set aside until the study of copyright for assistant-prepared texts in #360
  is reviewed; it decides what the new repository receives verbatim.
- FUTURE: trace the 2026 facts listed in [the external claims](external-claims.md) to primary sources, or
  drop them, before any of them is used as a fact.
- FUTURE: if the platform goes ahead, a gate that requires K7PL to run third-party code, so that the first
  risk the notes name is checked rather than assumed away.
