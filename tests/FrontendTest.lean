-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

import K7pl.Frontend.LayeredText

namespace FrontendTest

open K7pl.Frontend.LayeredText

/-- Diagnostic codes emitted by the tree reader, or none when parsing fails. -/
def treeCodes (source : String) : Array String :=
  match readTree source with
  | .ok result => diagnosticCodes result.diagnostics
  | .error _ => #[]

/-- Diagnostic codes emitted by the sequential stack reader. -/
def streamCodes (source : String) : Array String :=
  diagnosticCodes (readStream source)

/-- Whether the tree reader rejects malformed delimiter structure as a parse error. -/
def treeHasParseFailure (source : String) : Bool :=
  match readTree source with
  | .ok _ => false
  | .error _ => true

/-- The first token's lexical class, when it is an atom. -/
def firstAtomClass (tokens : Array Token) : Option AtomClass :=
  match tokens[0]? with
  | some token =>
      match token.kind with
      | .atom atomClass => some atomClass
      | _ => none
  | none => none

/-- Collect the source spellings of every atom, omitting delimiters and text. -/
def atomLexemes (tokens : Array Token) : Array String :=
  tokens.foldl (fun found token =>
    match token.kind with
    | .atom _ => found.push token.lexeme
    | _ => found) #[]

/-- Collect lexical classes in source order. -/
def atomClasses (tokens : Array Token) : Array AtomClass :=
  tokens.foldl (fun found token =>
    match token.kind with
    | .atom atomClass => found.push atomClass
    | _ => found) #[]

/-- Count closed string tokens, including strings that contain line breaks. -/
def stringTokenCount (tokens : Array Token) : Nat :=
  (tokens.filter fun token =>
    match token.kind with
    | .string => true
    | _ => false).size

/-- The source start position of a token at the requested index. -/
def tokenStart (tokens : Array Token) (index : Nat) : Option Position :=
  (tokens[index]?).map (fun token => token.span.start)

/-- The line of the first sequential-reader diagnostic, or zero when absent. -/
def firstDiagnosticLine (source : String) : Nat :=
  match (readStream source)[0]? with
  | some diagnostic => diagnostic.span.start.line
  | none => 0

/-- The two independent token passes agree on inputs without disabled-group markers. -/
def tokenizerParityCorpus : List String :=
  ["[f [g x]]",
   "(f (g [x]))",
   "{record {} (list () [vector []])}",
   "[f ;; comment with ( [ { and \" quotes\r\n (g x)]",
   "\"string with ( [ { delimiters, escaped \\\" quote and é ≠\"",
   "42 -2 3.25 1.5e-3 1_000_000 1/3 3+4i -1.5-2i inf -inf nan",
   "+ - × ÷ ⌊ ⌈ ≠ ⊏ ⊔ ⍋ ⍒ ↕ ∾ ⊣ ⊢ ⥊ ∧ ∨ ¬ = < > ≤ ≥ ⍟ ⊘ ↢ ↣ ´ ¨",
   "a; a;b increase-counter x-1 ^= ?pure !impure :label @linear #comptime",
   "[alpha\r\n(beta\r\n  🦊)]",
   "{a\rb\n[c]}"]

