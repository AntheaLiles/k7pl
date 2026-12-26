<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# K7PL formal models — TLA+

This is the single repository-root location for TLA+ work in K7PL. It contains model modules, TLC configurations, counterexample vectors, work plans, formal architecture, open semantic gates and toolchain/CI documentation.

The directory is intentionally flat. The repository concerns K7PL throughout, so a `k7pl/` subdirectory would add no useful boundary. Historical K7OS models retain their D01/R9 identifiers and provenance in their filenames and in this index; they do not need a separate project directory. Broader K7OS research reports remain under `theoretical-projects/k7os/`, but executable TLA+ artefacts and their configurations belong here.

## Work programme

| File | Purpose |
|---|---|
| [`WORK-PLAN.md`](WORK-PLAN.md) | Sixteen candidate TLA+ work packages, now accompanied by one module and finite TLC configurations per work package; scope, dependencies, open gates and acceptance criteria remain in this plan. |
| [`CHAPTER-COVERAGE.md`](CHAPTER-COVERAGE.md) | Working chapter map and candidate TLA allocation. |
| [`FORMAL-ARCHITECTURE.md`](FORMAL-ARCHITECTURE.md) | Defines the division between normative Verso, executable K semantics, TLA+, model checkers, Lean and implementation tests; records simulation obligations. |
| [`TOOLCHAIN-CI.md`](TOOLCHAIN-CI.md) | Tool roles and limits, CI tiers and reproducible model-checking evidence. |
| [`OPEN-GATES.md`](OPEN-GATES.md) | Unresolved semantic/methodological decisions; no open question is silently ratified. |
| [`MODEL-DEPENDENCIES.md`](MODEL-DEPENDENCIES.md) | Conceptual interfaces and dependencies between independent model modules; not a composition relation. |
| [`TLC-PROFILES.json`](TLC-PROFILES.json) | Authoritative finite-profile inventory executed by the Deno TLC runner and checked for exact configuration/module coverage. |
| [`SPEC-COVERAGE-AUDIT-2026-10-31.md`](SPEC-COVERAGE-AUDIT-2026-10-31.md) | Historical obligation-level review of the unmerged PR #311 snapshot; not the current specification baseline. |
| [`REMEDIATION-ROADMAP-P0-P4.md`](REMEDIATION-ROADMAP-P0-P4.md) | Consolidated P0–P4 remediation priorities, observed TLC evidence, recommendations and exit criteria. |
| [`REMEDIATION-EXECUTION-PROMPT.md`](REMEDIATION-EXECUTION-PROMPT.md) | Reusable execution prompt for continuing the remediation on the PR branch. |
| [`CHECKPOINT.md`](CHECKPOINT.md) | Current verified state, latest CI evidence and next action for the workstream. |

**Current specification baseline:** `main` at `2fbf609f6f3e67ffe011a3f28fd247526684155a` (reviewed 2026-11-01). The live model-to-specification matrix is `CHAPTER-COVERAGE.md`; theorem status and open assurance obligations remain centralised in [`wiki/assurance.md`](../wiki/assurance.md).

The initial obligation-level report was prepared against PR #311 at `f3b33cd34e1da49a4c8c41ca632c586e66715e70`. PR #311 is still open and unmerged; that report is preserved as a historical snapshot only. It must not be treated as the current normative baseline or as a reason to merge #311 before its lexical work is complete.

The replacement workstream starts from the current `main` baseline above. `wiki/semantics.md` currently carries a path reference to `models/`; when PR #311 eventually replaces that page with its lexicon documentation, that reference and the non-normative model disclaimer must be carried into the successor page.

## Existing model baselines

