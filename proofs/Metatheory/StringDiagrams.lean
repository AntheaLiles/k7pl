-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
Delpeuch and Vicary, delpeuchVicaryPlanar2022, p. 10:4, equations (1.1)–(1.10).
https://arxiv.org/pdf/1804.07832#page=4
Only the scalar fragment of a strict monoidal category is used: S represents
endomorphisms of the tensor unit. Both operations have the same unit.
This calculation proves neither coherence nor an exchange of session endpoints.
-/

namespace K7PL.Proofs.Metatheory.StringDiagrams

theorem scalar_exchange {S : Type} (seq par : S → S → S) (e : S)
    (seqL : ∀ a, seq e a = a) (seqR : ∀ a, seq a e = a)
    (parL : ∀ a, par e a = a) (parR : ∀ a, par a e = a)
    (exchange : ∀ g k f j, seq (par g k) (par f j) = par (seq g f) (seq k j))
    (a b : S) : seq a b = seq b a := by
  calc
    seq a b = seq (par a e) b := by rw [parR]
    _ = seq (par a e) (par e b) := by rw [parL]
    _ = par (seq a e) (seq e b) := exchange a e e b
    _ = par a (seq e b) := by rw [seqR]
    _ = par a b := by rw [seqL]
    _ = par (seq e a) b := by rw [seqL]
    _ = par (seq e a) (seq b e) := by rw [seqR]
    _ = seq (par e b) (par a e) := (exchange e b a e).symm
    _ = seq b (par a e) := by rw [parL]
    _ = seq b a := by rw [parR]

#print axioms scalar_exchange

end K7PL.Proofs.Metatheory.StringDiagrams
