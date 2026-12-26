-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

import Lean.Data.Json.Parser
import Init.Data.String.Compare

open Lean

namespace JsonStringCompatibilityTest

/-- Lean 4.36 rejects duplicate JSON object keys rather than silently choosing one value. -/
def duplicateKeyRejected (source : String) : Bool :=
  match Json.parse source with
  | .error _ => true
  | .ok _ => false

def validObjectAccepted : Bool :=
  match Json.parse "{\"alpha\":1,\"beta\":2}" with
  | .ok (.obj _) => true
  | _ => false

/-- String order is lexicographic UTF-8 byte order, not locale collation. -/
def asciiByteOrder : Bool := "Z" < "a"

def composedAccent : String := String.singleton (Char.ofNat 0x00E9)
def decomposedAccent : String := "e" ++ String.singleton (Char.ofNat 0x0301)

/-- Lean strings preserve code-point sequences; they do not normalize Unicode. -/
def unicodeNormalizationIsNotImplicit : Bool :=
  composedAccent != decomposedAccent &&
    decomposedAccent < composedAccent &&
    composedAccent.toByteArray.size == 2 &&
    decomposedAccent.toByteArray.size == 3

/-- A supplementary-plane scalar is one character but four UTF-8 bytes. -/
def supplementaryScalarUsesUtf8 : Bool :=
  (String.singleton (Char.ofNat 0x1D11E)).toByteArray.size == 4

#guard duplicateKeyRejected "{\"x\":1,\"x\":2}"
#guard duplicateKeyRejected "{\"x\":1,\"\\u0078\":2}"
#guard validObjectAccepted
#guard asciiByteOrder
#guard unicodeNormalizationIsNotImplicit
#guard supplementaryScalarUsesUtf8

/-- Runtime checks, run by `lake test`. -/
def tests : List (String × Bool) :=
  [ ("JSON rejects duplicate object keys", duplicateKeyRejected "{\"x\":1,\"x\":2}")
  , ("JSON detects duplicate keys after escape decoding",
      duplicateKeyRejected "{\"x\":1,\"\\u0078\":2}")
  , ("JSON accepts distinct object keys", validObjectAccepted)
  , ("String ordering is bytewise, not locale-aware", asciiByteOrder)
  , ("String preserves Unicode normalization form", unicodeNormalizationIsNotImplicit)
  , ("String stores supplementary scalars as UTF-8", supplementaryScalarUsesUtf8)
  ]

end JsonStringCompatibilityTest
