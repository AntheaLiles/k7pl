# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

"""Unit tests for the TLC evidence parser used by the TLA/Veil comparison."""

from __future__ import annotations

import tempfile
import unittest
from pathlib import Path

from compare_tla_veil_evidence import parse_tlc_negative, parse_tlc_positive


class TlcEvidenceParserTests(unittest.TestCase):
    def write_log(self, text: str) -> Path:
        temporary = tempfile.NamedTemporaryFile(mode="w", encoding="utf-8", delete=False)
        with temporary:
            temporary.write(text)
        return Path(temporary.name)

    def test_positive_log_records_verdict_and_state_counts(self) -> None:
        path = self.write_log(
            "Model checking completed. No error has been found.\n"
            "12 states generated, 6 distinct states found, 0 states left on queue.\n"
        )
        try:
            result = parse_tlc_positive(path)
            self.assertEqual(result["verdict"], "pass")
            self.assertEqual(result["generated"], 12)
            self.assertEqual(result["distinct"], 6)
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
