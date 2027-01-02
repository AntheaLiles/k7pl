-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ForkTrace

/-!
# Linear extensions of a single fork

A schedule here orders occurrences, not silent machine transitions. Two
explicit block orders suffice to distinguish causality from serialization.
-/

namespace K7PL.Proofs.Metatheory.ForkTrace

variable {p n : Nat} {d : Fin n → Nat} {a b : Event p n}

/-- Strict total order extending causality on the live carrier. -/
structure Extension (d : Fin n → Nat) (r : Event p n → Event p n → Prop) : Prop where
  irrefl : ∀ x, Live d x → ¬ r x x
  trans : ∀ x y z, Live d x → Live d y → Live d z → r x y → r y z → r x z
  total : ∀ x y, Live d x → Live d y → x ≠ y → r x y ∨ r y x
  preserves : ∀ x y, Live d x → Live d y → Before x y → r x y

/-- Reverse the order of the inherited antichain and the branch blocks,
but never reverse offsets inside any branch. -/
def stamp (reverse : Bool) : Event p n → Nat × Nat
  | .prior u => (0, if reverse then p - (u.val + 1) else u.val)
  | .emit i k => (if reverse then n - i.val else i.val + 1, k)

def Earlier (s t : Nat × Nat) : Prop :=
  s.1 < t.1 ∨ (s.1 = t.1 ∧ s.2 < t.2)

def Blocks (reverse : Bool) (x y : Event p n) : Prop :=
  Earlier (stamp reverse x) (stamp reverse y)

theorem block_extension (reverse : Bool) : Extension d (Blocks (p := p) reverse) := by
  constructor
  · intro x _
    simp [Blocks, Earlier]
  · intro x y z _ _ _
    unfold Blocks Earlier
    omega
  · intro x y _ _ ne
    cases reverse <;> cases x <;> cases y <;>
      simp [Blocks, Earlier, stamp] at * <;> omega
  · intro x y _ _
    cases reverse <;> cases x <;> cases y <;>
      simp [Blocks, Earlier, stamp, Before] <;> omega

/-- Intersection of the two orders recovers the strict order exactly. -/
theorem two_orders : Before a b ↔ Blocks false a b ∧ Blocks true a b := by
  cases a <;> cases b <;> simp [Before, Blocks, Earlier, stamp] <;> omega

/-- No ordering of independent occurrences is forced by all schedules. -/
theorem forced_iff (ha : Live d a) (hb : Live d b) :
    (∀ r, Extension d r → r a b) ↔ Before a b := by
  constructor
  · intro h
    exact two_orders.mpr ⟨h _ (block_extension false), h _ (block_extension true)⟩
  · exact fun h _ ext => ext.preserves a b ha hb h

/-- The two specific occurrences in distinct slots remain distinguishable
and exchange order, even when both carry the same payload. -/
theorem sibling_orders (i j : Fin n) (k l : Nat) (ne : i ≠ j) :
    let x : Event p n := .emit i k
    let y : Event p n := .emit j l
    x ≠ y ∧ (Blocks false x y ∧ Blocks true y x ∨
      Blocks false y x ∧ Blocks true x y) := by
  simp [Blocks, Earlier, stamp, ne]
  omega

#print axioms K7PL.Proofs.Metatheory.ForkTrace.block_extension
#print axioms K7PL.Proofs.Metatheory.ForkTrace.two_orders
#print axioms K7PL.Proofs.Metatheory.ForkTrace.forced_iff
#print axioms K7PL.Proofs.Metatheory.ForkTrace.sibling_orders

end K7PL.Proofs.Metatheory.ForkTrace
