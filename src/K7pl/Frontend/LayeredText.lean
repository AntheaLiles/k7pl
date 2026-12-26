-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

/-!
# Layered source reader

This is the Lean port of the layered-text reader in lexicon/syntax/.
It is not the complete K7PL core-language parser: the 49-constructor term
grammar, type grammar, and Surface-to-Core elaboration remain separate work.

The recursive tree reader and sequential stack reader are independent parsing
algorithms. Their scanners share character-classification primitives only.
-/

namespace K7pl.Frontend.LayeredText

/-- A position uses UTF-8 byte offsets and one-based Unicode-scalar line/columns. -/
structure Position where
  /-- UTF-8 byte offset from the beginning of the source. -/
  offset : Nat
  /-- One-based source line number. -/
  line : Nat
  /-- One-based column counted in Unicode scalar values. -/
  column : Nat
  deriving Repr, BEq, DecidableEq, Inhabited

/-- A half-open source range. -/
structure Span where
  /-- Inclusive start position of the half-open source range. -/
  start : Position
  /-- Exclusive end position of the half-open source range. -/
  stop : Position
  deriving Repr, BEq, DecidableEq, Inhabited

/-- One of the three layer delimiter pairs. -/
inductive Delimiter where
  | square | paren | brace
  deriving Repr, BEq, DecidableEq, Inhabited

/-- The lexical category of a non-delimiter atom. -/
inductive AtomClass where
  | symbol | train | number
  deriving Repr, BEq, DecidableEq, Inhabited

/-- Token categories retained by the source readers. -/
inductive TokenKind where
  | atom (atomClass : AtomClass)
  | string
  | unterminatedString
  | opening (delimiter : Delimiter) (disabled : Bool)
  | closing (delimiter : Delimiter)
  | newline
  deriving Repr, BEq, DecidableEq, Inhabited

/-- A token retains its spelling and exact source span. -/
structure Token where
  /-- Lexical category retained by the scanner. -/
  kind : TokenKind
  /-- Exact source spelling of the token. -/
  lexeme : String
  /-- Source range occupied by the token. -/
  span : Span
  deriving Repr, BEq, DecidableEq, Inhabited

/-- The seven refusal codes emitted by the current K readers. -/
inductive DiagnosticCode where
  | errTop001 | errTop002 | errTop003
  | errDlm001 | errDlm002 | errDlm003 | errDlm004
  deriving Repr, BEq, DecidableEq

/-- The stable external spelling of a diagnostic code. -/
def DiagnosticCode.code : DiagnosticCode → String
  | .errTop001 => "ERR-TOP-001"
  | .errTop002 => "ERR-TOP-002"
  | .errTop003 => "ERR-TOP-003"
  | .errDlm001 => "ERR-DLM-001"
  | .errDlm002 => "ERR-DLM-002"
  | .errDlm003 => "ERR-DLM-003"
  | .errDlm004 => "ERR-DLM-004"

/-- The current French diagnostic text mirrored from lexicon/syntax/codes.k. -/
def DiagnosticCode.message : DiagnosticCode → String
  | .errTop001 =>
      "Structure de couche 2 `( )` instanciée dans un bloc de couche 3 `[ ]`. Déplacer le calcul dans un `let` de couche 2 en amont."
  | .errTop002 =>
      "Structure de couche 1 `{ }` instanciée dans un bloc de couche 3 `[ ]`. Déplacer le calcul dans un bloc `{ }` de couche 1 en amont."
  | .errTop003 =>
      "Structure de couche 1 `{ }` instanciée dans un bloc de couche 2 `( )`. Déplacer le calcul dans un bloc `{ }` de couche 1 en amont."
  | .errDlm001 =>
      "Délimiteur ouvrant jamais refermé. Ajouter le délimiteur fermant de sa paire, ou retirer l'ouvrant."
  | .errDlm002 =>
      "Délimiteur fermant sans délimiteur ouvrant. Retirer le fermant, ou ajouter l'ouvrant de sa paire."
  | .errDlm003 =>
      "Délimiteur fermant d'une autre paire que les délimiteurs encore ouverts. Fermer le dernier délimiteur ouvert par le fermant de sa paire."
  | .errDlm004 =>
      "Chaîne jamais refermée : elle court jusqu'à la fin du texte. Ajouter le guillemet fermant."

