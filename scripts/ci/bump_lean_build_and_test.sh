#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

# Fetches each workspace's Mathlib cache and builds all maintained Lean workspaces.
# Root tests and the sandboxed root kernel replay run only in the root workspace.
# Secondary workspaces have no separate test drivers; their external path dependencies
# cannot be accessed by Lake's sandbox, which is not disabled to force a check.
# Runs upstream code: the calling build job has no secret and read-only repository permissions.
#
# Called by .github/workflows/bump-lean.yaml after all three Lake manifests have been resolved
# and validated.
set -euo pipefail

lake exe cache get || echo "::warning::Root Mathlib cache unavailable, full rebuild ahead"
lake build
lake test
lake check

(
  cd proofs
  lake exe cache get || echo "::warning::Proofs Mathlib cache unavailable, full rebuild ahead"
  lake build K7PLProofs
)

(
  cd spec/formal-chain
  lake exe cache get || echo "::warning::Formal-chain Mathlib cache unavailable, full rebuild ahead"
  lake build
)
