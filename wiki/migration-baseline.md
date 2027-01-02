<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# K7PL migration baseline audit

**Audit date:** 2026-12-25 (UTC snapshot)  
**Repository:** AntheaLiles/k7pl  
**Baseline branch:** main  
**Baseline commit:** ede6d3654900e3050f554a983d0c9eb54395bb57  
**Git tree:** 65a344e631c497170603d84a25eb0fc80e9cd472  
**Migration plan:** PR #350  
**Audit status:** P0 CLOSED (2026-12-25). Inventory is complete and all baseline verification gates have successful evidence: exact-baseline Full Verification, K compile/examples/KLean export, Verso Blueprint rendering, 40/40 registered TLC profiles, D01/R9, REUSE/security and aggregate CI OK. Full paragraph-level Markdown review belongs to Phase 8, not P0.

This report records observed repository facts and evidence gaps. It does not claim that migration, semantic equivalence, or a complete baseline verification has been achieved.

## 1. Executive findings

1. The baseline tree contains 750 entries: 657 files and 93 directories. It contains 108 Markdown files.
2. The root and nested Lake workspaces still target Lean 4.34.0. Mathlib, CSLib and Verso are pinned to v4.34.0. The repository has four Lake workspaces: root, proofs, spec/formal-chain and tools/paperproof-export.
3. The registered TLA+ inventory is exactly 40 profiles across 16 modules: 18 positive and 22 negative. The tree has 18 TLA modules and 44 CFG files because the 16 registered families coexist with the historical D01 and R9 models and their four configurations.
4. The historical checkpoint records 37/40 on an older source SHA. This has now been superseded by two migration-branch runs, each reporting all 40 registered profiles matched their expected outcomes. Git comparison confirms that no TLA module, TLC configuration, model registry or K source file differs from the baseline commit. The first run's complete evidence artifact contains 116 files and a SHA256 manifest.
5. The scheduled Full Verification on the exact baseline SHA succeeded across seven jobs (Lean implementation, Python tooling, TikZ, Verso, PDF and aggregate verification). The push CI on the exact baseline SHA also succeeded but skipped K semantics and TLC. Migration-branch CI run 51695737083 passed REUSE, security checks, D01/R9 and all 40 TLA profiles. Run 51696095403 completed successfully: K compile/examples/KLean export, Verso Blueprint rendering, D01/R9, all 40 registered profiles, evidence packaging and aggregate CI OK passed.
6. CI currently has two distinct assurance paths: the D01/R9/TLA suite is included in the blocking CI OK aggregate when its impact surface is selected; K compilation, K examples, KLean export and the axiom audit run in a separate Formal semantics workflow which is explicitly not part of CI OK.
7. All 15 SKILL.md files and all 14 custom-agent files put an SPDX HTML comment before their YAML frontmatter. Current Claude Code documentation requires the opening frontmatter delimiter to be the first line. In particular, Claude Code explicitly skips agent files whose opening delimiter is not the first line. The 14 agent definitions are therefore not discoverable as intended; skill metadata is likewise not parsed as intended.
8. The documentation and project-management layer contains overlapping checkpoints, work plans, remediation prompts, roadmaps, question registers, decision registers and research records. This creates a substantial dependency on manually curated history. The desired replacement should make the current project state understandable without reading that chronology.
9. Human-facing navigation relies on opaque identifiers including D01, R0–R9, TLA-01–16, G-numbered gates, H1–H3, Q-LEM/Q-FRM/Q-DOS/Q-METH and VOC identifiers. These may remain as stable machine identifiers, but must not be the only or primary human-readable labels.
10. The GitHub repository metadata reports license NOASSERTION. The in-repository policy is explicit, but the LICENSE.md map and REUSE.toml still refer to the removed docs/ tree and contain Paperproof-specific entries. They need a path-by-path re-audit.
11. Seven pre-existing pull requests remain open in addition to PR #350. There are zero open issues when queried as issues (excluding pull requests).

## 2. Repository inventory

### 2.1 Tree and language counts

| Inventory item | Count |
|---|---:|
| Tree entries | 750 |
| Files | 657 |
| Directories | 93 |
| Markdown files | 108 |
| Lean files | 136 |
| Python files | 90 |
| TypeScript files | 75 |
| TLA+ modules | 18 |
| TLC CFG files | 44 |
| K source files | 14 |
| K7PL example/source files | 21 |
| JSON files | 32 |
| YAML/YML files | 22 |

The counts are derived from the recursive Git tree at the recorded tree SHA. They are inventory counts, not measures of implementation or proof completeness.

### 2.2 Lake workspaces and toolchains

| Workspace | Manifest/toolchain | Observed role |
|---|---|---|
| Repository root | lakefile.lean, lake-manifest.json, lean-toolchain | K7PL implementation, tests, Verso specification and tooling |
| proofs/ | proofs/lakefile.lean, proofs/lake-manifest.json | Domain proofs plus KLean archive and generated KLean interface |
| spec/formal-chain/ | nested Lake workspace | Experimental Verso/formal-chain blueprint |
| tools/paperproof-export/ | nested Lake workspace | Paperproof extraction; scheduled for complete removal |

