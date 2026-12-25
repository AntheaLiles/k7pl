#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

# Moves Lean, Mathlib, CSLib and Verso to the same release, then resolves the dependencies.
#
#   scripts/bump-lean.sh v4.37.0 [blueprint-commit]               # update all workspaces
#   scripts/bump-lean.sh --no-update v4.37.0 <blueprint-commit>   # edit files only
#   scripts/bump-lean.sh                       # use scripts/latest-lean-version.sh
#
# The three maintained workspaces (root, proofs/, spec/formal-chain/) move together.
# VersoBlueprint is pinned by immutable commit; absent an explicit second argument,
# resolve the matching upstream branch vX.Y.Z and record its commit SHA.
set -euo pipefail

update=true
if [ "${1:-}" = "--no-update" ]; then
  update=false
  shift
fi

cd "$(dirname "$0")/.."
version="${1:-$(scripts/latest-lean-version.sh)}"
if ! [[ "$version" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "invalid version: $version (expected vX.Y.Z)" >&2
  exit 2
fi

echo "leanprover/lean4:$version" > lean-toolchain
sed -E -i.bak \
  's#^(  "https://github\.com/(leanprover-community/mathlib4|leanprover/cslib|leanprover/verso)" @ )"v[^"]*"#\1"'"$version"'"#' \
  lakefile.lean
rm -f lakefile.lean.bak

if [ "$(grep -c "@ \"$version\"" lakefile.lean)" -ne 3 ]; then
  echo "lakefile.lean: expected 3 requirements pinned to $version" >&2
  exit 1
fi

if [ "$update" = true ]; then
  lake update
fi
echo "Bumped to $version. Next: lake build && lake test, then update CHANGELOG.md."

# The isolated Paperproof extraction workspace keeps its own pins (toolchain, Mathlib, Paperproof
# revision), tied to Paperproof compatibility: it is never bumped here. Say so, with its toolchain.
paperproof_workspace=tools/paperproof-export
if [ -f "$paperproof_workspace/lean-toolchain" ]; then
  echo "Not bumped: $paperproof_workspace stays on $(cat "$paperproof_workspace/lean-toolchain")" \
    "(pinned for Paperproof; bump it separately once Paperproof supports $version)."
fi
