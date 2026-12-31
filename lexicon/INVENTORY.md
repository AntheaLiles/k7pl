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
At EOF it reports the remaining openers from oldest to newest. Tree parse failure has its own
outcome. Only the stream reports line sites and related opener locations.

Run `make -C src/k layers-check` from the repository root. The controller
feeds each file and extracted listing to both implementations and compares
ordered code/message tuples, stream sites and the lexical classes and spellings
in the probes. The signed-number probes include doubled signs. The Lean suite
also generates 108 balanced cases. These checks do not compare arbitrary trees
node by node. The permissive backslash escape and proposed DLM-004 wording
follow the K oracle for compatibility. Changes to their normative status
require a separate specification decision.

### P3 rule audit

The source references below refer to the definitions at `dcd78272`. Lean names
are in [LayeredText](../src/K7pl/Frontend/LayeredText.lean). The executable
observations are defined in [MigrationOracle](../tests/MigrationOracle.lean).

| K production or rule | Lean counterpart and observable boundary |
|---|---|
| `layers.k` Expression, Atom, Square/Paren/BraceExp and their content lists | `parseSequence` consumes matching delimiters and constructs `Node.group` with zero or more children. Symbol and Number become atoms, String becomes `Node.text`. Atoms are legal in every group. A stray, wrong or missing closer fails the whole tree. |
| `layers.k` content alternatives and `crossings.k` extensions | `admits` accepts square in square, square or paren in paren, and all three in brace. `nestingCode` maps square→paren, square→brace and paren→brace to TOP-001, 002 and 003 respectively. The extensions make all nine pairs parseable. |
| `reader.k` Program, Atom and Train | `readTree` returns the ordered forest, including the empty program. Train is a separate atom class. `readTreeStructure` omits layer checks and is outside this comparison. |
| `tokens.k` Symbol and layout | `scanAtomEnd` and `semicolonContinuation` consume a whole run, including a semicolon paired with a symbol character. A lone semicolon is a symbol. Both scanners skip space, tab, lone CR and comments from two semicolons up to CR or LF. The tree parser skips newline tokens. |
| `tokens.k` Train and Number priority | `classifyAtom` tests the whole run. The two higher-priority languages are disjoint. `isTrain` requires one or more of the 28 glyphs or two modifiers. Other runs fall back to Symbol. |
| `tokens.k` Number alternatives | `stripSign` allows one sign on decimal, rational, complex or inf. Only bare nan qualifies. `validDigits` allows single underscores between digits, including on both sides of a rational slash. A zero denominator is lexically valid. `validUnsignedDecimal` requires digits on both sides of a point and plain digits after an optional exponent sign. `complexSplit` separates two decimals at a non-exponent sign before a final i. |
| `tokens.k` String and `stream.k` Text, OpenText | `scanString` preserves spelling, skips the character after a backslash and permits multiple lines. An open string fails the tree and emits DLM-004 at the opening quote in the stream. Lean includes a final unpaired backslash in the open token. K's escape alternative requires a following character. Exact OpenText token extent is outside the site comparison. |
| `stream.k` Stream, Item, Word, Newline and layout | `tokenizeStream` emits six ordinary delimiters and recognises all three disabled openers as single tokens. The tree retains a separate semicolon. Stream words carry extra Lean class data, ignored by `readStream`. LF and CRLF each advance one line. |
| `refusals.k` configuration, crossings, expression, inSquare, inParen, inBrace and append | `readTree` starts with no parent. Empty lists and atoms contribute no refusals. `parseSequence` appends the current crossing, the entire child result and then later siblings, even inside a refused group. Structural failure discards partial results. |
| `balance.k` LINES hooks, read and report lists | `advanceRange` counts LF in closed and open strings. Positions start on line 1. Words and closed strings contribute no report. `readStream` starts with an empty stack and appends reports in encounter order. Lean also retains columns and UTF-8 byte offsets, unavailable from K. |
| `balance.k` push, admits and crossing | Ordinary and disabled opens use the same parent test. An empty stack accepts every opener. A crossing reports the child site, then pushes the child. Quote is a diagnostic site only. |
| `balance.k` pop, stillOpen and unclosed | `consumeClose` pops a match silently. An empty stack gives DLM-002. A deeper match gives DLM-001 for each intervening frame, newest first. Without a match, DLM-003 relates the closer to the top opener and leaves the stack intact. EOF reverses the stack for DLM-001. [stack-order.k7](../tests/layers/stack-order.k7) distinguishes the two orders. |
| `codes.k` Code, Message, refusal, message and refuse | `DiagnosticCode.code` and `.message` pair each of the seven identifiers above with its French text. The controller checks K against annex A and compares Lean's ordered pairs and stream sites against K. |