The root lean-toolchain is leanprover/lean4:v4.34.0. Root requirements pin Mathlib, CSLib and Verso to v4.34.0. The proofs workspace inherits the root package and therefore its toolchain/dependencies. The Paperproof workspace has its own manifest and dependency pin. The spec/formal-chain workspace has a separate manifest and toolchain file. The upstream `leanprover/verso-blueprint` branch `v4.36.0` exists at commit `17844f7c0cc57c454a495a83af6988fe0c30c421` and declares Lean 4.36.0 in its `lean-toolchain`; this workspace can be migrated rather than archived.

The proofs workspace still declares KLeanArchive and K7PL2Lean as default targets. The KLean archive is therefore not merely an unreferenced directory: it remains part of a maintained workspace/build graph.

### 2.3 Source and verification surfaces

- lexicon/: 14 K files across lexemes, syntax and models. This directory is retained by explicit project requirement.
- models/: 18 TLA+ modules, 44 CFG files, expected-counterexample JSON and the TLC-PROFILES.json registry.
- spec/: Verso specification and its Lean modules.
- src/: Lean implementation plus K-related paths.
- proofs/: maintained Lean proof libraries and KLean archive.
- tests/: Lean, Python and K7PL source fixtures.
- tools/: Verso tooling, compliance checks, CI controller, layer checker, Paperproof workspace and B/C/D prototypes.
- scripts/: Python and shell maintenance, CI, evidence, status generation and specification checks.
- .claude/: project instructions, 14 custom agents, 15 skills, six rules and settings.
- .github/: workflows, composite actions, impact/component registry, templates and automation configuration.

## 3. TLA+ inventory and evidence status

The authoritative registry is models/TLC-PROFILES.json.

| Measure | Observed |
|---|---:|
| Registered profiles | 40 |
| Positive profiles | 18 |
| Negative profiles | 22 |
| Distinct registered TLA modules | 16 |
| TLA modules in tree | 18 |
| CFG files in tree | 44 |
| Additional historical model/config files | D01 and R9; four CFG files |

The 16 registered modules cover TLA-01 through TLA-16. TLA-14 and TLA-15 are explicitly described as conditional in the model documentation; TLA-16 is an abstract SPSC protocol and does not establish concrete weak-memory correctness. A registered profile is not evidence that the underlying feature has been normatively adopted or that its model is semantically connected to the language.

### 3.1 Last available complete-suite evidence

models/CHECKPOINT.md records run 41310176908 on source SHA a7a6d631f0c19876b0437276e6cd6e8bec79a3de:

- 37/40 expected outcomes;
- 17/18 positive profiles;
- 20/22 negative profiles;
- the positive TLA-07 capability-lifetime profile failed;
- the negative TLA-07 revocation-restore profile did not produce its expected invariant violation;
- the negative TLA-12 apply-after-revocation profile failed because a successor left a variable unspecified.

The checkpoint says commit a173e227445df7a1a9966d7d443360a41248c36a addressed those three model defects, but that exact source had not yet been validated by TLC. The checkpoint is dated 2026-11-01 and is not evidence for the 2026-12-25 baseline.

The 2026-11-01 checkpoint is historical, not the current baseline. It has been superseded by migration-branch runs 51695737083 and 51696095403, which report all 40 registered profiles matching their expected outcomes, together with D01/R9. The later P1 run 51746951755 also passed the 40-profile suite. This establishes the TLC baseline only; it does not establish a Veil migration.

### 3.2 Model migration constraints

Before selecting Veil as a replacement, each family needs an explicit record of:
- what is normative, proposed, conditional or merely illustrative;
- the initial-state and transition relation;
- fairness assumptions and action parameter scope;
- stuttering and simultaneous-update behaviour;
- finite bounds and symmetry constraints;
- safety and liveness claims;
- the intended negative invariant and an observed counterexample trace;
- the abstraction relation to the corresponding Lean semantics.

A model name or profile label matching a Lean declaration is not correspondence evidence.

## 4. CI/CD baseline and assurance gaps

### 4.1 Observed successful runs

- Baseline main SHA: ede6d3654900e3050f554a983d0c9eb54395bb57.
- Scheduled Full Verification run 51567473822 (2026-12-24) completed successfully with seven jobs: quick checks, Lean implementation, Python tooling tests, TikZ assets, Verso specification, PDF generation and aggregate verification.
- PR #350 CI run 51691382570 (2026-12-25) completed with CI OK success. This was a documentation-only planning change; Lean implementation, D01/R9/TLA checks and Formal semantics were skipped.

These results demonstrate the applicable checks for those runs. They do not establish the TLC suite or K semantic pipeline on the baseline SHA.

### 4.2 Existing gate topology

- ci.yaml defines r9-tlc for D01, R9 and TLA-01..16. It invokes the 40-profile registry-backed runner.
- ci-ok includes r9-tlc in its needs and requires success whenever the TLA impact surface is present. A skipped r9-tlc is accepted only when the TLA impact surface is absent.
- The separate Formal semantics reusable workflow handles K compilation, examples, KLean export and the axiom audit.
- ci.yaml explicitly excludes the Formal semantics workflow from ci-ok. Its failure therefore does not block the aggregate gate.
- verify.yaml still sets PAPERPROOF_WORKSPACE and audits the Paperproof manifest/SBOM. It also retains Paperproof-related comments and environment wiring.

The existing system is not simply “all formal checks are non-blocking”: the TLA suite has a conditional blocking gate, while K semantic checks and the axiom audit are outside that aggregate. The migration must replace this split with one coherent, fail-closed assurance contract.

