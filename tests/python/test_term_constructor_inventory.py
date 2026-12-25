# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CC0-1.0
"""Guard the canonical term-production inventory against the Lean AST schema.

This is a structural drift check only. It does not prove that the concrete
surface grammar parses or elaborates to these core constructors.
"""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
INVENTORY = ROOT / "tests" / "term-constructor-inventory.json"
SYNTAX = ROOT / "src" / "K7pl" / "Language" / "Syntax.lean"


def test_inventory_covers_all_fifty_canonical_term_productions():
    inventory = json.loads(INVENTORY.read_text(encoding="utf-8"))
    rows = inventory["constructors"]

    assert inventory["scope"] == "canonical-core-term-grammar"
    assert inventory["counts"] == {
        "values": 13,
        "computations": 37,
        "c3_governed": 49,
        "c2_governed": 1,
        "total": 50,
    }
    assert len(rows) == 50
    assert sum(row["category"] == "value" for row in rows) == 13
    assert sum(row["category"] == "computation" for row in rows) == 37
    assert len({row["tag"] for row in rows}) == 50
    assert len({row["lean_constructor"] for row in rows}) == 50
    assert sum(row["rule_source"] == "C3" for row in rows) == 49
    assert sum(row["rule_source"] == "C2" for row in rows) == 1

    fixed_point = [row for row in rows if row["tag"] == "fix"]
    assert fixed_point == [{
        "category": "computation",
        "tag": "fix",
        "lean_constructor": "fixPoint",
        "production": "fix v",
        "rule_source": "C2",
    }]


def test_inventory_tags_and_lean_constructors_exist_in_the_canonical_ast():
    inventory = json.loads(INVENTORY.read_text(encoding="utf-8"))
    source = SYNTAX.read_text(encoding="utf-8")

    enum = source.split("inductive TermConstructor where", 1)[1].split(
        "deriving", 1
    )[0]
    value_block = source.split("inductive Value where", 1)[1].split(
        "/-- The thirty-seven computation forms", 1
    )[0]
    computation_block = source.split("inductive Computation where", 1)[1].split(
        "\\nend", 1
    )[0]

    for row in inventory["constructors"]:
        assert f"| {row['tag']}" in enum or f" {row['tag']}" in enum
        block = value_block if row["category"] == "value" else computation_block
        assert f"| {row['lean_constructor']} " in block or (
            f"| {row['lean_constructor']}" in block
        )
