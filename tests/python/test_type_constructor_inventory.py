# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CC0-1.0
"""Guard the canonical type-production inventory against the Lean AST schema.

This is a structural drift check only. It does not prove that concrete type
syntax is parsed, normalized, elaborated, or checked.
"""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
INVENTORY = ROOT / "tests" / "type-constructor-inventory.json"
SYNTAX = ROOT / "src" / "K7pl" / "Language" / "Syntax.lean"
EXPECTED = {
    "ValueType": {
        "base", "located", "unit", "tensor", "sum", "vector", "arena",
        "capability", "graded", "unrestricted", "existsType", "mu",
        "always", "eventually", "next",
    },
    "ComputationType": {
        "effectful", "linearArrow", "withFamily", "universal", "nu", "next",
    },
    "SessionType": {
        "endSession", "send", "receive", "select", "offer", "next",
        "always", "eventually",
    },
}


def test_type_inventory_has_the_normative_stratum_counts() -> None:
    inventory = json.loads(INVENTORY.read_text(encoding="utf-8"))
    assert inventory["scope"] == "canonical-type-grammar"
    assert inventory["counts"] == {
        "value_types": 15,
        "computation_types": 6,
        "session_types": 8,
        "total": 29,
    }
    assert len(inventory["strata"]) == 3
    assert sum(len(stratum["productions"]) for stratum in inventory["strata"]) == 29


def test_each_type_stratum_matches_the_lean_ast_constructor_names() -> None:
    inventory = json.loads(INVENTORY.read_text(encoding="utf-8"))
    source = SYNTAX.read_text(encoding="utf-8")
    for stratum in inventory["strata"]:
        lean_type = stratum["lean_type"]
        block = source.split(f"inductive {lean_type} where", 1)[1]
        if lean_type == "ValueType":
            block = block.split("inductive ComputationType where", 1)[0]
        elif lean_type == "ComputationType":
            block = block.split("\\nend", 1)[0]
        else:
            block = block.split("deriving", 1)[0]
        actual = {
            line.strip().split()[1].split("(")[0]
            for line in block.splitlines()
            if line.strip().startswith("| ")
        }
        listed = {row[0] for row in stratum["productions"]}
        assert listed == EXPECTED[lean_type]
        assert listed == actual, lean_type


def test_grade_effect_and_type_argument_are_not_double_counted() -> None:
    inventory = json.loads(INVENTORY.read_text(encoding="utf-8"))
    separated = {row["lean_type"] for row in inventory["explicitly_separate"]}
    assert separated == {"Grade", "Effect", "TypeArgument"}
    assert inventory["counts"]["total"] == 29
