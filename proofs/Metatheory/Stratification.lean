-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Basic

/-!
Apt, Blair and Walker, aptDeclarative1988, Lemma 1, pp. 97–98.
https://ir.cwi.nl/pub/10404/10404D.pdf#page=9
Finite signed dependency graph only, from head to body. The component
number is the cardinality of its reflexive reachable set. This implements
the authors' descending component numbering without choosing a total order.
No extraction from syntax, fixed point or compiler theorem.
-/

namespace K7PL.Proofs.Metatheory.Stratification

variable {V : Type} (pos neg : V → V → Prop)

inductive Path : V → V → Prop
  | refl (x : V) : Path x x
  | cons {x y z : V} : pos x y ∨ neg x y → Path y z → Path x z

def Levels (l : V → Nat) : Prop :=
  (∀ x y, pos x y → l y ≤ l x) ∧ (∀ x y, neg x y → l y < l x)

theorem criterion [Fintype V] :
    (∃ l, Levels pos neg l) ↔ ∀ x y, neg x y → ¬ Path pos neg y x := by
  classical
  constructor
  · rintro ⟨l, hp, hn⟩ x y h back
    have descending : ∀ a b, Path pos neg a b → l b ≤ l a := by
      intro a b path
      induction path with
      | refl => exact Nat.le_refl _
      | cons e _ ih =>
        exact Nat.le_trans ih (e.elim (hp _ _) (fun n => (hn _ _ n).le))
    exact Nat.not_le_of_lt (hn x y h) (descending y x back)
  · intro acyclic
    let cone (x : V) := Finset.univ.filter (Path pos neg x)
    have mem (x z : V) : z ∈ cone x ↔ Path pos neg x z :=
      Finset.mem_filter.trans (and_iff_right (Finset.mem_univ _))
    have sub (x y : V) (e : pos x y ∨ neg x y) : cone y ⊆ cone x := by
      intro z hz
      exact (mem x z).mpr (.cons e ((mem y z).mp hz))
    refine ⟨fun x => (cone x).card, ?_, ?_⟩
    · exact fun x y h => Finset.card_le_card (sub x y (.inl h))
    · intro x y h
      apply Finset.card_lt_card
      refine ⟨sub x y (.inr h), ?_⟩
      intro rev
      exact acyclic x y h ((mem y x).mp (rev ((mem x x).mpr (.refl x))))

#print axioms criterion

end K7PL.Proofs.Metatheory.Stratification
