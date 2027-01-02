<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Lean ecosystem: the planning notes behind the migration

This directory keeps three notes that fed the migration planned in this pull request: a consolidated plan
of the migration, a matrix of modelling, proof and solving systems against K7PL, and a study of the Lean 4
opportunities with an ecosystem watch. The migration's own records are `wiki/lean-veil-migration.md`,
`wiki/lean4-opportunity-review.md` and `wiki/lean4-coverage-and-watch.md`. The notes are not sources and
decide nothing; they are kept so that a reader can see the texts these pages review.

## Status and provenance

Observed facts.

- The author shared the notes on 31 December 2026, in an archive of notes prepared with a third-party
  assistant. The plan is dated 25 December 2026, the matrix and the study 26 December 2026.
- **The plan is kept byte for byte, without a header.** `wiki/lean4-opportunity-review.md` reviews it as
  « Muse — Plan d'ensemble consolidé K7PL-MUSE.md » and records its SHA-256,
  `c02e9b4ce40adc8517e5c590d0d41c1e87c4881f4b239a56184c24cf16d200bb`, which this copy keeps. Its licence comes
  from the annotation of `theoretical-projects/**` in `REUSE.toml`.
- The matrix and the study carry a header and an English preface, then the note as received.
  `wiki/lean4-coverage-and-watch.md` says it consolidates them without recording a version; the prefaces give
  the SHA-256 of the versions received.
- The reports the notes draw on are not in the archive: the matrix and the study cite « quatre rapports »,
  and the study a survey of 33 community projects. Their claims cannot be traced from the notes.
- Heads read on 31 December 2026: this branch at `85bac3e0`, `main` at `4e4a401e`.

The copyright line of these files follows the repository's convention for authored material; the author
confirms it for texts an assistant prepared (question L-P1).

## Records

| Record | Original title | Words | Role |
|---|---|---|---|
| [consolidated-migration-plan-2026-12-25.md](consolidated-migration-plan-2026-12-25.md) | « K7PL : plan d'ensemble consolidé » | 5,355 | Target architecture, survey of the ecosystem, phases 3 to 10 with exit gates, a risk register, a pacing rule |
| [systems-matrix-2026-12-26.md](systems-matrix-2026-12-26.md) | « K7PL contre les systèmes de modélisation, démonstration et résolution : matrice et évaluation » | 6,304 | Five rating matrices, about sixty systems evaluated, licence findings |
| [lean-opportunities-and-watch-2026-12-26.md](lean-opportunities-and-watch-2026-12-26.md) | « Opportunités Lean 4 par ligne de besoin, compatibilité PR #350 et veille écosystème » | 3,051 | Six corrections, opportunities by line of need, versions and roadmaps, a design for an automated watch |

## What this branch did with them

Most of the plan's phase checklist restates `wiki/lean-veil-migration.md`, committed earlier (`2d366901`,
25 December 2026). What the plan adds is the ecosystem survey, positions per phase, caveats on Veil and CI, and
the rules on risks and pacing. The opportunity review adopts part of it and corrects the rest; the coverage
page paraphrases the matrix and the study.

Not kept anywhere on this branch, observed by searching the tree at `85bac3e0`:

- the plan's position on variable binding (locally nameless by default, de Bruijn or nominal), its
  half-budget reduction rule, its concrete triggers for out-of-scope work, and four rows of its risk register;
- the matrix's cell values, its evaluation of about sixty systems (among them Lambdapi, Metamath, Redex,
  Alloy, Mace4, Why3, nuXmv, CADP, FDR4, UPPAAL, Quint, Civl, SPARK, Carcara), and its licence findings;
- the study's reasoning on per-use native axioms since Lean 4.29.0, its list of dead traps (deprecated
  floats in Mathlib, polyrith and the Sage server shut down, the `unusedHavesSuffices` linter), its pinned
  versions and its timeline of roadmaps.

## Repository facts rechecked

| Claim of the notes | Where checked at `85bac3e0` | Result |
|---|---|---|
| 40 profiles, 16 families, 18 positive and 22 negative | `models/TLC-PROFILES.json` | Confirmed |
| 49 term constructors (13 and 36) | `tests/term-constructor-inventory.json` | Differs: 50 productions, 13 values and 37 computations |
| Lean 4.36.0 in the three workspaces | the three `lean-toolchain` files | Confirmed |
| Neither Veil nor Plausible in the Lean code | `git grep -l "import Veil"`; `lake-manifest.json` | Superseded for Veil (18 model files import it); Plausible is a transitive entry, not imported |
| No `native_decide`, no `debug.skipKernelTC` | `git grep` over `*.lean` | Confirmed |
| Veil has no tag and is seven weeks old | `wiki/lean4-opportunity-review.md` | Differs: a tag `v4.36.0` exists; the branch pins the later commit `d7f140a3`, and the decision record that would justify it is still to write |
| The solver is trusted by default | Veil `Base.lean:150-151`; `models/veil/*.lean` | Confirmed: `veil.smt.trust` defaults to true |
| Veil covers one profile | `models/veil/`; `f33cf131` | Superseded: all 16 families, D01 and R9 have a Veil file; `wiki/lean-veil-migration.md` still says one |
| Equal state counts as the translation criterion | `wiki/lean-veil-migration.md` | Differs: state counts are recorded, not required to match |
| The formal semantics workflow is not blocking | `.github/workflows/ci.yaml:379` | Superseded: `ci-ok` needs it |
| `lake check --paranoid` with five or six checkers | the toolchain's `bin/`; `.github/workflows/verify.yaml` | Both counts hold, depending on whether the kernel is counted; nanoda is left out of the replay since 31 December 2026, by the author's decision |
| The OSV job on Lean dependencies is structurally empty | `tools/ci-controller/src/lake_to_osv.ts:9-13` | Differs: Lake dependencies are scanned as Git commits |
| The lean-smt fork lags at 4.35.0 | `lake-manifest.json`; the fork's `lean-toolchain` | Differs: the locked fork declares 4.36.0 |
| Loom is a pattern, not a dependency | `lake-manifest.json` | Differs: Loom and lean-auto come in through Veil |
| Transducers arrive only in CSLib 4.37.1 | CSLib at the pin | Differs: present at the 4.36.0 pin |
| 105 components | the matrix's own ranges | Differs: 103 listed |
| Zenodo never ran end to end; the specification's release has no PDF | the Zenodo workflow's runs; the releases | Confirmed (0 runs; `spec-v0.0.0-alpha.1` has no asset); not recorded on this branch |