### 4.3 Branch rules

The GitHub branch endpoint reports main as protected, but the returned protection object says protection is disabled and required status checks have no contexts with enforcement off. This API snapshot is internally inconsistent. Repository settings/rulesets must be inspected by an authorized maintainer before claiming that required checks are enforced at branch level.

## 5. Claude Code integration audit

The tree contains 15 SKILL.md files and 14 custom-agent definitions.

At the baseline commit, all 15 skill files and all 14 custom-agent files placed an SPDX HTML comment before YAML frontmatter. This historical defect was corrected on the migration branch: all 29 files now start with the frontmatter delimiter on line one and carry SPDX metadata as YAML comments inside the frontmatter.

Current Claude Code documentation requires the opening --- to be the first line. At the baseline commit, this defect meant that the 14 custom agents and 15 skill metadata blocks could not be relied upon to load as intended. The migration branch has corrected the file structure and preserved REUSE compliance by placing SPDX comments inside YAML frontmatter. Structural checks and REUSE CI passed; a live Claude Code session is still needed to confirm /agents discovery and skill invocation after reload.

Additional findings:
- .claude/CLAUDE.md hard-codes model names/versions and describes agent/skill orchestration which currently cannot work as intended.
- Several instructions still describe K/KLean, Paperproof and the current multi-pipeline architecture.
- .claude/settings.json installs a SessionStart hook through scripts/claude-session-start.sh; the hook and its assumptions must be checked against the new environment.
- The six rules have no path frontmatter and are therefore unscoped project rules; this is valid but may load more context than necessary.
- writing-rules.md is a general convention document, not a skill. It should remain human-readable and should not be coupled to Claude-specific invocation.

Target direction: keep one short project instruction file, a small set of path-scoped rules, a limited number of task-oriented skills with tested metadata, and only agents whose delegation boundaries materially help. Do not preserve roles merely because they already exist.

## 6. Human-readable identifiers

A repository search for Q0 returned mathematical references to the rational carrier Q≥0, not a confirmed Q0 project identifier. Other opaque identifiers are present and are confirmed, including:

- D01: native-boundary model lineage;
- R0–R9: K7OS research dossiers, with R9 also used for the actor-cancellation model lineage;
- TLA-01 through TLA-16: model families;
- G-numbered open gates and H1–H3 proof obligations;
- Q-LEM, Q-FRM, Q-DOS and Q-METH questionnaire/dossier codes;
- VOC-... identifiers for recorded author decisions;
- PR-02 and other historical work-package identifiers.

The same short code can refer to different conceptual scopes (notably R9). This is a genuine navigation and ambiguity defect.

Required naming policy:
1. Every human-facing heading, table row, file title and navigation link begins with a descriptive name.
2. A stable identifier may follow in parentheses or be stored as metadata for machine traceability.
3. No concept may be introduced or referenced only by an opaque code.
4. Ambiguous reused identifiers must be qualified by namespace and project, or replaced by a unique descriptive key.
5. Existing identifiers and links are mapped during migration; do not silently renumber normative labels or break traceability.

Examples of intended presentation:
- “Actor cancellation and commit race (legacy model R9)”, not “R9”.
- “Native boundary integrity (legacy model D01)”, not “D01”.
- “Capability lifetime and revocation (TLA-07)”, not “TLA-07”.
- “Research dossier: threat model and assurance matrix (R0)”, not “R0”.

## 7. History and project-evolution governance

The repository has several overlapping forms of manually maintained history: root CHECKPOINT.md, models/CHECKPOINT.md, proofs/CHECKPOINT.md, models/REMEDIATION-EXECUTION-PROMPT.md, models/REMEDIATION-ROADMAP-P0-P4.md, models/WORK-PLAN.md, models/TOOLCHAIN-CI.md, wiki/questions.md, wiki/decisions.md, wiki/research.md, wiki/roadmap.md and CHANGELOG.md.

This creates multiple competing “current” states, duplicated chronology and a requirement to understand old work packages before understanding the current project. Some snapshots contain obsolete SHAs, open PR numbers, old results and instructions which have already been superseded.

Target governance model:
- Git commits, tags, merged PRs and releases are the authoritative technical history.
- The current specification is authoritative for normative language claims.
- A concise, current architecture page describes the present design, not the history of how it emerged.
- A generated project-status view reports current facts and current verification evidence.
- A decision record exists only when its rationale is still necessary to understand a current choice or a live alternative. It records the decision in descriptive language and links to the relevant source revision.
- CI artifacts retain detailed, reproducible execution evidence with commit/toolchain/input hashes.
- No manually maintained checkpoint or chronology is required to understand the current state.
- Historical material that has unique scientific or legal value is retained in Git history or in a clearly labelled, non-operative research record. It is not copied into the current project guide.

CHANGELOG.md should be limited to user-facing release notes if releases need it; it must not be the authoritative project diary. The migration must preserve unique scientific results and author decisions before retiring redundant chronology.

## 8. Licences and REUSE

The repository includes license texts for CECILL-2.1, CECILL-C, CC-BY-4.0, CC0-1.0 and Apache-2.0. LICENSE.md states the functional policy:
- project software: CECILL-2.1;
- reusable K7PL libraries: CECILL-C;
- specification/documentation/scientific content: CC-BY-4.0;
- infrastructure/configuration/technical metadata: CC0-1.0;
- third-party works: their actual upstream terms.