/-- A diagnostic points to its source site and, optionally, a related opener. -/
structure Diagnostic where
  /-- Stable refusal or recovery code. -/
  code : DiagnosticCode
  /-- Source range at which the diagnostic is reported. -/
  span : Span
  /-- Related source range, such as the matching opener, when available. -/
  relatedSpan : Option Span := none
  deriving Repr, BEq, DecidableEq

/-- A syntactic parse failure, distinct from a language refusal after parsing. -/
structure ParseFailure where
  /-- Human-readable description of the structural parsing failure. -/
  message : String
  /-- Source range at which parsing could not continue. -/
  span : Span
  deriving Repr, BEq, DecidableEq

/-- A node in the generic three-layer source tree. -/
inductive Node where
  | atom (atomClass : AtomClass) (lexeme : String) (span : Span)
  | text (lexeme : String) (span : Span)
  | group (delimiter : Delimiter) (children : Array Node) (span : Span)
  deriving Repr, BEq

/-- A parsed forest and its forbidden-layer-inclusion diagnostics. -/
structure TreeReadResult where
  /-- Parsed top-level nodes in source order. -/
  nodes : Array Node
  /-- Layer-inclusion diagnostics emitted while reading the tree. -/
  diagnostics : Array Diagnostic
  deriving Repr, BEq

/-- A structural tree result; phase-layer legality has not been checked. -/
structure StructuralTreeReadResult where
  /-- Parsed top-level nodes before layer-inclusion validation. -/
  nodes : Array Node
  deriving Repr, BEq

private def utf8Size (c : Char) : Nat :=
  let n := c.toNat
  if n <= 0x7F then 1 else if n <= 0x7FF then 2 else if n <= 0xFFFF then 3 else 4

private def advanceRange (cs : Array Char) (start stop : Nat) (initial : Position) : Position := Id.run do
  let mut i := start
  let mut p := initial
  while i < stop do
    let c := cs[i]!
    if c == '\r' && i + 1 < stop && cs[i + 1]! == '\n' then
      p := { offset := p.offset + 2, line := p.line + 1, column := 1 }
      i := i + 2
    else if c == '\n' then
      p := { offset := p.offset + 1, line := p.line + 1, column := 1 }
      i := i + 1
    else
      p := { offset := p.offset + utf8Size c, line := p.line, column := p.column + 1 }
      i := i + 1
  return p

private def sourceSlice (cs : Array Char) (start stop : Nat) : String :=
  String.ofList ((cs.toList.drop start).take (stop - start))

private def isWhitespace (c : Char) : Bool :=
  c == ' ' || c == '\t' || c == '\r' || c == '\n'

private def openingDelimiter (c : Char) : Option Delimiter :=
  match c with
  | '[' => some .square
  | '(' => some .paren
  | '{' => some .brace
  | _ => none

private def closingDelimiter (c : Char) : Option Delimiter :=
  match c with
  | ']' => some .square
  | ')' => some .paren
  | '}' => some .brace
  | _ => none

private def isDelimiter (c : Char) : Bool :=
  (openingDelimiter c).isSome || (closingDelimiter c).isSome

/-- The normative child-delimiter relation from lexicon/syntax/layers.k. -/
def admits (parent child : Delimiter) : Bool :=
  match parent, child with
  | .square, .square => true
  | .paren, .paren => true
  | .paren, .square => true
  | .brace, _ => true
  | _, _ => false

