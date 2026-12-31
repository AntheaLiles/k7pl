-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.CommunicationForm

/-!
# Free names of congruent processes

Van Glabbeek, Observation 2 and its use in Lemma 8,
https://arxiv.org/pdf/1802.09182#page=5. The proof covers both structural
relations, including restriction exchange and extrusion. Reduction can
lose a free name; only the subset direction is claimed for a step.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M : Type} {p q : Proc N} {mode : Bool}

theorem free_origin (p : Proc N) (f : N → M) (b : M) (h : Free b (rename f p)) :
    ∃ a, f a = b ∧ Free a p := by
  induction p generalizing M with
  | zero | success => cases h
  | send x y _ ih =>
    rcases h with e | e | k
    · exact ⟨x,e.symm,.inl rfl⟩
    · exact ⟨y,e.symm,.inr (.inl rfl)⟩
    · obtain ⟨a,e,t⟩ := ih _ _ k
      exact ⟨a,e,.inr (.inr t)⟩
  | recv x _ ih =>
    rcases h with e | k
    · exact ⟨x,e.symm,.inl rfl⟩
    · obtain ⟨_ | a,e,t⟩ := ih _ _ k
      · cases e
      · exact ⟨a,Option.some.inj e,.inr t⟩
  | par _ _ i j =>
    rcases h with l | r
    · obtain ⟨a,e,t⟩ := i _ _ l
      exact ⟨a,e,.inl t⟩
    · obtain ⟨a,e,t⟩ := j _ _ r
      exact ⟨a,e,.inr t⟩
  | hide _ ih =>
    obtain ⟨_ | a,e,t⟩ := ih _ _ h
    · cases e
    · exact ⟨a,Option.some.inj e,t⟩
  | rep _ ih => exact ih _ _ h

theorem private_fresh (t : Proc N) : ¬ Free none (rename some t) := by
  intro h
  obtain ⟨_,e,_⟩ := free_origin _ _ _ h
  cases e

private theorem swap_inj : Function.Injective (swap (N := N)) := by
  intro a b h
  have inv (v : Option (Option N)) : swap (swap v) = v := by
    rcases v with _ | (_ | v) <;> rfl
  exact (inv a).symm.trans ((congrArg swap h).trans (inv b))

theorem free_congr (h : Cong mode p q) (a : N) : Free a p ↔ Free a q := by
  induction h with
  | refl | hideZero => exact Iff.rfl
  | symm _ ih => exact (ih a).symm
  | trans _ _ i j => exact (i a).trans (j a)
  | sendCtx _ _ _ _ i => exact or_congr Iff.rfl (or_congr Iff.rfl (i a))
  | recvCtx _ _ i => exact or_congr Iff.rfl (i (some a))
  | parCtx _ _ i j => exact or_congr (i a) (j a)
  | hideCtx _ i => exact i (some a)
  | repCtx _ i => exact i a
  | assoc => exact or_assoc.symm
  | comm => exact or_comm
  | unit => exact ⟨fun k => k.elim id False.elim,Or.inl⟩
  | unfoldRep => exact or_self_iff.symm
  | exchange t => exact (free_rename t (some (some a)) swap swap_inj).symm
  | extrude t _ => exact or_congr (free_rename t a some (fun _ _ h => Option.some.inj h)) Iff.rfl

theorem free_step (h : Step mode p q) (a : N) : Free a q → Free a p := by
  induction h with
  | sync x y t r _ =>
    rintro (k | k)
    · exact .inl (.inr (.inr k))
    · obtain ⟨_ | b,e,j⟩ := free_origin r (plug y) a k
      · exact .inl (.inr (.inl e.symm))
      · change b = a at e
        subst a
        exact .inr (.inr j)
  | left _ _ ih => exact Or.imp (ih a) id
  | hideCtx _ ih => exact ih (some a)
  | via l _ r ih => exact fun k => (free_congr l a).mpr (ih a ((free_congr r a).mpr k))

/-- A reduction of an extruded neighbour still avoids the private name.
Reclose the unused restriction to reflect the reduction at the outer scope. -/
theorem lower_neighbour {s t : Proc (Option N)} (h : Cong true (rename some p) s)
    (step : Step true s t) : ∃ v, rename some v = t ∧ Step true p v := by
  have fresh : ¬ Free none t :=
    fun ht => private_fresh p ((free_congr h none).mpr (free_step step none ht))
  obtain ⟨v,rfl⟩ := factor_names t some (by
    rintro (_ | b) k
    · exact False.elim (fresh k)
    · exact ⟨b,rfl⟩)
  exact ⟨v,rfl,.via (.symm (discard _)) (.hideCtx (.via h step (.refl _))) (discard _)⟩

#print axioms lower_neighbour
#print axioms private_fresh
#print axioms free_congr
#print axioms free_step

end K7PL.Proofs.Metatheory.Boudol
