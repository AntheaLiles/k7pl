-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ForkLinearization

/-!
# Reading a linear extension one occurrence at a time

Before any emission, the events already observed form an initial segment
in every branch. Advancing one counter adds exactly that occurrence.
-/

namespace K7PL.Proofs.Metatheory.ForkTrace

variable {p n : Nat} {d : Fin n → Nat} {r : Event p n → Event p n → Prop}

private theorem cutoff (P : Nat → Prop)
    (down : ∀ a b, a < b → P b → P a) (m : Nat) :
    ∃ t, t ≤ m ∧ ∀ k, k < t ↔ k < m ∧ P k := by
  induction m with
  | zero => exact ⟨0, Nat.le_refl _, by simp⟩
  | succ m ih =>
    by_cases h : P m
    · refine ⟨m + 1, Nat.le_refl _, fun k => ⟨fun hk => ⟨hk, ?_⟩, And.left⟩⟩
      rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hk) with rfl | lt
      · exact h
      · exact down k m lt h
    · obtain ⟨t, le, ht⟩ := ih
      refine ⟨t, by omega, fun k => ?_⟩
      rw [ht]
      have : P k → k ≠ m := fun pk eq => h (eq ▸ pk)
      exact ⟨fun ⟨lt, pk⟩ => ⟨by omega, pk⟩, fun ⟨lt, pk⟩ => ⟨Nat.lt_of_le_of_ne (Nat.le_of_lt_succ lt) (this pk), pk⟩⟩

def advance (s : Fin n → Nat) (i : Fin n) (j : Fin n) : Nat :=
  if j = i then s j + 1 else s j

/-- An abstract counter step inserts one event and preserves every other ID. -/
theorem advance_live (s : Fin n → Nat) (i : Fin n) (x : Event p n) :
    Live (advance s i) x ↔ Live s x ∨ x = .emit i (s i) := by
  cases x with
  | prior _ => simp [Live]
  | emit j l =>
    by_cases h : j = i
    · subst j
      simp [Live, advance]
      omega
    · simp [Live, advance, h]

/-- A new emission replaces just its causal predecessors on the frontier.
In particular, a later scheduler tick cannot retire a sibling's last event. -/
theorem advance_frontier (s : Fin n → Nat) (i : Fin n) (x : Event p n) :
    Frontier (advance s i) x ↔
      x = .emit i (s i) ∨ (Frontier s x ∧ ¬ Before x (.emit i (s i))) := by
  cases x with
  | prior u =>
    have active : ¬ ∀ j, advance s i j = 0 := by
      intro h
      simpa [advance] using h i
    simp [Frontier, Before, active]
  | emit j l =>
    by_cases h : j = i
    · subst j
      simp [Frontier, Before, advance]
      omega
    · simp [Frontier, Before, advance, h]

/-- Every cut just before a live branch event has a counter representation.
The next offset is exactly the current counter of the selected slot. -/
theorem prefix_step (ext : Extension d r) (i : Fin n) (k : Nat) (hk : k < d i) :
    ∃ s : Fin n → Nat, (∀ j, s j ≤ d j) ∧ s i = k ∧
      (∀ x, Live s x ↔ Live d x ∧ r x (.emit i k)) ∧
      (∀ x, Live (advance s i) x ↔ Live d x ∧ (r x (.emit i k) ∨ x = .emit i k)) := by
  have branch (j : Fin n) : ∃ t, t ≤ d j ∧
      ∀ l, l < t ↔ l < d j ∧ r (.emit j l) (.emit i k) := by
    have down : ∀ a b, a < b → (b < d j ∧ r (.emit j b) (.emit i k)) →
        a < d j ∧ r (.emit j a) (.emit i k) := by
      rintro a b lt ⟨hb, rb⟩
      have ha := Nat.lt_trans lt hb
      exact ⟨ha, ext.trans _ (.emit j b) _ ha hb hk
        (ext.preserves _ _ ha hb ⟨rfl, lt⟩) rb⟩
    obtain ⟨t, le, ht⟩ := cutoff _ down (d j)
    exact ⟨t, le, fun l => by rw [ht]; simp⟩
  let s := fun j => Classical.choose (branch j)
  have cut (j : Fin n) : s j ≤ d j ∧ ∀ l, l < s j ↔ l < d j ∧ r (.emit j l) (.emit i k) :=
    Classical.choose_spec (branch j)
  have current : s i = k := by
    have upper : ¬ k < s i := fun lt => ext.irrefl (.emit i k) hk (((cut i).2 k).mp lt).2
    have lower : ¬ s i < k := by
      intro lt
      have h := Nat.lt_trans lt hk
      exact Nat.lt_irrefl _ (((cut i).2 _).mpr ⟨h,
        ext.preserves (.emit i (s i)) _ h hk ⟨rfl, lt⟩⟩)
    omega
  have beforeCut (x : Event p n) : Live s x ↔ Live d x ∧ r x (.emit i k) := by
    cases x with
    | prior u => exact ⟨fun _ => ⟨trivial, ext.preserves (.prior u) _ trivial hk trivial⟩,
        fun _ => trivial⟩
    | emit j l => exact (cut j).2 l
  refine ⟨s, fun j => (cut j).1, current, beforeCut, fun x => ?_⟩
  rw [advance_live, beforeCut, current]
  constructor
  · rintro (⟨live, lt⟩ | rfl)
    · exact ⟨live, .inl lt⟩
    · exact ⟨hk, .inr rfl⟩
  · rintro ⟨live, lt | eq⟩
    · exact .inl ⟨live, lt⟩
    · exact .inr eq

#print axioms K7PL.Proofs.Metatheory.ForkTrace.advance_live
#print axioms K7PL.Proofs.Metatheory.ForkTrace.advance_frontier
#print axioms K7PL.Proofs.Metatheory.ForkTrace.prefix_step

end K7PL.Proofs.Metatheory.ForkTrace
