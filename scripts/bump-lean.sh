#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

# Moves the three maintained Lake workspaces to one Lean release and resolves each lockfile.
# The isolated Paperproof extraction workspace remains a temporary legacy exception until P2.
#
#   scripts/bump-lean.sh v4.37.0 [blueprint-commit]               # update all workspaces
#   scripts/bump-lean.sh --no-update v4.37.0 <blueprint-commit>   # edit files only
#   scripts/bump-lean.sh                       # use scripts/latest-lean-version.sh
#
# VersoBlueprint is pinned by immutable commit. If no second argument or BLUEPRINT_REV
# is supplied, resolve the upstream branch named vX.Y.Z and record its commit SHA.
set -euo pipefail

update=true
if [ "\${1:-}" = "--no-update" ]; then
  update=false
  shift
fi

cd "$(dirname "$0")/.."
version="\${1:-$(scripts/latest-lean-version.sh)}"
if ! [[ "$version" =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "invalid version: $version (expected vX.Y.Z)" >&2
  exit 2
fi

blueprint_rev="\${2:-\${BLUEPRINT_REV:-}}"
if [ -z "$blueprint_rev" ]; then
  blueprint_rev="$(git ls-remote --heads https://github.com/leanprover/verso-blueprint.git "refs/heads/$version" | awk 'NR == 1 {print $1}')"
fi
if ! [[ "$blueprint_rev" =~ ^[0-9a-f]{40}$ ]]; then
  echo "could not resolve a 40-character VersoBlueprint commit for branch $version" >&2
  exit 1
fi

for workspace in . proofs spec/formal-chain; do
  printf 'leanprover/lean4:%s\n' "$version" > "$workspace/lean-toolchain"
done

sed -E -i.bak \
  's#^(  "https://github\.com/(leanprover-community/mathlib4|leanprover/cslib|leanprover/verso)" @ )"v[^"]*"#\1"'"$version"'"#' \
  lakefile.lean
rm -f lakefile.lean.bak

python3 - "$blueprint_rev" <<'PY'
from pathlib import Path
import re
import sys

revision = sys.argv[1]
path = Path("spec/formal-chain/lakefile.lean")
source = path.read_text(encoding="utf-8")
pattern = re.compile(
    r'(^require VersoBlueprint from git "https://github\.com/leanprover/verso-blueprint"@")[0-9a-f]{40}("$)',
    re.MULTILINE,
)
updated, count = pattern.subn(r"\g<1>" + revision + r"\g<2>", source)
if count != 1:
    raise SystemExit(f"{path}: expected exactly one immutable VersoBlueprint pin, found {count}")
path.write_text(updated, encoding="utf-8")
PY

if [ "$(grep -c "@ \"$version\"" lakefile.lean)" -ne 3 ]; then
  echo "lakefile.lean: expected 3 requirements pinned to $version" >&2
  exit 1
fi
if ! grep -Fq "@\"$blueprint_rev\"" spec/formal-chain/lakefile.lean; then
  echo "spec/formal-chain/lakefile.lean: VersoBlueprint pin was not updated" >&2
  exit 1
fi

if [ -n "\${GITHUB_OUTPUT:-}" ]; then
  printf 'blueprint_rev=%s\n' "$blueprint_rev" >> "$GITHUB_OUTPUT"
fi

if [ "$update" = true ]; then
  lake update
  (cd proofs && lake update)
  (cd spec/formal-chain && lake update)
fi

echo "Bumped root, proofs/ and spec/formal-chain/ to $version; VersoBlueprint=$blueprint_rev."
echo "Next: validate all three manifests, build/test each workspace, then update CHANGELOG.md."

# The isolated Paperproof extraction workspace keeps its own pins and is removed in P2.
paperproof_workspace=tools/paperproof-export
if [ -f "$paperproof_workspace/lean-toolchain" ]; then
  echo "Not bumped: legacy $paperproof_workspace remains on $(cat "$paperproof_workspace/lean-toolchain") until P2."
fi
