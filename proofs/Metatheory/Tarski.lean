-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Mathlib.Order.CompleteLattice.Basic

/-!
# Tarski's lattice-theoretical fixpoint theorem

Alfred Tarski (1955), Pacific Journal of Mathematics 5, 285–309,
Theorem 1, pp. 286–288, formulas (1)–(6). Key: tarskiLatticeFixpoint1955.
https://msp.org/pjm/1955/5-2/pjm-v5-n2-p11-s.pdf

Completeness is expressed by the universal properties in the inherited order.
The interval argument is written as an infimum over its prefixed points.
There is no assumption of finite height and no algorithmic convergence claim.
-/

namespace K7PL.Proofs.Metatheory.Tarski

universe u

variable {A : Type u} [CompleteLattice A] {f : A → A}

/-- Theorem 1, formulas (1)–(4). The join of postfixed points is the greatest fixed point. -/
theorem greatest (hf : Monotone f) :
    sSup {x | f x = x} = sSup {x | x ≤ f x} ∧ f (sSup {x | x ≤ f x}) = sSup {x | x ≤ f x} := by
  let a := sSup {x | x ≤ f x}
  have ha : a ≤ f a := by
    refine sSup_le fun x hx => ?_
    exact le_trans hx (hf (le_sSup (s := {x | x ≤ f x}) hx))
  have fixed : f a = a := le_antisymm (le_sSup (s := {x | x ≤ f x}) (hf ha)) ha
  refine ⟨le_antisymm (sSup_le fun x hx => ?_) (le_sSup (s := {x | f x = x}) fixed), fixed⟩
  exact le_sSup (s := {x | x ≤ f x}) (ge_of_eq (show f x = x from hx))

/-- Theorem 1, formula (5), by order duality. -/
theorem least (hf : Monotone f) :
    sInf {x | f x = x} = sInf {x | f x ≤ x} ∧ f (sInf {x | f x ≤ x}) = sInf {x | f x ≤ x} :=
  greatest (A := Aᵒᵈ) (f := f) (fun _ _ h => hf h)

/-- Theorem 1, pp. 287–288. Restrict to the interval above the ambient join of Y. -/
theorem fixedJoin (hf : Monotone f) (Y : Set A) (hY : ∀ y ∈ Y, f y = y) :
    ∃ v, f v = v ∧ (∀ y ∈ Y, y ≤ v) ∧ ∀ z, f z = z → (∀ y ∈ Y, y ≤ z) → v ≤ z := by
  let b := sSup Y
  have hb : b ≤ f b := by
    refine sSup_le fun y hy => ?_
    exact le_trans (hY y hy).ge (hf (le_sSup hy))
  let U := {x | b ≤ x ∧ f x ≤ x}
  let v := sInf U
  have lower : b ≤ v := le_sInf fun _ hx => hx.1
  have pre : f v ≤ v := by
    refine le_sInf fun x hx => ?_
    exact le_trans (hf (sInf_le (s := U) hx)) hx.2
  have post : v ≤ f v := sInf_le (s := U) ⟨le_trans hb (hf lower), hf pre⟩
  exact ⟨v, le_antisymm pre post, fun _ hy => le_trans (le_sSup hy) lower,
    fun _ hz h => sInf_le (s := U) ⟨sSup_le h, hz.le⟩⟩

/-- Theorem 1, formula (6). Arbitrary joins and meets, including those of the empty subset. -/
theorem complete (hf : Monotone f) :
    (∃ x, f x = x) ∧ ∀ Y : Set A, (∀ y ∈ Y, f y = y) →
      (∃ v, f v = v ∧ (∀ y ∈ Y, y ≤ v) ∧ ∀ z, f z = z → (∀ y ∈ Y, y ≤ z) → v ≤ z) ∧
      (∃ v, f v = v ∧ (∀ y ∈ Y, v ≤ y) ∧ ∀ z, f z = z → (∀ y ∈ Y, z ≤ y) → z ≤ v) :=
  by
    have dual := fixedJoin (A := Aᵒᵈ) (f := f) (fun _ _ h => hf h)
    exact ⟨⟨_, (greatest hf).2⟩, fun Y hY => ⟨fixedJoin hf Y hY, dual Y hY⟩⟩

end K7PL.Proofs.Metatheory.Tarski

#print axioms K7PL.Proofs.Metatheory.Tarski.greatest
#print axioms K7PL.Proofs.Metatheory.Tarski.least
#print axioms K7PL.Proofs.Metatheory.Tarski.fixedJoin
#print axioms K7PL.Proofs.Metatheory.Tarski.complete
