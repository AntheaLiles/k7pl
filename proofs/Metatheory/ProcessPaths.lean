-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.PrivateSteps

/-!
# Lifting the path arguments to process syntax

Van Glabbeek, §§4.3–4.5, Theorems 1–3, https://arxiv.org/pdf/1802.09182#page=6.
Local quotient bookkeeping. The statements below retain First and Commutes.
A zero-step class path identifies congruent representatives; it cannot
justify an actual communication or syntactic equality. For nonempty paths
the last reduction can absorb the final congruence by the structural rule.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc InertPaths

variable {N : Type} {m : Bool} {p q : Proc N}

theorem project_steps (h : MultiStep (Step m) p q) :
    MultiStep (move m) (cls m p) (cls m q) := by
  induction h with
  | refl => exact .refl _
  | step s _ ih => exact .step ((move_iff m).mpr s) ih

private theorem lift_steps {a b : Classes m N} (h : MultiStep (move m) a b)
    (pa : cls m p = a) (qb : cls m q = b) :
    Cong m p q ∨ MultiStep (Step m) p q := by
  induction h generalizing p with
  | refl => exact .inl (Quotient.exact (pa.trans qb.symm))
  | step s _ ih =>
    obtain ⟨u,v,e,f,t⟩ := s
    have start : Cong m p u := Quotient.exact (pa.trans e.symm)
    rcases ih f qb with endCong | tail
    · exact .inr (.step (.via start t endCong) (.refl _))
    · exact .inr (.step (.via start t (.refl _)) tail)

theorem class_path_iff : MultiStep (move m) (cls m p) (cls m q) ↔
    Cong m p q ∨ MultiStep (Step m) p q := by
  constructor
  · exact fun h => lift_steps h rfl rfl
  · rintro (c | path)
    · rw [show cls m p = cls m q from Quotient.sound c]
      exact .refl _
    · exact project_steps path

theorem class_infinite_iff : Infinite (move m) (cls m p) ↔ Infinite (Step m) p := by
  constructor
  · rintro ⟨f,start,step⟩
    have reps (i : Nat) : ∃ t, cls m t = f i := Quotient.exists_rep _
    obtain ⟨g,e⟩ := Classical.axiomOfChoice reps
    let path : Nat → Proc N := fun i => Nat.casesOn i p (fun n => g (n+1))
    have same (i : Nat) : cls m (path i) = f i := by
      cases i with
      | zero => exact start.symm
      | succ i => exact e _
    refine ⟨path,rfl,fun i => (move_iff m).mp ?_⟩
    simp only [same]
    exact step i
  · rintro ⟨f,start,step⟩
    exact ⟨fun i => cls m (f i),congrArg (cls m) start,fun i => (move_iff m).mpr (step i)⟩

def ClassCompletion (s : Classes false N) :=
  ∀ t, MultiStep (move true) (translation s) t →
    ∃ r, MultiStep (move false) s r ∧ MultiStep (move true) t (translation r)

/-- Theorem 1 up to final target congruence. If the source class did
not change, choose the original source representative. -/
theorem lift_completion (complete : ClassCompletion (cls false p)) (h : MultiStep (Step true) (encode p) q) :
    ∃ r, MultiStep (Step false) p r ∧
      (Cong true q (encode r) ∨ MultiStep (Step true) q (encode r)) := by
  obtain ⟨a,src,tgt⟩ := complete _ (project_steps h)
  obtain ⟨r,rfl⟩ := Quotient.exists_rep a
  rcases class_path_iff.mp src with c | path
  · have eq : cls false p = cls false r := Quotient.sound c
    change MultiStep (move true) (cls true q) (translation (cls false r)) at tgt
    rw [← eq] at tgt
    exact ⟨p,.refl _,class_path_iff.mp tgt⟩
  · exact ⟨r,path,class_path_iff.mp tgt⟩

theorem lift_success (s : Proc N) (complete : ClassCompletion (cls false s)) :
    May (Step true) (encode s) ↔ May (Step false) s := by
  refine ⟨?_,may_preserved⟩
  rintro ⟨t,path,ok⟩
  obtain ⟨r,src,tgt⟩ := lift_completion complete path
  refine ⟨r,src,(immediate_iff r).mp ?_⟩
  rcases tgt with c | steps
  · exact (immediate_congr c).mp ok
  · exact preservesInvariant Immediate immediate_persists steps ok

variable (first : First (move false) (move true) hiddenMove (translation (N := N)))
  (diamond : Commutes (move true) (hiddenMove (N := N)))

include first diamond

theorem conditional_sound (h : MultiStep (Step true) (encode p) q) :
    ∃ r, MultiStep (Step false) p r ∧
      (Cong true q (encode r) ∨ MultiStep (Step true) q (encode r)) :=
  lift_completion (conditional_paths first diamond (cls false p)).1 h

theorem conditional_divergence (h : Infinite (Step true) (encode p)) :
    Infinite (Step false) p :=
  class_infinite_iff.mp ((conditional_paths first diamond (cls false p)).2 (class_infinite_iff.mpr h))

theorem conditional_success (s : Proc N) :
    May (Step true) (encode s) ↔ May (Step false) s :=
  lift_success s (conditional_paths first diamond (cls false s)).1

#print axioms class_path_iff
#print axioms class_infinite_iff
#print axioms conditional_sound
#print axioms conditional_divergence
#print axioms conditional_success

end K7PL.Proofs.Metatheory.Boudol
