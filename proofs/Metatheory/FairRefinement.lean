-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ActionFairness

/-!
Lamport, lamportTemporalLogicActions1994, Figure 5 (WF2) and the
argument on p. 18 of https://lamport.azurewebsites.net/pubs/lamport-actions.pdf.
Trace form of the unbarred rule. As in that argument, N and the invariant
are fixed along the behaviour. The fourth premise is provided on its tails.
This is not the barred rule of §8.3.3, a refinement map or a scheduler.
-/

namespace K7PL.Proofs.Metatheory.FairRefinement

open ActionFairness

variable {S V W : Type} (f : S → V) (g : S → W)
  (A B M : S → S → Prop) (P : S → Prop) (t : Trace S)

theorem wf2
    (maps : ∀ i, taken f B t i → taken g M t i)
    (matchStep : ∀ i, P (t i) → P (t (i+1)) → taken f A t i →
      ¬ disabled g M t i → taken f B t i)
    (enable : ∀ i, P (t i) → ¬ disabled g M t i → ¬ disabled f A t i)
    (settle : eventuallyAlways (fun i => ¬ taken f B t i) →
      eventuallyAlways (fun i => ¬ disabled g M t i) →
      eventuallyAlways (fun i => P (t i)))
    (fair : weak f A t) : weak g M t := by
  classical
  apply Classical.byContradiction
  intro fail
  have tail (q : Nat → Prop) (h : ¬ infinitelyOften q) :
      eventuallyAlways (fun i => ¬ q i) := by
    apply Classical.byContradiction
    intro hn
    apply h
    intro n
    apply Classical.byContradiction
    intro he
    exact hn ⟨n, fun m le x => he ⟨m, le, x⟩⟩
  have noB := tail (taken f B t) (fun often =>
    fail (.inl (fun n => by
      obtain ⟨m, le, step⟩ := often n
      exact ⟨m, le, maps m step⟩)))
  have live := tail (disabled g M t) (fun often => fail (.inr often))
  obtain ⟨p, hp⟩ := settle noB live
  obtain ⟨b, hb⟩ := noB
  obtain ⟨e, he⟩ := live
  let k := max (max p b) e
  have bounds (m : Nat) (h : k ≤ m) : p ≤ m ∧ b ≤ m ∧ e ≤ m := by
    exact ⟨Nat.le_trans (Nat.le_max_left _ _) (Nat.le_trans (Nat.le_max_left _ _) h),
      Nat.le_trans (Nat.le_max_right _ _) (Nat.le_trans (Nat.le_max_left _ _) h),
      Nat.le_trans (Nat.le_max_right _ _) h⟩
  rcases fair with often | off
  · obtain ⟨m, le, step⟩ := often k
    obtain ⟨pm, bm, em⟩ := bounds m le
    exact hb m bm (matchStep m (hp m pm) (hp _ (Nat.le.step pm)) step (he m em))
  · obtain ⟨m, le, dis⟩ := off k
    obtain ⟨pm, _, em⟩ := bounds m le
    exact enable m (hp m pm) (he m em) dis

#print axioms wf2

end K7PL.Proofs.Metatheory.FairRefinement
