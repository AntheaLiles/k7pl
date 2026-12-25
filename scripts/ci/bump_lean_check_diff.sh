#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

# Fails unless exactly the three maintained toolchains, root/formal-chain lakefiles,
# and three validated Lake manifests differ; nothing is staged or untracked.
set -euo pipefail

expected=$'lake-manifest.json\nlakefile.lean\nlean-toolchain\nproofs/lake-manifest.json\nproofs/lean-toolchain\nspec/formal-chain/lake-manifest.json\nspec/formal-chain/lakefile.lean\nspec/formal-chain/lean-toolchain'
changed="$(git diff --name-only | sort)"
staged="$(git diff --cached --name-only)"
untracked="$(git ls-files --others --exclude-standard)"
if [ "$changed" != "$expected" ] || [ -n "$staged" ] || [ -n "$untracked" ]; then
  echo "::error::unexpected files in the Lean bump working tree"
  printf 'expected:\n%s\nmodified:\n%s\nstaged:\n%s\nuntracked:\n%s\n' "$expected" "$changed" "$staged" "$untracked"
  exit 1
fi
