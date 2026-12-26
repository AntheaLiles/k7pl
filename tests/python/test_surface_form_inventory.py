# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

"""Regression checks for the bounded C3/C5 surface-form inventory."""

from __future__ import annotations

import json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
INVENTORY_PATH = ROOT / "tests" / "surface-form-inventory.json"

ALLOWED_STATUSES = {
    "structural-reader-implemented",
    "position-model-implemented",
    "unresolved-normative-conflict",
    "interface-specified",
    "lexical-recognition-only",
    "concept-only",
    "surface-semantics-partial",
    "surface-example-only",
    "mentioned-without-complete-grammar",
    "grammar-specified",
}

REQUIRED_ELABORATION_FAMILIES = {
    "ordinary-macro",
    "glyph-alias",
    "sugared-form",
    "actor-on-clause",
    "r-x-expressions",
    "point-free-notation",
}

REQUIRED_SPECIALISED_NOTATIONS = {
    "tacit-trains",
    "structured-patterns",
    "compiler-introspection",
}


def load_inventory() -> dict:
    return json.loads(INVENTORY_PATH.read_text(encoding="utf-8"))


def test_inventory_is_explicitly_bounded_and_not_a_grammar_claim() -> None:
    inventory = load_inventory()
    claim = inventory["claim_scope"].lower()
    assert inventory["schema_version"] == 1
    assert "bounded" in claim
    assert "not a complete grammar" in claim
    assert "not a parser specification" in claim


def test_entries_have_unique_ids_sources_and_open_obligations() -> None:
    inventory = load_inventory()
    entries = inventory["entries"]
    ids = [entry["id"] for entry in entries]
    assert len(ids) == len(set(ids))

    for entry in entries:
        assert entry["status"] in ALLOWED_STATUSES, entry["id"]
        assert entry["sources"], entry["id"]
        assert entry["open_obligations"], entry["id"]
        for source in entry["sources"]:
            assert (ROOT / source).is_file(), (entry["id"], source)
        for implementation in entry.get("implemented_by", []):
            assert (ROOT / implementation).is_file(), (entry["id"], implementation)


def test_all_six_elaboration_families_are_separately_tracked() -> None:
    entries = {entry["id"]: entry for entry in load_inventory()["entries"]}
    elaboration_ids = {
        entry["id"]
        for entry in entries.values()
        if entry["kind"] == "elaboration-family"
    }
    assert elaboration_ids == REQUIRED_ELABORATION_FAMILIES


def test_specialised_notation_families_are_not_mistaken_for_complete_grammar() -> None:
    entries = {entry["id"]: entry for entry in load_inventory()["entries"]}
    for entry_id in REQUIRED_SPECIALISED_NOTATIONS:
        assert entries[entry_id]["kind"] == "specialised-notation"
    assert entries["tacit-trains"]["status"] == "surface-example-only"
    assert entries["structured-patterns"]["status"] == "mentioned-without-complete-grammar"
    assert entries["compiler-introspection"]["status"] == "mentioned-without-complete-grammar"


def test_delimiter_conflict_remains_explicit_and_unresolved() -> None:
    inventory = load_inventory()
    conflicts = {entry["id"]: entry for entry in inventory["normative_conflicts"]}
    conflict = conflicts["ERR-TOP-001-parentheses-inside-square-forms"]
    assert conflict["status"] == "unresolved"
    assert set(conflict["sources"]) == {
        "spec/Spec/C5/UniversalSExpressions.lean",
        "spec/Spec/C5/InPractice.lean",
    }


def test_elaboration_theorem_is_not_overstated_as_proved() -> None:
    inventory = load_inventory()
    theorem = inventory["elaboration_theorem"]
    assert theorem["state"] == "under-review"
    assert theorem["evidence"] == "proofsketch"
    source = (ROOT / theorem["source"]).read_text(encoding="utf-8")
    assert 'state := "under-review"' in source
    assert 'evidence := "proofsketch"' in source


def test_structural_reader_claims_match_the_current_implementation() -> None:
    surface = (ROOT / "src/K7pl/Frontend/Surface.lean").read_text(encoding="utf-8")
    layered = (ROOT / "src/K7pl/Frontend/LayeredText.lean").read_text(encoding="utf-8")
    assert "readSurfaceStructure" in surface
    assert "SyntacticPosition" in surface
    assert "delimiterMeaning" in surface
    assert "| atom (atomClass : AtomClass)" in surface
    assert "trainGlyphs" in layered
    assert "classifyAtom" in layered