/-- The refusal code associated with a forbidden nested delimiter. -/
def nestingCode (parent child : Delimiter) : Option DiagnosticCode :=
  match parent, child with
  | .square, .paren => some .errTop001
  | .square, .brace => some .errTop002
  | .paren, .brace => some .errTop003
  | _, _ => none

private def isDigit (c : Char) : Bool := c >= '0' && c <= '9'

private def digitTail : List Char → Bool
  | [] => true
  | c :: rest =>
      if isDigit c then digitTail rest
      else if c == '_' then
        match rest with
        | next :: tail => isDigit next && digitTail tail
        | [] => false
      else false

private def validDigits : List Char → Bool
  | first :: rest => isDigit first && digitTail rest
  | [] => false

/-- Exponent digits do not admit the underscore separators of mantissas. -/
private def plainDigits : List Char → Bool
  | first :: rest => isDigit first && rest.all isDigit
  | [] => false

private def stripSign : List Char → List Char
  | '+' :: rest => rest
  | '-' :: rest => rest
  | chars => chars

private def countChar (cs : List Char) (target : Char) : Nat :=
  (cs.filter (fun c => c == target)).length

private def splitUnique (cs : List Char) (target : Char) : Option (List Char × List Char) :=
  if countChar cs target != 1 then none
  else
    let leadingChars := cs.takeWhile (fun c => c != target)
    some (leadingChars, cs.drop (leadingChars.length + 1))

private def validMantissa (cs : List Char) : Bool :=
  match splitUnique cs '.' with
  | some (whole, fraction) => validDigits whole && validDigits fraction
  | none => validDigits cs

private def validUnsignedDecimal (cs : List Char) : Bool :=
  let exponents := countChar cs 'e' + countChar cs 'E'
  if exponents == 0 then validMantissa cs
  else if exponents == 1 then
    let marker := if countChar cs 'e' == 1 then 'e' else 'E'
    match splitUnique cs marker with
    | some (mantissa, exponent) =>
        validMantissa mantissa && plainDigits (stripSign exponent)
    | none => false
  else false

/-- A signed decimal has exactly one optional sign, before the mantissa. -/
private def validDecimal (cs : List Char) : Bool :=
  validUnsignedDecimal (stripSign cs)

private partial def complexSplit (leadingChars rest : List Char) : Bool :=
  match rest with
  | [] => false
  | current :: tail =>
      let previous := leadingChars.getLast?
      let sign := current == '+' || current == '-'
      let exponentSign := previous == some 'e' || previous == some 'E'
      let found := sign && !leadingChars.isEmpty && !exponentSign &&
        validDecimal leadingChars && validUnsignedDecimal tail
      found || complexSplit (leadingChars ++ [current]) tail

private def isNumber (text : String) : Bool :=
  let chars := text.toList
  let unsigned := stripSign chars
  if unsigned == ['i', 'n', 'f'] || chars == ['n', 'a', 'n'] then true
  else if unsigned.getLast? == some 'i' then
    complexSplit [] (unsigned.take (unsigned.length - 1))
  else
    match splitUnique unsigned '/' with
    | some (numerator, denominator) => validDigits numerator && validDigits denominator
    | none => validDecimal unsigned

private def trainGlyphs : List Char :=
  ['+', '-', '×', '÷', '⌊', '⌈', '≠', '⊏', '⊔', '⍋', '⍒', '↕', '∾', '⊣', '⊢',
   '⥊', '∧', '∨', '¬', '=', '<', '>', '≤', '≥', '⍟', '⊘', '↢', '↣', '´', '¨']

private def isTrain (cs : List Char) : Bool :=
  !cs.isEmpty && cs.all (fun c => trainGlyphs.contains c)

private def classifyAtom (text : String) : AtomClass :=
  if isNumber text then .number else if isTrain text.toList then .train else .symbol

