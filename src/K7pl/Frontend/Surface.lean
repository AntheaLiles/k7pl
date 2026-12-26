-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

import K7pl.Frontend.LayeredText

/-!
# Located universal surface syntax

This module turns the generic delimiter forest into a located universal
S-expression AST. It deliberately does not pretend that this structural pass
implements macro expansion, name resolution, typing, or core elaboration.
Delimiter meaning is exposed as a contextual query: only a delimiter in a
calculation position announces a phase boundary. In binding, pattern, and
literal positions it remains structural syntax.
-/

namespace K7pl.Frontend.Surface

open K7pl.Frontend.LayeredText

/-- Syntactic positions that determine whether a delimiter announces a layer. -/
inductive SyntacticPosition where
  | calculation
  | binding
  | pattern
  | literal
  deriving Repr, DecidableEq, BEq, Inhabited

/-- The contextual interpretation of a delimiter occurrence. -/
inductive DelimiterMeaning where
  | phaseBoundary (delimiter : Delimiter)
  | structural (delimiter : Delimiter)
  deriving Repr, DecidableEq, BEq

/-- A delimiter announces a phase only in a calculation position (C5). -/
def delimiterMeaning (position : SyntacticPosition) (delimiter : Delimiter) :
    DelimiterMeaning :=
  match position with
  | .calculation => .phaseBoundary delimiter
  | .binding | .pattern | .literal => .structural delimiter

/-- Sigils that Phase 0 interprets at the beginning of a surface atom. -/
inductive AtomSigil where
  | hashAttribute
  | label
  | questionContract
  | exclamationContract
  deriving Repr, DecidableEq, BEq

/-- Context-sensitive interpretation of an atom head, before macro expansion. -/
inductive AtomHead where
  | plain (spelling : String)
  | sigiled (sigil : AtomSigil) (name : String)
  | capture (name : String)
  deriving Repr, DecidableEq, BEq


/-- A located node of the universal prefix surface language. -/
inductive Expr where
  | atom (atomClass : AtomClass) (spelling : String) (span : Span)
  | text (spelling : String) (span : Span)
  | sequence (delimiter : Delimiter) (items : Array Expr) (span : Span)
  deriving Repr, BEq, Nonempty

/--
Interpret only leading sigils; embedded sigils remain part of an ordinary atom.
The at-sign is a capture marker only in pattern position. A bare at-sign and
email-like atoms therefore remain ordinary symbols.
-/
def atomHead? (position : SyntacticPosition) : Expr → Option AtomHead
  | .atom AtomClass.symbol spelling _ =>
      match spelling.toList with
      | '#' :: rest =>
          if rest.isEmpty then none
          else some (.sigiled .hashAttribute (String.ofList rest))
      | ':' :: rest =>
          if rest.isEmpty then none
          else some (.sigiled .label (String.ofList rest))
      | '?' :: rest =>
          if rest.isEmpty then none
          else some (.sigiled .questionContract (String.ofList rest))
      | '!' :: rest =>
          if rest.isEmpty then none
          else some (.sigiled .exclamationContract (String.ofList rest))
      | '@' :: rest =>
          if rest.isEmpty then some (.plain spelling)
          else
            match position with
            | .pattern => some (.capture (String.ofList rest))
            | _ => some (.plain spelling)
      | _ => some (.plain spelling)
  | _ => none


/-- The located surface expression forest and independent layer refusals. -/
structure Program where
  /-- Top-level surface expressions in source order. -/
  expressions : Array Expr
  /-- Layer-inclusion diagnostics retained from the structural reader. -/
  layerDiagnostics : Array Diagnostic
  deriving Repr, BEq

/-- A located delimiter tree before context-sensitive layer validation. -/
structure StructuralProgram where
  /-- Top-level expressions before contextual layer validation. -/
  expressions : Array Expr
  deriving Repr, BEq

/-- Source span of a surface expression. -/
def Expr.span : Expr → Span
  | .atom _ _ span => span
  | .text _ span => span
  | .sequence _ _ span => span

/-- The head symbol of a non-empty prefix sequence, when it is an atom. -/
def Expr.headSymbol? : Expr → Option String
  | .sequence _ items _ =>
      match items[0]? with
      | some (Expr.atom AtomClass.symbol spelling _) => some spelling
      | _ => none
  | _ => none

/-- Convert a generic reader node without changing its source span or spelling. -/
private partial def fromNode : Node → Expr
  | .atom atomClass spelling span => .atom atomClass spelling span
  | .text spelling span => .text spelling span
  | .group delimiter children span =>
      .sequence delimiter (children.map fromNode) span

/--
Parse the universal S-expression structure.

This operation validates lexical and delimiter well-formedness, preserves
layer refusals as a separate diagnostic channel, and returns a located forest.
It does not assign contextual delimiter roles or elaborate expressions.
-/
def readProgram (source : String) : Except ParseFailure Program := do
  let parsed ← readTree source
  pure {
    expressions := parsed.nodes.map fromNode
    layerDiagnostics := parsed.diagnostics
  }

/--
Read only the located surface structure, deferring phase-layer validation.

Unlike `readProgram`, this operation does not apply the context-free nesting
refusals from `readTree`. A later contextual parser must determine each
delimiter's syntactic position and decide whether it announces a phase or is
structural syntax. Malformed delimiters and unterminated strings still fail.
-/
def readSurfaceStructure (source : String) : Except ParseFailure StructuralProgram := do
  let parsed ← readTreeStructure source
  pure { expressions := parsed.nodes.map fromNode }

/-!
The structurally specified outer form of a C5 X-expression.

