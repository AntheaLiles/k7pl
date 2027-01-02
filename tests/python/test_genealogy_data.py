# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

"""Tests for `scripts/check_genealogy_data.py`: the real tables pass, and each broken copy fails."""

from __future__ import annotations

import csv
import shutil

import pytest

import check_genealogy_data as cg


@pytest.fixture
def data(tmp_path):
    target = tmp_path / "genealogy-data"
    shutil.copytree(cg.DATA, target)
    return target


def rewrite(directory, table, edit):
    path = directory / f"{table}.csv"
    with open(path, encoding="utf-8", newline="") as f:
        rows = list(csv.reader(f))
    rows = edit(rows)
    with open(path, "w", encoding="utf-8", newline="") as f:
        csv.writer(f, lineterminator="\n").writerows(rows)


def column(rows, name):
    return rows[0].index(name)


def test_the_committed_tables_are_consistent():
    assert cg.check() == []


def test_a_missing_row_breaks_the_announced_count(data):
    rewrite(data, "language_origin", lambda rows: rows[:-1])
    assert any("language_origin.csv has 253 rows" in e for e in cg.check(data))


def test_an_unknown_language_breaks_a_join(data):
    def edit(rows):
        rows[1][column(rows, "language")] = "Not a language"
        return rows
    rewrite(data, "language_constituant", edit)
    assert any("'Not a language', which is not in language.csv" in e for e in cg.check(data))


def test_an_unknown_lemma_breaks_a_join(data):
    def edit(rows):
        rows[1][column(rows, "constituant")] = "Not a lemma"
        return rows
    rewrite(data, "language_constituant", edit)
    assert any("'Not a lemma', which is not in constituant.csv" in e for e in cg.check(data))


def test_a_repeated_triple_is_reported(data):
    rewrite(data, "language_constituant", lambda rows: rows + [rows[1]])
    errors = cg.check(data)
    assert any("repeats" in e for e in errors)
    assert any("language_constituant.csv has 1656 rows" in e for e in errors)


def test_an_unknown_code_is_reported(data):
    def edit(rows):
        rows[1][column(rows, "code")] = "presque"
        return rows
    rewrite(data, "language_constituant", edit)
    assert any("unknown code 'presque'" in e for e in cg.check(data))


def test_a_value_outside_its_lookup_is_reported(data):
    def edit(rows):
        rows[1][column(rows, "runtime")] = "téléporté"
        return rows
    rewrite(data, "language_runtime", edit)
    errors = cg.check(data)
    assert any("'téléporté', which is not in runtime.csv" in e for e in errors)
    assert any("runtime differs from language_runtime.csv" in e for e in errors)


def test_a_denormalised_column_that_drifts_is_reported(data):
    def edit(rows):
        index = column(rows, "origins")
        target = next(row for row in rows[1:] if row[index])
        target[index] = target[index] + "; une origine de plus"
        return rows
    rewrite(data, "language", edit)
    assert any("origins differ from language_origin.csv" in e for e in cg.check(data))
