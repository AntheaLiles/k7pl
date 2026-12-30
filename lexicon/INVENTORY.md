<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Lexicon inventory and migration boundaries

This directory contains 14 K source files, a model README and this inventory. It is intentionally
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

## Differential contract

The two passes observe different interfaces. The tree grammar admits six
parent/child pairs directly. The three crossing productions complete the nine
pairs for parsing, then report forbidden inclusions in traversal order.
The stream scanner recognises disabled openers as a unit. The tree scanner
keeps the semicolon separate. On a mismatched closer the stack reader searches
for the nearest compatible opener and reports intervening missing closes.
At EOF it drains the stack from the inside out. Tree parse failure has its own
outcome. Only the stream reports line sites and related opener locations.

Run `make -C src/k layers-check` from the repository root. The controller
feeds each file and extracted listing to both implementations and compares
ordered code/message tuples, stream sites and the lexical classes and spellings
in the probes. The signed-number probes include doubled signs. The Lean suite
also generates 108 balanced cases. These checks do not compare arbitrary trees
node by node. The permissive backslash escape and proposed DLM-004 wording
follow the K oracle for compatibility. Changes to their normative status
require a separate specification decision.

## Executable lexemes

Run `make -C src/k check`. Verso exports the expected example values as JSON.
The controller requires the same filenames in the manifest and example directory
and checks K and Lean against those values. Additional cases exercise a stuck
addition, comparison, both lazy branches and addition across signed 64-bit range.

| K declaration | Lean behaviour and limit |
|---|---|
| Integer and Boolean values | Values are terminal. Partial classification returns their respective tags. |
| Addition and comparison | Both require two integers. A stuck operand leaves no result. K strictness permits evaluation of either operand. Lean chooses left first. |
| Selection | Evaluate only the condition before choosing a branch. Classification separately requires a Boolean guard and matching branch types, including the unchosen branch. |

The successor equivalence theorem concerns the Lean strategy. It cannot
establish equality of intermediate traces for both K operand orders.
A large-integer regression alone cannot establish unbounded arithmetic for
the K backend. The classifier covers only the four lexeme modules.

## Normative grammar counts outside P3

The current normative formula in `spec/Spec/C3/TermGrammar.lean` enumerates
13 value alternatives and 37 computation alternatives: 50 concrete grammar
alternatives. The 49-count in `spec/Spec/C3/TypeGrammar.lean` and the C3
cross-check counts 13 values plus 36 computations governed by the C3 typing
rules. The extra computation production is `\mathbf{fix}\;v`: its typing
rule is the separately labelled C2 equation `eq:regle-fix` in
`AdjunctionsAndEnrichment.lean`, not a C3 `\textsc{...}` rule.

The reconciled inventory is therefore 49 C3 rule-governed term constructors
plus one cross-chapter fixed-point constructor, for 50 concrete term
productions in the complete term grammar. The two concrete `let` forms remain
distinct (their rules are `OneE` and `Split`); they must not be collapsed to
force a 49 count. The current cross-check verifies the C3 rule-to-grammar
direction but its reported 49 does not include the C2 fixed-point term. A
follow-up should make the cross-chapter count explicit and add a negative
regression that fails when either the `fix` production or its C2 rule is
removed.

## Evidence boundary

A green K compile, a K example run, or a parser agreement on a small fixture set
shows only that the tested definitions ran and agreed on those inputs. It does
not prove equivalence with the normative specification, full K7PL typing, or
the operational semantics. K remains a migration oracle until file-driven
differential evidence and the corresponding proof/refinement obligations pass.
