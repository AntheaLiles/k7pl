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
  | some ⟨.atom class, _, _⟩ => some class
  | _ => none

/-- The source start position of a token at the requested index. -/
def tokenStart (tokens : Array Token) (index : Nat) : Option Position :=
  (tokens[index]?).map (fun token => token.span.start)

/-- Runtime checks for tree/stack agreement and token/source-span contracts. -/
def tests : List (String × Bool) :=
  [("tree and stack readers agree on nested layer refusals",
      treeCodes "[f (g {h})]" == streamCodes "[f (g {h})]"),
   ("tree reader rejects an unbalanced group", treeHasParseFailure "[f (g]"),
   ("stream reader locates an unmatched opener",
      streamCodes "[f" == #["ERR-DLM-001"]),
   ("stream reader locates a mismatched closer",
      streamCodes "[f)" == #["ERR-DLM-003", "ERR-DLM-001"]),
   ("stream reader reports unterminated strings",
      streamCodes "(\"open" == #["ERR-DLM-004", "ERR-DLM-001"])]

#guard treeCodes "{f (g [h])}" == #[]
#guard treeCodes "[f (g {h})]" == #["ERR-TOP-001", "ERR-TOP-003"]
#guard streamCodes "[f (g {h})]" == #["ERR-TOP-001", "ERR-TOP-003"]
#guard treeAccepts "{f (g [h])}"
#guard treeHasParseFailure "[f (g]"
#guard streamCodes "[f" == #["ERR-DLM-001"]
#guard streamCodes "f]" == #["ERR-DLM-002"]
#guard streamCodes "[f)" == #["ERR-DLM-003", "ERR-DLM-001"]
#guard streamCodes "(\"open" == #["ERR-DLM-004", "ERR-DLM-001"]

-- The two scanners intentionally represent disabled groups differently.
#guard (tokenizeTree ";[x]").size == 4
#guard (tokenizeStream ";[x]").size == 3
#guard streamCodes ";[x]" == #[]

#guard firstAtomClass (tokenizeTree "42") == some .number
#guard firstAtomClass (tokenizeTree "3+4i") == some .number
#guard firstAtomClass (tokenizeTree "++") == some .train
#guard firstAtomClass (tokenizeTree "name") == some .symbol
#guard firstAtomClass (tokenizeTree "+inf") == some .number
#guard firstAtomClass (tokenizeTree "nan") == some .number
#guard firstAtomClass (tokenizeTree "+nan") == some .symbol
#guard firstAtomClass (tokenizeTree "1_2/3_4") == some .number
#guard firstAtomClass (tokenizeTree "1_2e+3") == some .number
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

end FrontendTest