The attribute group is retained as surface expressions: C5 gives its position
and delimiter but does not yet provide a complete attribute grammar here.
-/
structure XExpression where
  /-- Symbolic tag at the head of the parenthesized form. -/
  tag : String
  /-- Optional square-delimited attribute expressions, kept uninterpreted. -/
  attributes : Option (Array Expr)
  /-- Child expressions following the optional attribute group. -/
  children : Array Expr
  /-- Source range of the complete X-expression. -/
  span : Span
  deriving Repr, BEq

/-- Reasons why a structural expression is not an X-expression. -/
inductive XExpressionErrorKind where
  | expectedParenthesizedForm
  | missingTag
  | tagMustBeSymbol
  deriving Repr, DecidableEq, BEq

/-- A located error from the bounded X-expression outer-form parser. -/
structure XExpressionError where
  /-- Reason for rejecting the outer form. -/
  kind : XExpressionErrorKind
  /-- Span of the rejected form or tag. -/
  span : Span
  deriving Repr, BEq

/--
Parse only the C5 X-expression outer skeleton `(tag [attributes] children...)`.

This deliberately does not parse attribute key/value syntax, interpret child
expressions, expand macros, or assign core constructors. The square group is
treated as attributes only in the second position, as specified by the C5
surface example; all remaining children retain their original located trees.
-/
def parseXExpression : Expr → Except XExpressionError XExpression
  | .sequence .paren items span =>
      match items[0]? with
      | none => .error { kind := .missingTag, span }
      | some (Expr.atom AtomClass.symbol tag _) =>
          let rest := items.extract 1 items.size
          match rest[0]? with
          | some (Expr.sequence Delimiter.square attributes _) =>
              .ok {
                tag := tag
                attributes := some attributes
                children := rest.extract 1 rest.size
                span
              }
          | _ =>
              .ok {
                tag := tag
                attributes := none
                children := rest
                span
              }
      | some tagExpression =>
          .error { kind := .tagMustBeSymbol, span := tagExpression.span }
  | expression =>
      .error {
        kind := .expectedParenthesizedForm
        span := expression.span
      }

/-- One macro-expansion step retained in source provenance. -/
structure MacroExpansionSite where
  /-- Source range of the macro invocation. -/
  callSite : Span
  /-- Source range of the macro definition that produced the expansion. -/
  definitionSite : Span
  deriving Repr, BEq

/--
Source provenance for a surface or elaborated node.

The expansion stack is ordered from the outermost macro invocation to the
innermost one. The structural reader initializes it to empty; macro expansion
must append entries rather than replacing the original source span.
-/
structure SourceOrigin where
  /-- Original source range associated with this node. -/
  primarySpan : Span
  /-- Macro expansion chain, outermost invocation first. -/
  expansionStack : Array MacroExpansionSite
  deriving Repr, BEq

/-- A path identifies a node in the parsed surface forest. -/
structure SurfacePath where
  /-- Child indices from the top-level forest to the node. -/
  indices : Array Nat
  deriving Repr, BEq

/-- A path identifies a node in the canonical core tree. -/
structure CorePath where
  /-- Child indices from the core root to the node. -/
  indices : Array Nat
  deriving Repr, BEq

/--
One provenance relation between a surface node and an optional core node.

Multiple entries may share a surface path when one macro expands to several
core nodes. Multiple origins may point to a core path when an elaborator
combines surface forms. The structural reader only fills surfacePath and
origin; corePath remains none until elaboration records the correspondence.
-/
structure SourceMapEntry where
  /-- Node path in the parsed surface forest. -/
  surfacePath : SurfacePath
  /-- Corresponding core node path, when elaboration has produced one. -/
  corePath : Option CorePath
  /-- Original source and macro-expansion provenance. -/
  origin : SourceOrigin
  deriving Repr, BEq

/-- Source-to-core provenance relations, kept in deterministic preorder. -/
structure SourceMap where
  /-- Entries in surface-tree preorder; elaboration may add core mappings. -/
  entries : Array SourceMapEntry
  deriving Repr, BEq

/-- Collect source provenance for one expression in preorder. -/
private partial def collectSourceMapEntries (path : SurfacePath) (expression : Expr) :
    Array SourceMapEntry := Id.run do
  let mut entries := #[{
    surfacePath := path
    corePath := none
    origin := { primarySpan := expression.span, expansionStack := #[] }
  }]
  if let .sequence _ items _ := expression then
    for index in [:items.size] do
      match items[index]? with
      | some child =>
          entries := entries ++ collectSourceMapEntries
            { indices := path.indices.push index } child
      | none => pure ()
  return entries

/-- Build a source map for a top-level expression forest. -/
private def sourceMapOfExpressions (expressions : Array Expr) : SourceMap := Id.run do
  let mut entries := #[]
  for index in [:expressions.size] do
    match expressions[index]? with
    | some expression =>
        entries := entries ++ collectSourceMapEntries
          { indices := #[index] } expression
    | none => pure ()
  return { entries := entries }

/-- Source provenance for every node in a successfully parsed program. -/
def Program.sourceMap (program : Program) : SourceMap :=
  sourceMapOfExpressions program.expressions

/-- Source provenance for every node before contextual layer validation. -/
def StructuralProgram.sourceMap (program : StructuralProgram) : SourceMap :=
  sourceMapOfExpressions program.expressions

/-- Count all nested surface expressions, including sequence nodes. -/
private partial def expressionCount (expression : Expr) : Nat :=
  match expression with
  | .atom _ _ _ | .text _ _ => 1
  | .sequence _ items _ => 1 + items.foldl (fun n item => n + expressionCount item) 0

/-- Total number of nodes in the surface forest. -/
def Program.nodeCount (program : Program) : Nat :=
  program.expressions.foldl (fun n expression => n + expressionCount expression) 0

end K7pl.Frontend.Surface
