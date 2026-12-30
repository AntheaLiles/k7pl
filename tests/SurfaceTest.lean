-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

import K7pl.Frontend.Surface

namespace SurfaceTest

open K7pl.Frontend.LayeredText
open K7pl.Frontend.Surface

/-- Runtime checks for the located universal surface reader. -/
def tests : List (String × Bool) :=
  [("prefix expressions retain their head and nested tree",
      match readProgram "[add 1 [mul 2 3]]" with
      | .ok program =>
          program.nodeCount == 7 &&
          match program.expressions[0]? with
          | some expression =>
              expression.headSymbol? == some "add" &&
              match expression with
              | K7pl.Frontend.Surface.Expr.sequence K7pl.Frontend.LayeredText.Delimiter.square items _ =>
                  items[0]?.map K7pl.Frontend.Surface.Expr.headSymbol? == some none &&
                  items[2]?.map K7pl.Frontend.Surface.Expr.headSymbol? == some (some "mul")
              | _ => false
          | none => false
      | .error _ => false),
   ("source spans survive conversion to surface nodes",
      match readProgram "🦊 [x]" with
      | .ok program =>
          match program.expressions[1]? with
          | some (K7pl.Frontend.Surface.Expr.sequence K7pl.Frontend.LayeredText.Delimiter.square _ span) =>
              span.start.offset == 5 && span.start.column == 3 &&
              span.stop.offset == 8
          | _ => false
      | .error _ => false),
   ("forbidden layer nesting remains a refusal, not a parse failure",
      match readProgram "[f (g x)]" with
      | .ok program =>
          program.expressions.size == 1 &&
          diagnosticCodes program.layerDiagnostics == #["ERR-TOP-001"]
      | .error _ => false),
   ("malformed delimiter structure remains a located parse failure",
      match readProgram "[f (g]" with
      | .error failure => failure.span.start.offset == 5
      | .ok _ => false),
   ("leading sigils are interpreted without rewriting embedded sigils",
      let p : Span := default
      atomHead? .calculation (.atom .symbol "?increment-bounded" p) ==
          some (.sigiled .questionContract "increment-bounded") &&
      atomHead? .calculation (.atom .symbol ":state" p) ==
          some (.sigiled .label "state") &&
      atomHead? .calculation (.atom .symbol "name@domain" p) ==
          some (.plain "name@domain") &&
      atomHead? .pattern (.atom .symbol "@message" p) ==
          some (.capture "message") &&
      atomHead? .literal (.atom .symbol "@message" p) ==
          some (.plain "@message") &&
      atomHead? .pattern (.atom .symbol "@" p) ==
          some (.plain "@") &&
      atomHead? .calculation (.atom .symbol "#tag" p) ==
          some (.sigiled .hashAttribute "tag") &&
      atomHead? .calculation (.atom .symbol "!ensures" p) ==
          some (.sigiled .exclamationContract "ensures")),
   ("delimiter interpretation depends on syntactic position",
      delimiterMeaning .calculation .square == .phaseBoundary .square &&
      delimiterMeaning .binding .square == .structural .square &&
      delimiterMeaning .pattern .brace == .structural .brace &&
      delimiterMeaning .literal .paren == .structural .paren),
   ("structural surface read defers layer inclusion until context is known",
      match readSurfaceStructure "[f (g x)]" with
      | .ok program =>
          match program.expressions[0]? with
          | some (K7pl.Frontend.Surface.Expr.sequence K7pl.Frontend.LayeredText.Delimiter.square items _) =>
              match items[1]? with
              | some (K7pl.Frontend.Surface.Expr.sequence K7pl.Frontend.LayeredText.Delimiter.paren _ _) => true
              | _ => false
          | _ => false
      | .error _ => false),
   ("X-expression outer form parses a symbolic tag, attributes and children",
      match readSurfaceStructure "(node [id 7 role item] child)" with
      | .ok program =>
          match program.expressions[0]? with
          | some expression =>
              match parseXExpression expression with
              | .ok parsed =>
                  parsed.tag == "node" &&
                  parsed.attributes.map Array.size == some 4 &&
                  parsed.children.size == 1 &&
                  parsed.span == expression.span
              | .error _ => false
          | none => false
      | .error _ => false),
   ("X-expression outer form accepts an omitted attribute group",
      match readSurfaceStructure "(node child)" with
      | .ok program =>
          match program.expressions[0]? with
          | some expression =>
              match parseXExpression expression with
              | .ok parsed =>
                  parsed.tag == "node" && parsed.attributes.isNone &&
                  parsed.children.size == 1
              | .error _ => false
          | none => false
      | .error _ => false),
   ("X-expression parser reports a missing tag at the enclosing form",
      match readSurfaceStructure "()" with
      | .ok program =>
          match program.expressions[0]? with
          | some expression =>
              match parseXExpression expression with
              | .error failure =>
                  failure.kind == .missingTag && failure.span == expression.span
              | .ok _ => false
          | none => false
      | .error _ => false),
   ("X-expression parser rejects a non-symbolic tag",
      match readSurfaceStructure "(\"not-a-tag\")" with
      | .ok program =>
          match program.expressions[0]? with
          | some expression =>
              match parseXExpression expression with
              | .error failure => failure.kind == .tagMustBeSymbol
              | .ok _ => false
          | none => false
      | .error _ => false),
   ("X-expression parser does not accept a square-delimited outer form",
      match readSurfaceStructure "[node child]" with
      | .ok program =>
          match program.expressions[0]? with
          | some expression =>
              match parseXExpression expression with
              | .error failure => failure.kind == .expectedParenthesizedForm
              | .ok _ => false
          | none => false
      | .error _ => false),
   ("structural source map records every node and preserves provenance paths",
      match readSurfaceStructure "🦊 [f [g x]]" with
      | .ok program =>
          let entries := program.sourceMap.entries
          entries.size == 6 &&
          entries[0]?.map (fun entry => entry.surfacePath.indices) == some #[0] &&
          entries[1]?.map (fun entry => entry.surfacePath.indices) == some #[1] &&
          entries[3]?.map (fun entry => entry.surfacePath.indices) == some #[1, 1] &&
          entries[3]?.map (fun entry => entry.origin.primarySpan.start.offset) == some 8 &&
          entries.all (fun entry => entry.corePath.isNone && entry.origin.expansionStack.isEmpty)
      | .error _ => false),
   ("structural surface read still rejects malformed delimiters",
      match readSurfaceStructure "[f (g]" with
      | .error failure => failure.span.start.offset == 5
      | .ok _ => false),
   ("structural surface read preserves UTF-8 byte spans",
      match readSurfaceStructure "🦊 [x]" with
      | .ok program =>
          match program.expressions[1]? with
          | some (K7pl.Frontend.Surface.Expr.sequence K7pl.Frontend.LayeredText.Delimiter.square _ span) =>
              span.start.offset == 5 && span.start.column == 3 && span.stop.offset == 8
          | _ => false
      | .error _ => false)]

