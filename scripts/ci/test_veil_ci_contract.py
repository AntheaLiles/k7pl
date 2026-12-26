# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

"""Regression guards for the Veil migration and its fail-closed CI wiring."""

from __future__ import annotations

import json
import re
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
VEIL_REVISION = "d7f140a3ceb4e979b7be5f22edca87b5e861e5cc"
VEIL_DEPENDENCIES = {"veil", "lentil", "Lasso", "VerifiedHAMT", "Loom", "smt", "cvc5", "auto"}


def manifest(path: str) -> dict:
    return json.loads((ROOT / path).read_text(encoding="utf-8"))


def git_packages(value: dict) -> dict[str, dict]:
    return {
        package["name"]: package
        for package in value["packages"]
        if package["type"] == "git"
    }


class VeilCiContractTests(unittest.TestCase):
    def test_veil_and_transitive_dependencies_are_locked_in_all_workspaces(self) -> None:
        root = git_packages(manifest("lake-manifest.json"))
        proofs = git_packages(manifest("proofs/lake-manifest.json"))
        formal = git_packages(manifest("spec/formal-chain/lake-manifest.json"))

        self.assertEqual(root["veil"]["rev"], VEIL_REVISION)
        lakefile = (ROOT / "lakefile.lean").read_text(encoding="utf-8")
        self.assertIn("script veilModelCheckBuild", lakefile)
        self.assertIn('"veil/veilModelCheckBuild"', lakefile)
        self.assertFalse(root["veil"]["inherited"])
        for name in VEIL_DEPENDENCIES:
            with self.subTest(package=name):
                self.assertRegex(root[name]["rev"], re.compile(r"^[0-9a-f]{40}$"))
                self.assertEqual(proofs[name]["rev"], root[name]["rev"])
                self.assertTrue(proofs[name]["inherited"])
                self.assertEqual(formal[name]["rev"], root[name]["rev"])
                self.assertTrue(formal[name]["inherited"])

    def test_model_changes_route_to_the_blocking_veil_job(self) -> None:
        ci = (ROOT / ".github/workflows/ci.yaml").read_text(encoding="utf-8")
        verify = (ROOT / ".github/workflows/verify.yaml").read_text(encoding="utf-8")
        self.assertIn("veil_models: ${{ needs.impact.outputs.tla_model_check == 'true' }}", ci)
        self.assertIn("veil_models:", verify)
        self.assertIn("if: ${{ inputs.full || inputs.veil_models }}", verify)
        self.assertIn("run: lake build Veil.DSL", verify)
        self.assertIn("run: bash scripts/ci/run_veil_models.sh", verify)
        self.assertIn("veil-model-check-evidence-${{ github.run_id }}", verify)
        self.assertIn("model-differential:", ci)
        self.assertIn("compare_tla_veil_evidence.py", ci)
        self.assertIn("tla-veil-differential-${{ github.run_id }}", ci)

    def test_formal_semantics_is_part_of_the_blocking_ci_result(self) -> None:
        ci = (ROOT / ".github/workflows/ci.yaml").read_text(encoding="utf-8")
        self.assertIn(
            "needs: [impact, verify, reuse, commitlint, security, r9-tlc, semantics, model-differential]",
            ci,
        )
        self.assertIn("SEMANTICS_RESULT: ${{ needs.semantics.result }}", ci)
        self.assertIn("MODEL_DIFFERENTIAL_RESULT: ${{ needs.model-differential.result }}", ci)
        self.assertIn(
            "MODEL_DIFFERENTIAL_REQUIRED: ${{ needs.impact.outputs.tla_model_check == 'true' }}",
            ci,
        )
        self.assertIn('[ "$MODEL_DIFFERENTIAL_RESULT" = success ]', ci)
        self.assertIn("SEMANTICS_REQUIRED:", ci)
        for surface in (
            "k_compile",
            "k_examples",
            "klean_export",
            "tla_model_check",
            "axiom_audit",
        ):
            self.assertIn(surface, ci)
        self.assertIn('[ "$SEMANTICS_RESULT" = success ]', ci)
        self.assertIn('[ "$SEMANTICS_RESULT" != skipped ]', ci)

    def test_pilot_checks_positive_liveness_and_expected_negative_control(self) -> None:
        model = (ROOT / "models/veil/TLA03Scheduler.lean").read_text(encoding="utf-8")
        script = (ROOT / "scripts/ci/run_veil_models.sh").read_text(encoding="utf-8")
        self.assertIn("public import Veil.DSL", model)
        self.assertRegex(model, r"(?m)^set_option veil\.smt\.trust false$")
        self.assertNotRegex(model, r"(?m)^set_option veil\.smt\.trust true$")
        self.assertIn("SMT proof reconstruction is not explicitly enabled", script)
        self.assertIn("[EventuallyEachServed]", model)
        self.assertIn("⌜ fairPerFibre ⌝", model)
        self.assertIn("#temporal_check", model)
        self.assertIn("set_option veil.violationIsError false", model)
        self.assertIn("No violation (explored ", script)
        self.assertIn("No liveness violation (checked 1 properties", script)
        self.assertIn("Violation: safety_failure (violates: NoStall)", script)
        self.assertIn("native-cvc5-artifacts.sha256", script)
        self.assertIn('"license_review": "open"', script)
        comparison = (ROOT / "scripts/ci/compare_tla_veil_evidence.py").read_text(encoding="utf-8")
        self.assertIn("overall_match", comparison)
        self.assertIn("NoStall", comparison)
        self.assertIn("TLC and Veil agree", comparison)


if __name__ == "__main__":
    unittest.main()
