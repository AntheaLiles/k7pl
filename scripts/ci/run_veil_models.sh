#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

set -euo pipefail

evidence_dir="${RUNNER_TEMP:-.}/veil-model-check-evidence"
rm -rf "$evidence_dir"
mkdir -p "$evidence_dir"
log_file="$evidence_dir/TLA03Scheduler.log"

lake env lean models/veil/TLA03Scheduler.lean 2>&1 | tee "$log_file"

grep -Fq 'No violation (explored ' "$log_file" || {
  echo "::error::Veil TLA-03 positive safety profile did not complete successfully"
  exit 1
}
grep -Fq 'No liveness violation (checked 1 properties' "$log_file" || {
  echo "::error::Veil TLA-03 weak-fairness liveness profile did not complete successfully"
  exit 1
}
grep -Fq 'Violation: safety_failure (violates: NoStall)' "$log_file" || {
  echo "::error::Veil TLA-03 starvation control did not reproduce the expected NoStall counterexample"
  exit 1
}

source_commit="${GITHUB_SHA:-$(git rev-parse HEAD)}"
run_id="${GITHUB_RUN_ID:-local}"
run_attempt="${GITHUB_RUN_ATTEMPT:-1}"
toolchain="$(cat lean-toolchain)"
lean_version="$(lean --version | head -n 1)"
lake_version="$(lake --version | head -n 1)"
veil_revision="$(python3 -c 'import json; print(next(p["rev"] for p in json.load(open("lake-manifest.json"))["packages"] if p["name"] == "veil"))')"
model_sha="$(sha256sum models/veil/TLA03Scheduler.lean | cut -d " " -f 1)"
tla_sha="$(sha256sum models/K7PLScheduler.tla | cut -d " " -f 1)"
positive_cfg_sha="$(sha256sum models/TLA03-FairScheduler.cfg | cut -d " " -f 1)"
negative_cfg_sha="$(sha256sum models/TLA03-StarvationControl.cfg | cut -d " " -f 1)"
log_sha="$(sha256sum "$log_file" | cut -d " " -f 1)"
manifest_sha="$(sha256sum lake-manifest.json | cut -d " " -f 1)"

cat > "$evidence_dir/metadata.json" <<EOF
{
  "schema_version": 1,
  "run": {"id": "$run_id", "attempt": "$run_attempt", "source_commit": "$source_commit"},
  "toolchain": {"lean_toolchain": "$toolchain", "lean": "$lean_version", "lake": "$lake_version"},
  "veil": {"repository": "https://github.com/verse-lab/veil", "commit": "$veil_revision"},
  "model": {
    "id": "TLA-03",
    "tla_source": "models/K7PLScheduler.tla",
    "tla_source_sha256": "$tla_sha",
    "veil_source": "models/veil/TLA03Scheduler.lean",
    "veil_source_sha256": "$model_sha",
    "lake_manifest_sha256": "$manifest_sha"
  },
  "profiles": [
    {
      "id": "TLA03-FairScheduler",
      "instance": "Fin 2",
      "max_depth": null,
      "deadlock_check": false,
      "fairness": "per-fibre weak fairness of RunStep",
      "expected": {"safety": "pass", "liveness": "pass"},
      "observed": {"safety": "pass", "liveness": "pass"},
      "config": "models/TLA03-FairScheduler.cfg",
      "config_sha256": "$positive_cfg_sha"
    },
    {
      "id": "TLA03-StarvationControl",
      "instance": "Fin 2",
      "max_depth": null,
      "deadlock_check": false,
      "fairness": "disabled",
      "expected": {"invariant_violation": "NoStall"},
      "observed": {"invariant_violation": "NoStall"},
      "config": "models/TLA03-StarvationControl.cfg",
      "config_sha256": "$negative_cfg_sha"
    }
  ],
  "raw_log": "TLA03Scheduler.log",
  "raw_log_sha256": "$log_sha"
}
EOF

(
  cd "$evidence_dir"
  sha256sum metadata.json TLA03Scheduler.log > SHA256SUMS
)

echo "Veil TLA-03: positive safety, weak-fairness liveness, and expected starvation counterexample all observed."
