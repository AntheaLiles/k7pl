<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Complete migration plan: Lean 4.36, Veil, and K7PL verification

**Tracking.** The [PR checklist](https://github.com/AntheaLiles/k7pl/pull/350) records current progress and supersedes dated checkpoints below. P0–P2 are closed. P3–P10 remain open. The scope of P3 and P4 is the maintained K corpus. General K7PL implementation work is outside this migration.

[Run 51997844450](https://github.com/AntheaLiles/k7pl/actions/runs/51997844450) exercised the first two Lean/Veil models with SMT trust disabled. The [44-profile comparison](#same-run-evidence-for-44-profiles) covers the 16 registered families and D01/R9. Finite exploration alone establishes neither SMT proof reconstruction nor refinement.

**Target branch:** main  
**Migration branch:** plan/lean-4.36-veil-migration  
**Baseline commit:** ede6d3654900e3050f554a983d0c9eb54395bb57  
**Scope:** the complete repository, its open pull requests and issues, documentation, licences, CI/CD, formal models, release and publication processes.

## Consolidated Lean coverage and ecosystem surveillance

The detailed need-by-need coverage matrix, Lean tool roles, adoption gates and automatic-watch design are maintained in [wiki/lean4-coverage-and-watch.md](lean4-coverage-and-watch.md). It distinguishes expressibility, formalisation, automation, independent checking and refinement; it also records the unresolved 103/105 inventory discrepancy and the 50-production versus 49-C3-rule distinction. This document is a decision-support matrix, not a normative amendment.

## 1. Goal and completion contract

Migrate K7PL to a single, coherent Lean-centred formal development, using Lean 4.36.0 as the target toolchain and Veil 2.x as the primary transition-system verification environment. Replace the active K Framework and TLC responsibilities only after their K7PL-relevant capabilities have been reimplemented and their results have been related to the new canonical definitions.

This is a repository-wide migration, not a dependency bump. It includes source code, specifications, proofs, parsers, executable semantics, tests, models, CI/CD, release automation, security and supply-chain controls, project documentation, licensing metadata, open PRs and issues.

The migration is complete only when all acceptance conditions below are evidenced on the same final commit:

- Lean 4.36.0 is the sole supported project toolchain for maintained Lean workspaces.
- Lean replaces the maintained K readers, partial classifiers, lexeme rewrites and operational model.
- The active K compiler/runtime/export pipeline and KLean-generated proof path have been removed after differential and refinement evidence has been accepted.
- Veil checks all maintained transition-system families and all 40 registered profiles, including the 18 expected-positive and 22 expected-negative cases, with expected verdicts and recorded evidence.
- The new Lean semantics, Veil abstractions, normative Verso specification and executable implementation are connected by explicit, proved or otherwise independently justified conformance/refinement relations.
- The lexicon/ directory remains in the repository as a maintained lexical and language-reference area; it is not deleted or silently replaced.
- Paperproof and the entire Paperproof-specific extraction workspace, dependency, generated data, visualisation path, scripts, tests, CI wiring and documentation have been removed. No Paperproof reference remains except an explicitly retained historical record where deletion would destroy provenance; any such record must be clearly marked obsolete and non-operative.
- Every project-management Markdown file has been reviewed; affected files are updated, superseded files are removed only after their information and links are migrated, and the documentation graph has no broken internal links.
- REUSE/SPDX licensing reflects the repository policy: project software under CeCILL 2.1 (CECILL-2.1), reusable K7PL libraries under CeCILL-C (CECILL-C), normative specification and documentation under CC-BY-4.0, infrastructure/configuration under CC0-1.0, and third-party material under its actual upstream licence. No third-party licence is overwritten or relicensed.
- All CI/CD workflows, scripts, controllers, impact classification, release pipelines and scheduled automation have been reviewed and redesigned around the new assurance model. Required formal verification is blocking; no formal-semantics check may silently remain advisory or outside the required status gate.
- All currently open PRs and issues have an explicit disposition and are either integrated, superseded/closed with rationale, or deliberately retained with a documented dependency and owner. No open item is ignored.
- The final clean checkout can reproduce the required builds, tests, proofs, model checks, documentation and release evidence from pinned inputs.

## 2. Architectural decisions and boundaries

### 2.1 Canonical responsibilities

| Concern | Canonical mechanism | Required boundary |
|---|---|---|
| Normative language commitments | Verso specification under spec/ | Defines claims and obligations; does not become an alternative executable semantics |
| Lexical reference and source corpus | lexicon/ | Retained; reviewed as source/reference material and migration oracle |
| Layered syntax | Lean tree and stream readers with diagnostic locations | No hidden dependency on K runtime |
| Lexeme classifier | Lean partial function on the experimental fragment | Normative correspondence must be explicit |
| Operational semantics | Lean relations and executable successor/evaluator functions | One canonical transition definition; executable and relational forms proved coherent |
| General mathematical proofs | Lean kernel, Mathlib and CSLib | Axiom policy, proof provenance and dependency pins audited |
| Finite protocol/state-space verification | Veil 2.x (Lace/Lasso/Lentil/UPDR as applicable) | Models are abstractions; their relation to Lean semantics must be stated and justified |
| Generative and differential testing | Lean tests, Plausible and independent reference fixtures | Testing is not presented as proof |
| Documentation and publication | Verso | No Paperproof extraction dependency |

Do not reimplement all of K Framework or Matching Logic. Reimplement the capabilities actually used by K7PL and document the boundary. If a future requirement genuinely needs general symbolic rewriting or Matching Logic, open a separate design decision rather than smuggling in a partial clone.

### 2.2 Semantics contract

Define a canonical state type, labelled transition relation, executable successor enumeration and evaluator. Prove or test, as appropriate, that executable successors agree with the relational semantics. The minimum formal obligations are:

- parser soundness and completeness against the accepted grammar;
- agreement of independent readers where two-reader validation is required;
- preservation of source positions and diagnostic categories;
- well-formed groups and ordered refusal traversal;
- preservation of defined and undefined classifier cases;
- transition soundness and completeness for the executable successor function;
- preservation of untouched configuration cells;
- determinism/nondeterminism claims, evaluation strategy and evaluation contexts made explicit;
- the invariants declared by each registered model;
- correspondence between concrete Lean semantics and each Veil abstraction;
- preservation of the relevant safety/liveness properties under abstraction, including stuttering and fairness assumptions.

Do not assert bisimulation by default. Choose forward simulation, backward simulation, stuttering simulation, refinement map or bisimulation according to the actual abstraction and property class.

### 2.3 Veil/TLA+ semantic safeguards

The translation must explicitly preserve:

- initial-state sets and nondeterministic choices;
- simultaneous TLA+ next-state updates (capture old-state values before sequential Lean assignments);
- [][Next]_vars stuttering behaviour;
- weak fairness versus strong fairness, including action parameterisation and quantifier scope;
- action enabledness and fairness assumptions;
- finite domains, constants, bounds, symmetry/state constraints and deadlock policy;
- safety invariants and temporal/liveness formulas;
- expected negative traces, not merely non-zero process exit codes;
- the distinction between bounded symbolic traces, exhaustive finite-state exploration and unbounded deductive proofs.

Veil's support for weak/strong fairness and temporal checks is a promising fit, not a waiver of per-model translation validation.

## 3. Repository-wide work plan

### Phase 0 — Baseline, inventory and governance freeze

- [x] Record the exact base commit, default branch, branch protection/ruleset response and active workflows. **Caveat:** the GitHub API reports main as protected while the returned protection object says enforcement is disabled and no required contexts are configured; maintainer-side ruleset verification remains necessary.
- [x] Run and archive the baseline root Lean build/tests/lint, proof workspace build, Verso checks/render, REUSE, security checks, K compile/smoke/export, and every TLC profile. Baseline Full Verification passed (run 51567473822); migration-branch run 51696095403 passed the K compile/examples/KLean export job, Verso rendering, all 40 registered TLC profiles, D01/R9, REUSE/security and aggregate CI OK.
- [x] Resolve the historical 37/40 discrepancy: two migration-branch runs report 40/40 expected outcomes, with D01/R9 checks passing. Model inputs are unchanged from baseline; see the linked baseline report and Actions evidence.
- [x] Inventory all Lake workspaces and manifests: root, proofs/, spec/formal-chain/, Paperproof workspace (for deletion), and any generated or nested workspace.
- [x] Inventory source/model/test surfaces from the recursive baseline tree; exact tree SHA and per-extension counts are recorded in the baseline report.
- [x] Inventory and disposition all 108 baseline Markdown files by document role. Full editorial review is Phase 8.
- [x] Record the licence policy, REUSE configuration, stale annotations, third-party scope and GitHub NOASSERTION metadata; complete file-level reconciliation remains Phase 9.
- [x] Record the active workflow topology, impact surfaces, formal-semantics split, security/REUSE gates and scheduled verification. Detailed redesign/ownership assignment remains Phase 7.
- [x] Define the evidence contract in models/MIGRATION-BASELINE.md and preserve TLC logs, toolchain identity, per-profile outcomes and SHA256 manifest in the Actions artifact. Formal evidence schema refinements remain part of the CI redesign.
- [x] Preserve the semantic/model baseline: comparison against the baseline SHA shows no changes to K source, Lean source, TLA modules, TLC configurations or model registry.

**Exit gate — SATISFIED (2026-12-25):** reproducible baseline and complete inventories exist; the K semantic/export path and all registered TLC profiles have successful evidence. The 108-file Markdown inventory is complete; paragraph-level editorial review is Phase 8, not a P0 blocker. Claude Code runtime discovery after reload remains a separate operational confirmation, not a P0 migration blocker.

### Phase 1 — Lean 4.36.0 toolchain migration

- [x] Update root lean-toolchain and root lakefile.lean dependencies to compatible v4.36.0 revisions for Lean, Mathlib, CSLib and Verso. Root CI confirms the toolchain and dependency graph are loadable.
- [x] Review and extend `scripts/bump-lean.sh` and `.github/workflows/bump-lean.yaml`: the three maintained workspaces (root, `proofs/`, `spec/formal-chain/`) move together; all three Lake manifests are regenerated in the secretless build job, checked against the root + immutable Blueprint dependency graphs, and copied into the PR only after validation. The Paperproof-specific branch and extractor have both been retired in P2.
- [x] Regenerate root `lake-manifest.json` from Lake resolution; the root manifest validator and OSV conversion/scan pass. The root lockfile pins Mathlib, CSLib and Verso to their v4.36.0 revisions.
- [x] Set `proofs/lean-toolchain` to Lean 4.36.0 and regenerate its Lake manifest against the root dependency baseline. Execute the independent `K7PLProofs` build on the validated source commit `c708ecf` (run 51815265946). The workspace has no separate Lake test driver; its theorem modules are compiled, and the proof axiom audit remains a distinct gate. Lake's sandbox cannot access the root path dependency outside the proofs workspace, so no lake check is run here. The root workspace's separate sandboxed check does not replay these proof modules; their independent build and the separate proof axiom audit are the applicable gates. The sandbox is not disabled. Generated KLean output and the historical archive remain explicit targets of the K export pipeline.
- [x] Set `spec/formal-chain/lean-toolchain` to Lean 4.36.0, pin `leanprover/verso-blueprint` to immutable commit `17844f7c0cc57c454a495a83af6988fe0c30c421` (the upstream `v4.36.0` branch), and regenerate its Lake manifest. Keep this workspace; do not archive it on the basis of the earlier, incorrect compatibility assumption. Validate the formal-chain build/render through the Formal semantics job after KLean export and staging (run 51815265946). A standalone lake build from checkout fails because those generated modules are absent; no placeholder modules or unsandboxed workaround are used. The root workspace's lake check does not replay these modules.
- [x] Adapt the Verso extension to the Lean 4.36 docstring API change: update the HTML attribute splice in `tools/SpecExt/Index.lean` to consume the new array-valued `htmlId` result.
- [x] Add and run compatibility tests for JSON duplicate-key rejection (including escaped duplicate keys), bytewise String ordering, Unicode normalization and UTF-8 scalar representation. The root implementation/test CI job passes these tests.
- [x] Pass the full Lean verification gates on the validated source commit: root build/tests/lint/axiom audits, the independent proofs build, the formal-chain build/render after KLean export in the Formal semantics job, and sandboxed `lake check` kernel replay of the root workspace. Lake's sandbox cannot safely access the secondary workspaces' path dependencies outside their respective workspace roots; those builds remain independent, and the sandbox is not disabled to force the check. The PDF/TikZ path now uses LuaLaTeX/TeX Live, with an explicit STIX Two Math presence check; Tectonic has been removed from active CI.
- [x] Evaluate Lake's built-in `lake check` and `lake comparator`: adopt sandboxed `lake check` for root-workspace kernel replay; do not disable its sandbox for secondary workspaces with external path dependencies. Defer `lake comparator` because the repository does not yet have a separate, stable challenge/solution workspace and theorem-statement contract; it would not currently compare independent artefacts. Revisit when that architecture exists.
- [x] Pin the complete toolchain and dependency graph for the three maintained workspaces; record the Blueprint upstream commit and validate the cross-workspace dependency union.
- [x] Update toolchain documentation, root `CHANGELOG.md`, CI setup actions, TeX build instructions and dependency-update automation.

**Exit gate — SATISFIED on source commit `c708ecf275737ce22152911df91c433c1eb197be`:** root Lean build/tests/lint/axiom audits, independent `proofs/` build, formal-chain compile/render after KLean export, root sandboxed kernel replay, all 40 TLC profiles plus D01/R9, Python, TikZ, REUSE, OSV/security and PDF LuaLaTeX compilation passed. Aggregate `CI OK` passed in [run 51815265946](https://github.com/AntheaLiles/k7pl/actions/runs/51815265946). The PDF regression was fixed by making the table-header font declaration paragraph-safe. This closes P1's implementation gate; subsequent P2 commits require their own full CI validation.

### Phase 2 — Remove Paperproof dead-end completely

- [x] Confirm the removal boundary: preserve `proofs/` and `tools/ci-controller/src/build_proofs.ts`; neither is the Paperproof extractor.
- [x] Delete `tools/paperproof-export/`, its Lake files, lockfile, toolchain and README.
- [x] Delete `scripts/ci/build_proof_visualizations.py`, its tests and the Paperproof-specific bump/extraction helpers.
- [x] Remove the proof-visualisation Verso extension, its imports and its generated-data build step. No generated JSON observation/fixture was tracked.
- [x] Remove Paperproof-specific imports, directives, manifests and rendering paths from `spec/`.
- [x] Remove Paperproof workspace handling from bump/version scripts, workflows, SBOM/OSV adapters, manifest validators and their Python/Deno tests.
- [x] Simplify SBOM evidence to the root SPDX document; OSV dependency coverage still unions root, `proofs/` and `spec/formal-chain/` manifests.
- [x] Remove Paperproof-specific REUSE annotations and the now-unused Apache-2.0 licence text; REUSE CI validates the remaining tree.
- [x] Update README, CHANGELOG, wiki, workflow documentation, roadmap and licence history. No remaining active tool README or project skill/rule referred to Paperproof.
- [x] Search the maintained source, scripts, workflows, tests, manifests and documentation for active Paperproof references. Remaining mentions are explicitly historical (changelogs, licence provenance and this migration record); no tracked generated observations or obsolete workspace paths remain.
- [x] Retain only explicitly historical provenance; mark it non-operative and distinguish it from the maintained `proofs/` workspace.

**Exit gate — SATISFIED (2026-12-25):** no active build, dependency, script, CI, licence or documentation path relies on Paperproof; no misleading proof-visualisation claim remains. Full CI [51822372152](https://github.com/AntheaLiles/k7pl/actions/runs/51822372152) passed on commit `e141d20e4fcb857faaaba59e1d3243b0390c90d1`, including aggregate `CI OK`, REUSE, OSV, all maintained Lean workspaces, kernel replay, K→Lean export, Verso/PDF and the registered model checks.

**P3 preflight — source inventory (2026-12-25; design work, not implementation evidence):**

- `lexicon/` currently contains 15 tracked files: a K composition file, four small executable lexeme definitions, eight syntax/reader modules, one native-boundary model and its README.
- The syntax modules define a *layered-text reader* and refusal diagnostics (token classes, nesting grammar, crossing refusals, delimiter recovery, line tracking, comments and multiline/unterminated strings). This is not equivalent to a complete parser for the normative K7PL core language.
- The 50 normative productions include 49 C3 cases and a C2 fixed-point case. See [the inventory](../lexicon/INVENTORY.md) for the distinction. This count does not define the K migration gate.

### Phase 3 — Migrate the existing K syntax readers to Lean

**Scope correction (2026-12-26):** P3 migrates the K Framework syntax/reader definitions that already exist under `lexicon/syntax/`. It does not implement a general K7PL parser, the complete normative language grammar, the 50-constructor core AST, macro expansion, or a new frontend architecture. Preserve the existing `lexicon/` directory hierarchy and all source files; do not rename, move, split or replace its `syntax/`, `lexemes/` or `models/` structure.

Source-to-Lean correspondence:

| Existing K source | Required Lean responsibility | Current evidence |
|---|---|---|
| `lexicon/syntax/layers.k` | Three delimiter classes, recursive layer grammar and admitted nesting relation | Initial relation and recursive reader in `src/K7pl/Frontend/LayeredText.lean` |
| `lexicon/syntax/crossings.k` | Three forbidden nested-layer cases and their stable refusal codes | `nestingCode`, tree diagnostics and stream diagnostics in `LayeredText.lean` |
| `lexicon/syntax/reader.k` | Top-level expression forest and distinct Train token class | Generic node forest and atom classes exist; complete K grammar equivalence remains unverified |
| `lexicon/syntax/tokens.k` | Symbol, Train, Number, String, comment, semicolon and source-boundary rules | Initial tree token pass and lexical classifiers in `LayeredText.lean` |
| `lexicon/syntax/stream.k` | Independent sequential scanner, including disabled-opening markers | Independent `tokenizeStream` exists |
| `lexicon/syntax/balance.k` | Stack-based delimiter recovery, source lines and DLM refusals | `readStream` and `consumeClose` exist |
| `lexicon/syntax/refusals.k` | Recursive layer-refusal traversal and diagnostic order | Tree-reader refusal collection exists |
| `lexicon/syntax/codes.k` | Stable refusal identifiers and French messages | `DiagnosticCode.code` and `DiagnosticCode.message` exist |

- [x] Preserve the original `lexicon/` hierarchy and retain the K source files as migration references.
- [x] Record the file-by-file source inventory and initial correspondence in `lexicon/INVENTORY.md`.
- [x] Implement the initial Lean tree scanner/parser, source positions, nested-group representation and layer-refusal relation in the existing `K7pl.Frontend.LayeredText` module.
- [x] Implement a separate sequential token pass and stack-based delimiter diagnostics in that same module.
- [x] Add representative Lean regression cases for nesting, strings, comments, numeric tokens, glyph trains, disabled groups, source positions and delimiter recovery.
- [x] Record the [eight-file reader audit](../lexicon/INVENTORY.md#p3-rule-audit), including lexical boundaries, diagnostic order and differences in token representation.
- [x] Compare the frozen K corpus against Lean for acceptance, refusal order, sites and messages in the [K job](https://github.com/AntheaLiles/k7pl/actions/runs/52974097849/job/164017444600) at `dcd78272`.
- [x] Add file-driven differential tests that invoke the K reference readers and the Lean readers on the same corpus. Keep K as the oracle until this comparison is accepted.
- [x] Generate 108 balanced nesting cases in the Lean regression suite.
- [x] Preserve the executable escape rule and DLM-004 text for comparison. Their normative status remains open.
- [x] Keep `Surface.lean`, the 50-constructor normative AST inventory and any broader K7PL grammar/elaboration work outside this phase's acceptance gate. Do not expand them as part of this K Framework migration.

**Review pending.** Check the extended lexical probes and the two stack orders on the revision under review. The corpus comparison covers the observations listed in the inventory.

**Exit gate:** every maintained K syntax rule and fixture in `lexicon/syntax/` has a reviewed Lean counterpart or an explicit disposition; differential tests establish agreement on the frozen corpus, including negative inputs and diagnostics. The original `lexicon/` structure remains unchanged.

### Phase 4 — Migrate the existing K lexeme semantics to Lean

**Scope correction (2026-12-26):** P4 migrates the executable K definitions in `lexicon/lexemes/`, not the complete K7PL runtime or every normative feature in the specification. Do not introduce a new runtime architecture or expand into unrelated effects, actors, capabilities, resources or concurrency unless a maintained K definition actually requires them.

Source-to-Lean correspondence:

| Existing K source | Required Lean responsibility | Current evidence |
|---|---|---|
| `lexicon/lexemes/literals.k` | Literal syntax, values and the deliberately partial `typeOf` classifier | Integer/Boolean subset exists in `src/K7pl/Runtime/ExperimentalSubset.lean`; exact coverage must be checked |
| `lexicon/lexemes/add.k` | Prefix addition production, strictness, rewrite and partial type rule | Addition exists in the experimental subset |
| `lexicon/lexemes/lt.k` | Prefix less-than production, strictness, rewrite and partial type rule | Less-than exists in the experimental subset |
| `lexicon/lexemes/select.k` | Conditional production, condition-only strictness, branch rewrite and partial type rule | Conditional selection exists in the experimental subset |
| `lexicon/lexicon.k` | Composition of the four executable lexeme modules and the K configuration | Still the K reference composition; no K retirement before differential acceptance |

- [x] Implement an explicitly bounded Lean fragment for integer/Boolean literals, addition, less-than and conditional selection.
- [x] Define relational small-step and executable successor/evaluation forms for that fragment, with the current correspondence theorems recorded in the source.
- [x] Record the [four-lexeme production audit](../lexicon/INVENTORY.md#p4-production-audit), including strict contexts, rewrites and the partial classifier.
- [x] Run the frozen examples and negative cases against K and Lean in the [K job](https://github.com/AntheaLiles/k7pl/actions/runs/52974097849/job/164017444600) at `dcd78272`.
- [x] Prove both directions of `successor_iff` for the left-first relation and finite observation preservation in `strictSteps_evaluate`.
- [ ] Review the signed arithmetic probes and the different residuals allowed by K strictness. Keep claims about backend bounds limited to verified behaviour.
- [x] Preserve the condition-only strictness of `select`; test that the unchosen branch is not evaluated.
- [x] Verify the partial nature of `typeOf`: do not present the prototype classifier as the normative K7PL typing judgment.
- [ ] Keep `lexicon/lexicon.k` and K execution available until the full lexeme corpus and all active consumers have passed the replacement gate.
- [x] Track `lexicon/models/native-boundary.k` separately as a K operational model to be handled with the model migration/refinement work; do not conflate it with the syntax reader or four lexeme modules.

**Exit gate:** the Lean definitions reproduce the behaviour actually specified by the four K lexeme modules on the frozen corpus, with relational/executable agreement and explicit limits. Only then may their K execution/export consumers be retired.

### Phase 5 — Veil integration and complete model migration

- [x] Select Veil 2.0 commit `d7f140a3ceb4e979b7be5f22edca87b5e861e5cc`; its pinned `lean-toolchain` is Lean 4.36.0. The root, proofs and formal-chain Lake manifests now carry the locked dependency graph on the work branch. The native CVC5/Clang prerequisites and SBOM boundary are documented; the lockfile validation still awaits CI.
- [ ] Establish reproducible local and CI commands for explicit-state checks, temporal checks, symbolic bounded checks, invariant synthesis and Lean proof integration.
- [ ] Create a K7PL model wrapper/convention for state types, actions, invariants, temporal properties, fairness, finite parameters, bounds and expected counterexamples.
- [x] Implement the four pilots, twelve further families, D01 and R9 in [models/veil](../models/veil/).
- [x] Reproduce the 40 registered and four historical verdicts from one pair of CI evidence bundles and inspect the witness differences below.
- [ ] Validate weak/strong fairness translation, action quantification, stuttering and simultaneous-update semantics on dedicated regression models.
- [ ] Port all 16 TLA model families and all 40 registered profiles, retaining 18 positive and 22 negative expectations.
- [ ] Migrate historical D01 and R9 models/profiles or explicitly retire them with a documented rationale and preserved evidence; do not silently drop their coverage.
- [ ] Preserve finite constants, bounds, symmetry, state constraints, deadlock checks and all imported modules.
- [ ] For each positive profile, require the expected property to hold and the model checker to complete.
- [ ] For each negative profile, require the exact expected property violation and a trace satisfying a trace-schema validator.
- [ ] Compare TLC and Veil verdicts and, where meaningful, reachable-state/transition counts on equivalent encodings. Investigate every divergence.
- [ ] Store machine-readable evidence per model/profile: source SHA, tool version, parameters, properties, fairness assumptions, bounds, result, state/transition counts, trace and artifact hashes.
- [ ] Keep TLC as a temporary migration oracle until all profiles and temporal assumptions pass review; then remove TLC downloads, Java setup and TLC-only scripts from active CI.
- [ ] Do not add Apalache/TLAPS or another checker by default; introduce only for a documented uncovered obligation.

**Exit gate:** every maintained model/profile has a reviewed Veil implementation and expected result; the complete positive/negative matrix is green; TLC divergence register is empty or explicitly dispositioned.

#### Same-run evidence for 44 profiles

[Run 52974097849](https://github.com/AntheaLiles/k7pl/actions/runs/52974097849),
attempt 1, checked source `dcd78272e392f2916be710b5c0205da639b24406` on
merge `ec439eae88fca6ee898121ab177105424ca95fff`. The report records
`cc2898ac` as the event base. The checkout log names `4e4a401e` as the
merge target. The two revisions differ in workflow files and generated
status only. The comparison checks the model inputs against the checkout.

| Archive | SHA-256 of the GitHub Actions ZIP |
|---|---|
| [TLC](https://github.com/AntheaLiles/k7pl/actions/runs/52974097849/artifacts/18334125357) | `f1ec32966686616371a1994ade9bda5ca7465635997673f8d8b0b93fceef0e9a` |
| [Veil](https://github.com/AntheaLiles/k7pl/actions/runs/52974097849/artifacts/18333238372) | `3895a747e1de0eef816a1165547412b28faf00ad6791cc46bd2804e792db8c22` |
| [Comparison](https://github.com/AntheaLiles/k7pl/actions/runs/52974097849/artifacts/18334413066) | `b5303082794472a58d41365d2eef40dfc3aa010d9557f7e63d845fb917d3fd26` |

With the TLC and Veil archives unpacked into separate directories, pass the
four values from the report's `run` object as `GITHUB_RUN_ID`, `K7PL_HEAD_SHA`,
`GITHUB_SHA` and `K7PL_BASE_SHA` respectively. From the repository root run

```sh
deno run --allow-read --allow-write=out \
  --allow-env=GITHUB_RUN_ID,K7PL_HEAD_SHA,K7PL_BASE_SHA,GITHUB_SHA \
  tools/ci-controller/src/model_evidence.ts compare tlc veil out
sha256sum out/comparison.json
```

The local replay with Deno 2.9.10 reproduced the archived JSON byte for byte
(`b7e30e14d4935d81924ec239ede503915440c925c11fc5685555ca2fa830944e`).
It rechecked the archived logs, input hashes, configuration mappings, outcomes
and witnesses. It did not rerun either model checker.

All 18 registered positive profiles and both historical positives agree on
distinct safety states. TLA-03 and TLA-15 reached 9 and 11 respectively,
with 12 product states each in the separate Veil temporal searches. The 22
registered controls and both historical controls violated the expected named
invariant. The trace validators check each tool's actions and projected
fields independently. The following differences matter when reading the logs.

| Control | Observed paths and disposition for this run |
|---|---|
| TLA-01 circular wait | TLC blocks A, B, C and Veil blocks B, A, C. Both form the same three-actor wait cycle. |
| TLA-06 stale alias | TLC returns from the foreign call and Veil fails the call. Both phases enable revocation, then acknowledgement and the forbidden write. |
| TLA-07 stale access and restore | TLC destroys the slot and Veil revokes capability A directly. Both put A in the revoked set. The slot and stale-generation fields differ. Only the expected violations agree. |
| TLA-09 budget overdraw | TLC uses Lin, Aff, UnrA and Veil uses UnrB, UnrB, Aff. Both spend three units against a budget of two without exceeding a grade. |
| TLA-16 overwrite | TLC publishes messages 1, 2, 3 and Veil publishes 3, 1, 2. Both overwrite unread slot 0 on the third publish. |

TLC's generated-state totals and Veil's temporal product sizes measure
different quantities. There is no paired transition count. The comparison
does not establish transition correspondence, general fairness preservation,
SMT proof reconstruction or family acceptance. Retain both oracles.

### Phase 6 — Refinement, conformance and proof assurance

- [ ] Define abstraction/refinement maps between Lean configurations and each Veil model state.
- [ ] State the simulation relation and whether it is forward, backward, stuttering, refinement-map based or bisimulation.
- [ ] Prove initial-state correspondence and transition preservation for each model family.
- [ ] Prove property preservation for the safety/liveness classes actually claimed; explicitly account for fairness and stuttering.
- [ ] Link normative Verso clauses, Lean definitions/theorems, Veil models/properties, runtime tests and evidence records through stable identifiers.
- [ ] Audit axioms, sorry, admit, unsafe declarations, native escapes and trusted external solvers. Make trusted boundaries explicit.
- [ ] Use lake check and lake comparator for suitable theorem/solution modules; add independent theorem-statement comparison tests.
- [ ] Keep finite-state evidence distinct from unbounded theorem claims and from concrete runtime conformance.
- [ ] Produce a final assurance case: claim, argument, evidence, assumptions, defeaters and residual limitations.

**Exit gate:** no maintained Veil property is presented as a property of the concrete language/runtime without an explicit, reviewed relation to canonical Lean semantics.

### Phase 7 — CI/CD redesign

- [ ] Replace the current split K/TLC semantics workflow with a Lean/Veil verification workflow.
- [ ] Make formal semantics and required model verification blocking checks aggregated by the required CI OK status. Remove the current design in which the formal-semantics workflow can fail without blocking CI OK.
- [ ] Redesign impact analysis around the new components: parser/AST, semantics/runtime, proofs, Veil models, spec/docs, dependencies, licences, CI and release.
- [ ] Treat unknown paths, changed toolchain/manifests, changes to verification harnesses, changed model registries and changes to assurance links conservatively (full verification).
- [ ] Separate fast PR feedback from mandatory merge gates and scheduled exhaustive verification; scheduled runs supplement, never replace, required PR checks.
- [ ] Define required jobs: policy/preflight; format/lint; Lean build; unit/property/differential tests; proof/axiom audit; Veil safety/liveness; refinement/conformance; documentation/spec build; REUSE/licence; dependency/SBOM/vulnerability; actionlint/zizmor/gitleaks; release/package verification.
- [ ] Make job dependencies and outputs explicit; eliminate dead jobs, duplicated classifiers, non-blocking shadow logic and status checks that can be skipped while reporting success.
- [ ] Pin third-party Actions by immutable commit SHA; update action versions only with provenance and compatibility tests.
- [ ] Pin Lean, Lake manifests, Veil, SMT solver, Java (only while TLC is retained), Deno/Python and external build tools.
- [ ] Remove Java/TLC setup after TLC retirement; remove Paperproof-specific workspaces from manifest/SBOM/OSV handling.
- [ ] Rework cache keys and cache trust boundaries for the unified Lean 4.36/Veil environment.
- [ ] Produce signed/attested verification evidence and release provenance where supported.
- [ ] Test workflow routing on representative path changes and event types; test cancellation, concurrency, permissions, fork PR behaviour and manual dispatch.
- [ ] Keep permissions least-privilege, persist-credentials disabled where not required, and avoid exposing secrets to untrusted PR code.
- [ ] Redesign release, Pages, Zenodo and scheduled toolchain-update flows to consume only the new canonical evidence.

**Exit gate:** every required check is reliably invoked and blocks merge on failure; workflow impact routing is tested; release artefacts are tied to the exact verified commit.

### Phase 8 — Project documentation and management files

- [ ] Review every Markdown file in the baseline tree (108 at baseline) and every new Markdown file introduced during migration.
- [ ] Update root README and onboarding instructions to describe Lean/Veil architecture and remove active K/TLC/Paperproof instructions.
- [ ] Update wiki/HOME.md, understanding.md, layers.md, research.md, semantics.md, assurance.md, security.md, method.md, roadmap.md, STATUS.md, decisions.md, primitives.md, vocabulary.md, publishing.md and other affected wiki pages.
- [ ] Rewrite models/README.md, TOOLCHAIN-CI.md, FORMAL-ARCHITECTURE.md, MODEL-DEPENDENCIES.md, CHAPTER-COVERAGE.md, OPEN-GATES.md, WORK-PLAN.md, REMEDIATION-ROADMAP-P0-P4.md, CHECKPOINT.md and model audit reports to reflect Veil and Lean as the maintained target.
- [ ] Rewrite proofs/README.md, CHECKPOINT.md and FORMALIZATION-PLAN.md to distinguish canonical semantics, general proofs, finite model checking and refinement.
- [ ] Update .github/workflows/README.md, CONTRIBUTING.md, SECURITY.md, CHANGELOG.md, LICENSE.md, skills, agent instructions and engineering rules.
- [ ] Update every tools/scripts README and API description affected by removed K/TLC/Paperproof code.
- [ ] Audit theoretical-project documents and research records; preserve historical claims with dates/status rather than silently rewriting past decisions.
- [ ] Update generated status/coverage pages from machine-readable registries; never hand-edit generated facts.
- [ ] Remove obsolete plans, duplicate checkpoints, superseded prompts and stale roadmaps only after extracting unresolved actions and provenance into the authoritative plan/decision log.
- [ ] Run Markdown link checking and a repository-wide search for obsolete tool names, old versions, paths and contradictory architecture statements.
- [ ] Ensure the documentation identifies what is proved, model-checked, tested, assumed and still open.

**Exit gate:** every Markdown file has a recorded disposition; current docs describe the same architecture as code and CI; stale active instructions and broken links are absent.

### Phase 9 — Licensing, SBOM and third-party compliance

- [ ] Apply the policy in LICENSE.md consistently: software CECILL-2.1; reusable K7PL libraries CECILL-C; specification/docs CC-BY-4.0; infrastructure/configuration CC0-1.0.
- [ ] Review each file by function, not extension. Scripts and generators are software; project plans and research content are documentation; workflow/config metadata is infrastructure.
- [ ] Audit src/, tests/, tools/, scripts/, proofs/, lexicon/, spec/, models/, wiki/, .github/, .claude/, generated artefacts and all manifests.
- [ ] Keep lib/ under CeCILL-C when it is reusable K7PL library material; decide whether any newly extracted semantic/parser library belongs there.
- [ ] Remove obsolete Paperproof-specific REUSE annotations and SBOM records.
- [ ] Preserve actual upstream licences for Lean, Mathlib, CSLib, Veil, SMT solvers, GitHub Actions and all third-party dependencies. Do not apply project licences to third-party source.
- [ ] Review the existing Apache-2.0 files and either retain them with a justified upstream/compatibility basis or remove/relicense only when the project actually owns the relevant rights.
- [ ] Re-run REUSE lint, SPDX validation, SBOM generation, dependency allow-list checks and licence compatibility review.
- [ ] Regenerate the licence map in LICENSE.md from the actual tree and verify that the policy and inventory agree.
- [ ] Check that the chosen CeCILL variant is compatible with every distributed dependency and release artefact; record any exception before publication.

**Exit gate:** REUSE passes, all files have a valid licence assignment, third-party notices are accurate, and the SBOM describes the actual shipped toolchain.

### Phase 10 — Open PRs/issues, release and final cutover

- [ ] Review all open PRs/issues at migration start and refresh the list before cutover.
- [ ] Rebase/evaluate each open PR against the migration branch; integrate its intent if still valid, or close it with a specific supersession rationale.
- [ ] Resolve dependency-update PRs after the new workflows and dependency manifests are stable; do not merge updates that are superseded by the toolchain redesign.
- [ ] Preserve and integrate the semantic decisions and research records carried by the open documentation PR.
- [ ] Close all remaining migration-blocking issues/PRs or record an explicit, accepted exception with owner and rationale.
- [ ] Update CHANGELOG, version metadata, citation metadata, Zenodo file list, release notes and publication workflows.
- [ ] Run the full clean-room verification matrix on the exact candidate release commit.
- [ ] Verify Pages/PDF/Zenodo publication from the final source and confirm generated artefacts identify the correct commit.
- [ ] Remove obsolete K, KLean, TLC and Paperproof dependencies and CI paths only after their replacement gates have passed.
- [ ] Publish a final migration report with changed architecture, removed components, evidence links, known limitations and residual risks.

**Exit gate:** no unresolved open PR/issue is silently stranded; all required checks pass on the release commit; the old toolchain is removed from active maintenance.

## 4. Open GitHub work at planning baseline

The GitHub API returned no open issues at the planning snapshot. Seven open pull requests were found. Re-query before each disposition because this list is a snapshot, not a permanent inventory.

| PR | Current subject | Required disposition |
|---|---|---|
| [#335](https://github.com/AntheaLiles/k7pl/pull/335) | Wiki lemma lots and thematic dossiers | Review and preserve the decision/research content in the canonical documentation; rebase against documentation redesign; merge if still valid, otherwise close only after migration of all unique content. |
| [#343](https://github.com/AntheaLiles/k7pl/pull/343) | charset-normalizer update | Re-evaluate against the redesigned Python/CI dependency set; merge if still used and tests pass, otherwise close as superseded. |
| [#344](https://github.com/AntheaLiles/k7pl/pull/344) | PyYAML update | Re-evaluate against the redesigned CI dependency set; merge if still used and tests pass, otherwise close as superseded. |
| [#345](https://github.com/AntheaLiles/k7pl/pull/345) | pytest update | Re-evaluate against the retained test harness; merge if still used and tests pass, otherwise close as superseded. |
| [#346](https://github.com/AntheaLiles/k7pl/pull/346) | certifi update | Re-evaluate against the retained Zenodo/publication tooling; merge if still used and tests pass, otherwise close as superseded. |
| [#347](https://github.com/AntheaLiles/k7pl/pull/347) | click update | Re-evaluate against the retained SPDX/publication tooling; merge if still used and tests pass, otherwise close as superseded. |
| [#349](https://github.com/AntheaLiles/k7pl/pull/349) | GitHub Actions updates | Evaluate each action update against the redesigned workflows; retain immutable SHA pins and update provenance. Merge only the relevant updates after CI/security validation. |

No existing PR is to be merged or closed merely because this plan exists. Preserve author intent, review comments and dependency-update provenance.

## 5. CI/CD target topology

The desired logical pipeline is:

1. **Preflight and policy:** event validation, permissions, branch/ref checks, toolchain/manifest consistency, registry validation, changed-path classification.
2. **Fast quality:** formatting, lint, shell/Deno/Python checks, unit tests, parser/property tests.
3. **Lean assurance:** complete maintained workspace build, theorem comparator, kernel replay/check, axiom/trust-boundary audit.
4. **Semantic assurance:** executable-vs-relational semantics agreement, differential fixtures, parser agreement, runtime regression tests.
5. **Veil assurance:** all required model families/profiles affected by the change; full matrix on semantic/toolchain/model registry changes and scheduled full runs.
6. **Refinement assurance:** Lean-to-Veil abstraction checks, property preservation and evidence schema validation.
7. **Specification/documentation:** Verso checks, HTML/PDF build, link integrity and generated status consistency.
8. **Compliance/security:** REUSE, SPDX, SBOM, dependency allow-list, vulnerability scan, secret scan, actionlint and zizmor.
9. **Release assurance:** exact commit verification, reproducible artefacts, attestations/provenance, Pages and Zenodo publication.

A required aggregate gate must depend on every mandatory category. A skipped mandatory job, missing evidence artifact or classifier uncertainty must fail closed rather than yield success.

## 6. Required migration evidence

Every completed phase must link to evidence that includes:

- source commit and exact file set;
- Lean/Lake/Mathlib/CSLib/Veil and solver versions;
- dependency manifests and action SHAs;
- commands and environment prerequisites;
- model/profile identifiers, finite bounds and fairness assumptions;
- expected and actual verdicts;
- state/transition counts where applicable;
- counterexample traces for negative cases;
- Lean theorem names and axiom/trust audit;
- refinement relation and proof status;
- CI run URL and artifact hashes;
- known limitations and reviewer disposition.

A green build alone is not evidence that the K/TLA+/Lean semantic correspondence is correct.

## 7. Final acceptance checklist

- [ ] All phases 0–10 have evidence-backed completion.
- [ ] Lean 4.36.0 is the maintained project toolchain.
- [ ] lexicon/ remains and its status is documented.
- [ ] K Framework and KLean active paths are removed only after replacement acceptance.
- [ ] All 16 TLA model families and 40 profiles are migrated and validated; D01/R9 are dispositioned.
- [ ] Veil safety, liveness, weak/strong fairness, stuttering and negative traces are validated.
- [ ] Lean semantics ↔ Veil models ↔ specification/runtime refinement is explicit and reviewed.
- [ ] Paperproof is fully removed from active code, dependencies, CI, docs and metadata.
- [ ] Every project Markdown file is reviewed and obsolete files are removed safely.
- [ ] CeCILL/CC-BY/CC0/third-party licensing and REUSE/SBOM are consistent.
- [ ] CI/CD is redesigned, fail-closed and all required verification blocks merge.
- [ ] All open PRs and issues have a documented final disposition.
- [ ] Release, documentation publication and evidence provenance are reproducible.

## 8. Non-goals and safeguards

- Do not claim general K Framework equivalence.
- Do not claim bounded model checking proves unbounded behaviour.
- Do not infer semantic equivalence from matching state counts alone.
- Do not delete lexicon/.
- Do not retain Paperproof because of sunk cost; remove the complete dead-end path.
- Do not silently drop old models, counterexamples, project decisions or open PR content.
- Do not relicense third-party code or dependencies under CeCILL.
- Do not make formal verification advisory while describing it as a merge requirement.
- Do not remove historical evidence before its unique information has been migrated and its provenance recorded.


## Historical checkpoints

The remaining entries preserve earlier proposals, test results and decisions at their recorded revisions. Broad parser and runtime proposals have been superseded by the P3/P4 boundaries above. Commands referring to retired scripts describe their historical revisions.

## P0 audit addendum — 2026-12-25

The reproducible baseline inventory is recorded in [wiki/migration-baseline.md](migration-baseline.md). P0 is **PARTIAL**, not complete: the repository tree and workspaces, 40-profile registry, CI topology, open PR/issues, Claude metadata defects, identifier policy, history-governance problems and initial 108-file Markdown dispositions have been captured. The exact baseline SHA has no current 40-profile TLC result; the last complete result recorded in the repository is 37/40 on an older SHA, with three later model corrections explicitly unvalidated. The full paragraph-level Markdown review and a fresh current-SHA model run remain open.

Additional migration acceptance criteria:
- Human-facing references use descriptive names first; opaque codes remain secondary stable identifiers only. Resolve namespace collisions such as R9.
- Current project understanding must not depend on manually curated chronology or multiple checkpoint/roadmap files. Git history, tags/releases, the normative specification, a concise current architecture view, generated status and reproducible evidence become the authoritative sources.
- Repair or replace all 15 Claude skills and 14 custom agents. Their YAML frontmatter currently follows an SPDX HTML comment and is not at line one; current Claude Code requires frontmatter at the first line and skips malformed agent files. Move licensing metadata to REUSE.toml or another compatible mechanism, validate the current schema and test actual discovery.
- Consolidate the project documentation into a small current-state surface; preserve unique research, decisions and evidence before retiring duplicate history.


### Additional P0 findings from targeted Markdown review

The content review confirms that wiki/questions.md (5,883 lines), wiki/decisions.md (2,946), wiki/research.md (2,834) and wiki/roadmap.md (458) carry substantial dated process history and duplicate status/decision structures. wiki/HOME.md still points to a docs/ register which is absent. wiki/STATUS.md is generated for an older commit. models/README.md reports 18 positive and 21 negative profiles while the current registry has 18 positive and 22 negative. models/WORK-PLAN.md and several checkpoints still report November 2026 evidence. LICENSE.md and REUSE.toml retain absent docs/ paths and Paperproof entries.

The history redesign must preserve the active scientific content and author decisions; it must not delete question/research history wholesale. The goal is to make the current specification, current architecture, live open decisions, generated status and reproducible evidence sufficient to understand the project. Git history and releases retain chronology. See the expanded content review in wiki/migration-baseline.md §13.


**P0 closeout status:** inventory and 40-profile model baseline are complete. The only outstanding execution result is the K compile/examples/KLean export job in CI run 51696095403; do not mark the entire P0 exit gate closed until that job reports. The full Markdown editorial review belongs to Phase 8 and does not block P0. Claude Code frontmatter and REUSE corrections are recorded in the baseline report §14.


## P0 verification closeout and Blueprint compatibility correction — 2026-12-25

P0 is closed on migration branch commit `8dd203d53af5496b4581eacb9febf581688a8095` with the following evidence:

- Baseline Full Verification on exact `main` baseline SHA `ede6d3654900e3050f554a983d0c9eb54395bb57`: run [51567473822](https://github.com/AntheaLiles/k7pl/actions/runs/51567473822), all seven jobs passed.
- Migration-branch run [51696095403](https://github.com/AntheaLiles/k7pl/actions/runs/51696095403) completed successfully. The K compile/examples, K7OS native-boundary model, layer grammar checks, KORE-to-KLean export, KLean-generated Lean build and axiom audit passed; Verso Blueprint rendering and TLC evidence packaging passed; the 40 registered profiles and D01/R9 passed; aggregate `CI OK` passed.
- The 108-file Markdown inventory is complete. Paragraph-level editorial review remains Phase 8 by design.
- The Claude Code frontmatter/REUSE structural repair is complete; live `/agents` discovery and skill invocation after reload remain an explicit runtime check, not a P0 baseline gate.

**Blueprint compatibility correction:** `leanprover/verso-blueprint` branch `v4.36.0` exists at commit `17844f7c0cc57c454a495a83af6988fe0c30c421`. Its `lean-toolchain` is `leanprover/lean4:v4.36.0`; its `lakefile.lean` pins `verso` and `verso-slides` to `v4.36.0` and `subverso` to `verso-v4.36.0`. Therefore `spec/formal-chain/` is migratable to Lean 4.36.0 and must be retained/migrated in P1, not archived for an alleged absence of a compatible Blueprint release.


**P1 implementation checkpoint — 2026-12-25**

- Root, proofs and formal-chain toolchain files now select Lean 4.36.0. Root Mathlib, CSLib and Verso dependencies are pinned to their v4.36.0 revisions. The Blueprint dependency is pinned to commit 17844f7c0cc57c454a495a83af6988fe0c30c421.
- Root, proofs and formal-chain Lake manifests have been regenerated. The manifest validator and OSV preparation/scan passed on the current predecessor commit.
- The root implementation/test job passed: source build, tests, lint, scoped SBOM audit and axiom audits. The compatibility tests for JSON duplicate keys and Lean String behaviour are included in this job.
- CI run [51746951755](https://github.com/AntheaLiles/k7pl/actions/runs/51746951755), on 6757c7835e1e490e9b5fbc7933d26267920bb955, failed in two downstream jobs. Both failures reduce to tools/SpecExt/Index.lean:90: Lean 4.36's TraverseState.htmlId returns an array of HTML attributes, but the extension used the old single-attribute splice. The K → Lean job also fails because it builds this same extension; it is not evidence of a separate K semantics regression. All 40 registered TLC profiles, D01/R9, security, REUSE, OSV, Python and quick checks passed on that predecessor commit.
- Commit [cf4c019](https://github.com/AntheaLiles/k7pl/commit/cf4c019876938717828d7e8e174e30b3db65744d) changes the splice to the array form {...(st.htmlId id)}, matching the v4.36 Verso extension convention. CI runs [51770013601](https://github.com/AntheaLiles/k7pl/actions/runs/51770013601) and [51770013946](https://github.com/AntheaLiles/k7pl/actions/runs/51770013946) were queued when this checkpoint was written; this source correction is not yet validated.

**P1 remains open.** Do not mark the Verso extension migration or full-workspace build gate complete until the new CI run succeeds. The proofs/ and spec/formal-chain/ workspaces still need explicit independent build/test evidence. No K, TLC or Paperproof path has been removed.


## P1 live checkpoint — CI run 51770817290 — 2026-12-25

This section supersedes the earlier P1 checkpoint below and any older P0 addendum above that still says P0 is partial. P0 remains closed on the evidence in the P0 verification closeout section.

**Current branch head:** 586a641faba0304c474b61063f843eaa227a08a8. The CI run [51770817290](https://github.com/AntheaLiles/k7pl/actions/runs/51770817290) completed with failure, but the failure is isolated to the PDF publication/build job; it is not a Lean 4.36 source compilation failure.

Successful jobs on this exact head:
- Lean implementation build, tests, lint and axiom audits;
- K semantics compilation, examples, KORE/KLean export and generated Lean build;
- Verso specification generation/rendering;
- all 40 registered TLC profiles and D01/R9;
- Python tooling, TikZ assets, quick checks, REUSE, actionlint, zizmor, gitleaks, OSV dependency preparation and scan, and aggregate input validation.

The sole failing job is [PDF de la spécification](https://github.com/AntheaLiles/k7pl/actions/runs/51770817290). Its uploaded main.log artifact shows main.tex:8: Undefined control sequence at \\directlua, generated by Verso 4.36's TeX preamble (luaotfload.add_fallback). The PDF job invokes Tectonic 0.15.0, whose XeTeX engine does not implement LuaTeX's \\directlua primitive. This is a PDF toolchain/engine incompatibility introduced by the updated Verso TeX template; it is not evidence that the Lean or Verso source build failed. Do not paper over this by deleting the font fallback lines without validating glyph coverage. The PDF path must either move to a pinned LuaLaTeX environment or adopt a tested XeTeX-compatible font fallback strategy, with reproducible package/font inputs.

**Remaining P1 gates:**
1. Resolve the Verso 4.36 TeX engine mismatch and obtain a successful PDF build on the same head.
2. Add/execute explicit independent build-and-test jobs for proofs/ and spec/formal-chain/; updating their toolchains/manifests alone is not proof of workspace buildability.
3. Review scripts/bump-lean.sh and .github/workflows/bump-lean.yaml for all maintained workspaces and lockfile consistency.
4. Re-run the complete aggregate CI after these changes and close P1 only when all required jobs pass on one commit.

The Lean 4.36 root build, Verso HTML generation and K → Lean pipeline are now validated on this head. P1 remains open because the PDF job and the two independent workspace gates remain unresolved. No K, TLC or Paperproof path has been removed.


## P3/P4 implementation checkpoint — 2026-12-25

This checkpoint supersedes the earlier statements that P3 implementation had not started. It does **not** close either phase.

### P3: layered-text reader implemented as a first slice

The branch adds `src/K7pl/Frontend/LayeredText.lean` and registers `FrontendTest` in the root `lake test` suite. The first implementation provides:

- distinct token passes for the recursive tree reader and the sequential stream reader;
- token classes `Symbol`, `Train`, `Number`, `String`, newline and delimiter markers, including the stream reader's disabled-open marker;
- half-open source spans with UTF-8 byte offsets and one-based Unicode-scalar line/column positions (not grapheme/display-width columns);
- a generic nested-layer tree, the six-way inclusion relation and the three layer-refusal codes;
- sequential delimiter-stack diagnostics `ERR-DLM-001` to `ERR-DLM-004`, including nearest-matching-opener recovery;
- representative regression guards transcribed from the existing layer and lexical fixture families: comments, empty/doubled groups, disabled groups, nested refusals, malformed delimiters, multiline and escaped strings, number/train/symbol classes, semicolon boundaries and Unicode positions.

A lexical discrepancy discovered during porting was corrected: LF and CRLF are newline tokens, while a lone CR is layout whitespace, matching the K scanner declarations. The numeric classifier was also narrowed so a leading sign is handled consistently and exponent digits do not admit underscore separators.

The lexicon directory has been inventoried in `lexicon/INVENTORY.md`: it contains 14 K source files plus documentation. The four `lexemes/` modules are a partial executable arithmetic/Boolean subset; the nine `syntax/` modules specify/execute the two reader contracts; `models/native-boundary.k` is a separate, explicitly non-normative K7OS profile. These roles must not be conflated.

**Important grammar audit:** the formula in `spec/Spec/C3/TermGrammar.lean`
contains 13 value alternatives and 37 computation alternatives, i.e. 50
concrete term productions. The 49-count in `TypeGrammar.lean` and the C3
cross-check is the subtotal governed by C3 typing rules (13 values, 36
computations). The remaining production is `fix v`, governed by the separate
C2 equation `eq:regle-fix` in `AdjunctionsAndEnrichment.lean`; it is not a
C3 `\textsc{...}` rule. Thus the complete grammar contains 49 C3
rule-governed constructors plus one C2 fixed-point constructor. The two
concrete `let` forms are genuinely distinct (`OneE` and `Split`) and remain
distinct. The cross-check currently reports only the C3 subtotal; it should
also validate and report the cross-chapter fixed-point constructor.

**P3 remaining:** no canonical inductive AST for the value/computation grammar; no Surface-to-Core elaborator; no production-complete grammar mapping; no file-driven differential runner over all `.k7` fixtures; no Plausible generators or round-trip/property laws. The current Lean reader is a layered-text reader, not a complete K7PL parser. K and the lexicon remain in place as migration references.

### P4: executable pure fragment and configuration envelope

The branch adds `src/K7pl/Runtime/ExperimentalSubset.lean` and registers `RuntimeSubsetTest` in `lake test`. This module formalizes only the current executable K subset:

- integer and Boolean literals;
- addition and integer less-than;
- conditional selection, with only the condition evaluated before selecting a branch;
- a left-to-right relational small-step relation and executable successor;
- an executable big-step evaluator and a relational big-step judgment;
- typing, progress and preservation for this restricted fragment;
- executable-evaluator soundness/completeness relative to that fragment's big-step relation;
- one-way small-step correspondence (`Step` implies the executable successor returns the related term) and determinism derived from it;
- a parametric sequential configuration envelope `Configuration Memory Trace` and a pure-only `ConfigStep` that leaves memory and trace unchanged.

The envelope deliberately parameterizes memory and trace. It does not yet model the normative arena, effects, event traces, capabilities, ownership, budgets, or concurrent configurations. The normative concurrent configuration is distinct and contains a process multiset and mailbox state; it has not been ported. Environmental `When` latency remains a separate observation and is not folded into the effect trace or budget.

**P4 remaining:** prove the converse direction for the executable one-step successor; formalize the actual normative term/configuration constructors and evaluation contexts; represent state/trace updates; add effectful, scoped-operation and concurrency transitions; model resources/capabilities/ownership/budgets and mailbox protocols; decide which operational rules are normative versus explicitly proposed; connect the frozen K execution corpus to Lean by differential tests. The current arithmetic subset is not the K7PL operational semantics.

### CI evidence and status

- P3/P4 commits are pushed on `plan/lean-4.36-veil-migration`; PR #350 remains draft/open.
- The earlier run [51837023665](https://github.com/AntheaLiles/k7pl/actions/runs/51837023665) was cancelled while new commits were being pushed. Its aggregate failure reflects cancellation, not a Lean compiler verdict.
- CI run [51837496257](https://github.com/AntheaLiles/k7pl/actions/runs/51837496257) was created for source head `94ee74505e2fb569680e8c1aa5a74c9bee691ab0`; at checkpoint time its status was pending and GitHub had not yet exposed jobs. It is not a successful verification result.
- The subsequent lexicon inventory documentation commit is newer than that run and therefore requires its own CI result as well.

**Phase status:** P3 and P4 remain open. No K, TLC or lexicon source has been removed. No claim of full grammar coverage, K equivalence, general runtime correctness or completed formal migration is made.


## 9. Opportunity-review decision and live checkpoint — 2026-12-25

This section is the current programme decision and supersedes older appended status notes where those notes say P0/P1 remain open or say that the canonical AST does not yet exist. Earlier checkpoints are retained as historical evidence, not as the live status.

### 9.1 Target decision: complete Lean ecosystem migration

The target of PR #350 is a **complete migration of K7PL to Lean 4 and its ecosystem**. There is no permanent K/TLC hybrid target.

- K/KLean and TLC remain temporary migration oracles while their relevant K7PL responsibilities are ported and compared.
- Lean owns the canonical language syntax, AST, typing, grades, effects, operational semantics and transition relation.
- Veil is the current candidate for finite/state-transition verification where it is fit for the required semantics. If it does not pass its gates, evaluate another Lean-native component or implement the missing verification capability in the Lean ecosystem. Do not retain TLC as the permanent fallback.
- This does not require reimplementing K Framework generally, nor does it mean every tool must execute inside the Lean kernel.
- The Core IR fragment is a first vertical slice. Final acceptance covers all normative language productions and all maintained K7PL behaviours.
- K/KLean/TLC active compilation, execution, export and verification paths are removed only after the relevant replacement gates pass. Historical sources, fixtures and evidence may be archived with provenance.

The full corpus critique, corrections and revised phase criteria are recorded in [wiki/lean4-opportunity-review.md](lean4-opportunity-review.md).

### 9.2 Corrections to the opportunity studies

- The normative term grammar has **50 concrete productions**: 13 values and 37 computations. The count 49 is the C3-governed subtotal (13 values, 36 computations); the additional fixed-point form is governed separately by C2 equation eq:regle-fix.
- Veil 2.0 is pinned for this migration to immutable commit `d7f140a3ceb4e979b7be5f22edca87b5e861e5cc`; its committed `lean-toolchain` is `leanprover/lean4:v4.36.0`. The complete upstream Lake dependency graph is locked in all three maintained manifests. Do not replace this with a floating `main` dependency.
- Veil issues reproduced on v4.36.0 or older revisions must be classified by exact reproduction SHA. In particular, #256 and #257 require explicit handling; #260 was still an open proposed fix at review time. An open issue reproduced on an older revision is not automatically proof of a defect on a newer SHA.
- CSLib v4.36.0 exists at commit 22b39634cb3dc80d829683ad1f65c5680b722309. It contains useful LTS, simulation/bisimulation, CCS/HML, automata, epsilon-transducer, typed-lambda-calculus and linear-logic material, but not every area suggested by its name is a mature delivered library. Use a narrow local adapter and version-pinned imports.
- Matching state/transition counts are useful diagnostics, not a proof of semantic equivalence. Refinement and property-preservation relations remain required.
- lake build, lake test, lake lint, lake check (root workspace) and the project axiom audit already exist in the current workflow. P7 must extend and make the required checks complete and blocking, not duplicate them blindly.
- The formal-semantics workflow is currently excluded from the aggregate ci-ok dependency set in .github/workflows/ci.yaml. This must change before cutover: required Lean/transition/refinement checks must block merge.

### 9.3 Current P3/P4 status and CI evidence

Latest code-level full CI inspected: [51839468446](https://github.com/AntheaLiles/k7pl/actions/runs/51839468446), code head f2565eef96724f6ca041db23487c47f00c749361.

The run passed impact analysis, commitlint, security checks, REUSE, OSV, D01/R9 and the 40 TLA profiles, TikZ, controller compilation and the independent proofs workspace. It failed Python tooling, root kernel replay, the Lean implementation build, quick verification, the Verso specification and aggregate verification. The combined K/KLean→Lean workflow also failed downstream while building Lean artifacts; this is not evidence that the K compiler itself failed.

Observed blockers include:
- src/K7pl/Language/Syntax.lean: derivation and mutual-declaration errors for recursive ValueType/ComputationType and Value/Computation domains;
- src/K7pl/Runtime/ExperimentalSubset.lean: simp no-progress errors and type mismatches in progress/preservation proofs;
- src/K7pl/Frontend/LayeredText.lean: syntax error around the atom-node construction, followed by a declaration error at readStream;
- spec/Spec/C3/TypeGrammar.lean: Verso parser errors after a recent notation/source edit;
- tests/python/test_stage_c_interface_audit.py: historical source-blob pin for TypeGrammar.lean not synchronized with the modified file.

The sorry diagnostic emitted for readStream followed an earlier parser error; no literal sorry token was found in the inspected source file. Do not infer an intentional proof placeholder until the primary parse/build error is fixed and the declaration is re-evaluated.

**Status:** P3 and P4 remain open. The AST schema exists, but it is not a parser or elaborator. The runtime module remains an arithmetic/Boolean fragment, not K7PL’s complete semantics. Do not remove K/TLC or mark grammar, runtime or refinement gates complete.

### 9.4 Required sequence and acceptance discipline

P3 first freezes the complete grammar inventory, source spans and diagnostics contract, then stabilizes the AST and builds a parser/elaborator plus positive/negative fixture and differential coverage. P4 uses a small vertical slice to establish the method (relational typing, algorithmic checker, small-step semantics, executable successor, interpreter and first theorems), then expands to the full normative language and all maintained behaviours. P5 pilots Veil against the TLA/K oracle with exact versions and explicit semantic checks, then ports every maintained family/profile. P6 proves or justifies the abstraction/refinement relations. P7 makes all mandatory Lean and model-verification controls blocking. P8–P10 consolidate documentation/licences/open work and perform the Lean-only active-path cutover.

A failure in a Veil pilot is a trigger to evaluate another Lean ecosystem implementation, not a decision to retain TLC permanently. A green build or matching state count alone does not close a semantic gate.

### 9.5 P3 frontend contract — 2026-12-25

The Lean implementation fixes following the previous failed run are now reported green by the maintainer. The latest source-level corrections cover the token default-value dependency chain and the experimental successor/progress proofs. The GitHub Actions API available during this checkpoint still returned a pending status for the CI run associated with `919ff708993f97271a044765f153937b351b2d80`; this observation is retained rather than silently replacing the reported result with an unverified status. The next documentation commit will trigger another CI run.

A new engineering contract, [frontend-parser-contract.md](frontend-parser-contract.md), freezes the required frontend boundaries before parser implementation. The key distinction is now explicit:

- universal C5 surface syntax (declarations, macros, patterns, trains, specialised notations and prefix expressions);
- the canonical core syntax represented by the 50 term constructors in `Language.Syntax`;
- expanded/elaborated core terms after surface constructs have been resolved.

The C3 term grammar is not treated as a complete concrete grammar for the entire C5 surface language. The next P3 implementation must introduce a located surface AST and contextual parser, then implement only explicit, normatively traceable elaboration rules. Unsupported surface forms must fail with located diagnostics rather than be guessed. The delimiter role must be resolved contextually (calculation versus binding, pattern and literal positions) while preserving the independent nesting and stream-reader contracts.

**Status:** P3 remains open. This contract is an implementation boundary, not a normative language change and not evidence that the parser/elaborator exists. P4 remains open and limited to the experimental arithmetic/Boolean fragment.


### 9.6 Canonical term inventory — P3-A

Added `tests/term-constructor-inventory.json`, a machine-readable cross-chapter inventory of all 50 canonical term productions, and `tests/python/test_term_constructor_inventory.py`, which checks its cardinalities, uniqueness, C2/C3 provenance and correspondence with the Lean AST declarations.

This check is deliberately structural: it detects inventory drift but does not claim that a concrete surface parser or elaborator exists. The 50 rows preserve the 13 value / 37 computation split, the 49 C3-governed constructors, and the separately C2-governed `fixPoint`.

The inventory and test are now part of the migration branch. Their CI validation is pending on the current head; they are not yet a closed P3 gate.


## P5/P7 implementation checkpoint — 2026-12-26

A parallel work branch, `work/veil-p5-pilot-ci`, has been created from the migration branch head to prepare the first Veil integration without interrupting the still-running CI for the PR head.

### P5 — Veil dependency and TLA-03 pilot

- Selected Veil 2.0 commit `d7f140a3ceb4e979b7be5f22edca87b5e861e5cc`; the upstream `lean-toolchain` is exactly Lean 4.36.0.
- Locked Veil plus its transitive Lake graph in root, `proofs/` and `spec/formal-chain/` manifests. The graph adds Veil, Lentil, Lasso, VerifiedHAMT, Loom, lean-smt, lean-cvc5 and lean-auto; existing dependencies have matching immutable revisions.
- Added `models/veil/TLA03Scheduler.lean`, mirroring the TLA-03 actions, state, invariants and weak-fairness liveness property. The positive profile uses two fibres; the negative control enables scheduler starvation and expects the `NoStall` counterexample.
- Added `scripts/ci/run_veil_models.sh`, which requires the positive safety result, liveness result and exact negative invariant violation.
- Added a root Lake script bridge: Veil's elaborator invokes the unqualified `veilModelCheckBuild` name, so K7PL forwards that call to the dependency-qualified `veil/veilModelCheckBuild` script in the pinned Veil package.
- Added a dedicated `veil-models` component and `veil-model-check` verification stage, separate from the TLC component. Both use the shared `tla_model_check` impact surface, so changes to either source model or translation rerun both checks.
- Added a blocking Veil model job in `verify.yaml`. It builds the minimal `Veil.DSL` module (not the optional UPDR synthesizer) and uses Ubuntu 24.04, Node 24 and the native dependencies used by Veil's own CI (Clang 15, LLD 15 and libc++ 15).
- The evidence script writes machine-readable profile metadata, raw logs/counterexample trace, source/configuration hashes, exact Veil/CVC5 wrapper revisions and hashes for the downloaded native CVC5 archives; the workflow uploads these as a run artifact.
- Added a blocking root-CI differential job, registered as stage `tla-veil-differential` and dependent on both `tla-model-check` and `veil-model-check`, that downloads both TLC and Veil artifacts, checks run/source/base revisions and exact source/configuration hashes, and requires matching positive safety/liveness and the expected `NoStall` negative control. It records state counts without requiring numerical equality across different state encodings; transition counts remain explicitly unavailable from the current Veil CLI. This is verdict-level differential evidence, not trace equivalence or bisimulation; raw traces are retained, and trace correspondence remains a P6 refinement obligation.
- The pilot is implemented but **not yet validated**: no Lean/Veil build or model result is claimed until the integrated CI run completes. TLC remains the migration oracle.

The Veil Lake dependency repositories inspected at their locked revisions declare Apache-2.0. The DSL imports the lean-cvc5 wrapper, which downloads a separate CVC5 1.3.2 native release. CVC5 uses a modified BSD licence and links by default to GMP (LGPL-3.0), CaDiCaL (MIT), and LibPoly (`libpicpoly`/`libpicpolyxx`; LGPL-3.0-or-later), with additional bundled notices (MiniSat, SymFPU and libc++/LLVM exceptions). P9 must review the static-link obligations for GMP and LibPoly, verify the exact release configuration uses the default `--no-gpl` setting and account for the native archive and all notices in the SBOM/licence review.

### P7 — formal semantics made blocking

The aggregate `CI OK` job now includes the formal-semantics workflow in its dependency set. It requires success whenever K compilation, K examples, KLean export, TLC model checking or the axiom audit is selected; a skipped semantics workflow is accepted only when none of those surfaces is required. The change is staged on the work branch and remains unvalidated until CI.

### Current execution discipline

The migration PR #350 remains open and draft. Its current head and in-flight CI are being left untouched while this integration branch is prepared. The Veil pilot, lockfile graph and blocking-gate changes will be integrated into the migration branch only after the current run is resolved and the prepared diff has been reviewed. No merge to `main` is authorised.


## P3 implementation checkpoint — 2026-12-26

A separate branch, `work/p3-structural-context`, contains the first implementation step for a context-sensitive frontend:

- `LayeredText.readTreeStructure` reuses the delimiter parser while disabling context-free phase-layer refusals. It still rejects malformed delimiters and unterminated strings.
- The existing `LayeredText.readTree` remains strict and preserves its historical refusal diagnostics.
- `Surface.readSurfaceStructure` exposes the located structural forest without prematurely classifying delimiter roles.
- `Surface.readProgram` remains the strict compatibility API; it is not presented as the future contextual parser.
- `SurfaceTest` adds positive coverage for a parenthesized group nested in a square group in structural mode, checks UTF-8 byte/line-column span preservation, and adds negative coverage for mismatched delimiters.

This is a separation-of-concerns step, not a completed parser. The context resolver, grammar productions, bindings, macro expansion, core elaboration and type parser remain unimplemented. The C5 parenthesis ambiguity remains a normative blocker for claiming conformance on the disputed case. These changes have not yet been compiled by Lean CI.


## Integration CI checkpoint — 2026-12-26

The first integrated PR run after adding the Veil pilot was [run 51929156412](https://github.com/AntheaLiles/k7pl/actions/runs/51929156412). It failed before the Lean, TLC, Veil and differential jobs could run:

- Impact analysis and OSV preparation rejected the eight newly introduced Veil dependency repositories because the TypeScript and Python manifest allow-lists had not yet been extended.
- Commitlint rejected the existing `proof(semantics)` commit type, which was used in the migration history but absent from the allowed type list.
- The downstream verification jobs, including the new TLC/Veil differential job, were skipped; this run provides no evidence about their correctness.

Corrections staged on the integration branch:

- Added exact package-to-repository pins for Veil and its seven transitive Lake dependencies to both manifest validators. The `.git` suffix remains part of the allow-list identity where it is present in the Lake manifest; only the generated OSV package identity strips that suffix.
- Updated the Python and TypeScript OSV projections and their tests to use canonical `github.com/owner/repository` identities; the all-workspace lockfile expectation is now 25 unique pinned repositories.
- Added the established `proof` commit type to commitlint and documented it in `CONTRIBUTING.md`.

These corrections are not yet validated by a subsequent CI run. P3, P5, P7 and P9 remain open; in particular, the Veil pilot and TLC/Veil differential evidence must not be described as passing until the corresponding jobs succeed.


## Second integrated CI checkpoint — 2026-12-26

The next run, [51929691152](https://github.com/AntheaLiles/k7pl/actions/runs/51929691152), confirms that the commit-type correction works: commitlint passed. The run still did not reach formal verification:

- Impact analysis failed on Deno formatting in `tools/ci-controller/src/lake_to_osv.ts`; the formatting correction is staged.
- OSV preparation then rejected the formal-chain dependency-set comparison. The root package allow-list now preserves `.git` in exact Lake URLs, while the OSV lockfile correctly emits canonical repository identities without that suffix. One comparison still used the raw allow-list URL and therefore misclassified the new Veil dependencies as formal-chain-only extras. That comparison now canonicalizes the suffix before membership testing.
- The OSV scan, Lean verification, TLC, Veil and differential jobs did not provide results in this run.

The formatting and canonical-set corrections are staged but remain unvalidated until a subsequent CI run.


## Third integrated CI checkpoint — 2026-12-26

[Run 51929950663](https://github.com/AntheaLiles/k7pl/actions/runs/51929950663) passed commitlint and the OSV preparation/scan path. Impact analysis then failed in six tests:

- The Deno and Python manifest tests still modeled only three direct dependencies. The root workspace now has four: mathlib, cslib, verso and veil. Their fixtures and expected upstream-query counts have been updated.
- The SPDX tests retained the previous 14-package root inventory and its old namespace. The current root manifest has 22 packages; the TypeScript and Python tests now assert the 22-entry inventory and the newly generated namespace `b54341b8…`.

No Lean, TLC, Veil or differential result is available from this run. The test corrections are staged and await CI validation. The namespace parity assertion is deliberately duplicated in the Python and TypeScript test suites so that a future change in either canonicalization path is detected.


## Fourth integrated CI checkpoint — 2026-12-26

[Run 51930732563](https://github.com/AntheaLiles/k7pl/actions/runs/51930732563) made the following progress:

- Commitlint passed.
- Lake dependency preparation and the actual OSV scan passed.
- The Deno test suite passed: 349 tests, zero failures. This includes the manifest-registry tests and the updated 22-package SPDX inventory.
- The Python suite ran 502 tests and had four failures, all stale expected call counts after the root workspace gained a fourth direct dependency (`veil`). The failing assertions were in the faithful-upstream fixture, the unverified-upstream fixture, and the CLI wiring tests for tag/upstream checks. Their expected counts have been corrected to four verified direct dependencies, or three where one direct dependency is deliberately excluded.

The four Python assertion corrections and a corresponding Deno fixture clarification are staged. The Lean, TLC, Veil and differential jobs remain skipped because impact analysis still failed. The SPDX namespace parity is now validated by both Python and Deno tests at `b54341b8…`; the OSV path is green.


## Fifth integrated CI checkpoint — 2026-12-26

[Run 51930939389](https://github.com/AntheaLiles/k7pl/actions/runs/51930939389) passed impact analysis, the Python suite, OSV preparation and scan, TLC for D01/R9/TLA-01..16, the D01 evidence job, the CI controller build, quick checks, and the Lean 4.36 workspace proofs. The implementation and tests also compiled successfully; the two right-context successor proof cases are therefore now compiler-validated.

The implementation job nevertheless failed after compilation:

- `lake test` and the test axiom audit could not resolve `SurfaceTest` because that module was imported by `MainTest` but omitted from the `K7plTests` Lake roots.
- `lake lint` reported 32 missing field docstrings across `LayeredText`, `Surface`, `Language.Syntax` and `ExperimentalSubset`.

Corrections staged on the integration branch:

- Registered `SurfaceTest` as a `K7plTests` root.
- Added field-level documentation for the 32 reported declarations.

The Klean/KORE pipeline, root kernel replay, Veil model checks and Verso specification build were still running when this checkpoint was recorded. Their results are not inferred from this run's partial status. The Lake-root and documentation corrections require a subsequent CI run.


### Veil pilot result from run 51930939389

The pinned Veil library itself built successfully (2,154 Lake jobs), and the root Lake wrapper successfully invoked the model-check workflow. The positive safety check explored nine states without a violation; the negative control produced the expected `NoStall` counterexample. The liveness declaration did not elaborate: `fairPerFibre` is a Boolean state value and must be embedded as a state predicate using `⌜ fairPerFibre ⌝`. That correction is staged, with a regression assertion in `test_veil_ci_contract.py`. Because the temporal property was not checked, the Veil job failed and its uploaded artifact is not valid differential evidence.


## P3.1 — Bounded surface-form inventory added

A machine-readable, deliberately bounded inventory now exists at `tests/surface-form-inventory.json`, with regression checks in `tests/python/test_surface_form_inventory.py`. It tracks the six C5 elaboration families (ordinary macro, glyph, sugared form, actor `:on`, the combined R/X-expression family, and point-free notation), the three specialised-notation families, delimiter roles, C3 core grammars, normative sources and open obligations.

The inventory explicitly distinguishes structural parsing, lexical recognition, interface-level specification, examples, and concepts that still lack a concrete grammar. It records the elaboration theorem as `under-review/proofsketch` and the square/parenthesis conflict as unresolved. The JSON is CC0 metadata; its test is part of the Python tooling surface, and the Lean implementation component excludes the JSON from Lean-build classification.

This closes only the *inventory/traceability* subtask of P3. It does not close P3: contextual parsing, macro expansion, binding resolution, type parsing, surface-to-core mappings and differential corpus validation remain open.


### Final result for run 51930939389

The two long-running independent jobs completed successfully:

- K semantics, K7OS native-boundary checks, Klean export, generated Lean project build and axiom audits all passed; Verso Blueprint rendering and attachment of the checked TLC model/counterexample to the formal-chain evidence also passed.
- The standalone Verso specification build and PDF compilation passed.
- Root kernel replay passed.

The run's only blocking failures were the implementation Lean test/lint issues and the Veil liveness elaboration issue described above. Consequently the TLC/Veil differential job was skipped, and the overall run remained failed. The corrections for both failures, plus the P3.1 inventory, are staged for the next run.


### Veil TLA-03 evidence from run 51932951447

After embedding the Boolean fairness flag as a state predicate, the Veil pilot passed all three profiles:

- Positive safety: no violation, 9 states explored.
- Weak-fairness liveness: no liveness violation, one property checked, 12 product states explored.
- Negative starvation control: the expected `NoStall` violation was found. The trace starts with both fibres Ready and `stalled = false`, then `StallScheduler` sets `stalled = true`.

The job uploaded nine evidence files as [artifact 17906403839](https://github.com/AntheaLiles/k7pl/actions/runs/51932951447/artifacts/17906403839), SHA-256 digest `ec86915f383c00513fc1761a99e65cef357152e249d83c44245204f99409ec50`. The TLC/Veil differential gate did not execute in this run because the independent Python inventory assertion and Lean SurfaceTest compilation were still failing.


## Sixth integrated CI checkpoint — 2026-12-26

[Run 51932951447](https://github.com/AntheaLiles/k7pl/actions/runs/51932951447) completed with the following validated results:

- Impact analysis, REUSE, commitlint, security workflow audits, OSV preparation and actual OSV scan passed.
- TLC passed for D01, R9 and TLA-01..16; the D01 evidence job passed.
- Veil TLA-03 passed positive safety (9 states), weak-fairness liveness (one property, 12 product states) and the expected negative `NoStall` control; the nine-file evidence artifact was uploaded.
- Lean 4.36 workspace proofs and root kernel replay passed.
- K/K7OS compilation and examples, Klean KORE export, generated Lean project build and exact axiom audits passed; formal-chain Blueprint rendering and evidence packaging passed.
- Standalone Verso specification and PDF builds passed.

Two independent failures still prevented the verification aggregate and the TLC/Veil differential gate:

1. The Python tooling suite had 155/156 tests pass. The sole failure was a wording assertion in the new surface-inventory test; that assertion has been corrected.
2. The Lean implementation build reached the new `SurfaceTest` root but rejected shorthand constructor patterns in the test file. The patterns are now fully qualified, and the nested `mul` head assertion was corrected from child index 1 to index 2. `lake lint` itself passed after the 32 field docstrings were added.

These two corrections are staged for the next run. The differential evidence job remains unexecuted; the separate TLC and Veil artifacts are not being described as a completed differential proof.


## Validated integration checkpoint — 2026-12-26, PR head 0d801254

The latest pull-request CI run [51942046982](https://github.com/AntheaLiles/k7pl/actions/runs/51942046982) completed with conclusion **success** on source head `0d801254e601f334152fd455d826087cf977576e`. The run's relevant verification jobs all completed successfully:

- Lean 4.36 implementation: every maintained Lean file built; tests, lint and axiom audits passed.
- Root workspace: sandboxed Lake kernel replay passed.
- `proofs/`: maintained proof workspace built under Lean 4.36.
- `spec/`: Verso specification, B/C/D prototypes, axiom audits, HTML/TeX rendering, navigation validation and LuaLaTeX PDF compilation passed.
- TLC: D01, R9 and all registered TLA-01..16 profiles passed their expected outcomes.
- Veil 2.0: the TLA-03 positive safety profile passed, weak-fairness liveness passed, and the negative starvation control produced the expected `NoStall` counterexample.
- TLC/Veil differential gate: the positive safety/liveness verdicts and expected negative control matched. This is verdict-level evidence only; it is not trace equivalence, simulation or bisimulation.
- Security, REUSE, OSV, actionlint, zizmor, gitleaks, Python and Deno controller/tooling checks passed.

The run also validates the recent frontend regression fix for CRLF and escaped strings in the parity corpus. It does **not** close P3: there is still no contextual surface parser, macro expansion, binder resolution, complete type parser or core elaborator. Nor does it close P4: `ExperimentalSubset` remains explicitly limited to integer/Boolean literals, addition, integer comparison and conditional selection. P5 remains partial because only TLA-03 has a Veil implementation and differential evidence; TLA-01..02 and TLA-04..16, plus the 40-profile migration matrix, have not been ported to Veil. P6 refinement relations remain unproved/unreviewed. K/KLean and TLC therefore remain active migration oracles and must not be removed.

### Immediate next sequence

1. **P3 — contextual frontend:** freeze the surface grammar obligations and resolve the normative C5 delimiter contradiction before claiming conformance for the disputed parenthesized-calculation case. Implement the located contextual parser in small, traceable slices; keep unsupported constructs as explicit located diagnostics. Add independent reader differential tests and parser fixtures before broadening elaboration.
2. **P4 — semantic vertical slice:** extend the arithmetic/Boolean fragment only after specifying its boundary, then establish both directions of correspondence between relational and executable semantics (including successor soundness, not only completeness). Add typing preservation/progress only where the fragment's assumptions are explicit. Do not extrapolate these results to the full 50-constructor language.
3. **P5 — model migration:** use TLA-03 as the validated integration template; port the remaining model families and profiles incrementally, preserving exact positive/negative expectations, fairness, stuttering, simultaneous-update semantics and machine-readable evidence. Differential agreement is a migration check, not a refinement proof.
4. **P6 — refinement:** define and discharge per-family abstraction/refinement obligations before presenting Veil properties as properties of the concrete K7PL semantics.
5. **P7 — CI assurance:** retain the blocking aggregate gate and test impact routing, skipped-job logic, cancellation and event coverage. Do not call P7 complete while active K/TLC-specific paths and transitional dependencies remain.
6. **P8–P10:** continue documentation/licence/open-work disposition and final cutover only after their stated evidence gates are met.

**No migration phase beyond the explicitly evidenced sub-tasks is closed by this CI run.**

## P7 trust-check update — 2026-12-26

The root verification workflow has been upgraded to lake check --paranoid under Lean 4.36.0. This does not yet establish equivalent coverage for proofs/ or spec/formal-chain/; those workspaces remain explicit follow-up gates. The Deno proof-escape scanner must be run with only the environment permissions it actually reads, including AXIOM_AUDIT_ALLOW where the shared CLI reads it.

## P7 trust-check update — 2026-12-31

The `lake check --paranoid` replay never completed after the 2026-12-26 update: the runner was stopped while nanoda ran, before Lean's built-in kernel and the axiom audit were reached. Measured on the root export, nanoda goes past 26 GB of memory; a standard GitHub-hosted Linux runner has 16 GB. By the author's decision of 2026-12-31, the root job runs `lake check` (Lean's kernel and the axiom audit, in Lake's sandbox), then `leanchecker-paranoid`, `lean4lean`, `con-leche` and `con-ron` on an export made in a `bubblewrap` sandbox with Lake's mounts. nanoda is temporarily left out and `README.md` carries a warning. The measurements, the rejected alternatives and the watch for bringing nanoda back are in [`lean4-coverage-and-watch.md`](lean4-coverage-and-watch.md#nanoda-hors-du-rejeu-racine-2026-12-31). This entry records the change, not its CI result.
