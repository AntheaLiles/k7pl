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

- `Frontend.LayeredText` tokenizes source, preserves UTF-8 byte offsets and line/column positions, reads generic delimiter trees, and independently reads sequential delimiter streams. It now exposes both strict `readTree` (which retains the legacy context-free layer refusals) and `readTreeStructure` (which validates only lexical/delimiter structure and defers layer legality).
- `Frontend.Surface` now exposes `readSurfaceStructure`, a located structural forest that does not apply layer refusals before syntactic roles are known; the existing `readProgram` remains the strict compatibility path. Neither function is yet a contextual grammar parser.
- `Language.Syntax` declares canonical syntactic domains and the 50 term constructors. It has no source parser, source spans, binder-resolution layer, or elaborator.
- `TermGrammar.lean` gives the normative abstract value/computation productions.
- `UniversalSExpressions.lean` defines the universal prefix surface language and its phase/delimiter conventions.
- `InPractice.lean` supplies concrete surface examples, including declarations, parameter lists, patterns and nested layer transitions.
- `lexicon/syntax/*.k` remains the historical executable reference for the generic layered reader and its refusal/recovery behaviour, not a complete specification of core-term elaboration.

## 3. Required pipeline

The implementation should keep the following boundaries observable and testable.

| Stage | Input | Output | Required property |
|---|---|---|---|
| 0a — lexical/structural tree reader | source text | tokens and generic forest | exact spans; token classes; comments and strings handled; structural mode does not prejudge contextual layer legality |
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

### 4.1 Source-map representation

The structural frontend now derives a deterministic preorder source map from
the located surface forest. Each entry records a surface-tree path, the
original span, an initially empty macro-expansion chain, and an optional core
path. The core path is deliberately absent until an elaborator emits a
corresponding canonical node. The relation permits one surface node to expand
to several core nodes and several source origins to contribute to one core
node.

The macro-expansion stack is ordered outermost invocation first. Expansion
must append call-site/definition-site pairs and preserve the original source
span. The current reader only creates empty stacks and does not claim to
implement macro expansion or Surface-to-Core provenance. Tests verify complete
node coverage, deterministic paths and UTF-8 byte offsets on nested Unicode
input.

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
- **Delimiter role resolution:** C5 says delimiters mark fragments only in calculation positions; in binding, pattern and literal positions they have another syntactic role. The new `readSurfaceStructure` path preserves the complete delimiter tree for this decision, but no contextual role resolver exists yet. The contextual parser must encode this distinction without weakening the independent delimiter-nesting rules. The strict `readProgram` path remains only a compatibility observation, not the future contextual parser.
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

## 10. C5 elaboration-form inventory (bounded scope)

The six entries below are exactly the six families enumerated by
`Spec.C5.ElaborationTheorem`. They are an inventory of elaboration families,
not an exhaustive lexical grammar: declarations, binders, attributes, literal
forms, patterns and type expressions still require their own productions and
context rules.

| Surface family | Stated surface role | Stated core image | Evidence status for P3 |
|---|---|---|---|
| Ordinary macro | Named, parameterised abbreviation | Substituted body | Expansion model is described; hygiene, occurrence accounting and source-origin preservation still require executable contracts and tests. |
| Glyph | Unicode point mapped by the glyph table | Associated library macro | Alias identity is stated; arity-sensitive lookup and canonical AST equality need tests against the normative glyph table. |
| Sugared form | Familiar notation for a core construction | The construction itself | The mapping is asserted in C5; each sugar needs a concrete production and a constructor-level elaboration test. |
| Actor `:on` clause | Associates a message with a pure transition | Handler inferred by the `Result` rule | An example and derivation are described; general preconditions, error cases and the exact generated handler representation need formalization. |
| R-expression / X-expression | Dense notation for a recurring pattern | Corresponding S-expression | The correspondence is stated; the complete grammar, precedence/escaping rules and round-trip tests remain to be established. |
| Point-free notation | Composition without naming the argument | Explicit core composition | Composition examples and arity principles are described; a complete arity-directed elaborator and negative ambiguity tests remain open. |

The theorem in `ElaborationTheorem.lean` is explicitly marked
`under-review` with `proofsketch` evidence. Its own note leaves the typing
and scope conditions to be stated and the commutation obligations to be
discharged. Consequently, the table above is a traceability index, not proof
that the six mappings are implemented or semantics-preserving.

