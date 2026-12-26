# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

"""Unit tests for the TLC evidence parser used by the TLA/Veil comparison."""

from __future__ import annotations

import tempfile
import unittest
from pathlib import Path

from compare_tla_veil_evidence import (
    load_veil_profiles,
    parse_tlc_liveness_completion,
    parse_tlc_negative,
    parse_tlc_positive,
)


class VeilProfileMetadataTests(unittest.TestCase):
    def test_loads_both_profiles_by_stable_id(self) -> None:
        positive = {"id": "TLA03-FairScheduler", "config_sha256": "positive"}
        negative = {"id": "TLA03-StarvationControl", "config_sha256": "negative"}
        result = load_veil_profiles({"profiles": [positive, negative]})
        self.assertIs(result[0], positive)
        self.assertIs(result[1], negative)

    def test_missing_profile_fails_before_profile_fields_are_used(self) -> None:
        with self.assertRaisesRegex(SystemExit, "does not contain both TLA-03 profiles"):
            load_veil_profiles({"profiles": [{"id": "TLA03-FairScheduler"}]})


class TlcEvidenceParserTests(unittest.TestCase):
    def write_log(self, text: str) -> Path:
        temporary = tempfile.NamedTemporaryFile(mode="w", encoding="utf-8", delete=False)
        with temporary:
            temporary.write(text)
        return Path(temporary.name)

    def test_positive_log_records_verdict_and_state_counts(self) -> None:
        path = self.write_log(
            "Checking 2 branches of temporal properties ...\\n"
            "Finished checking temporal properties.\\n"
            "Model checking completed. No error has been found.\\n"
            "12 states generated, 6 distinct states found, 0 states left on queue.\\n"
        )
        try:
            result = parse_tlc_positive(path)
            self.assertEqual(result["verdict"], "pass")
            self.assertEqual(result["liveness_branches"], 2)
            self.assertEqual(result["generated"], 12)
            self.assertEqual(result["distinct"], 6)
        finally:
            path.unlink()

    def test_positive_log_without_temporal_check_is_rejected(self) -> None:
        path = self.write_log(
            "Model checking completed. No error has been found.\\n"
            "12 states generated, 6 distinct states found, 0 states left on queue.\\n"
        )
        try:
            with self.assertRaisesRegex(SystemExit, "temporal-property checking marker"):
                parse_tlc_positive(path)
        finally:
            path.unlink()

    def test_positive_log_without_temporal_completion_is_rejected(self) -> None:
        path = self.write_log(
            "Checking 2 branches of temporal properties ...\\n"
            "Model checking completed. No error has been found.\\n"
            "12 states generated, 6 distinct states found, 0 states left on queue.\\n"
        )
        try:
            with self.assertRaisesRegex(SystemExit, "did not finish temporal-property checking"):
                parse_tlc_positive(path)
        finally:
            path.unlink()

    def test_zero_temporal_branches_are_rejected(self) -> None:
        path = self.write_log(
            "Checking 0 branches of temporal properties ...\\n"
            "Finished checking temporal properties.\\n"
        )
        try:
            with self.assertRaisesRegex(SystemExit, "no temporal-property branches"):
                parse_tlc_liveness_completion(path.read_text(encoding="utf-8"), path.name)
        finally:
            path.unlink()

    def test_negative_log_requires_the_expected_invariant_and_trace(self) -> None:
        path = self.write_log(
            "Error: Invariant NoStall is violated.\n"
            "Error: The behavior up to this point is:\n"
            "State 1: <Initial predicate>\n"
            "State 2: <StallScheduler>\n"
            "4 states generated, 3 distinct states found, 0 states left on queue.\n"
        )
        try:
            result = parse_tlc_negative(path, "NoStall")
            self.assertEqual(result["verdict"], "expected_violation")
            self.assertEqual(result["violated_invariant"], "NoStall")
            self.assertEqual(result["trace_states"], 2)
            self.assertEqual(result["generated"], 4)
        finally:
            path.unlink()

    def test_negative_log_without_counterexample_trace_is_rejected(self) -> None:
        path = self.write_log(
            "Error: Invariant NoStall is violated.\n"
            "4 states generated, 3 distinct states found, 0 states left on queue.\n"
        )
        try:
            with self.assertRaises(SystemExit):
                parse_tlc_negative(path, "NoStall")
        finally:
            path.unlink()


if __name__ == "__main__":
    unittest.main()