| Model | Files | Scope and current CI |
|---|---|---|
| D01 — native boundary (historically developed in K7OS research) | `D01NativeBoundary.tla`, `D01-NativeBoundary.cfg`, `D01-NativeBoundary-Unconfined.cfg`, `D01-NativeBoundary-ExpectedCounterexample.json` | Abstract protected-state integrity profiles. Checked by `r9-tlc` in `ci.yaml` as a blocking gate, and redundantly by `d01-tlc` in `k7pl-semantics.yaml` to provide `d01-tlc-evidence` to `k-smoke`. |
| R9 — actor cancellation (historically developed in K7OS research) | `R9ActorCancellation.tla`, `R9ActorCancellation.cfg`, `R9-NaiveCancelClaim.cfg`, `R9-CancelRace-Test-Vector.md` | Bounded cancellation/commit race. Checked by `r9-tlc` in `.github/workflows/ci.yaml`. |
| TLA-01 — asynchronous session network | `TLA01SessionNetwork.tla`, `TLA01-*.cfg`, `TLA01-*-ExpectedCounterexample.json` | Bounded dependency/wait-graph and deadlock model; nominal, external-wait and timeout profiles plus two negative controls. The first end-to-end run exposed a malformed set comprehension; corrected-branch rerun is pending. |
| TLA-02..16 — candidate model suite | `K7PL*.tla`, `TLA02-*.cfg` … `TLA16-*.cfg`, `TLA02-16-ExpectedCounterexamples.json` | Fifteen independently bounded candidate models covering joins, scheduling, lifecycle, cancellation, FFI, capabilities, partial-order execution, grades/budgets, time, non-interference, reactive pipelines, deductive jobs, optional Noise/distribution profiles and abstract SPSC queues. The first run (41305607506) matched 10/18 positive and 12/21 negative outcomes. A second run (41306284770), on the corrected-source head, matched 15/18 positive and 17/21 negative outcomes; seven profiles still failed before their expected verdict in TLA-02, TLA-07 and TLA-12. A further CI run on a later documentation/test head was cancelled; the final branch head still requires a complete run. |

The historical K7OS source files were moved from `theoretical-projects/k7os/models/` into this directory without changing their contents. Existing CI working directories, impact classification, cross-tool source-contract tests and documentation links were updated to point here. The K7OS research reports themselves remain under `theoretical-projects/k7os/`.

## Placement convention

All TLA+ modules, TLC `.cfg` files, model-specific counterexample vectors and TLA+ workstream documents are kept directly in this directory. CI classifies the programme documents as documentation-only changes; changes to executable model files, configurations and model-specific vectors trigger TLC. New work-item models should use stable identifiers in their filenames and module names, with a short nearby document or a section in `WORK-PLAN.md` recording the abstraction, assumptions, bounds, properties, omissions and evidence. No per-project or per-work-item subdirectories are introduced pre-emptively; reconsider only if the actual artefact count makes a flat directory hard to navigate.

## Epistemic and normative status

This directory is non-normative. A model, a TLC result or a work-plan entry does not by itself add a K7PL language rule, prove correspondence with the normative specification, establish implementation conformance or give a real-time guarantee.

Keep these statuses distinct: **specified**, **modelled**, **model-checked**, **proved**, **implemented**, **tested**, **measured** and **related**. A TLC result applies only to the exact module, imported modules, configuration, constants, bounds, tool version, properties and assumptions that were actually checked. The K ↔ TLA+ correspondence remains an open obligation; see [`wiki/semantics.md`](../wiki/semantics.md).


## Candidate model suite and composition boundary

The TLA-02..16 modules deliberately keep their state spaces separate. They use common design vocabulary—mailbox messages and matching, actor/fibre readiness, lifecycle journals, capability ownership, abstract resource units, logical time, level-labelled observations, and publication/consumption protocols—but do not import one another or claim a cross-module refinement. Their documented dependencies are conceptual contracts and proof obligations, not a syntactic import graph.

The `r9-tlc` job runs all 40 registered TLA-01..16 profiles from `TLC-PROFILES.json` (18 expected-positive and 22 expected-negative); the Deno runner rejects an incomplete or duplicate inventory and accumulates failures while retaining one log per profile. Its `tla-model-check-evidence` artifact contains D01, R9 and TLA-01..16 sources/configurations/expectations and per-profile logs. D01 is deliberately checked in two places for different responsibilities: `r9-tlc` in `ci.yaml` is part of the blocking `CI OK` dependency, while `d01-tlc` in `k7pl-semantics.yaml` produces `d01-tlc-evidence` for the `k-smoke` package. The duplicated execution should be removed only when a verified shared-artifact hand-off preserves both roles. This makes cross-model regressions visible in one revision while keeping explicit-state exploration tractable. A future composed system model requires a separately reviewed interface relation; it must not be inferred from running independent modules in the same workflow.

The finite-profile manifest is an execution inventory, not a second specification of model semantics. The move from function-valued TLC constants to operators/domains internalised in modules makes the current instances reproducible but reduces parameterisation: changing actor, message or graph domains now requires a reviewed module edit. Preserve that limitation rather than silently treating these models as generic families.