private def scanString (cs : Array Char) (start : Nat) : Nat × Bool := Id.run do
  let mut i := start + 1
  let mut closed := false
  while i < cs.size && !closed do
    let c := cs[i]!
    if c == '\\' then
      i := if i + 1 < cs.size then i + 2 else i + 1
    else if c == '"' then
      i := i + 1
      closed := true
    else
      i := i + 1
  return (i, closed)

private def semicolonContinuation (c : Char) : Bool :=
  !isWhitespace c && !isDelimiter c && c != '"' && c != ';'

private def scanAtomEnd (cs : Array Char) (start : Nat) : Nat := Id.run do
  let mut i := start
  let mut stopped := false
  while i < cs.size && !stopped do
    let c := cs[i]!
    if isWhitespace c || isDelimiter c || c == '"' then stopped := true
    else if c == ';' then
      if i + 1 < cs.size && semicolonContinuation cs[i + 1]! then i := i + 1
      else stopped := true
    else i := i + 1
  return if i == start then start + 1 else i

private def makeToken (cs : Array Char) (kind : TokenKind) (start stop : Nat)
    (position : Position) : Token × Position :=
  let next := advanceRange cs start stop position
  let token := {
    kind := kind
    lexeme := sourceSlice cs start stop
    span := { start := position, stop := next }
  }
  (token, next)

/--
The tree-reader scanner leaves a semicolon before an opener as a Symbol token;
its following opening delimiter remains an independent token.
-/
def tokenizeTree (input : String) : Array Token := Id.run do
  let cs := input.toList.toArray
  let mut i := 0
  let mut p : Position := { offset := 0, line := 1, column := 1 }
  let mut out : Array Token := #[]
  while i < cs.size do
    let c := cs[i]!
    if c == ' ' || c == '\t' || (c == '\r' && !(i + 1 < cs.size && cs[i + 1]! == '\n')) then
      p := advanceRange cs i (i + 1) p
      i := i + 1
    else if c == '\n' || (c == '\r' && i + 1 < cs.size && cs[i + 1]! == '\n') then
      let stop := if c == '\r' then i + 2 else i + 1
      let (token, next) := makeToken cs .newline i stop p
      out := out.push token
      p := next
      i := stop
    else if c == ';' && i + 1 < cs.size && cs[i + 1]! == ';' then
      let mut stop := i + 2
      while stop < cs.size && cs[stop]! != '\n' && cs[stop]! != '\r' do stop := stop + 1
      p := advanceRange cs i stop p
      i := stop
    else if c == '"' then
      let (stop, closed) := scanString cs i
      let kind := if closed then TokenKind.string else TokenKind.unterminatedString
      let (token, next) := makeToken cs kind i stop p
      out := out.push token
      p := next
      i := stop
    else if let some d := openingDelimiter c then
      let (token, next) := makeToken cs (.opening d false) i (i + 1) p
      out := out.push token
      p := next
      i := i + 1
    else if let some d := closingDelimiter c then
      let (token, next) := makeToken cs (.closing d) i (i + 1) p
      out := out.push token
      p := next
      i := i + 1
    else
      let stop := scanAtomEnd cs i
      let spelling := sourceSlice cs i stop
      let (token, next) := makeToken cs (.atom (classifyAtom spelling)) i stop p
      out := out.push token
      p := next
      i := stop
  return out

