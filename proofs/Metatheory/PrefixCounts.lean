-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.PreparedReduction
import Metatheory.CommunicationNames

/-!
# Multiplicities of exposed subjects and payloads

Van Glabbeek, Observation 1 and Lemmas 7 and 9, pp. 4–6,
https://arxiv.org/pdf/1802.09182#page=4. Local accounting for the
parallel components visible under a fixed name. Only rigid laws
preserve these counts. No descent into a replication or guard.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

inductive Position where
  | input | output | payload

open Classical in
noncomputable def occurrence {N : Type} (x a : N) : Nat := if x = a then 1 else 0

noncomputable def count {N : Type} (k : Position) (a : N) : Proc N → Nat
  | send x y _ => match k with
    | .input => 0
    | .output => occurrence x a
    | .payload => occurrence y a
  | recv x _ => match k with
    | .input => occurrence x a
    | _ => 0
  | par p q => count k a p + count k a q
  | hide p => count k (some a) p
  | _ => 0

variable {N M : Type} {p q : Proc N}

private theorem sum_eq {a b c d : Nat} (h : a = b) (e : c = d) : a + c = b + d := by rw [h,e]

private theorem occurrence_map (f : N → M) (inj : Function.Injective f) (x a : N) :
    occurrence (f x) (f a) = occurrence x a := by
  by_cases h : x = a
  · subst x
    simp [occurrence]
  · have ne : f x ≠ f a := fun e => h (inj e)
    simp [occurrence,h,ne]

theorem count_map (k : Position) (a : N) (t : Proc N) (f : N → M) (inj : Function.Injective f) :
    count k (f a) (rename f t) = count k a t := by
  induction t generalizing M with
  | zero | success | rep => rfl
  | send | recv => cases k <;> simp only [count,rename,occurrence_map f inj]
  | par _ _ i j => exact sum_eq (i a f inj) (j a f inj)
  | hide _ i => exact i (some a) _ (map_inj _ inj)

theorem count_absent (k : Position) (a : N) (t : Proc N) (absent : ¬ Free a t) :
    count k a t = 0 := by
  induction t with
  | zero | success | rep => rfl
  | par _ _ i j =>
    exact sum_eq (i a (fun h => absent (.inl h))) (j a (fun h => absent (.inr h)))
  | hide _ i => exact i _ absent
  | send x y _ =>
    have ex : x ≠ a := fun e => absent (.inl e.symm)
    have ey : y ≠ a := fun e => absent (.inr (.inl e.symm))
    cases k <;> simp [count,occurrence,ex,ey]
  | recv x _ =>
    have ex : x ≠ a := fun e => absent (.inl e.symm)
    cases k <;> simp [count,occurrence,ex]

theorem count_rigid (h : Rigid p q) (k : Position) (a : N) : count k a p = count k a q := by
  induction h with
  | refl | recvCtx | repCtx | hideZero => rfl
  | symm _ ih => exact (ih a).symm
  | trans _ _ i j => exact (i a).trans (j a)
  | parCtx _ _ i j => exact sum_eq (i a) (j a)
  | hideCtx _ i => exact i _
  | assoc => exact (Nat.add_assoc _ _ _).symm
  | comm => exact Nat.add_comm _ _
  | unit => exact Nat.add_zero _
  | exchange t => exact (count_map k (some (some a)) t swap swap_inj).symm
  | extrude t _ =>
    exact sum_eq (count_map k a t some (fun _ _ h => Option.some.inj h)) rfl

theorem count_wrap (d : Restrictions M N) (k : Position) (a : N) (t : Proc M) :
    count k a (d.wrap t) = count k (d.embed a) t := by
  induction d with
  | empty => rfl
  | bind _ i => exact i _

theorem auxiliary_payload (s : Proc N) (a : N) : count .payload a (encode s) = 0 := by
  induction s with
  | success | zero | rep | recv => rfl
  | send => simp [encode,count,occurrence]
  | hide _ i => exact i _
  | par _ _ i j => exact sum_eq (i a) (j a)

theorem bound_payload {s : Proc N} {d : Restrictions M N} {x y : M}
    {r : Proc (Option M)} {u : Proc M}
    (h : Rigid (encode s) (d.wrap (before x y r u))) (a : N) : d.embed a ≠ y := by
  intro e
  have l := count_rigid h .payload a
  rw [auxiliary_payload,count_wrap,e] at l
  simp [before,pair,count,occurrence] at l
  omega

-- Congruence without the restriction to rigid laws changes the count.
example :
    let a : Proc Unit := recv () zero
    Cong true (rep a) (par a (rep a)) ∧ ¬ Rigid (rep a) (par a (rep a)) := by
  refine ⟨.unfoldRep _,fun h => ?_⟩
  have l := count_rigid h .input ()
  simp [count,occurrence] at l

#print axioms count_rigid
#print axioms bound_payload

end K7PL.Proofs.Metatheory.Boudol
