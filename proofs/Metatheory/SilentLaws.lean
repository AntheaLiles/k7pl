-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.SilentChoice

/-!
Mendler and Lüttgen (2010), mendlerObservational2010, manuscript p. 6
(root condition) and p. 8, Table 1, T1–T3.
https://swt-bamberg.de/luettgen/publications/pdf/IandC2010a.pdf#page=8

Specialise to the closed prefix and choice terms of SilentChoice,
with two visible labels. The leading action can itself be silent.
No general congruence theorem, recursion, fusion or K7PL transition.
-/

namespace K7PL.Proofs.Metatheory.SilentLaws

open SilentChoice SilentChoice.Label SilentChoice.Term

/-- At the root, even a silent challenge needs a nonempty response.
Only the residuals use the weak relation (which allows stuttering). -/
def RootMatch (p q : Term) : Prop :=
  ∀ {l u}, Step p l u →
    ∃ s t v, Silent q s ∧ Step s l t ∧ Silent t v ∧ WeakEq u v

def Rooted (p q : Term) : Prop := RootMatch p q ∧ RootMatch q p

private theorem same (p : Term) : WeakEq p p := by
  refine ⟨Eq, rfl, ?_⟩
  rintro s _ rfl
  constructor <;> intro l u h <;> refine ⟨u, ?_, rfl⟩ <;> cases l with
    | tau => exact .step h (.refl _)
    | a | b => exact ⟨s, u, .refl _, h, .refl _⟩

private theorem swap {p q : Term} (h : WeakEq p q) : WeakEq q p := by
  obtain ⟨r, rel, bisim⟩ := h
  refine ⟨fun u v => r v u, rel, ?_⟩
  intro u v pair
  exact (bisim v u pair).symm

/-- Table 1, T1. -/
theorem T1 (l : Label) (p : Term) :
    Rooted (pre l (pre tau p)) (pre l p) := by
  constructor
  · intro _ _ step
    cases step
    exact ⟨_, _, _, .refl _, .prefixStep, .refl _, swap (silent_prefix p)⟩
  · intro _ _ step
    cases step
    exact ⟨_, _, _, .refl _, .prefixStep, .refl _, silent_prefix p⟩

/-- Table 1, T2. -/
theorem T2 (p : Term) : Rooted (plus p (pre tau p)) (pre tau p) := by
  constructor
  · intro l u step
    cases step with
    | left h => exact ⟨_, _, _, .step .prefixStep (.refl _), h, .refl _, same u⟩
    | right h => exact ⟨_, _, _, .refl _, h, .refl _, same u⟩
  · intro l u h
    exact ⟨_, _, _, .refl _, .right h, .refl _, same u⟩

/-- Table 1, T3. The second offer can silently select the continuation. -/
theorem T3 (l : Label) (p q : Term) :
    Rooted (plus (pre l q) (pre l (plus p (pre tau q)))) (pre l (plus p (pre tau q))) := by
  constructor
  · intro k u step
    cases step with
    | left h =>
      cases h
      exact ⟨_, _, _, .refl _, .prefixStep, .step (.right .prefixStep) (.refl _), same q⟩
    | right h => exact ⟨_, _, _, .refl _, h, .refl _, same u⟩
  · intro k u h
    exact ⟨_, _, _, .refl _, .right h, .refl _, same u⟩

#print axioms T1
#print axioms T2
#print axioms T3

end K7PL.Proofs.Metatheory.SilentLaws
