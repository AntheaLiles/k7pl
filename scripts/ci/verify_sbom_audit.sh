#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

# Writes the root Lake-to-SPDX document, audits it with `lake exe sbomAudit`, and
# writes the evidence JSON and job summary. Outputs go to RUNNER_TEMP.
#
# Called by: .github/workflows/verify.yaml, job `impl`, step "Audit the scoped Lake-to-SPDX
# inventory", from the repository root, after `lake build ... sbomAudit`.
# Environment: RUNNER_TEMP (set by the runner).
#
#   bash scripts/ci/verify_sbom_audit.sh
set -euo pipefail

deno run --allow-read --allow-write --allow-env=SOURCE_DATE_EPOCH tools/ci-controller/src/lake_to_spdx.ts \
  --created 2026-10-10T00:00:00Z \
  --output "$RUNNER_TEMP/k7pl-lake.spdx.json"
lake exe sbomAudit lake-manifest.json "$RUNNER_TEMP/k7pl-lake.spdx.json" \
  > "$RUNNER_TEMP/k7pl-sbom-audit.json"
deno run --allow-read --allow-write --allow-run=lake --allow-env tools/ci-controller/src/sbom_evidence.ts \
  --report "$RUNNER_TEMP/k7pl-sbom-audit.json" \
  --manifest lake-manifest.json \
  --sbom "$RUNNER_TEMP/k7pl-lake.spdx.json" \
  --output "$RUNNER_TEMP/k7pl-sbom-evidence.json"
