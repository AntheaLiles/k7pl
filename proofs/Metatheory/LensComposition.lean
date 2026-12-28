-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
Foster et al., fosterLensCombinators2007, §4, p. 13, Lemmas 4.3–4.4.
https://www.cis.upenn.edu/~bcpierce/papers/lenses-toplas-final.pdf#page=13
Restriction to total functions on existing sources, in view-first put order.
No missing-source creation, partiality, continuity or compiler fusion.
-/

namespace K7PL.Proofs.Metatheory.LensComposition

structure Lens (C A : Type) where
  get : C → A
  put : A → C → C
  getPut : ∀ c, put (get c) c = c
  putGet : ∀ a c, get (put a c) = a

variable {C B A : Type} (l : Lens C B) (k : Lens B A)

def read (c : C) : A := k.get (l.get c)

def write (a : A) (c : C) : C := l.put (k.put a (l.get c)) c

theorem getPut (c : C) : write l k (read l k c) c = c := by
  unfold read write
  rw [k.getPut, l.getPut]

theorem putGet (a : A) (c : C) : read l k (write l k a c) = a := by
  unfold read write
  rw [l.putGet, k.putGet]

def compose : Lens C A := ⟨read l k, write l k, getPut l k, putGet l k⟩

#print axioms getPut
#print axioms putGet

end K7PL.Proofs.Metatheory.LensComposition
