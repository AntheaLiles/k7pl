-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.OperationalCorrespondence

/-!
# Divergence on the translation graph and on a mixed witness

Peters and van Glabbeek, Analysing and Comparing Encodability Criteria,
Figure 1 and §4.2, p. 55. Key: petersAnalysingEncodability2015.
https://doi.org/10.4204/EPTCS.190.4

The target preorder is the reflexive transitive closure of {(t2,t3)}.
The proof uses the weak clauses and an infinite path of actual reductions.
States here belong solely to the published example.
-/

namespace K7PL.Proofs.Metatheory.DivergenceWitness

open OperationalCorrespondence

inductive S where | s1 | s2
inductive T where | t1 | t2 | t3
open S T

inductive Source : S → S → Prop where
  | loop : Source s1 s1
  | exit : Source s1 s2

inductive Target : T → T → Prop where
  | enter : Target t1 t3
  | loop : Target t3 t3

def encode : S → T
  | s1 => t1
  | s2 => t2

inductive R : T → T → Prop where
  | same (t) : R t t
  | pair : R t2 t3

private theorem fromThree {u} (h : MultiStep Target t3 u) : u = t3 :=
  preservesInvariant (· = t3) (by intro a b step eq; subst a; cases step; rfl) h rfl

private theorem fromOne {u} (h : MultiStep Target t1 u) : u = t1 ∨ u = t3 := by
  cases h with
  | refl => exact .inl rfl
  | step h rest => cases h; exact .inr (fromThree rest)

private theorem fromTwo {u} (h : MultiStep Target t2 u) : u = t2 := by
  cases h with
  | refl => rfl
  | step h _ => cases h

/-- Figure 1, positive half. Reflection holds for every literal translation. -/
theorem graph :
    Weak Source Target encode R ∧ Preordered R ∧
    CorrespondenceSimulation (MultiStep Target) R ∧
    ∀ s, Diverges Target (encode s) → Diverges Source s := by
  refine ⟨⟨?_, ?_⟩, ⟨R.same, ?_⟩, ?_, ?_⟩
  · intro s u path
    cases s with
    | s1 =>
      cases u with
      | s1 => exact ⟨_, .refl _, .same _⟩
      | s2 => exact ⟨_, .step .enter (.refl _), .pair⟩
    | s2 =>
      cases path with
      | refl => exact ⟨_, .refl _, .same _⟩
      | step h _ => cases h
  · intro s t path
    cases s with
    | s1 =>
      rcases fromOne path with rfl | rfl
      · exact ⟨_, _, .refl _, .refl _, .same _⟩
      · exact ⟨_, _, .step .exit (.refl _), .refl _, .pair⟩
    | s2 =>
      cases fromTwo path
      exact ⟨_, _, .refl _, .refl _, .same _⟩
  · intro a b c h k
    cases h with
    | same => exact k
    | pair => cases k; exact .pair
  · intro p q rel
    cases rel with
    | same =>
      exact ⟨fun h => ⟨_, h, .same _⟩, fun h => ⟨_, _, h, .refl _, .same _⟩⟩
    | pair =>
      constructor
      · intro t h
        cases fromTwo h
        exact ⟨_, .refl _, .pair⟩
      · intro t h
        cases fromThree h
        exact ⟨_, _, .refl _, .refl _, .pair⟩
  · rintro (_ | _) ⟨f, h, steps⟩
    · exact ⟨fun _ => s1, rfl, fun _ => .loop⟩
    · have step := steps 0
      rw [h] at step
      cases step

private theorem divergesFromOne : Diverges Target t1 := by
  refine ⟨fun n => if n = 0 then t1 else t3, rfl, ?_⟩
  intro n
  cases n
  · exact .enter
  · exact .loop

/-- Figure 1, negative half. Even a witness relating just s1 to t1
at the outset must include a mixed pair violating reflection. -/
theorem no_reflecting_simulation :
    ¬ ∃ B, B (.inl s1) (.inr t1) ∧ CorrespondenceSimulation (Path Source Target) B ∧
      ∀ s t, B (.inl s) (.inr t) → Diverges Target t → Diverges Source s := by
  rintro ⟨B, first, sim, reflects⟩
  obtain ⟨_, (_ | path), pair⟩ := (sim first).1 (.left (.step .exit (.refl _)))
  have div : Diverges Source s2 := by
    apply reflects _ _ pair
    rcases fromOne path with rfl | rfl
    · exact divergesFromOne
    · exact ⟨fun _ => t3, rfl, fun _ => .loop⟩
  obtain ⟨f, h, steps⟩ := div
  have step := steps 0
  rw [h] at step
  cases step

end K7PL.Proofs.Metatheory.DivergenceWitness

#print axioms K7PL.Proofs.Metatheory.DivergenceWitness.graph
#print axioms K7PL.Proofs.Metatheory.DivergenceWitness.no_reflecting_simulation
