#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

# Treats the build-job artifact as untrusted data. It must contain exactly the
# three Lake manifests and the immutable VersoBlueprint commit used to resolve them.
# Root dependencies receive the full upstream tag/manifest validation; the
# cross-workspace checker validates the proofs/formal-chain lockfile graph.
#
# Called from the clean open-pr checkout after the artifact download to RUNNER_TEMP/untrusted.
set -euo pipefail

dir="$RUNNER_TEMP/untrusted"
expected_files=$'blueprint-rev\nformal-chain/lake-manifest.json\nproofs/lake-manifest.json\nroot/lake-manifest.json'
actual_files="$(find "$dir" -type f -printf '%P\n' | sort)"
if [ "$actual_files" != "$expected_files" ]; then
  echo "::error::l'artefact doit contenir exactement les trois manifests et blueprint-rev"
  printf 'expected:\n%s\nactual:\n%s\n' "$expected_files" "$actual_files"
  exit 1
fi
if find "$dir" -type l -print -quit | grep -q .; then
  echo "::error::l'artefact contient un lien symbolique"
  exit 1
fi

mapfile -t blueprint_lines < "$dir/blueprint-rev"
if [ "${#blueprint_lines[@]}" -ne 1 ] || ! [[ "${blueprint_lines[0]}" =~ ^[0-9a-f]{40}$ ]]; then
  echo "::error::blueprint-rev must be exactly one 40-character lowercase commit SHA"
  exit 1
fi
blueprint_rev="${blueprint_lines[0]}"
pinned_rev="$(sed -nE 's#^require VersoBlueprint from git "https://github.com/leanprover/verso-blueprint"@"([0-9a-f]{40})"$#\1#p' spec/formal-chain/lakefile.lean)"
if [ "$pinned_rev" != "$blueprint_rev" ]; then
  echo "::error::VersoBlueprint pin in the clean checkout does not match the artifact"
  exit 1
fi

python3 scripts/ci/check_manifest.py --manifest "$dir/root/lake-manifest.json" \
  --check-tags --check-upstream
python3 scripts/ci/check_lean_workspaces.py \
  --root-manifest "$dir/root/lake-manifest.json" \
  --proofs-manifest "$dir/proofs/lake-manifest.json" \
  --formal-chain-manifest "$dir/formal-chain/lake-manifest.json"

cp "$dir/root/lake-manifest.json" lake-manifest.json
cp "$dir/proofs/lake-manifest.json" proofs/lake-manifest.json
cp "$dir/formal-chain/lake-manifest.json" spec/formal-chain/lake-manifest.json