/--
The stream-reader scanner has its own sequential token pass. It recognizes
semicolon-plus-opener as a disabled-opening marker, unlike the tree scanner.
-/
def tokenizeStream (input : String) : Array Token := Id.run do
  let cs := input.toList.toArray
  let mut i := 0
  let mut p : Position := { offset := 0, line := 1, column := 1 }
  let mut out : Array Token := #[]
  while i < cs.size do
    let c := cs[i]!
    if c == ' ' || c == '\t' || (c == '\r' && !(i + 1 < cs.size && cs[i + 1]! == '\n')) then
      p := advanceRange cs i (i + 1) p
      i := i + 1
    else if c == '\n' || (c == '\r' && i + 1 < cs.size && cs[i + 1]! == '\n') then
      let stop := if c == '\r' then i + 2 else i + 1
      let (token, next) := makeToken cs .newline i stop p
      out := out.push token
      p := next
      i := stop
    else if c == ';' && i + 1 < cs.size && cs[i + 1]! == ';' then
      let mut stop := i + 2
      while stop < cs.size && cs[stop]! != '\n' && cs[stop]! != '\r' do stop := stop + 1
      p := advanceRange cs i stop p
      i := stop
    else if c == ';' && i + 1 < cs.size && (openingDelimiter cs[i + 1]!).isSome then
      let d := (openingDelimiter cs[i + 1]!).getD .square
      let stop := i + 2
      let (token, next) := makeToken cs (.opening d true) i stop p
      out := out.push token
      p := next
      i := stop
    else if c == '"' then
      let (stop, closed) := scanString cs i
      let kind := if closed then TokenKind.string else TokenKind.unterminatedString
      let (token, next) := makeToken cs kind i stop p
      out := out.push token
      p := next
      i := stop
    else if let some d := openingDelimiter c then
      let (token, next) := makeToken cs (.opening d false) i (i + 1) p
      out := out.push token
      p := next
      i := i + 1
    else if let some d := closingDelimiter c then
      let (token, next) := makeToken cs (.closing d) i (i + 1) p
      out := out.push token
      p := next
      i := i + 1
    else
      let stop := scanAtomEnd cs i
      let spelling := sourceSlice cs i stop
      let (token, next) := makeToken cs (.atom (classifyAtom spelling)) i stop p
      out := out.push token
      p := next
      i := stop
  return out

private structure SequenceResult where
  nodes : Array Node
  nextIndex : Nat
  diagnostics : Array Diagnostic
  closingToken : Option Token
  deriving Nonempty

private def nestingDiagnostics (parent : Option Delimiter) (child : Delimiter)
    (span : Span) : Array Diagnostic :=
  match parent with
  | none => #[]
  | some p =>
      match nestingCode p child with
      | some code => #[{ code := code, span := span, relatedSpan := none }]
      | none => #[]

/-- Recursively parse a tree and emit layer errors in opening-site order. -/
private partial def parseSequence (tokens : Array Token) (start : Nat)
    (closing : Option Delimiter) (parent : Option Delimiter) (opening : Option Token)
    (checkLayers : Bool) : Except ParseFailure SequenceResult := do
  let mut nodes : Array Node := #[]
  let mut diagnostics : Array Diagnostic := #[]
  let mut i := start
  let mut finished := false
  let mut closingToken : Option Token := none
  while i < tokens.size && !finished do
    let token := tokens[i]!
    match token.kind with
    | .atom atomClass =>
        nodes := nodes.push (.atom atomClass token.lexeme token.span)
        i := i + 1
    | .string =>
        nodes := nodes.push (.text token.lexeme token.span)
        i := i + 1
    | .unterminatedString =>
        throw { message := "unterminated string literal", span := token.span }
    | .newline => i := i + 1
    | .opening d _ =>
        let here := if checkLayers then nestingDiagnostics parent d token.span else #[]
        let child ← parseSequence tokens (i + 1) (some d) (some d) (some token) checkLayers
        let closeToken ← match child.closingToken with
          | some found => pure found
          | none => throw { message := "missing closing token", span := token.span }
        let groupSpan : Span := { start := token.span.start, stop := closeToken.span.stop }
        nodes := nodes.push (.group d child.nodes groupSpan)
        diagnostics := diagnostics ++ here ++ child.diagnostics
        i := child.nextIndex
    | .closing d =>
        match closing with
        | some expected =>
            if d == expected then
              closingToken := some token
              i := i + 1
              finished := true
            else
              throw { message := "mismatched closing delimiter", span := token.span }
        | none =>
            throw { message := "closing delimiter without an opener", span := token.span }
  if !finished then
    match closing, opening with
    | some _, some token =>
        throw { message := "opening delimiter was never closed", span := token.span }
    | some _, none =>
        throw { message := "opening delimiter was never closed", span := { start := { offset := 0, line := 1, column := 1 }, stop := { offset := 0, line := 1, column := 1 } } }
    | none, _ => pure ()
  return { nodes := nodes, nextIndex := i, diagnostics := diagnostics, closingToken := closingToken }