For each family, implementation acceptance must eventually record:

1. a normative source location and a finite grammar/recognizer contract;
2. a deterministic elaboration function into named canonical constructors;
3. preservation of source spans and macro-origin chains;
4. positive fixtures and malformed/ill-typed negative fixtures;
5. a semantic preservation statement with discharged assumptions.

Until those records exist, a family may be structurally recognized or
documented without being claimed as fully elaborated. P3 closure requires the
actual supported subset and every exclusion to be explicit.


### Machine-readable surface-form traceability

The bounded inventory in `tests/surface-form-inventory.json` records the six C5 elaboration families, the three specialised-notation families, delimiter contexts, source references, current implementation status and unresolved obligations. It deliberately distinguishes a family being *mentioned*, having an interface or example, and having a complete parse/elaboration implementation. It is not a replacement for a formal grammar, and it makes no claim that the under-review elaboration theorem has been proved.


## 11. Canonical type-production inventory — P3.2

The machine-readable inventory `tests/type-constructor-inventory.json` records the three normative type strata against the current Lean AST schema:

- 15 value-type productions;
- 6 computation-type productions;
- 8 session-type productions;
- 29 productions in total.

Grades, effects and the tagged `TypeArgument` union are tracked separately and are not double-counted as productions of those three strata. The regression test `tests/python/test_type_constructor_inventory.py` checks the inventory against the corresponding inductive declarations in `src/K7pl/Language/Syntax.lean`.

This is a structural drift guard only. It does not define the concrete syntax of grades/effects, binders, abbreviations or type applications; it does not implement a type parser, normalization or type checking. In particular, the normative distinction between productions and abbreviations in `TypeGrammar.lean` must be preserved by any future parser. P3.2 is complete only as an inventory task; the type-parser obligation remains open.

## 12. Explicit concrete-syntax mapping gap — P3 gate

The 50 entries in `tests/term-constructor-inventory.json` are **abstract core
productions**, not concrete C5 input forms. The inventory now records this
distinction per constructor. At the current baseline, all 50 entries have
`surface_status = not-specified`, null concrete production/source,
`elaboration_status = not-specified`, null elaboration rule, and
`evidence_level = none`. These values are deliberate negative knowledge:
they prevent an abstract notation such as `(v, v)` or `c.i` from being
mistaken for a parser grammar or a proven C5 desugaring.

A constructor mapping may advance only with all of the following evidence:

1. a finite, unambiguous concrete production (or an explicit statement that
   the form is not directly surface-expressible);
2. a normative source location in C2/C3/C5, or a separately reviewed language
   design decision where the normative text is silent;
3. a deterministic elaboration rule naming the target core constructor(s);
4. positive and negative parser/elaborator fixtures;
5. a stated evidence level. Tests establish implementation behaviour, not
   semantic preservation; the latter requires a separate theorem and proof.

The machine-readable contract distinguishes `none`, `documentary`,
`tested` and `proved`. It does not permit the inventory to infer a concrete
form from the typography of the abstract grammar. The regression test checks
that all 50 entries remain explicitly ungrounded until evidence is supplied.
This is a baseline assertion, not a claim that the mappings can never be
specified.

This gate is separate from the six C5 elaboration families and the specialised
notation inventory: a family-level example does not discharge a
constructor-level mapping obligation. It is also separate from
`ERR-TOP-001`, which remains an unresolved normative conflict.

## 13. Bounded X-expression outer-form parser

C5 gives one concrete outer form: `(tag-symbole [attributs] enfants...)`, with
the attribute group optional. The frontend now exposes
`parseXExpression`, which accepts only a parenthesized sequence whose first
item is a symbolic tag. It recognises a square-delimited group in the second
position as the optional attribute group and retains all attribute and child
items as located `Expr` trees.

This is intentionally not an attribute parser or an elaborator. Attribute
key/value syntax, evaluation contexts, layer restrictions, R-expression
syntax, binding, macro expansion, and the mapping to canonical core remain
open. The parser reports typed, located errors for a missing tag, a
non-symbolic tag, and a non-parenthesized outer form. Positive and negative
fixtures cover this exact boundary. No claim is made that arbitrary
parenthesized forms can be classified as X-expressions without an expected
syntactic context.
