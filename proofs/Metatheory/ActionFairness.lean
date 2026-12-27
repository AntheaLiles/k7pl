-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

/-!
# Action fairness on infinite behaviours

Source: Leslie Lamport, The Temporal Logic of Actions, ACM TOPLAS 16(3), 1994,
§5.3, equations (17) and (18) and the implication immediately following them.
Bibliography key: lamportTemporalLogicActions1994.
https://lamport.azurewebsites.net/pubs/lamport-actions.pdf

Both fairness conditions use the same action and projection. Stuttering steps
on that projection do not count as occurrences. No scheduling assumption is
made about a K7PL runtime. This is a transcription of the temporal argument.
-/

namespace K7PL.Proofs.Metatheory.ActionFairness

abbrev Trace (S : Type) := Nat → S

def infinitelyOften (p : Nat → Prop) : Prop :=
  ∀ n, ∃ m, n ≤ m ∧ p m

def eventuallyAlways (p : Nat → Prop) : Prop :=
  ∃ n, ∀ m, n ≤ m → p m

variable {S V : Type} (f : S → V) (action : S → S → Prop) (trace : Trace S)

def changes (s t : S) : Prop := action s t ∧ f t ≠ f s

def taken (n : Nat) : Prop := changes f action (trace n) (trace (n + 1))

def disabled (n : Nat) : Prop := ¬ ∃ t, changes f action (trace n) t

/-- Lamport (1994), §5.3, equation (17). -/
def weak : Prop :=
  infinitelyOften (taken f action trace) ∨ infinitelyOften (disabled f action trace)

/-- Lamport (1994), §5.3, equation (18). -/
def strong : Prop :=
  infinitelyOften (taken f action trace) ∨ eventuallyAlways (disabled f action trace)

/-- Lamport (1994), §5.3, temporal implication used immediately after (18). -/
theorem eventuallyAlways_infinitelyOften (p : Nat → Prop) :
    eventuallyAlways p → infinitelyOften p := by
  rintro ⟨start, h⟩ n
  exact ⟨max n start, Nat.le_max_left _ _, h _ (Nat.le_max_right _ _)⟩

/-- Lamport (1994), §5.3, consequence of (17) and (18) for one fixed action. -/
theorem strong_implies_weak : strong f action trace → weak f action trace := by
  intro h
  exact h.imp_right (eventuallyAlways_infinitelyOften _)

end K7PL.Proofs.Metatheory.ActionFairness

#print axioms K7PL.Proofs.Metatheory.ActionFairness.eventuallyAlways_infinitelyOften
#print axioms K7PL.Proofs.Metatheory.ActionFairness.strong_implies_weak
