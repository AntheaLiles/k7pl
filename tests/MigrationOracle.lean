-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

import Lean.Data.Json
import K7pl.Frontend.LayeredText
import K7pl.Runtime.ExperimentalSubset

open Lean (Json toJson)
open K7pl.Frontend.LayeredText
open K7pl.Runtime.ExperimentalSubset

private def site (input : String) (s : Span) : String :=
  let chars := input.toUTF8.extract s.start.offset s.stop.offset
  let token := (String.fromUTF8? chars).getD ""
  let glyph := if token.startsWith ";" then (token.drop 1).toString else (token.take 1).toString
  s!"`{glyph}` line {s.start.line}"

private def observe (input : String) (located : Bool) (d : Diagnostic) : Array String :=
  let pair := #[d.code.code, d.code.message]
  if !located then pair else
    let atFault := site input d.span
    let location := match d.relatedSpan with
      | none => atFault
      | some related => atFault ++ " meets " ++ (site input related).replace " line " " opened line "
    pair.push location

private def atom (t : Token) : Option (Array String) :=
  match t.kind with
  | .atom .symbol => some #["Symbol", t.lexeme]
  | .atom .train => some #["Train", t.lexeme]
  | .atom .number => some #["Number", t.lexeme]
  | .string => some #["String", t.lexeme]
  | _ => none

-- Test adapter for exactly the five productions of the experimental fragment.
private partial def expression : Node → Option Expr
  | .atom _ "true" _ => some (.boolean true)
  | .atom _ "false" _ => some (.boolean false)
  | .atom _ n _ => n.toInt?.map Expr.integer
  | .group .paren children _ => do
      match children.toList with
      | [.atom _ "+" _, a, b] => return .add (← expression a) (← expression b)
      | [.atom _ "<" _, a, b] => return .lessThan (← expression a) (← expression b)
      | [.atom _ "select" _, c, a, b] =>
          return .select (← expression c) (← expression a) (← expression b)
      | _ => none
  | _ => none

private def result (nodes : Array Node) : Option String := do
  let [node] := nodes.toList | none
  let e ← expression node
  match evaluate e with
  | some (.integer n) => return toString n
  | some (.boolean b) => return toString b
  | none => return "stuck"

def main (paths : List String) : IO Unit := do
  for path in paths do
    let input ← IO.FS.readFile path
    let (tree, value) := match readTree input with
      | .error _ => (Json.null, Json.null)
      | .ok r => (toJson (r.diagnostics.map (observe input false)), toJson (result r.nodes))
    let obj := Json.mkObj [
      ("tree", tree), ("value", value),
      ("stream", toJson ((readStream input).map (observe input true))),
      ("atoms", toJson ((tokenizeTree input).filterMap atom))]
    IO.println obj.compress
