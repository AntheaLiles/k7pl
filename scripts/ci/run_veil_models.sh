#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

set -euo pipefail

log_file="$(mktemp)"
trap 'rm -f "$log_file"' EXIT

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

echo "Veil TLA-03: positive safety, weak-fairness liveness, and expected starvation counterexample all observed."
