<!--
SPDX-FileCopyrightText: 2027 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Questions settled by sedimentation, 1 January 2027 (research record)

On 1 January 2027 the author asked that the questions choosing between theories, provenances, references and
mechanisms be researched and compared instead of being put to them:

> « Il y a de nombreuses questions me demandant de faire des choix entre des théories, des provenances, des
> références et des mécanismes => toutes ces questions doivent faire l'objet d'un travail de recherche et de
> comparaison et suivre la méthodologie de sédimentation. »

This record applies the [working protocol of #356](https://github.com/AntheaLiles/k7pl/blob/4dc3f279/theoretical-projects/sedimentation-protocol.md) to the questions of this study that it takes: D13, D14. An assistant did
the research on 1 January 2027, reading only. Its report is kept below as written, restricted to this study.

The outcomes are positions reached by the protocol, not decisions. Each stays a dated position until the global lot
ratifies it (VOC-2026-10-26-002), and the author can reopen it with a note. A narrowed question goes back to the author
in its narrower form. Nothing in `spec/` changes.

Commits read: `main` `4e4a401e`; #352 `ee7cc707`; #356 `4dc3f279`; #362 `19a31527`; #350 branch at `dcd78272` (read, not changed). A locator `path:line` is on `main` unless
another commit is named; study files are cited relative to their study directory.

Conventions:

- *Fact*: observed in a file or a primary source, with its locator.
- *Interpretation*: a reading of facts.
- *Hypothesis*: a claim not yet checked.

Papers were checked on Crossref (title, authors, year, venue) and their abstracts on OpenAlex where quoted. A paper
whose content is not quoted was checked for existence only. Web pages of tools only date the state of an
implementation, under the citation rule of 27 December 2026.

### D13 — Accessibility target: WCAG 2.2 AA alone, or with RGAA 4.1.2 as a grid

- **Kind:** reference (which standard), for a mechanism outside the language (the published site). Both options
  exclude any claim of legal conformance, in line with the repository rule against fabricated compliance
  (`.claude/rules/security.md`).
- **Property (step 1):** the site (and the PDF, see D14) must target a named, dated standard read from its primary
  source. The check must be real, and no legal conformance may be claimed.
- **Candidates (step 2):**
  - WCAG 2.2, W3C Recommendation of 12 December 2024 (https://www.w3.org/TR/2024/REC-WCAG22-20241212/). The W3C WAI
    page "WCAG 2 Overview" says: « WCAG 2.2 is an approved [...] ISO standard: ISO/IEC 40500:2025 [...] exactly the
    same as the October 2023 version of WCAG 2.2. We expect the December 2024 version of WCAG 2.2 to be available as
    ISO/IEC 40500:2026 by late 2026. [...] The 2026 version of EN 301 549 uses WCAG 2.2. » "What's New in WCAG 2.2"
    lists nine added success criteria, six of them at level A or AA (2.4.11, 2.5.7, 2.5.8, 3.2.6, 3.3.7, 3.3.8), and
    says « 4.1.1 Parsing is obsolete and removed from WCAG 2.2 ».
  - RGAA 4.1.2 (DINUM, accessibilite.numerique.gouv.fr, read 2027-01-01): « RGAA - Version 4.1.2 », 106 criteria;
    « Publié le 16 septembre 2019 - Mis à jour le 18 avril 2023 ». The method page covers « les 50 critères de succès
    des niveaux A et AA de la norme internationale WCAG 2.1 qui ont été retenus dans la norme européenne de
    référence » (EN 301 549 V2.1.2).
  - RGAA 5: the DINUM home page says « La version 5 du RGAA est en cours de rédaction, avec une publication prévue
    fin 2026. » The announcement of 2 March 2026 (design.numerique.gouv.fr/articles/2026-03-02-rgaa5/) says it
    integrates WCAG 2.2 and that « Les critères du RGAA 5 viendront préciser ou compléter ceux du RGAA 4.1.2, sans
    les réfuter ». It was not published on 2027-01-01.
- **Hypotheses (step 3):** RGAA 4.1.2 rests on WCAG 2.1 A/AA. It lacks the six A/AA criteria added in 2.2 and keeps
  4.1.1. It brings a test method per criterion in French.
- **Working hypothesis (reference):** the citation rule puts the standard first (`wiki/decisions.md:848-863` on #356):
  WCAG 2.2 / ISO/IEC 40500.
- **Prevalence (step 6):** both options share WCAG 2.2 AA as the target, so that part holds by agreement. RGAA 4.1.2
  as a grid narrows nothing in scope and is about to be superseded. Its value is the test method, which RGAA 5
  should carry over for WCAG 2.2. The editorial synthesis states the same anchoring (« WCAG 2.2 AA comme cible
  volontaire, RGAA 4.1.2 comme grille de tests en français », `theoretical-projects/editorial/editorial-site-pdf-synthesis-2026-12-27.md:107`
  on #362). The same line signals a « Construction originale » for the whole chain (Verso specification, PDF, site,
  DOI and SWHID); that claim is outside D13, was not searched here, and per G-24 should not be made without a search.
- **Evidence status (step 7):** primary-source facts on the standards; no audit of the site exists
  (`theoretical-projects/editorial/README.md:76` on #362).
- **Outcome (step 8): Watch** (« à surveiller »), for the grid. Next trigger: DINUM publishes RGAA 5 (and ISO/IEC
  40500:2026 appears); then ask "WCAG 2.2 AA alone, or with RGAA 5 as a grid". The target WCAG 2.2 AA, without any
  legal conformance claim, is common to both options.
- **Against #352:** not relevant.

---

### D14 — PDF profile and TeX pin

- **Kind:** mechanism (toolchain) and reference. The TeX engine and pin belong to #350; nothing here settles them.
- **Property (step 1):** the PDF must either be a tagged PDF (PDF/UA-1 or PDF/UA-2) produced by a pinned toolchain
  and validated, or be declared untagged, with the website as the accessible path. No claim may go beyond what
  machine checks show.
- **Candidates (step 2):** PDF/UA-2 with PDF 2.0; PDF/UA-1 with PDF 1.7; untagged. Primary sources (read 2027-01-01):
  - LaTeX Tagged PDF Project, usage instructions: « Guidelines for LaTeX2e 2026-06-01 (and 2025-11-01) The new code
    can be used with pdfLaTeX or the Unicode engine luaLaTeX. The latter is the preferred engine recommended for new
    documents. »; « It is strongly recommended that you use a current LaTeX Release. »; « By default the PDF version
    will be set to 2.0. »; MathML Namespace Structure Element tagging « is a feature of PDF 2.0 ». XeLaTeX is not
    named anywhere in the guide. The project home page offers PDF/UA-1 examples as « PDF 1.7 versions of the
    documents (also generated automatically by altering the \DocumentMetadata declaration) ».
  - "LaTeX package/class tagging status": memoir « currently-incompatible » (#910, 2026-06-29); fvextra
    « currently-incompatible » (2025-11-22); ulem « currently-incompatible », « Missing TextDecoration attributes »
    (2024-07-26); tcolorbox « partially-compatible » (2026-08-16); hyperref « partially-compatible » (2025-06-07);
    fancyvrb and fontspec « compatible ».
  - veraPDF documentation: validation profiles for PDF/UA-1 and PDF/UA-2; « In cases of PDF/UA only machine
    verifiable checks are performed. »
  - Tectonic README at tag `tectonic@0.15.0`: « powered by XeTeX ».
- **Repository facts:** `main` pins Tectonic 0.15.0 by SHA-256 (`.github/actions/setup-tectonic/action.yml`), and
  « The TeX bundle that Tectonic downloads afterwards is not pinned. » #350 installs LuaLaTeX from Ubuntu 24.04
  packages (`.github/actions/setup-luatex/action.yml` on #350). packages.ubuntu.com gives texlive-base
  2023.20240207-1 for noble: a TeX Live 2023 snapshot older than the 2025-11-01 and 2026-06-01 releases the
  guidelines target. Neither branch has `\DocumentMetadata`. The Verso TeX template loads memoir, fvextra, tcolorbox
  and ulem (`src/verso-manual/VersoManual/TeX.lean:12, 19, 22, 52` at `main`'s Verso pin `cad4b633`; `:12, 26, 29,
  45, 59` at #350's `6674cf83`).
- **Hypotheses (step 3):** UA-1 and UA-2 share one code path (a `\DocumentMetadata` key). UA-2 is the default, and
  MathML structure tagging, which matters for a specification dense in formulas, needs PDF 2.0. Both need a
  supported engine, a current LaTeX release and a template free of incompatible packages.
- **Deposit:** outside the language; the constraints are the editorial invariant « aucun standard abaissé »
  (`theoretical-projects/editorial/editorial-workstream-brief-2026-12-27.md:31` on #362) and the rule against
  fabricated compliance.
- **Prevalence (step 6):** neither PDF/UA profile is reachable with either pinned toolchain and the current template:
  XeTeX is not a named engine, TeX Live 2023 predates the target releases, and memoir, fvextra and ulem are
  incompatible. Between the two profiles, the synthesis calls UA-1 « mieux outillée »
  (`editorial-site-pdf-synthesis-2026-12-27.md:201` on #362). That is not supported for validation, since veraPDF
  covers both; reader support was not checked. UA-2 is the default and supports MathML. On demonstrated grounds UA-1
  is dominated, unless evidence on readers appears.
- **Evidence status (step 7):** facts from primary sources and pinned files; no PDF was built or validated (no local
  TeX).
- **Outcome (step 8): Narrowed.** Residual question (the engine and pin are #350's):
  - (a) Untagged PDF now, with the site as the accessible path; a PDF/UA-2 pilot after #350, on a pinned, current TeX
    Live and a template free of incompatible packages.
  - (b) Untagged PDF for good, with the site as the accessible path.
  - (c) A PDF/UA-1 pilot instead of UA-2, kept only if evidence on readers favours it.
- **Against #352:** not relevant.

## Sources not checked, and limits

- ISO standards: ISO/IEC 40500:2025 (its equivalence to WCAG 2.2 is taken from the W3C WAI page only), ISO 14289-1
  (PDF/UA-1), ISO 14289-2 (PDF/UA-2), ISO 32000-1 and ISO 32000-2 (PDF 1.7 and 2.0). iso.org answered with a
  Cloudflare challenge; pdfa.org returned 403. The challenge was not bypassed.
- ETSI EN 301 549 (its 2026 version using WCAG 2.2 is taken from the W3C WAI page only).
- Not run: no PDF was built or validated (no TeX installed locally).