Not rechecked: the upstream state of Veil's issues, the lean-action defaults, the licences of external
systems, and the roadmaps the study quotes.

## Stale or contradicted points

1. On this branch, `wiki/lean-veil-migration.md` narrows phases 3 and 4 to the K corpus (`62d9c5e1`,
   26 December 2026), while section 6 of `wiki/lean4-coverage-and-watch.md` and section 7 of
   `wiki/lean4-opportunity-review.md` still carry the broad scope taken from the plan. The PolyFun and
   Iris-Lean pilots are attached to a phase that no longer holds them.
2. `wiki/lean4-coverage-and-watch.md` says Loom is not a dependency and Plausible is not among the root
   workspace's dependencies; the lock graph has both, transitively.
3. The notes disagree with each other on the Veil tag and on the number of productions; the study is the
   later and the more accurate on both.

## Questions for the author

None is answered here. The status column says how this branch records each question: **D** decided in the
wiki of this branch, not attributed to the author; **D-auth** decided by the author; **P** partly recorded;
**O** recorded as open; **—** absent.

| Id | Question | Options in the notes | Status |
|---|---|---|---|
| ARB-01 | The final role of TLC if the Veil pilots fail | TLC kept durably / a Lean-native alternative | D |
| ARB-02 | When TLC is retired | when Veil's soundness issues close with regression tests, never by calendar | P |
| ARB-03 | Criteria, written beforehand, to continue with Veil after the pilots | verdict parity, divergences explained, CI time and memory, porting effort | — |
| ARB-04 | Equal state counts as the translation criterion | criterion / diagnostic | D (diagnostic) |
| ARB-05 | Veil's pin | the tag `v4.36.0` / the commit `d7f140a3` | O |
| ARB-06 | The route for effects | PolyFun / CSLib's free monad with Mathlib's M-types | O |
| ARB-07 | Non-uniform inductives, coinductive data, copatterns | restrict the fragment / encode, with the cost written | O |
| ARB-08 | The representation of variable binding | locally nameless / de Bruijn / nominal | — |
| ARB-09 | Keep the contract of two independent readers | keep / drop | P |
| ARB-10 | The scope of the frontend and the semantics inside the migration | the full parser-elaborator and semantics / the K corpus only | P, inconsistent (point 1 above) |
| ARB-11 | Triggers for work out of scope (compiler, language server, playground) | the plan's values / other | P |
| ARB-12 | A reduction rule when a gate overruns half its budget | adopt / no | — |
| ARB-13 | The role of K | a complete executable semantics / retired after the gates | D (retired) |
| ARB-14 | External oracles outside Lean (mCRL2, Redex, Alloy, Mace4, Spin) | which, if any | O |
| ARB-15 | The route for solvers and certificates | cvc5 certificates, Z3, Why3, lean-smt, crush, hammers | O |
| ARB-16 | The lean-smt fork in Veil's chain | probably moot: the fork declares 4.36.0 | — |
| ARB-17 | The form of the axiom audit | exact sets / an allowlist, given per-use native axioms | P |
| ARB-18 | The exit of nanoda and lean4lean from the replay | named exit | D-auth (nanoda left out on 31 December 2026, lean4lean kept) |
| ARB-19 | The policy and cadence of toolchain bumps | a quarterly discipline / on a named trigger | P |
| ARB-20 | Starting the ecosystem watch | a registry and one manual cycle first, automation after | P |
| ARB-21 | Other candidate adoptions (Iris-Lean, Specimen, LSpec, Qq, verso-blueprint, Langlib, Lambdapi) | one by one | O |
| ARB-22 | The route for shared channels and multiparty sessions | binary sessions with context checks through external tools / other | O |
| ARB-23 | Gaps at the level of the specification (property logic and fairness, dense time, Perceus, distributive laws, scoped effects) | questions for the dossiers, not for `spec/` now | O |
| ARB-24 | Exclusions and confirmations on licence grounds | system by system | P |
| ARB-25 | Documentation tooling (Verso on the aligned tag, doc-gen4 measured first, generated normative tables) | adopt / amend | P |
| ARB-26 | The 103 components listed against the 105 announced | needs the absent reports | O |
| ARB-27 | Does the cutover require the first complete run of the Zenodo flow? | yes / no | P |
| L-P1 | Keep these records, and confirm the copyright line for texts an assistant prepared | keep / keep the study only | — |
| L-P2 | Correct the stale points 1 and 2 in the wiki of this branch | yes / no | — |

## Remaining actions

- HUMAN ACTION REQUIRED: L-P1 and L-P2; ratify or reopen ARB-01, ARB-04 and ARB-13, which the wiki records
  as decided without attributing them to the author.
- FUTURE: none of the matrix's licence statements or ratings enters the wiki as a fact without a primary
  source at a revision, or « to establish » under the citation rule recorded in #356.
