<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Lexicon inventory and migration boundaries

This directory contains 14 K source files and this inventory. It is intentionally
retained during the Lean migration. The normative language specification is in
`spec/`; executable K definitions are migration references, not proof of
correspondence with the specification.

## File roles

| File | Current role | Migration treatment |
|---|---|---|
| `lexicon/lexicon.k` | Composes the four executable lexeme modules into the experimental K configuration. | K-specific build composition; preserve as provenance until K retirement, then archive or remove with its build consumers. |
| `lexicon/lexemes/literals.k` | Defines the prototype's integer/Boolean literals and a deliberately partial `typeOf` classifier. | Differential oracle for the supported literal subset; not the normative typing relation. |
| `lexicon/lexemes/add.k` | Defines prefix addition, its strictness, rewrite rule and partial type classifier. | Differential oracle for addition; retain source production and evaluation evidence until compared with Lean. |
| `lexicon/lexemes/lt.k` | Defines prefix integer comparison, strictness, rewrite rule and partial type classifier. | Differential oracle for comparison; retain until compared with Lean. |
| `lexicon/lexemes/select.k` | Defines prefix conditional selection; only the condition is strict. | Differential oracle for branch selection and non-evaluation of the unchosen branch. |
| `lexicon/models/native-boundary.k` | Non-normative K7OS native-boundary profile with its own `<os>` configuration and protected/service cells. | Separate operational model, not part of the K7PL language frontend or core semantics. Its migration belongs with model/refinement work. |
| `lexicon/syntax/layers.k` | Three-layer nested-expression grammar for square, parenthesis and brace groups. | Language-neutral grammar contract to reproduce and test in Lean. |
| `lexicon/syntax/crossings.k` | Adds the three forbidden layer inclusions so they can be parsed and reported as refusals. | Language-neutral refusal contract; preserve the distinction between parseability and layer acceptance. |
| `lexicon/syntax/reader.k` | Program/atom grammar and separate Train token class. | Frontend contract; compare with Lean tokenization and AST construction. |
| `lexicon/syntax/tokens.k` | Tree-reader lexical rules for Symbol, Train, Number, String and comments. | Primary lexical reference for Lean differential tests; some escape decisions remain proposals in the source comments. |
| `lexicon/syntax/stream.k` | Sequential stream token grammar, disabled-open markers and scanner syntax. | Independent reader contract; do not reduce it to an alias of the tree parser. |
| `lexicon/syntax/balance.k` | Stack reader, source-line tracking, delimiter recovery and stream-level refusals. | Independent sequential-reader reference; preserve its recovery policy and diagnostic ordering. |
| `lexicon/syntax/refusals.k` | Recursive tree traversal and nested layer-refusal collection. | Tree-reader semantic reference; compare refusal order and nested traversal. |
| `lexicon/syntax/codes.k` | Stable refusal codes and French diagnostic messages. | Preserve exact identifiers/messages; the source itself marks the DLM-004 message as a proposal. |

## Current Lean coverage

`src/K7pl/Frontend/LayeredText.lean` now contains a first Lean implementation of
the **layered-text reader**, not the complete K7PL core-language parser. It has
separate tree and stream token passes, source spans, a generic nested-group tree,
the three layer-inclusion codes, four delimiter/string codes, and the historical
nearest-matching-opener recovery rule. The current Lean tests exercise
representative historical cases in `tests/FrontendTest.lean`.

This does not yet provide:
- a canonical AST for the normative value/computation grammar;
- Surface-to-Core elaboration or a normative typing derivation;
- a file-driven differential runner over every historical `.k7` fixture;
- property-based generators, round-trip laws or Plausible integration;
- a reviewed disposition for every K-only build artefact.

## Grammar-count issue to resolve before the canonical AST

The current normative formula in `spec/Spec/C3/TermGrammar.lean` enumerates
13 value alternatives and 37 computation alternatives: 50 concrete grammar
alternatives. A previous migration-plan description called this a 49-constructor
grammar. Those statements are not presently reconciled. One possible source of
a grouping difference is whether the two concrete `let` pattern forms are
represented by a single AST constructor plus a pattern type, but the grammar
does not by itself mandate that implementation choice. The canonical AST must
not be fixed to 49 constructors until the grouping decision is explicitly
recorded and the production-to-constructor mapping is reviewed.

## Evidence boundary

A green K compile, a K example run, or a parser agreement on a small fixture set
shows only that the tested definitions ran and agreed on those inputs. It does
not prove equivalence with the normative specification, full K7PL typing, or
the operational semantics. K remains a migration oracle until file-driven
differential evidence and the corresponding proof/refinement obligations pass.
