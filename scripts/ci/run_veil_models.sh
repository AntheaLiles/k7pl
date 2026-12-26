#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

set -euo pipefail

evidence_dir="${RUNNER_TEMP:-.}/veil-model-check-evidence"
rm -rf "$evidence_dir"
mkdir -p "$evidence_dir"
log_file="$evidence_dir/TLA03Scheduler.log"

# Veil 4.36 defaults veil.smt.trust to true. Require explicit proof reconstruction
# in every maintained model before invoking the DSL.
while IFS= read -r -d '' model; do
  grep -Fxq 'set_option veil.smt.trust false' "$model" || {
    echo "::error::SMT proof reconstruction is not explicitly enabled in $model"
    exit 1
  }
  if grep -Fxq 'set_option veil.smt.trust true' "$model"; then
    echo "::error::SMT solver trust is explicitly enabled in $model"
    exit 1
  fi
done < <(find models/veil -type f -name '*.lean' -print0)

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

safety_states="$(python3 - "$log_file" <<'PY'
import re
import sys
text = open(sys.argv[1], encoding="utf-8").read()
match = re.search(r"No violation \(explored ([0-9,]+) states\)", text)
if match is None:
    raise SystemExit("positive safety state count missing from Veil output")
print(match.group(1).replace(",", ""))
PY
)"
liveness_states="$(python3 - "$log_file" <<'PY'
import re
import sys
text = open(sys.argv[1], encoding="utf-8").read()
match = re.search(r"No liveness violation \(checked 1 properties, explored ([0-9,]+) product states\)", text)
if match is None:
    raise SystemExit("liveness product-state count missing from Veil output")
print(match.group(1).replace(",", ""))
PY
)"

cp models/veil/TLA03Scheduler.lean models/K7PLScheduler.tla \
  models/TLA03-FairScheduler.cfg models/TLA03-StarvationControl.cfg \
  lake-manifest.json "$evidence_dir/"

source_commit="${K7PL_HEAD_SHA:-${GITHUB_SHA:-$(git rev-parse HEAD)}}"
verification_commit="${GITHUB_SHA:-$(git rev-parse HEAD)}"
base_commit="${K7PL_BASE_SHA:-unknown}"
run_id="${GITHUB_RUN_ID:-local}"
run_attempt="${GITHUB_RUN_ATTEMPT:-1}"
toolchain="$(cat lean-toolchain)"
lean_version="$(lean --version | head -n 1)"
lake_version="$(lake --version | head -n 1)"
veil_revision="$(python3 -c 'import json; print(next(p["rev"] for p in json.load(open("lake-manifest.json"))["packages"] if p["name"] == "veil"))')"
cvc5_wrapper_revision="$(python3 -c 'import json; print(next(p["rev"] for p in json.load(open("lake-manifest.json"))["packages"] if p["name"] == "cvc5"))')"
cvc5_dir=".lake/packages/cvc5/cvc5-Linux-x86_64-static"
test -d "$cvc5_dir" || { echo "::error::pinned CVC5 native release directory is missing"; exit 1; }
find "$cvc5_dir" -type f -print0 |
  sort -z | xargs -0 -r sha256sum > "$evidence_dir/native-cvc5-artifacts.sha256"
grep -q 'libcvc5' "$evidence_dir/native-cvc5-artifacts.sha256" || {
  echo "::error::CVC5 native archive checksum inventory is incomplete"
  exit 1
}
model_sha="$(sha256sum models/veil/TLA03Scheduler.lean | cut -d " " -f 1)"
tla_sha="$(sha256sum models/K7PLScheduler.tla | cut -d " " -f 1)"
positive_cfg_sha="$(sha256sum models/TLA03-FairScheduler.cfg | cut -d " " -f 1)"
negative_cfg_sha="$(sha256sum models/TLA03-StarvationControl.cfg | cut -d " " -f 1)"
log_sha="$(sha256sum "$log_file" | cut -d " " -f 1)"
manifest_sha="$(sha256sum lake-manifest.json | cut -d " " -f 1)"

