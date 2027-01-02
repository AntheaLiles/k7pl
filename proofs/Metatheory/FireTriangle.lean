-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0


import Init

/-!
# The boolean argument of the Fire Triangle

Pédrot and Tabareau, The Fire Triangle (pedrotFireTriangleHow2020),
§2, Definitions 1–3, Theorem 1, p. 58:3. https://doi.org/10.1145/3371126

Shallow transcription of the inconsistency argument. B models closed boolean
terms, not Lean's Bool. Conversion is represented by equality, inhabited
families by propositions and the one-variable judgement by Open. Family
restricts the quantifiers to available predicates. Formation of the Leibniz
motive and the separating predicate from boolean elimination are explicit
inputs. No internal syntax, conversion algorithm or K7PL instance is supplied.
-/

namespace K7PL.Proofs.Metatheory.FireTriangle

variable {B : Type}

def Leibniz (Family : (B → Prop) → Prop) (x y : B) : Prop :=
  ∀ P, Family P → (P x ↔ P y)

def Observable (yes no : B) (C : B → B) : Prop :=
  ∃ t, C yes = yes ∧ C no = yes ∧ C t = no

theorem inconsistent (yes no : B) (Family Open : (B → Prop) → Prop)
    (C : B → B) (form : Family (fun x => Leibniz Family (C x) yes))
    (separate : ∃ P, Family P ∧ P yes ∧ ¬ P no)
    (elim : ∀ P, Family P → P yes → P no → Open P)
    (subst : ∀ P, Open P → ∀ t, P t)
    (obs : Observable yes no C) : False := by
  obtain ⟨t, cy, cn, ct⟩ := obs
  have refl : Leibniz Family yes yes := fun _ _ => Iff.rfl
  have motive : Open (fun x => Leibniz Family (C x) yes) :=
    elim _ form (by rw [cy]; exact refl)
      (by rw [cn]; exact refl)
  have impossible : Leibniz Family (C t) yes := subst _ motive t
  rw [ct] at impossible
  obtain ⟨P, valid, positive, negative⟩ := separate
  exact negative ((impossible P valid).mpr positive)

#print axioms inconsistent

end K7PL.Proofs.Metatheory.FireTriangle