#guard atomHead? .calculation (.atom .symbol "?increment-bounded" default) ==
  some (.sigiled .questionContract "increment-bounded")
#guard atomHead? .pattern (.atom .symbol "@message" default) == some (.capture "message")
#guard atomHead? .literal (.atom .symbol "@message" default) == some (.plain "@message")
#guard delimiterMeaning .calculation .square == .phaseBoundary .square
#guard delimiterMeaning .binding .square == .structural .square
#guard delimiterMeaning .pattern .brace == .structural .brace
#guard delimiterMeaning .literal .paren == .structural .paren

#guard match readProgram "[f (g x)]" with
  | .ok program => diagnosticCodes program.layerDiagnostics == #["ERR-TOP-001"]
  | .error _ => false

#guard match readSurfaceStructure "[f (g x)]" with
  | .ok program =>
      match program.expressions[0]? with
      | some (K7pl.Frontend.Surface.Expr.sequence K7pl.Frontend.LayeredText.Delimiter.square items _) =>
          match items[1]? with
          | some (K7pl.Frontend.Surface.Expr.sequence K7pl.Frontend.LayeredText.Delimiter.paren _ _) => true
          | _ => false
      | _ => false
  | .error _ => false

#guard match readSurfaceStructure "[f (g]" with
  | .error failure => failure.span.start.offset == 5
  | .ok _ => false

#guard match readSurfaceStructure "🦊 [x]" with
  | .ok program =>
      match program.expressions[1]? with
      | some (K7pl.Frontend.Surface.Expr.sequence K7pl.Frontend.LayeredText.Delimiter.square _ span) =>
          span.start.offset == 5 && span.start.column == 3 && span.stop.offset == 8
      | _ => false
  | .error _ => false

#guard match readSurfaceStructure "🦊 [f [g x]]" with
  | .ok program =>
      let entries := program.sourceMap.entries
      entries.size == 6 &&
      entries[3]?.map (fun entry => entry.surfacePath.indices) == some #[1, 1] &&
      entries[3]?.map (fun entry => entry.origin.primarySpan.start.offset) == some 8 &&
      entries.all (fun entry => entry.corePath.isNone && entry.origin.expansionStack.isEmpty)
  | .error _ => false

-- The surface reader keeps each atom of [id 7] until an attribute grammar is defined.
#guard match readSurfaceStructure "(node [id 7] child)" with
  | .ok program =>
      match program.expressions[0]? with
      | some expression =>
          match parseXExpression expression with
          | .ok parsed =>
              parsed.tag == "node" && parsed.attributes.map Array.size == some 2 &&
              parsed.children.size == 1
          | .error _ => false
      | none => false
  | .error _ => false

#guard match readSurfaceStructure "()" with
  | .ok program =>
      match program.expressions[0]? with
      | some expression =>
          match parseXExpression expression with
          | .error failure => failure.kind == .missingTag
          | .ok _ => false
      | none => false
  | .error _ => false

#guard match readSurfaceStructure "(\"not-a-tag\")" with
  | .ok program =>
      match program.expressions[0]? with
      | some expression =>
          match parseXExpression expression with
          | .error failure => failure.kind == .tagMustBeSymbol
          | .ok _ => false
      | none => false
  | .error _ => false

#guard match readProgram "" with
  | .ok program => program.expressions.isEmpty && program.nodeCount == 0
  | .error _ => false

#guard match readProgram "[add 1]" with
  | .ok program => program.expressions[0]?.map K7pl.Frontend.Surface.Expr.headSymbol? == some (some "add")
  | .error _ => false

end SurfaceTest