/-- Runtime checks for the historical reader and lexer fixture families. -/
def tests : List (String × Bool) :=
  [("tree and stream tokenizers agree across the shared lexical corpus",
      tokenizerParityCorpus.all (fun source => tokenizeTree source == tokenizeStream source)),
   ("all three forbidden layer inclusions are diagnosed",
      treeCodes "[f (g x)]" == #["ERR-TOP-001"] &&
      treeCodes "[f {g x}]" == #["ERR-TOP-002"] &&
      treeCodes "(f {g x})" == #["ERR-TOP-003"]),
   ("tree and stack readers agree on nested layer refusals",
      treeCodes "[f (g {h})]" == streamCodes "[f (g {h})]"),
   ("empty and doubled groups remain valid",
      treeAccepts "{record {} (list () [vector []]) [[matrix [1 2] [3 4]]]}"),
   ("comments do not expose their delimiters or quotes",
      treeAccepts "(run this ;; not this ( [ { \" \n  and this\n  [a;b ; c])"),
   ("disabled groups are read and checked by the stream reader",
      streamCodes "(f ;[g x] y)" == #[] &&
      streamCodes "[f ;(g x) y]" == #["ERR-TOP-001"]),
   ("tree reader rejects an unbalanced group", treeHasParseFailure "[f (g]"),
   ("stream reader reports an unmatched opener",
      streamCodes "[f" == #["ERR-DLM-001"]),
   ("stream reader reports an unmatched closer",
      streamCodes "f]" == #["ERR-DLM-002"]),
   ("stream reader recovers by closing the nearest matching opener",
      streamCodes "{f (g\n   [h x)}" == #["ERR-DLM-001"] &&
      firstDiagnosticLine "{f (g\n   [h x)}" == 2),
   ("stream reader reports a mismatched closer and remaining opener",
      streamCodes "[f)" == #["ERR-DLM-003", "ERR-DLM-001"]),
   ("stream reader reports unterminated strings and open groups",
      streamCodes "(\"open" == #["ERR-DLM-004", "ERR-DLM-001"]),
   ("a multiline string preserves following source line numbers",
      stringTokenCount (tokenizeTree "(f \"first line\nsecond line\")\n(g x") == 1 &&
      firstDiagnosticLine "(f \"first line\nsecond line\")\n(g x" == 3)]

-- Independent tree and stream token passes agree where no disabled-group
-- marker is present; this corpus spans nesting, comments, strings, numbers,
-- glyphs, symbol boundaries, Unicode and CR/LF/CRLF positions.
#guard tokenizerParityCorpus.all (fun source => tokenizeTree source == tokenizeStream source)

-- All three forbidden layer inclusions, and the nested refusal in an already
-- refused child, are retained in source order.
#guard treeCodes "{f (g [h])}" == #[]
#guard treeCodes "[f (g {h})]" == #["ERR-TOP-001", "ERR-TOP-003"]
#guard streamCodes "[f (g {h})]" == #["ERR-TOP-001", "ERR-TOP-003"]
#guard treeCodes "[f (g x)]" == #["ERR-TOP-001"]
#guard treeCodes "[f {g x}]" == #["ERR-TOP-002"]
#guard treeCodes "(f {g x})" == #["ERR-TOP-003"]
#guard treeAccepts "{f (g [h])}"
#guard treeAccepts "{record {} (list () [vector []]) [[matrix [1 2] [3 4]]] }"

-- Comments, empty groups, doubled groups and disabled groups from tests/layers/.
#guard treeAccepts "(run this ;; not this ( [ { \" \n  and this\n  [a;b ; c])"
#guard streamCodes "(f ;[g x] y)" == #[]
#guard streamCodes "[f ;(g x) y]" == #["ERR-TOP-001"]

-- Delimiter errors and the recovery rule from tests/layers/.
#guard streamCodes "[f" == #["ERR-DLM-001"]
#guard streamCodes "f]" == #["ERR-DLM-002"]
#guard streamCodes "[f)" == #["ERR-DLM-003", "ERR-DLM-001"]
#guard streamCodes "{f (g\n   [h x)}" == #["ERR-DLM-001"]
#guard firstDiagnosticLine "{f (g\n   [h x)}" == 2
-- Recovery pops the nearest intervening frames first. At EOF the oldest
-- frame is reported first, including after a mismatch that kept the stack.
#guard (readStream "{\n (\n  ;[}").map (·.span.start.line) == #[3, 2]
private def mismatch := readStream ";{\n ;(\n  ]"
#guard diagnosticCodes mismatch == #["ERR-DLM-003", "ERR-DLM-001", "ERR-DLM-001"]
#guard mismatch.map (·.span.start.line) == #[3, 1, 2]
#guard (mismatch[0]?.bind (·.relatedSpan)).map (·.start.line) == some 2
#guard streamCodes "(\"open" == #["ERR-DLM-004", "ERR-DLM-001"]
#guard stringTokenCount (tokenizeTree "(f \"first line\nsecond line\")\n(g x") == 1
#guard stringTokenCount (tokenizeTree "(\"a string with ( [ { delimiters, a \\\"quote\\\" and accents: é ≠\")") == 1
#guard firstDiagnosticLine "(f \"first line\nsecond line\")\n(g x" == 3

-- Number lexical classes from tests/lexical/classes.k7.
#guard atomClasses (tokenizeTree "42 -2 3.25 1.5e-3 1_000_000") ==
  #[.number, .number, .number, .number, .number]
#guard atomClasses (tokenizeTree "1/3 3+4i -1.5-2i inf -inf nan") ==
  #[.number, .number, .number, .number, .number, .number]
#guard firstAtomClass (tokenizeTree "3+-4i") == some .symbol
#guard firstAtomClass (tokenizeTree "3--4i") == some .symbol
#guard firstAtomClass (tokenizeTree "3+4e1_0i") == some .symbol
#guard firstAtomClass (tokenizeTree "3+4e10i") == some .number
#guard atomClasses (tokenizeTree "+inf") == #[.number]
#guard atomClasses (tokenizeTree "+nan") == #[.symbol]

-- Train glyphs and symbol boundaries, including embedded/standalone semicolons.
#guard atomClasses (tokenizeTree "+ - +´÷≠ <= ≠¨") ==
  #[.train, .train, .train, .train, .train]
#guard atomClasses (tokenizeTree "increase-counter x-1 ^= ?pure !impure :label @linear #comptime") ==
  #[.symbol, .symbol, .symbol, .symbol, .symbol, .symbol, .symbol, .symbol]
#guard atomClasses (tokenizeTree "1__0 0x1F infinity a; a;b") ==
  #[.symbol, .symbol, .symbol, .symbol, .symbol, .symbol]
#guard atomLexemes (tokenizeTree "a; a;b") == #["a", ";", "a;b"]
#guard atomClasses (tokenizeTree "c/users/me/My%20Documents/notes dos") ==
  #[.symbol, .symbol]
#guard firstAtomClass (tokenizeTree "1e1_2") == some .symbol

-- Line/column locations are one-based; byte offsets count UTF-8 bytes.
#guard tokenStart (tokenizeTree "[a\n (b)]") 3 ==
  some { offset := 4, line := 2, column := 2 }
#guard tokenStart (tokenizeTree "🦊 x") 1 ==
  some { offset := 5, line := 1, column := 3 }

-- A lone CR is layout; LF and CRLF are the two Newline forms.
#guard tokenStart (tokenizeTree "[a\rb]") 2 ==
  some { offset := 3, line := 1, column := 4 }
#guard tokenStart (tokenizeTree "[a\r\nb]") 3 ==
  some { offset := 4, line := 2, column := 1 }

-- All pairs, with and without disabled openings, and a second nested crossing.
private def groups : List (String × String) := [("[", "]"), ("(", ")"), ("{", "}")]

private def nestingAgreement : Bool :=
  groups.all fun a => groups.all fun b => groups.all fun c =>
    ["", ";"].all fun beforeB => ["", ";"].all fun beforeC =>
      let text := a.1 ++ beforeB ++ b.1 ++ beforeC ++ c.1 ++ "x" ++ c.2 ++ b.2 ++ a.2
      treeParses text && treeCodes text == streamCodes text

#guard nestingAgreement
#guard atomClasses (tokenizeTree "--1 +-2 -+3 --3+4i") ==
  #[.symbol, .symbol, .symbol, .symbol]

end FrontendTest
