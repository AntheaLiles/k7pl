<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Model-checking baseline for the Lean/Veil migration

This document records the P0 baseline verification target for the migration tracked by PR #350.

## Source identity

- Baseline branch: \`main\`
- Baseline commit: \`ede6d3654900e3050f554a983d0c9eb54395bb57\`
- Baseline model tree: \`65a344e631c497170603d84a25eb0fc80e9cd472\`
- Migration branch: \`plan/lean-4.36-veil-migration\`

The migration branch currently changes documentation and Claude Code instructions only. It does not change any TLA+ module, TLC configuration, model profile, or model-checking runner. A successful model-checking run on this branch therefore exercises the exact same model inputs as the baseline main commit. The run SHA and evidence artifact must still be recorded separately.

## Required model-checking suite

The registry \`TLC-PROFILES.json\` declares 40 profiles over 16 TLA+ modules:

- 18 expected-positive profiles;
- 22 expected-negative profiles.

The CI workflow additionally checks the D01 native-boundary and R9 actor-cancellation positive/negative scenarios and requires their expected counterexample invariants and traces.

## Acceptance

P0 records the observed result of the complete current CI suite; it does not presume success. A profile counts as passed only when the runner reports the expected outcome and, for negative profiles, the expected invariant violation and counterexample evidence. Missing, skipped, timed-out, or uncollected results are not passes.

The migration must retain the complete evidence artifact, its SHA256 manifest, TLC version and checksum, Java version, source commit, and per-profile outcomes.

## Historical result is not current evidence

The repository checkpoint records 37/40 on an older SHA. That result is historical context only. It must not be carried forward as a current baseline or treated as evidence that later corrections work.

## Relation to the target architecture

This baseline is TLC evidence for the existing TLA+ models. It is not a Lean proof, not a proof of correspondence to K7PL semantics, and not a validation of Veil. Those claims require separate refinement and evidence obligations in the migration plan.