/-- Parse a source text into a tree and collect forbidden layer inclusions. -/
def readTree (input : String) : Except ParseFailure TreeReadResult := do
  let parsed ← parseSequence (tokenizeTree input) 0 none none none true
  pure { nodes := parsed.nodes, diagnostics := parsed.diagnostics }

/--
Read delimiter structure without applying phase-layer inclusion rules.

This is the structural pass for a context-sensitive frontend: it validates
lexical and delimiter well-formedness, but leaves layer legality to a later
parser that knows whether each delimiter occurs in calculation, binding,
pattern, or literal position. The legacy `readTree` remains the strict,
context-free reader and continues to emit the three layer-refusal diagnostics.
-/
def readTreeStructure (input : String) : Except ParseFailure StructuralTreeReadResult := do
  let parsed ← parseSequence (tokenizeTree input) 0 none none none false
  pure { nodes := parsed.nodes }

private structure OpenFrame where
  delimiter : Delimiter
  token : Token

private def diagnostic (code : DiagnosticCode) (span : Span)
    (related : Option Span := none) : Diagnostic :=
  { code := code, span := span, relatedSpan := related }

/-- Close the nearest matching opener, reporting unmatched intervening opens. -/
private partial def consumeClose (stack : List OpenFrame) (delimiter : Delimiter)
    (token : Token) : List OpenFrame × Array Diagnostic :=
  match stack with
  | [] => ([], #[diagnostic .errDlm002 token.span])
  | top :: rest =>
      if top.delimiter == delimiter then (rest, #[])
      else if rest.any (fun frame => frame.delimiter == delimiter) then
        let (remaining, later) := consumeClose rest delimiter token
        (remaining, #[diagnostic .errDlm001 top.token.span] ++ later)
      else
        (stack, #[diagnostic .errDlm003 token.span (some top.token.span)])

/-- Read a text as a sequential delimiter stream and emit located refusals. -/
def readStream (input : String) : Array Diagnostic := Id.run do
  let mut stack : List OpenFrame := []
  let mut diagnostics : Array Diagnostic := #[]
  for token in tokenizeStream input do
    match token.kind with
    | .opening d _ =>
        match stack with
        | parent :: _ =>
            if !admits parent.delimiter d then
              match nestingCode parent.delimiter d with
              | some code => diagnostics := diagnostics.push (diagnostic code token.span)
              | none => pure ()
        | [] => pure ()
        stack := { delimiter := d, token := token } :: stack
    | .closing d =>
        let (remaining, found) := consumeClose stack d token
        stack := remaining
        diagnostics := diagnostics ++ found
    | .unterminatedString =>
        diagnostics := diagnostics.push (diagnostic .errDlm004 token.span)
    | .atom _ | .string | .newline => pure ()
  for frame in stack.reverse do
    diagnostics := diagnostics.push (diagnostic .errDlm001 frame.token.span)
  return diagnostics

/-- Stable code strings in diagnostic order. -/
def diagnosticCodes (diagnostics : Array Diagnostic) : Array String :=
  diagnostics.map (fun d => d.code.code)

/-- Whether the tree reader parses a source text. -/
def treeParses (input : String) : Bool :=
  match readTree input with
  | .ok _ => true
  | .error _ => false

/-- Whether the tree reader parses without forbidden layer inclusions. -/
def treeAccepts (input : String) : Bool :=
  match readTree input with
  | .ok result => result.diagnostics.isEmpty
  | .error _ => false

end K7pl.Frontend.LayeredText