K 7.1.337 warns that `admits` lacks a case for `opened(quote, _)`.
The initial stack is empty. The six opener rules call `push` only with
square, paren or brace. The OpenText rule emits `at(quote, L)` and keeps
the stack unchanged. Closing rules only retain or remove frames. Thus the
missing case is unreachable from a Stream, although the K sort permits a
manually constructed quote frame. Lean's `Delimiter` excludes that frame.

## Executable lexemes

Run `make -C src/k check`. Verso exports the expected example values as JSON.
The controller requires the same filenames in the manifest and example directory
and checks K and Lean against those values. Twelve additional probes exercise
both lazy branches, reducible operands, stuck applications and arithmetic
across both ends of the signed 64-bit range.

### P4 production audit

[ExperimentalSubset](../src/K7pl/Runtime/ExperimentalSubset.lean) defines
the relations and functions. The test adapter accepts a single expression
and uses `String.toInt?` for integer spellings. It does not import the full
lexical syntax of K's builtin INT module. The K configuration runs a
`K7Exp`, so the executable probes do not invoke `typeOf` directly.

| K declaration | Lean behaviour and limit |
|---|---|
| `literals.k` Int and Bool in K7Exp and KResult, IntType, BoolType | `Expr.integer` and `.boolean` are terminal by `successor?`. Both are values by `IsValue`. `classify?` maps every integer to `.int` and both true and false to `.bool`. |
| `add.k` (+ a b), strict, k7AddEval | `Step.addRoot` and `evaluate` add two integers with Lean Int. Classification needs two integer tags and returns `.int`. |
| `lt.k` (< a b), strict, k7LessThanEval | `Step.lessThanRoot` and `evaluate` use strict integer comparison. Classification needs two integer tags and returns `.bool`. Equal inputs give false. |
| Both strict contexts | `StrictStep.addLeft/addRight` and `ltLeft/ltRight` allow either side to reduce. `successor?` steps the right only after an integer on the left. For `(+ true (+ 1 2))` this strategy stops immediately. K can reduce the right to 3. Both yield no value. The controller checks the K residual separately. |
| `select.k` (select c a b), strict(1), k7SelectTrue and k7SelectFalse | `Step.selectCondition` and `StrictStep.guard` permit guard steps. `selectTrue` returns a and `selectFalse` returns b without forcing the other branch. An integer guard is stuck. Classification requires a Boolean and two equal ground branch types. Even when both branches lack a type, no ground tag results. |

`classify_iff` relates the partial classifier to the fragment's `HasType`.
`successor_iff` relates the chosen step to `successor?`. `strictSteps_evaluate`
preserves the partial value along finite strict reductions. These are Lean
theorems. The K probes check final literals or stuck applications with
their immediate operand sorts, values and order.

The successor equivalence theorem concerns the Lean strategy. It cannot
establish equality of intermediate traces for both K operand orders.
A large-integer regression alone cannot establish unbounded arithmetic for
the K backend. The classifier covers only the four lexeme modules.

## Local differential replay

The extended corpus passed with K 7.1.337 (LLVM), Lean 4.36.0 and Deno
2.9.10. The controller checked 25 texts, all seven codes, the lexical and
glyph probes, two examples and twelve execution probes. In particular,
addition produced 9223372036854775808 and −9223372036854775809, and the
comparison below the lower boundary returned true.

This replay used the three K definitions built by the Makefile, the
directly compiled Lean oracle and the example JSON extracted from
[`CodeArtifacts.lean`](../spec/Spec/CodeArtifacts.lean). The controller's
`check` and `examples` commands ran in an offline container assembled from
the pinned image layers. The full Lake, Verso and export jobs remain CI
checks. The [earlier CI evidence](https://github.com/AntheaLiles/k7pl/actions/runs/52974097849/job/164017444600)
covers 24 texts and seven executions on `dcd78272`.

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
