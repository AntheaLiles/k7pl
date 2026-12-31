# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

"""Checks the genealogy data of the benchmark study (`theoretical-projects/benchmark/genealogy-data/`).

    python3 scripts/check_genealogy_data.py [DIRECTORY]

The CSV files are the base tables of a workbook prepared for the author (see the study's README).
This script checks what the tables claim about themselves and about each other, so that a later
edit cannot silently break a join or a count:

- every table has the row count its own `lisez-moi.csv` announces (the "Comptes" line), and the
  codes of `language_constituant` have the counts announced on the "Codes" line;
- names and lemmas are unique, and each (language, constituant, perimetre) triple appears once;
- every language, origin and constituent named in a link table exists in `language.csv` or
  `constituant.csv`;
- every value of a link table exists in its lookup table (`memorymng.csv`, …);
- the multi-valued columns of `language.csv` (values joined by "; ") equal their link tables.

It checks consistency only. It says nothing about whether a code, a relation or a source is right.
"""

from __future__ import annotations

import csv
import re
import sys
from collections import Counter, defaultdict
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
DATA = ROOT / "theoretical-projects" / "benchmark" / "genealogy-data"

DIMENSIONS = ("memorymng", "memorymodel", "runtime", "datamodel", "paradigm")
CODES = ("couvert", "partiel", "absent vérifié", "inconnu", "non applicable")


def read(directory: Path, table: str) -> list[dict[str, str]]:
    with open(directory / f"{table}.csv", encoding="utf-8", newline="") as f:
        return list(csv.DictReader(f))


def announced(directory: Path, heading: str) -> dict[str, int]:
    """Parse a "name count; name count; …" line of `lisez-moi.csv`."""
    for row in read(directory, "lisez-moi"):
        if row["Rubrique"] == heading and re.fullmatch(r"[^;]+ \d+(; [^;]+ \d+)*", row["Contenu"]):
            return {name: int(count) for name, count in
                    (item.rsplit(" ", 1) for item in row["Contenu"].split("; "))}
    raise ValueError(f"lisez-moi.csv has no counted line {heading!r}")


def split(value: str) -> set[str]:
    return set(value.split("; ")) if value else set()


def check(directory: Path = DATA) -> list[str]:
    errors: list[str] = []
    tables = {path.stem: read(directory, path.stem) for path in sorted(directory.glob("*.csv"))}

    for table, count in announced(directory, "Comptes").items():
        if table not in tables:
            errors.append(f"{table}.csv is announced with {count} rows but is missing")
        elif len(tables[table]) != count:
            errors.append(f"{table}.csv has {len(tables[table])} rows, lisez-moi announces {count}")

    links = tables["language_constituant"]
    codes = Counter(row["code"] for row in links)
    for code in set(codes) - set(CODES):
        errors.append(f"language_constituant.csv uses the unknown code {code!r}")
    for code, count in announced(directory, "Codes").items():
        if codes[code] != count:
            errors.append(f"code {code!r} is used {codes[code]} times, lisez-moi announces {count}")

    names = [row["name"] for row in tables["language"]]
    lemmas = [row["lemme"] for row in tables["constituant"]]
    for label, values in (("language.name", names), ("constituant.lemme", lemmas)):
        for value, count in Counter(values).items():
            if count > 1:
                errors.append(f"{label} {value!r} appears {count} times")
    for triple, count in Counter((r["language"], r["constituant"], r["perimetre"]) for r in links).items():
        if count > 1:
            errors.append(f"language_constituant.csv repeats {triple!r} {count} times")

    known, lemma_set = set(names), set(lemmas)
    references = [("language_constituant", "language"), ("language_origin", "language"),
                  ("language_origin", "origine")]
    references += [(f"language_{dimension}", "language") for dimension in DIMENSIONS]
    for table, column in references:
        for value in sorted({row[column] for row in tables[table]} - known):
            errors.append(f"{table}.{column} names {value!r}, which is not in language.csv")
    for value in sorted({row["constituant"] for row in links} - lemma_set):
        errors.append(f"language_constituant.constituant names {value!r}, which is not in constituant.csv")

    for dimension in DIMENSIONS:
        labels = {row["label"] for row in tables[dimension]}
        linked: dict[str, set[str]] = defaultdict(set)
        for row in tables[f"language_{dimension}"]:
            linked[row["language"]].add(row[dimension])
            if row[dimension] not in labels:
                errors.append(f"language_{dimension}.csv uses {row[dimension]!r}, "
                              f"which is not in {dimension}.csv")
        for row in tables["language"]:
            if split(row[dimension]) != linked.get(row["name"], set()):
                errors.append(f"language.csv {row['name']!r}: {dimension} differs from "
                              f"language_{dimension}.csv")

    origins: dict[str, set[str]] = defaultdict(set)
    for row in tables["language_origin"]:
        origins[row["language"]].add(row["origine"])
    for row in tables["language"]:
        if split(row["origins"]) != origins.get(row["name"], set()):
            errors.append(f"language.csv {row['name']!r}: origins differ from language_origin.csv")

    return errors


def main(argv: list[str]) -> int:
    directory = Path(argv[1]) if len(argv) > 1 else DATA
    errors = check(directory)
    for error in errors:
        print(f"error: {error}", file=sys.stderr)
    if errors:
        print(f"genealogy data check: {len(errors)} error(s)", file=sys.stderr)
        return 1
    print("genealogy data check: OK")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
