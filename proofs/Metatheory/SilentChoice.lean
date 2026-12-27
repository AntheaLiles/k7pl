-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.MultiStep

/-!
# A silent prefix and the failure of substitution under choice

R. Milner, A Complete Axiomatisation for Observational Congruence of
Finite-State Behaviors, Information and Computation 81(2), 1989, pp. 229–230.
Key: milnerObservationalCongruence1989. https://doi.org/10.1016/0890-5401(89)90070-9

Transcription of the example before Proposition 1.1. The closed sublanguage
has no recursion or free variables, so the variable condition is vacuous.
The visible alphabet of the example consists of two distinct letters.
Choice here is Milner's sum, not a K7PL join, mailbox or scheduler.
-/

namespace K7PL.Proofs.Metatheory.SilentChoice

inductive Label where
  | tau | a | b

inductive Term where
  | zero
  | pre (l : Label) (p : Term)
  | plus (p q : Term)

open Label Term

inductive Step : Term → Label → Term → Prop where
  | prefixStep {l p} : Step (pre l p) l p
  | left {l p q r} : Step p l r → Step (plus p q) l r
  | right {l p q r} : Step q l r → Step (plus p q) l r

abbrev Silent := MultiStep (fun p q => Step p tau q)

def Reply (p : Term) (l : Label) (q : Term) : Prop :=
  match l with
  | tau => Silent p q
  | a | b => ∃ u v, Silent p u ∧ Step u l v ∧ Silent v q

def MatchStep (R : Term → Term → Prop) (p q : Term) : Prop :=
  ∀ {l u}, Step p l u → ∃ v, Reply q l v ∧ R u v

def WeakEq (p q : Term) : Prop :=
  ∃ R : Term → Term → Prop, R p q ∧ ∀ s t, R s t →
    MatchStep R s t ∧ MatchStep (fun v u => R u v) t s

private theorem answer {p q l} (h : Step p l q) : Reply p l q := by
  cases l with
  | tau => exact .step h (.refl _)
  | a | b => exact ⟨p, q, .refl _, h, .refl _⟩

private theorem afterTau {p q l} (h : Step p l q) : Reply (pre tau p) l q := by
  cases l with
  | tau => exact .step .prefixStep (.step h (.refl _))
  | a | b => exact ⟨p, q, .step .prefixStep (.refl _), h, .refl _⟩

/-- Milner, p. 230: E ≈ τE, restricted to the closed fragment above. -/
theorem silent_prefix (p : Term) : WeakEq p (pre tau p) := by
  refine ⟨fun s t => s = t ∨ (s = p ∧ t = pre tau p), .inr ⟨rfl, rfl⟩, ?_⟩
  intro s t pair
  rcases pair with rfl | ⟨rfl, rfl⟩
  · constructor <;> intro l u h <;> exact ⟨u, answer h, .inl rfl⟩
  · constructor
    · intro l u h
      exact ⟨u, afterTau h, .inl rfl⟩
    · intro l u h
      cases h
      exact ⟨_, .refl _, .inl rfl⟩

abbrev A := pre a zero
abbrev B := pre b zero

private theorem noSilentMove {s t : Term} (none : ∀ u, ¬ Step s tau u)
    (path : Silent s t) : s = t := by
  cases path with
  | refl => rfl
  | step h _ => exact False.elim (none _ h)

/-- Milner, p. 230: a0 + b0 is not weakly equivalent to τa0 + b0.
The silent step commits to a0, whereas its only possible match retains b. -/
theorem choice_separates : ¬ WeakEq (plus A B) (plus (pre tau A) B) := by
  rintro ⟨R, pair, bisim⟩
  obtain ⟨v, path, rel⟩ := (bisim _ _ pair).2 (Step.left Step.prefixStep)
  have heq : plus A B = v := noSilentMove (by
    intro u h
    cases h with
    | left ha => cases ha
    | right hb => cases hb) path
  subst v
  obtain ⟨w, reply, _⟩ := (bisim _ _ rel).1 (Step.right Step.prefixStep)
  obtain ⟨u, _, pathA, hb, _⟩ := reply
  have eqA : A = u := noSilentMove (by intro x h; cases h) pathA
  subst u
  cases hb

end K7PL.Proofs.Metatheory.SilentChoice

#print axioms K7PL.Proofs.Metatheory.SilentChoice.silent_prefix
#print axioms K7PL.Proofs.Metatheory.SilentChoice.choice_separates