Observed inconsistencies and stale map entries:
- GitHub repository metadata reports NOASSERTION rather than one repository-wide SPDX licence.
- LICENSE.md still describes docs/ and files under docs/ although docs/ is absent from the baseline tree.
- REUSE.toml still contains a docs/** annotation.
- LICENSE.md and REUSE.toml still describe tools/paperproof-export.
- LICENSE.md says its map was computed on an earlier commit and directs users to rerun reuse spdx for the current state.
- The licence map itself records historical exceptions and counts that must not be treated as a current file-level audit.

No relicensing should occur during P0. P9 must recompute REUSE from the baseline tree, inspect each exceptional and third-party file, remove stale annotations only after proving the corresponding paths are gone, and preserve the declared policy where ownership permits.

## 9. Open work at the snapshot

### 9.1 Open pull requests

| PR | Scope | Initial disposition for migration |
|---|---|---|
| #335 | Wiki lemma lots and thematic dossiers; five wiki files, including large question/research additions | Preserve author answers, decisions and unique research. Reconcile against current specification and the later thematic method before merge/close. |
| #343 | charset-normalizer update in scripts/requirements-zenodo.txt | Determine whether the dependency and requirements file remain after the pipeline redesign; merge only if still used. |
| #344 | PyYAML update in scripts/requirements-spdx-validator.txt | Same dependency-usage check; verify lock/requirements context before merge. |
| #345 | pytest update in scripts/requirements-ci.txt | Determine which Python tests remain and whether pytest is still required. |
| #346 | certifi update in scripts/requirements-zenodo.txt | Determine whether the Zenodo automation still uses the dependency. |
| #347 | click update in scripts/requirements-spdx-validator.txt | Determine whether the SPDX validator still uses Click. |
| #349 | GitHub Actions updates across six workflow/action files | Review every action against the redesigned workflow, immutable SHA policy and current action interfaces. |
| #350 | This migration plan | Keep as the parent migration PR; add the baseline report and track all migration work here unless a split is justified. |

All seven pre-existing PRs were open at the snapshot. Their current base was main. No PR was merged or closed during this audit. #335 has an older base SHA than the other dependency PRs and needs special rebase/content review.

### 9.2 Open issues

GitHub issue search for open issues (excluding pull requests) returned zero. The repository endpoint's open_issues_count of eight counts the eight open pull requests, not eight standalone issues.

The inventory must be refreshed before the final cutover; this snapshot is not a permanent guarantee.

## 10. Markdown inventory and initial disposition

All 108 Markdown paths from the baseline tree are listed below. The disposition is an initial migration decision, not a claim that every paragraph has received a line-by-line editorial review. The latter remains a P0/P8 task.

| Group | Count | Paths | Initial disposition |
|---|---:|---|---|
| Claude instructions, agents, rules and skills | 37 | .claude/CLAUDE.md; .claude/agents/cii-specialist.md; .claude/agents/consistency-auditor.md; .claude/agents/formal-reviewer.md; .claude/agents/github-governance-specialist.md; .claude/agents/lean-debugger.md; .claude/agents/lean-implementer.md; .claude/agents/quality-reproducibility-specialist.md; .claude/agents/scorecard-specialist.md; .claude/agents/security-assurance-specialist.md; .claude/agents/spec-architect.md; .claude/agents/spec-editor.md; .claude/agents/supply-chain-release-specialist.md; .claude/agents/theorem-prover.md; .claude/agents/verification-specialist.md; .claude/rules/documentation.md; .claude/rules/lean.md; .claude/rules/project.md; .claude/rules/security.md; .claude/rules/specification.md; .claude/rules/verification.md; .claude/skills/engineering/plan/SKILL.md; .claude/skills/engineering/review/SKILL.md; .claude/skills/engineering/verification/SKILL.md; .claude/skills/lean/debug/SKILL.md; .claude/skills/lean/implement/SKILL.md; .claude/skills/lean/prove/SKILL.md; .claude/skills/lean/refactor/SKILL.md; .claude/skills/lean/test/SKILL.md; .claude/skills/research/formal-methods-research/SKILL.md; .claude/skills/research/lean-research/SKILL.md; .claude/skills/spec/audit-theorem/SKILL.md; .claude/skills/spec/edit-spec/SKILL.md; .claude/skills/spec/review-spec/SKILL.md; .claude/skills/spec/trace-spec-code/SKILL.md; .claude/skills/spec/validate-spec/SKILL.md; .claude/skills/writing-rules.md | Rewrite Claude metadata; validate or retire every agent/skill; retain only concise, cross-tool human conventions and project invariants. |
| GitHub contribution/workflow documentation | 2 | .github/PULL_REQUEST_TEMPLATE.md; .github/workflows/README.md | Retain and update after CI redesign. |
| Root and code-of-conduct documentation | 13 | CHANGELOG.md; CHECKPOINT.md; CODE_OF_CONDUCT.md; CODE_OF_CONDUCT/README.md; CODE_OF_CONDUCT/code-of-conduct-incident-record.md; CODE_OF_CONDUCT/code-of-conduct-remediation-record.md; CODE_OF_CONDUCT/code-of-conduct-response-plan.md; CODE_OF_CONDUCT/code-of-conduct.md; CONTRIBUTING.md; DEI.md; LICENSE.md; README.md; SECURITY.md | Keep normative policies and entry points; replace/remove the root checkpoint; reduce changelog to release notes; re-audit licence map; preserve conduct records. |
| Library documentation | 1 | lib/README.md | Retain; align with actual library structure and CeCILL-C scope. |
| Model and model-governance documentation | 12 | models/CHAPTER-COVERAGE.md; models/CHECKPOINT.md; models/FORMAL-ARCHITECTURE.md; models/MODEL-DEPENDENCIES.md; models/OPEN-GATES.md; models/R9-CancelRace-Test-Vector.md; models/README.md; models/REMEDIATION-EXECUTION-PROMPT.md; models/REMEDIATION-ROADMAP-P0-P4.md; models/SPEC-COVERAGE-AUDIT-2026-10-31.md; models/TOOLCHAIN-CI.md; models/WORK-PLAN.md | Keep the model contract/coverage; consolidate dependencies, gates and work plans; retire stale checkpoint and execution prompt after evidence extraction; rename human-facing R9 material descriptively. |
| Proof documentation | 3 | proofs/CHECKPOINT.md; proofs/FORMALIZATION-PLAN.md; proofs/README.md | Retain/update README; merge live proof obligations into the current formalisation plan; retire the checkpoint after unique evidence is moved. |
| Navigation tooling | 1 | scripts/ci/navigation_graph/README.md | Retain/update as an engineering tool document; assess whether the navigation graph remains useful after the new human-readable naming policy. |
| Specification documentation | 2 | spec/CHANGELOG.md; spec/README.md | Retain the specification entry point; decide whether the specification changelog is required or whether Git/release tags suffice. |
| K7OS research portfolio | 17 | theoretical-projects/README.md; theoretical-projects/k7os/K7OS-JOINT-EXPLORATION.md; theoretical-projects/k7os/R0-brief-threat-model-assurance-matrix.md; theoretical-projects/k7os/R0-threat-model-assurance-matrix.md; theoretical-projects/k7os/R1-authority-capabilities-ffi-boundaries.md; theoretical-projects/k7os/R1-brief-authority-capabilities-revocation-FFI.md; theoretical-projects/k7os/R2-brief-safe-compilation-source-to-binary.md; theoretical-projects/k7os/R2-source-to-binary-correctness.md; theoretical-projects/k7os/R3-confidentiality-integrity-non-interference.md; theoretical-projects/k7os/R4-concurrency-protocols-liveness-cancellation.md; theoretical-projects/k7os/R5-memory-borrowing-aliasing-separation-logic.md; theoretical-projects/k7os/R6-grades-budgets-WCET-real-time.md; theoretical-projects/k7os/R7-failures-linear-resources-persistence.md; theoretical-projects/k7os/R8-operating-systems-comparison.md; theoretical-projects/k7os/R9-model-checking-counterexamples-traceability.md; theoretical-projects/k7os/README.md; theoretical-projects/k7os/SPEC-DELTA-REGISTER.md | Preserve research substance and provenance; make descriptive dossier names primary; reconcile duplicated R0/R1/R2 briefs and reports; keep research distinct from normative K7PL commitments. |
| Tool documentation | 4 | tools/ci-controller/README.md; tools/layer-check/README.md; tools/paperproof-export/README.md; tools/prototypes-bcd/README.md | Retain/update CI controller and layer checker; delete Paperproof README with the workspace; retain B/C/D prototype documentation only if prototypes remain in scope. |
| Wiki / current project documentation | 16 | wiki/HOME.md; wiki/STATUS.md; wiki/assurance.md; wiki/bibliography.md; wiki/decisions.md; wiki/layers.md; wiki/method.md; wiki/primitives.md; wiki/publishing.md; wiki/questions.md; wiki/research.md; wiki/roadmap.md; wiki/security.md; wiki/semantics.md; wiki/understanding.md; wiki/vocabulary.md | Retain a small human-readable current guide, assurance view and vocabulary; generate status; consolidate or retire question/research/roadmap/decision chronology after extracting still-active decisions and scientific results. |

The initial dispositions above are not permission to delete content. Every proposed removal must first identify unique claims, author decisions, evidence, external links and dependencies, then transfer or explicitly abandon them.

## 11. P0 completion matrix

| P0 requirement | Status | Evidence / remaining work |
|---|---|---|
| Exact baseline SHA and complete recursive tree | COMPLETE | main SHA and tree SHA recorded above; tree not truncated |
| Counts and source/workspace inventory | COMPLETE | 657 files; workspaces and major source surfaces identified |
| Exact TLA profile registry and positive/negative counts | COMPLETE | 40 profiles, 18 positive, 22 negative, 16 modules |
| Current build/test baseline | COMPLETE FOR P0 | Exact-baseline Full Verification passed (run 51567473822); migration-branch run 51696095403 passed K compile/examples/KLean export, Verso rendering, evidence packaging and aggregate CI OK |
| Current 40-profile TLC baseline | COMPLETE | Two migration-branch runs passed all 40 registered profiles plus D01/R9; model inputs are unchanged from baseline |
| CI topology and required-gate mapping | COMPLETE | ci.yaml, verify.yaml and k7pl-semantics.yaml inspected; current split documented |
| Open PR and issue inventory | COMPLETE FOR SNAPSHOT | 8 open PRs including #350; zero standalone open issues |
| Markdown inventory and initial disposition | COMPLETE | All 108 baseline paths listed and dispositioned; full editorial review is Phase 8, not a P0 gate |
| Claude skill and agent format audit | COMPLETE + CORRECTED | 15 skills and 14 agents repaired on migration branch; REUSE CI passed with SPDX comments inside YAML frontmatter; runtime discovery still needs a live Claude Code session |
| Human-readable identifier defect | CONFIRMED | Multiple opaque identifiers and R9 namespace collision identified |
| History/governance defect | CONFIRMED | Overlapping chronology/checkpoint/roadmap structures identified |
| Licence/REUSE inventory | PARTIAL | REUSE CI passes; full file-by-file policy and third-party licence review remains P9 |

**P0 status: CLOSED (2026-12-25).** The exact-baseline Full Verification passed, and migration-branch run 51696095403 completed the K compile/examples/KLean export, Verso rendering, D01/R9, all 40 registered TLC profiles, evidence packaging and aggregate CI OK. The full paragraph-level Markdown review is correctly deferred to Phase 8; it is not a reason to hold P0 open.

## 12. Required migration-plan changes

The migration plan must now include these additional non-negotiable outcomes:

- Human-readable naming: descriptive names are primary; opaque identifiers are secondary stable references only.
- History independence: remove the requirement to read manual checkpoints, chronology and overlapping roadmaps to understand current project state. Use Git history, tags/releases, current architecture/specification, generated status and evidence artifacts.
- Claude Code modernization: repair or replace all 15 skills and 14 agents; frontmatter must be first line; use current Claude Code schema; move SPDX metadata to a compatible REUSE annotation; test discovery and invocation.
- Documentation governance: one current project entry point, one current architecture view, one generated status view, a small live decision register only where rationale remains necessary, and separate non-operative research records.
- Evidence gate: do not infer a 40/40 model baseline from the old checkpoint or from a successful unrelated Full Verification run.



## 13. Targeted content review findings

The following content-level checks were performed in addition to the tree inventory. They are sufficient to confirm several concrete stale-state and duplication problems, but they do not replace the remaining full review of all 108 Markdown files.

| File | Observed content issue | Initial disposition |
|---|---|---|
| README.md | Describes the experimental K → Lean chain and Paperproof proof-visualisation path, and lists three Apache-2.0 proof-visualisation files. This is inconsistent with the intended migration target. | Rewrite after the target architecture and licensing audit are settled. |
| CONTRIBUTING.md | Directs contributors to Claude-specific writing rules as the shared human/agent authority and requires CHANGELOG edits for every release. | Replace with tool-independent human contribution guidance; make release notes optional and scoped to user-facing changes. |
| wiki/HOME.md | Says live registers remain under docs/ until later closing lots and describes a future generated wiki successor. docs/ is absent from the current tree. | Rewrite as a concise current-state entry point; remove obsolete workflow instructions after their content is dispositioned. |
| wiki/decisions.md | 2,946 lines; begins with draft/pending-validation provenance and consolidates several former registers. Contains repeated architecture decisions, migration decisions, VOC and Q identifiers, and references to prior tracking structures. | Extract only decisions whose rationale remains necessary for the current design; use descriptive headings; let Git preserve chronology. |
| wiki/questions.md | 5,883 lines; a large working questionnaire with Q-LEX/Q-TYP/Q-STR/Q-NUM and other question codes, dated answer lots and downstream obligations. | Preserve author answers and unresolved decisions, but do not require reading the entire questionnaire to understand the current language. Retain only unresolved questions that can still change a current decision; move closed material to Git history or a non-operative research record. |
| wiki/research.md | 2,834 lines; mixes current research problem/hypothesis with dated reading lots, former research arcs and implementation/status tables. | Separate current research claims and open hypotheses from historical reading notes; preserve source provenance for any result still cited. |
| wiki/roadmap.md | 458 lines; contains many action lots, historical card counts and detailed instructions for old tracking systems. | Replace with a short dependency-oriented migration/work roadmap; move task status to PRs/issues or generated views. |
| wiki/assurance.md | 930 lines; contains current proof gaps but also extensive peer-review provenance, old card references and dated cycles. It explicitly says some inventory work has not been regenerated mechanically. | Retain as the assurance case, but separate current proof obligations from review history; generate inventories where possible and keep only current, evidenced statuses. |
| wiki/STATUS.md | Generated for commit 814753839965a11cb6aa0eed2fc8ae1258c390bd, not the current baseline SHA. | Keep generated; update generator/evidence flow so stale status cannot be mistaken for current status. |
| models/README.md | Describes 18 positive and 21 negative profiles, while TLC-PROFILES.json now registers 18 positive and 22 negative. It also reports older 22/39 and 32/39 results. | Update counts from the registry; do not hand-maintain them; link to current evidence rather than old run chronology. |
| models/WORK-PLAN.md | Carries a 2026-11-01 baseline and old 39-profile/37-profile snapshots; includes a detailed remediation snapshot and duplicate gate/coverage references. | Consolidate model semantics and acceptance criteria into the model registry/architecture; retire dated execution chronology after preserving unique unresolved findings. |
| models/OPEN-GATES.md | Eighteen gates have descriptive titles, but G1–G18 are the prominent identifiers. The gates include substantive unresolved semantic choices, especially scheduler fairness, memory ownership, K/TLA/Lean correspondence and prepared-patch lifecycle. | Keep unresolved decisions, but lead with descriptive titles and treat G-numbers as secondary references. Do not silently decide them during migration. |
| models/FORMAL-ARCHITECTURE.md | Contains valuable distinctions between safety, deadlock freedom, local/global progress, starvation, termination and real-time guarantees. | Retain and update as a current architecture contract; replace references to retired tools only after the new division of responsibility is accepted. |
| proofs/README.md | Describes the current KLean archive and build pipeline as active and points to K/Lean/TLA+ as the current evidence architecture. | Rewrite after K removal; preserve the limits of existing proofs and their historical provenance. |
| proofs/FORMALIZATION-PLAN.md | A French proof plan exists outside spec/, despite the current Claude project instruction saying only spec/ is written in French. | Resolve the language policy or update the instruction; retain proof obligations but avoid duplicate status registers. |
| LICENSE.md | The license map explicitly says it was computed on an earlier commit and includes absent docs/ paths and Paperproof entries. | Regenerate from the current tree and REUSE data; retain the policy, replace the stale map. |

### 13.1 History is not the same as scientific provenance

The review confirms that a blanket deletion of history would be scientifically unsafe. In particular, the question and research registers contain author answers, explicit refusals, counterexamples and open semantic decisions. Some of these are needed to understand why the current specification has its present form. The correct objective is not to erase those records but to stop making their chronology a prerequisite for understanding or contributing to the current project.

A migration should preserve:
- current normative claims and their explicit source;
- unresolved semantic decisions and the alternatives that remain live;
- research results that are actually used as evidence;
- author decisions that constrain future changes;
- reproducible counterexamples and proof obligations.

It should stop maintaining:
- multiple competing “current status” checkpoints;
- manually copied counts already derivable from registries;
- long task chronology duplicated by commits and PRs;
- closed question lots as mandatory contributor context;
- historical prompts and work plans that no longer drive an active task.

### 13.2 Naming policy is an architectural documentation requirement

The code identifiers themselves are not necessarily harmful to machines or formal traceability. The defect is using them as the first and sometimes only human navigation label. The documentation and file-naming migration must preserve stable references while making the concept intelligible without knowing the code.

A suitable transition is descriptive primary name + stable legacy identifier in a secondary field, with a generated alias index for old links. The migration should not rename normative labels until their semantic role and external references have been audited.



## 14. Claude Code corrective work on the migration branch

The baseline defect was corrected without moving SPDX declarations into REUSE.toml. All 15 skills and all 14 custom agents now begin with the YAML frontmatter delimiter on line one. Their SPDX copyright/licence tags are YAML comments immediately inside that frontmatter. This preserves Claude Code's frontmatter parser and remains REUSE-compliant: the REUSE job passed on migration-branch CI run 51695737083.

Additional repairs:
- all 29 files were checked for line-one frontmatter, closing delimiter, required name and description metadata, and SPDX licence comment;
- descriptions containing YAML-significant colon-space sequences were quoted as valid YAML strings;
- subagent model settings now use the stable \`opus\` and \`sonnet\` aliases rather than hard-coded model-version identifiers;
- agent instructions no longer mandate creating a parallel \`docs/security/workstreams/\` tree absent from the repository; reports are returned to the orchestrator unless durable documentation is explicitly requested;
- references to the deleted \`scripts/suivi.py\` generator were removed from the spec-validation skill, specification rule and writing rules;
- the project instruction now explicitly says that the Lean/Veil migration is only a draft plan, not the current implementation, and that K/KLean/TLC/Paperproof must not be removed prematurely;
- the documentation language policy was reconciled with existing French proof/research records;
- \`lexicon/README.md\` now documents the experimental K lexical definitions and the requirement to retain them until the migration accounts for their semantics.

The structural checks and REUSE CI are verified. A live Claude Code session has not been available to test the actual \`/agents\` listing and skill invocation after reload; this remains a final runtime confirmation, not a known frontmatter defect.


## 15. P0 verification closeout and Blueprint compatibility correction

P0 is closed on migration branch commit `8dd203d53af5496b4581eacb9febf581688a8095`. Run [51696095403](https://github.com/AntheaLiles/k7pl/actions/runs/51696095403) completed with conclusion `success`; its K compile/examples/KLean export job and Verso Blueprint rendering both passed, as did D01/R9, all 40 registered TLC profiles, formal evidence packaging and aggregate `CI OK`. Baseline Full Verification on exact main SHA is run [51567473822](https://github.com/AntheaLiles/k7pl/actions/runs/51567473822), with all seven jobs passed. The complete Markdown inventory is a P0 deliverable; paragraph-level editorial review remains Phase 8.

The earlier claim that no compatible Blueprint release existed was incorrect. The `leanprover/verso-blueprint` branch `v4.36.0` at commit `17844f7c0cc57c454a495a83af6988fe0c30c421` declares `leanprover/lean4:v4.36.0` in its `lean-toolchain`; its Lake file pins Verso and Verso Slides to `v4.36.0`, and SubVerso to `verso-v4.36.0`. Consequently `spec/formal-chain/` is a maintained workspace to migrate in P1, not an archive candidate on compatibility grounds.


## 16. P1 Lean 4.36 migration — live status (2026-12-25)

The baseline inventory above is immutable historical evidence; the current migration implementation is tracked in PR #350 and wiki/lean-veil-migration.md. The branch has advanced beyond the baseline snapshot:

- Root, proofs and spec/formal-chain toolchains now select Lean 4.36.0. Root Mathlib, CSLib and Verso pins use v4.36.0. The Blueprint workspace is retained and pinned to commit 17844f7c0cc57c454a495a83af6988fe0c30c421.
- Root, proofs and formal-chain Lake manifests were regenerated. The manifest validation and OSV dependency scan passed in CI.
- On commit 6757c7835e1e490e9b5fbc7933d26267920bb955, CI run 51746951755 passed impact analysis, REUSE, security, OSV, Python tooling, implementation Lean build/tests/lint/axiom audits, TikZ, quick checks and all 40 TLA profiles. It failed in the K → Lean and Verso specification jobs because tools/SpecExt/Index.lean used the pre-4.36 single-attribute HTML splice for TraverseState.htmlId; the 4.36 API returns an array of attributes.
- Commit cf4c019876938717828d7e8e174e30b3db65744d updates that call to the array-splice syntax. Runs 51770013601 and 51770013946 were queued at the time of this report update. The correction is not yet validated.

P1 is not closed. In particular, the corrected Verso build, complete K → Lean pipeline, and independent builds/tests of proofs/ and spec/formal-chain/ still require successful evidence. No K, TLC or Paperproof path has been removed.


## 17. P1 live checkpoint — CI run 51770817290 — 2026-12-25

This section supersedes the earlier P1 status in §16. On branch head 586a641faba0304c474b61063f843eaa227a08a8, CI run [51770817290](https://github.com/AntheaLiles/k7pl/actions/runs/51770817290) passed Lean implementation build/tests/lint/axiom audits, K semantics compilation and K → Lean export/build, Verso specification generation, all 40 TLC profiles plus D01/R9, Python, TikZ, quick checks, REUSE and security/OSV checks. The sole failed job is PDF compilation. The uploaded main.log pinpoints main.tex:8 at \\directlua; Verso 4.36 emits a LuaTeX font-fallback directive while the PDF job invokes Tectonic's XeTeX engine. This is a TeX engine mismatch, not a Lean or Verso document-generation failure. Resolve by using a pinned LuaLaTeX toolchain or a fully tested XeTeX-compatible font fallback; do not remove fallback directives without checking glyph coverage. Independent builds/tests of proofs/ and spec/formal-chain/, plus bump-toolchain automation review, remain outstanding. P1 is open; K/TLC/Paperproof have not been removed.


## 18. P1 current checkpoint — 2026-12-25

This section supersedes the earlier live P1 checkpoints in §§16–17. The baseline and P0 evidence above remain historical facts; this section describes the migration branch.

### Implemented

- The three maintained workspaces (root, proofs/ and spec/formal-chain/) target Lean 4.36.0. Root Mathlib, CSLib and Verso pins use v4.36.0; Verso Blueprint is pinned to immutable commit 17844f7c0cc57c454a495a83af6988fe0c30c421.
- All three Lake manifests are regenerated and checked as a dependency graph. The proofs manifest must match the root Git dependency graph; the formal-chain manifest must equal that graph plus the pinned Blueprint dependency graph.
- The Lean bump workflow resolves and validates all three manifests, regenerates three toolchains and two Lakefiles, validates the exact eight-file diff, builds root and proofs, and runs root tests plus the sandboxed root kernel replay. The formal-chain build/render is exercised by PR CI after KLean export and staging.
- PDF and TikZ generation now use LuaLaTeX/TeX Live, with an explicit STIX Two Math availability check. Tectonic is no longer used by active PDF/TikZ jobs.
- OSV scanning now uses the validated union of Git dependencies from root, proofs/ and spec/formal-chain/. The Deno converter has a strict allowlist for the Blueprint-specific packages; the cross-workspace checker verifies the pinned upstream manifest before conversion.
- The root workspace has a sandboxed Lake kernel replay via lake check. The proofs workspace's lake check attempt failed because its root path dependency is outside the Lake sandbox; the sandbox is not disabled as a workaround. The proofs library is built independently. The formal-chain workspace cannot be built from a standalone checkout because it imports KLean-generated modules; its build/render runs in the Formal semantics job after KLean export and staging, with a dedicated formal-chain Mathlib cache. The root check does not replay secondary-workspace modules; the proof axiom audit remains a separate gate.
- lake comparator is not adopted: the repository does not yet have a stable independent challenge/solution artefact boundary.

### Validation findings and remaining gate

The first CI run exposed two distinct constraints. First, Lake's sandbox cannot resolve the proofs workspace's path dependency to the repository root; its secondary lake check was removed rather than weakening the sandbox. Second, the formal-chain build requires KLean-generated modules and therefore cannot run from a standalone checkout; it is built and rendered after KLean export in the Formal semantics job. The root kernel replay remains sandboxed.

The final CI must still validate, on one branch head, the LuaLaTeX PDF/TikZ jobs, root kernel replay, independent proofs build, formal-chain build/render after KLean export, all-workspace OSV conversion and scan, Python/Deno tests, K semantics/KLean export, the 40 registered TLC profiles plus D01/R9, REUSE and aggregate CI OK. Until that run succeeds, P1 remains OPEN.

No K, TLC or Paperproof path has been removed. Paperproof-specific workflow handling remains scheduled for P2.
