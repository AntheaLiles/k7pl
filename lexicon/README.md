<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# K7PL lexical definitions

This directory contains the experimental K definitions used to explore and execute a subset of K7PL syntax. It is not the normative language specification: \`spec/\` remains authoritative.

## Directory structure

| Location | Role |
|---|---|
| \`lexicon/lexemes/\` | Small executable definitions for literals, arithmetic addition, integer comparison and conditional selection. |
| \`lexicon/syntax/\` | Syntax-oriented definitions for balancing, codes, crossings, layers, reading, refusals, streams and tokens. |
| \`lexicon/models/\` | Executable models of selected boundaries, including the native boundary. |
| \`lexicon/lexicon.k\` | Composition of the current lexeme modules into the experimental K definition. |

## Status and limits

These files are prototypes and partial models. In particular, the type classifier in \`lexemes/literals.k\` is explicitly partial; it is not the complete K7PL typing judgement. A successful K compilation or example run establishes execution of the selected definition and examples, not correctness of the complete language.

Keep the following evidence classes separate:

- the normative claims and definitions in \`spec/\`;
- executable K definitions in this directory;
- Lean definitions and theorems in \`src/\` and \`proofs/\`;
- tests and model-checking evidence in \`tests/\` and \`models/\`.

A name shared across these artefacts does not establish semantic correspondence. Such a relation requires an explicit argument and evidence.

## Migration constraint

The Lean/Veil migration is tracked by draft PR #350 and has not yet replaced the current K pipeline. Preserve this directory until the migration has accounted for every retained lexical production, syntax rule, test fixture and dependency. Do not remove or translate a definition solely because a similarly named Lean declaration exists.

The lexical definitions and their current limits should be described with human-readable names. Internal K module names remain identifiers, not substitutes for explanatory documentation.