cat > "$evidence_dir/metadata.json" <<EOF
{
  "schema_version": 1,
  "run": {"id": "$run_id", "attempt": "$run_attempt", "source_commit": "$source_commit", "verification_merge_commit": "$verification_commit", "base_commit": "$base_commit"},
  "toolchain": {"lean_toolchain": "$toolchain", "lean": "$lean_version", "lake": "$lake_version"},
  "veil": {"repository": "https://github.com/verse-lab/veil", "commit": "$veil_revision"},
  "native_solver": {
    "wrapper": "lean-cvc5",
    "wrapper_commit": "$cvc5_wrapper_revision",
    "native_release": "cvc5-1.3.2 Linux-x86_64-static",
    "native_release_url": "https://github.com/abdoo8080/cvc5/releases/download/cvc5-1.3.2/cvc5-Linux-x86_64-static.zip",
    "license_sources": [
      "https://github.com/abdoo8080/cvc5/blob/cvc5-1.3.2/COPYING",
      "https://github.com/SRI-CSL/libpoly",
      "https://www.gnu.org/licenses/lgpl-3.0.html"
    ],
    "native_artifacts_sha256_file": "native-cvc5-artifacts.sha256",
    "license_review": "open",
    "known_components": {
      "cvc5": "modified BSD",
      "gmp": "LGPL-3.0",
      "cadical": "MIT",
      "libpoly": "licence pending verification",
      "minisat": "separate upstream notice",
      "symfpu": "separate upstream notice",
      "libc++": "Apache-2.0 WITH LLVM-exception"
    },
    "optional_gpl_libraries": "not yet verified; upstream COPYING states --no-gpl is the default"
  },
  "model": {
    "id": "TLA-03",
    "tla_source": "models/K7PLScheduler.tla",
    "tla_source_sha256": "$tla_sha",
    "veil_source": "models/veil/TLA03Scheduler.lean",
    "veil_source_sha256": "$model_sha",
    "lake_manifest_sha256": "$manifest_sha",
    "type_invariant_encoding": "TLA TypeOK is enforced by Veil's typed state fields",
    "state_mapping": {
      "fibre": {"FibreA": 0, "FibreB": 1},
      "program_counter": {"0": "PC0", "1": "PC1"},
      "fibre_status": {
        "Ready": "Ready",
        "Waiting": "Waiting",
        "Terminated": "Terminated"
      },
      "served": "TLA set membership maps to a Boolean relation over fibre",
      "stalled": "Boolean identity",
      "terminated_at_pc": "same finite program-counter mapping as pc"
    }
  },
  "profiles": [
    {
      "id": "TLA03-FairScheduler",
      "instance": "Fin 2",
      "max_depth": null,
      "deadlock_check": false,
      "constants": {
        "fairPerFibre": true,
        "allowStarvation": false,
        "allowSuspend": false,
        "allowTerminate": false
      },
      "safety_properties": ["NoStall", "NoTerminatedFibreExecutes"],
      "liveness_properties": ["EventuallyEachServed"],
      "fairness": "per-fibre weak fairness of RunStep",
      "expected": {"safety": "pass", "liveness": "pass"},
      "observed": {
        "safety": "pass",
        "safety_explored_states": $safety_states,
        "liveness": "pass",
        "liveness_explored_product_states": $liveness_states,
        "transition_count": null,
        "transition_count_note": "not emitted by the Veil CLI; action-coverage statistics are InfoView-only"
      },
      "config": "models/TLA03-FairScheduler.cfg",
      "config_sha256": "$positive_cfg_sha"
    },
    {
      "id": "TLA03-StarvationControl",
      "instance": "Fin 2",
      "max_depth": null,
      "deadlock_check": false,
      "constants": {
        "fairPerFibre": false,
        "allowStarvation": true,
        "allowSuspend": false,
        "allowTerminate": false
      },
      "safety_properties": ["NoStall"],
      "additional_safety_properties": ["NoTerminatedFibreExecutes"],
      "liveness_properties": [],
      "fairness": "disabled",
      "expected": {"invariant_violation": "NoStall"},
      "observed": {
        "invariant_violation": "NoStall",
        "counterexample_trace": "embedded in TLA03Scheduler.log",
        "explored_state_count": null,
        "transition_count": null
      },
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
  sha256sum metadata.json TLA03Scheduler.log native-cvc5-artifacts.sha256 \
    TLA03Scheduler.lean K7PLScheduler.tla TLA03-FairScheduler.cfg \
    TLA03-StarvationControl.cfg lake-manifest.json > SHA256SUMS
)

echo "Veil TLA-03: positive safety, weak-fairness liveness, and expected starvation counterexample all observed."
