-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ParallelMatching
import Metatheory.ProcessPaths

/-!
# Asynchronous domain of the private relation

Van Glabbeek, Definition 5, Lemma 9 and §§4.3–4.5,
https://arxiv.org/pdf/1802.09182#page=6. Only the auxiliary private
relation is restricted. All target transitions remain available and
every representative reachable from an encoding is asynchronous.
The two premises below concern source recognition and scoped matching.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc InertPaths

variable {N : Type} {a b : Classes true N}

def asynchronous : Classes true N → Prop :=
  Quotient.lift Async (fun _ _ h => propext (async_congr h))

theorem asynchronous_move (h : move true a b) (ok : asynchronous a) : asynchronous b := by
  obtain ⟨_,_,rfl,rfl,k⟩ := h
  exact async_step k ok

theorem reachable_async (s : Classes false N) (path : MultiStep (move true) (translation s) b) :
    asynchronous b := by
  obtain ⟨p,rfl⟩ := Quotient.exists_rep s
  exact preservesInvariant asynchronous asynchronous_move path (encode_async p)

def privateMove (a b : Classes true N) := asynchronous a ∧ hiddenMove a b

private theorem substep (h : hiddenMove a b) : move true a b := by
  obtain ⟨p,q,e,f,k⟩ := h
  exact ⟨p,q,e,f,inert_step k⟩

theorem restrict_private (ok : asynchronous a) :
    MultiStep hiddenMove a b ↔ MultiStep privateMove a b := by
  constructor
  · intro h
    induction h with
    | refl => exact .refl _
    | step k _ i => exact .step ⟨ok,k⟩ (i (asynchronous_move (substep k) ok))
  · intro h
    clear ok
    induction h with
    | refl => exact .refl _
    | step k _ i => exact .step k.2 i

theorem first_async (origin : Recognition N) :
    First (move false) (move true) privateMove (translation (N := N)) := by
  intro s t h
  obtain ⟨r,k,l⟩ := first_of_recognition origin h
  have ok := reachable_async s (.step h (.refl _))
  exact ⟨r,k,(restrict_private ok).mp l⟩

theorem commute_async (scope : ScopeMatching N) :
    Commutes (move true) (privateMove (N := N)) := by
  intro x y z i j neq
  have afterStep := asynchronous_move j i.1
  obtain ⟨ok,p,q,rfl,rfl,h⟩ := i
  obtain ⟨r,rfl⟩ := Quotient.exists_rep z
  rcases outcome_of_matching scope ok h ((move_iff true).mp j) with same | diff
  · exact False.elim (neq (Quotient.sound (Cong.symm same)))
  obtain ⟨v,k,l⟩ := diff
  exact ⟨cls true v,(move_iff true).mpr k,afterStep,hidden_iff.mpr l⟩

theorem paths_of_matching (origin : Recognition N) (scope : ScopeMatching N) (s : Classes false N) :
    (∀ t, MultiStep (move true) (translation s) t →
      ∃ r, MultiStep (move false) s r ∧ MultiStep (move true) t (translation r)) ∧
    (Infinite (move true) (translation s) → Infinite (move false) s) :=
  ⟨fun _ h => soundness (fun k => substep k.2) (commute_async scope) (first_async origin) h,
    reflects (commute_async scope) (first_async origin)⟩

variable (origin : Recognition N) (scope : ScopeMatching N) {p q : Proc N}

include origin scope

theorem sound_of_matching (h : MultiStep (Step true) (encode p) q) :
    ∃ r, MultiStep (Step false) p r ∧
      (Cong true q (encode r) ∨ MultiStep (Step true) q (encode r)) :=
  lift_completion (paths_of_matching origin scope (cls false p)).1 h

theorem divergence_of_matching (h : Infinite (Step true) (encode p)) :
    Infinite (Step false) p :=
  class_infinite_iff.mp ((paths_of_matching origin scope (cls false p)).2 (class_infinite_iff.mpr h))

theorem success_of_matching (s : Proc N) :
    May (Step true) (encode s) ↔ May (Step false) s :=
  lift_success s (paths_of_matching origin scope (cls false s)).1

#print axioms lift_completion
#print axioms lift_success
#print axioms asynchronous_move
#print axioms reachable_async
#print axioms restrict_private
#print axioms first_async
#print axioms commute_async
#print axioms paths_of_matching
#print axioms sound_of_matching
#print axioms divergence_of_matching
#print axioms success_of_matching

end K7PL.Proofs.Metatheory.Boudol
