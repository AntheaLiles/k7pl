<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Disposition of an outside input on interactive Verso rendering

The author shared on 31 December 2026 a note titled « recommandations-verso-deepseek », with two answers of
the DeepSeek assistant on making the specification's website interactive. The note is not committed. This
record says why, keeps what it proposes, and gives the status of each proposal on the current heads.

## The input

Observed facts.

- File `recommandations-verso-deepseek.md`, 1,811 words, in French, SHA-256
  `22ac9f21e861d23233286c99a160c521411026890f3801f5039e29c9c2f2c9fe`.
- Two answers joined end to end, with no date, no prompt and no source for any of its claims.
- The [work stream brief](editorial-workstream-brief-2026-12-27.md) already judged it on 27 December 2026:
  « direction juste, diagnostic en retard, aucune recommandation applicable telle quelle ».

It is not committed because its central proposal rests on files that #350 deletes, it overlooks features the
site already has, and it states capabilities of outside tools without any source. Its ideas are kept below
as ideas, not as findings.

## Proposals and their status

Heads read: `main` at `4e4a401e`, #350 at `85bac3e0`. The local Verso package is `v4.36.0`.

| # | Proposal | Status | Evidence |
|---|---|---|---|
| 1 | Load JavaScript through `extraJsFiles` from a new `tools/SpecExt/Interactive.lean` | Idea | `extraJsFiles` is a field of Verso's `HtmlAssets` (`VersoManual/Html/Features.lean:314` at `v4.36.0`); the repository does not use it |
| 2 | A `tools/SpecExt/Theme.lean` that injects a theme stylesheet | Already present in part | SpecExt adds styles per extension through `extraCss` (`tools/SpecExt/Aside.lean:36`, `Cite.lean:140`, `Float.lean:198`, `Formula.lean:95`) |
| 3 | Show the proof state on hover, from `ProofVisualization.lean` | Obsolete | #350 deletes `tools/SpecExt/ProofVisualization.lean`, `spec/Spec/ProofVisualizations.lean` and the Paperproof export |
| 4 | A D3 graph of tactic dependencies from the proof-observation export | Obsolete | Same deletions in #350 |
| 5 | Clickable TikZ nodes, synchronised with the text | Idea | The 14 figures already carry alternative text and a long description, checked in CI (`scripts/ci/check_spec_html_assets.py`); any interaction must keep them |
| 6 | A theorem map from the Blueprint JavaScript API (`preview.mjs`, `data.mjs`, `graph.mjs`) | Idea, not checked | The Blueprint has 5 definitions, 13 theorems and no `uses` edge, so a map would have no edges; no Blueprint package is available locally to check the API |
| 7 | `verso-run`: run Lean functions in the browser | Not found | No occurrence in the repository nor in the local Verso and SubVerso packages; its capabilities are stated without a source |
| 8 | Visualisers of automata and actors (Cytoscape.js or D3.js) that read a structure or a trace extracted from Lean | Idea, kept by the brief | The brief asks for « visualiseurs automates et acteurs lecteurs de traces extraites, jamais sémantique réimplémentée en JavaScript »; no trace extractor exists yet |
| 9 | A visualiser of the SMT chain (query, solver dialogue, certificate), modelled on the CVC5 Proof Visualizer | Idea, not checked | Its claims about outside visualisers are not checked here |

Features the input does not mention, all present on `main` and kept by #350: Verso search with a translated
interface, the table of contents, the index, the lists of figures, tables, formulas and listings, the
figure-provenance catalogue, two semantic-graph prototypes, the interactive navigation graph and the
accessible names of SVG figures (`.github/workflows/verify.yaml` on `main`, `tools/SpecMain.lean`).

## Bounds on any follow-up

- The decision of 2026-10-11 on interactive navigation keeps the provenance slice, suspends the semantic
  extension and conditions any widening on a user comparison registered in advance (`wiki/decisions.md`).
  Ideas 1, 5, 6, 8 and 9 widen the site and fall under it.
- The decided answer Q-TRC-002 B links a statement to Lean through the fields `subject`, `formalArtifact`
  and `uses`, checked by the build (`wiki/questions.md`, VOC-2026-10-27-070). A theorem map would be generated
  from those fields, not drawn by hand.
- What the input keeps that the brief also asks for: trace visualisers, a published obligation graph, and
  executable examples. They are questions D18, D19 and D21 of [the study](README.md#questions-for-the-author).
