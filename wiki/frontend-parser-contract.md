<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Frontend parser contract — P3

**Status:** engineering analysis; not a normative amendment to the K7PL language specification.

## 1. Problem boundary

P3 must not collapse three distinct objects into one parser:

1. **Universal surface syntax:** the homoiconic, prefix S-expression language described in C5. It includes declarations, attributes, macro calls, patterns, literals, trains and specialised notations.
2. **Canonical core syntax:** the typed value/computation/session/type domains represented by `K7pl.Language.Syntax`. The term grammar contains 50 concrete productions: 13 values and 37 computations. Forty-nine are governed by C3; `fix` is governed by C2.
3. **Expanded/elaborated core:** the result after surface constructs and macros have been resolved into canonical core forms, with binding, typing, grades and effects checked.

The C3 term grammar is a grammar of core constructors. It is not, by itself, a complete concrete grammar for every surface form shown in C5. For example, the surface examples contain `defn`, `defactor`, `match`, `choose`, `view`, trains and attribute sigils; these are not all core constructors. Treating their spelling as direct aliases for core constructors would silently invent elaboration rules.

## 2. Existing implementation boundary

- `Frontend.LayeredText` tokenizes source, preserves UTF-8 byte offsets and line/column positions, reads generic delimiter trees, and independently reads sequential delimiter streams.
- `Language.Syntax` declares canonical syntactic domains and the 50 term constructors. It has no source parser, source spans, binder-resolution layer, or elaborator.
- `TermGrammar.lean` gives the normative abstract value/computation productions.
- `UniversalSExpressions.lean` defines the universal prefix surface language and its phase/delimiter conventions.
- `InPractice.lean` supplies concrete surface examples, including declarations, parameter lists, patterns and nested layer transitions.
- `lexicon/syntax/*.k` remains the historical executable reference for the generic layered reader and its refusal/recovery behaviour, not a complete specification of core-term elaboration.

## 3. Required pipeline

The implementation should keep the following boundaries observable and testable.

| Stage | Input | Output | Required property |
|---|---|---|---|
| 0a — lexical tree reader | source text | tokens and generic forest | exact spans; token classes; comments and strings handled |
| 0b — sequential reader | source text | ordered delimiter diagnostics | independent scanner and stack recovery; stable diagnostic order |
| 1 — contextual surface parser | generic forest | surface AST with source locations | delimiter roles resolved by syntactic position; bindings, motifs, literals and computation groups distinguished |
| 2 — macro expansion | surface AST + macro environment | expanded surface/core forms | deterministic expansion; explicit hygiene and occurrence accounting |
| 3 — core elaboration | expanded forms | canonical `Value`/`Computation` and type AST | every emitted node maps to a normative constructor; no implicit unsupported coercions |
| 4 — static validation | typed core + context | typing/grade/effect diagnostics | normative rules and source provenance retained |

The tree reader and stream reader remain independent. Agreement on common inputs is a differential property to test, not a reason to implement one as a wrapper around the other.

## 4. Source-location requirement

The canonical core AST currently contains no spans. The parser must not discard source provenance when constructing it. Use a located wrapper or a parallel source map, and retain locations for:

- every surface node and every core constructor;
- binder declarations and variable uses;
- macro call sites and expanded-origin chains;
- diagnostics emitted by parsing, expansion and elaboration.

A source span must continue to use UTF-8 byte offsets and one-based Unicode-scalar line/columns, matching `Frontend.LayeredText.Position`.

## 5. Normative and implementation constraints

- Preserve all 50 core term constructors, including distinct `letOne` and `split` forms and the C2-governed `fixPoint`.
- Do not infer that a surface operator is a core constructor merely because both appear in a prefix expression.
- Do not treat every delimiter as a layer transition without considering syntactic position. C5 explicitly distinguishes calculation positions from binding, pattern and literal positions; delimiter nesting constraints remain independently applicable.
- Keep parse failures distinct from language refusals. A well-formed generic tree may still contain a forbidden layer inclusion; a surface expression may parse but fail elaboration or typing.
- Keep the tree-reader and stream-reader diagnostics and recovery behaviour stable until differential evidence justifies a change.
- Do not claim full surface-language support while declarations, macros, trains, patterns, specialised literals or type syntax remain unimplemented.
- No changes to normative specification are implied by this implementation note.

## 6. P3 implementation sequence

1. Freeze a machine-readable inventory of surface forms and their syntactic positions from C5 and the current fixtures.
2. Define a located surface AST that is independent of the canonical core AST.
3. Implement contextual parsing for the explicitly specified surface subset; unsupported forms must produce located, typed diagnostics rather than be guessed.
4. Define and test the core subset's explicit desugaring/elaboration rules, each linked to the normative production/rule it implements.
5. Add complete type grammar parsing and binder handling as separately testable components.
6. Port all positive and negative fixtures; add generated/property tests for round-trips, malformed input, spans, delimiter recovery and constructor coverage.
7. Run the frozen K reader/checker corpus against Lean and compare trees, refusals, diagnostic order, spans and failures.
8. Close P3 only when parser agreement, negative-input behaviour and the complete core constructor mapping are evidenced. Surface forms not yet specified or implemented must be listed as explicit exclusions.

## 7. Immediate open obligations

- **Concrete syntax to core mapping:** the abstract C3 productions do not fully specify how every C5 surface construct desugars. A per-constructor mapping must cite a normative rule or be marked as a new language-design obligation.
- **Delimiter role resolution:** C5 says delimiters mark fragments only in calculation positions; in binding, pattern and literal positions they have another syntactic role. The contextual parser must encode this distinction without weakening the independent delimiter-nesting rules.
- **Macro expansion:** the surface language relies on macros and wrappers. The expansion environment, phase separation, source-origin tracking and failure model must be explicit before claims of complete surface parsing.
- **Binding representation:** the current core AST stores identifiers as strings. Capture avoidance, alpha-equivalence, shadowing and the relationship between surface names and core binders are not yet represented by a verified binding discipline.
- **Type syntax:** the core type AST exists, but parsing and normalization of grades, effects, sessions, indexed families and abbreviations remain separate obligations.
- **AST provenance:** core constructors currently have no source spans or production identifiers; an external provenance mechanism is required for diagnostics and assurance traceability.

## 8. Acceptance evidence

P3 evidence must include the exact source SHA and toolchain, the complete token/grammar/constructor inventory, per-fixture expected and actual parse trees, negative diagnostics with spans, tree/stream differential results, property-test seeds, core mapping coverage, and a list of unsupported surface forms. A green build alone is insufficient.

## 9. Normative ambiguity that blocks delimiter elaboration

The C5 source currently contains two incompatible statements about a parenthesized expression inside a square-bracketed block. In the first account of `ERR-TOP-001`, it says that a parenthesis inside `[ ]` may be legitimate when the operation is already compatible with the Cartesian fragment. A later account in the same section says that a parenthesis inside `[ ]` is never legitimate because `( )` always announces layer 2.

Source: `spec/Spec/C5/UniversalSExpressions.lean`, section `sec:c5-s-expressions-universelles` (the two paragraphs discussing the scope of `ERR-TOP-001`). This is a normative contradiction, not an implementation detail. The separate rule that delimiter meaning applies only in calculation positions does not resolve it: a parenthesized calculation is precisely the disputed case.

**Implementation decision:** do not silently choose either reading. Preserve the existing reader behaviour as a provisional compatibility observation, keep the disputed case explicit in the fixture corpus, and treat its normative resolution as a blocking language-design obligation. The parser must not claim conformance for this case until the specification is amended or clarified. No normative source has been changed by this engineering note.
