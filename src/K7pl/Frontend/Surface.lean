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
  | attribute (sigil : AtomSigil) (name : String)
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
          else some (.attribute .hashAttribute (String.ofList rest))
      | ':' :: rest =>
          if rest.isEmpty then none
          else some (.attribute .label (String.ofList rest))
      | '?' :: rest =>
          if rest.isEmpty then none
          else some (.attribute .questionContract (String.ofList rest))
      | '!' :: rest =>
          if rest.isEmpty then none
          else some (.attribute .exclamationContract (String.ofList rest))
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

/-- Count all nested surface expressions, including sequence nodes. -/
private partial def expressionCount (expression : Expr) : Nat :=
  match expression with
  | .atom _ _ _ | .text _ _ => 1
  | .sequence _ items _ => 1 + items.foldl (fun n item => n + expressionCount item) 0

/-- Total number of nodes in the surface forest. -/
def Program.nodeCount (program : Program) : Nat :=
  program.expressions.foldl (fun n expression => n + expressionCount expression) 0

end K7pl.Frontend.Surface
