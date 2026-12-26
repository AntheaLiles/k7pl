#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

# Fetches the root and proofs Mathlib caches, builds both workspaces, runs root tests,
# and performs the sandboxed root kernel replay. The formal-chain workspace depends on
# KLean-generated modules, so its build/render runs in the K semantics workflow after export
# and staging; it is not built from a standalone checkout here.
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