TLA-14 and TLA-15 are executable conditional profiles, not adopted library or distributed-runtime requirements. TLA-16 models an atomic abstract ring and does not model weak-memory behaviours. Those early 39-profile results are historical and superseded by the current 40-profile registry. On PR #350 source commit `0a3efd5e1be3fc8e0be87d2997e70b60a2bd25ad`, CI run [51937522595](https://github.com/AntheaLiles/k7pl/actions/runs/51937522595) completed the registered D01, R9 and TLA-01..16 model-check jobs successfully, including the 40-profile TLA suite. No current result establishes K/Lean correspondence or changes normative K7PL semantics. Remediation and refinement work is sequenced in [REMEDIATION-ROADMAP-P0-P4.md](REMEDIATION-ROADMAP-P0-P4.md); the missing implementation-refinement work (MMU, IOMMU/DMA, physical-page reclamation, weak memory and additional runtime protocols) is mapped in [CHAPTER-COVERAGE.md](CHAPTER-COVERAGE.md).


## Veil migration pilot

`veil/` is the deliberate exception to the flat TLA+ layout: it contains Lean/Veil translations of selected TLA+ models, not additional TLA+ source modules. The first pilot is `veil/TLA03Scheduler.lean`, a translation of `K7PLScheduler.tla` and its positive/negative TLC profiles.

The pilot is pinned to Veil 2.0 commit
`d7f140a3ceb4e979b7be5f22edca87b5e861e5cc` (whose `lean-toolchain` is Lean 4.36.0). The root, `proofs/` and `spec/formal-chain/` Lake manifests lock the same complete Veil dependency graph. The Veil Lake repositories inspected at their locked revisions declare Apache-2.0. This is not yet a compatibility conclusion for a CeCILL-2.1 project: the CeCILL compatibility clause explicitly names GPL/AGPL/EUPL, while the CeCILL FAQ says that using a library under another licence depends on the licence and the way it is included. P9 must determine whether the Veil packages remain separate external modules under the actual distribution/build model; no blanket Apache-2.0 compatibility is assumed. See the [CeCILL-2.1 text](https://interoperable-europe.ec.europa.eu/licence/cecill-21) and [CeCILL FAQ](https://www.cecill.info/faq.en.html). The `lean-cvc5` wrapper downloads a separate CVC5 1.3.2 native release. CVC5 is under a modified BSD licence. Its upstream `COPYING` identifies GMP (LGPL-3.0) and CaDiCaL (MIT) among the default linked dependencies, while LibPoly is an optional dependency. The inspected native archive nevertheless contains `libpicpoly.a` and `libpicpolyxx.a`; their presence does not establish that either archive is linked into the executable or `libcvc5.a`. Upstream LibPoly is LGPL-3.0-or-later. The inspected native archive contains no explicit LibPoly licence/notice file, so a redistribution review must establish the actual linkage, include the applicable upstream notice, and assess the LGPL static-link/relinking obligations. The release build must also be checked for its `--no-gpl` configuration. The SBOM/licence review must distinguish components present in the archive from components actually linked or shipped.

The root Lakefile forwards Veil's unqualified `veilModelCheckBuild` invocation to the dependency-qualified `veil/veilModelCheckBuild` script; this is required because the model-checker elaborator invokes the root workspace's Lake executable. The dedicated `veil-models` component and `veil-model-check` verification stage are separate from the TLC component; both are triggered by the shared `tla_model_check` surface. The blocking `Veil model checks` job builds only the `Veil.DSL` module (not the optional UPDR synthesizer) and runs:
- the complete finite positive safety profile for two fibres;
- the per-fibre weak-fairness liveness property;
- the negative starvation control, which must reproduce the `NoStall` counterexample.

The evidence job uploads a machine-readable profile manifest, raw logs/counterexample trace, source/configuration hashes, exact Veil/CVC5 wrapper revisions, and hashes of the native CVC5 libraries. A separate blocking root-CI job, registered as the `tla-veil-differential` stage requiring both `tla-model-check` and `veil-model-check`, downloads the TLC and Veil artifacts, checks common run/source/base revisions and exact source/configuration hashes, then compares positive safety/liveness and the expected `NoStall` negative control. State counts are recorded but not required to be numerically equal across distinct encodings; the current Veil CLI does not expose transition counts. This is verdict-level differential evidence, not trace equivalence or bisimulation: raw traces are retained for review, while trace correspondence remains a P6 refinement obligation. The translation is a pilot, not yet a proof of correspondence. TLC remains the migration oracle; the comparison report must record exact source/configuration revisions, assumptions, bounds, properties, fairness, deadlock policy, verdicts and traces. No other TLA family is considered migrated by this pilot.
