-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import K7pl.MemoryRange

/-!
# Finite decompositions of one closed arena range

The input is one already issued range. The two children replace the parent.
No constructor retains it, duplicates it or introduces another root.
-/

namespace K7PL.Proofs.Structural.Arena

open K7pl.MemoryRange

/-- Membership in a closed range in one abstract arena. -/
def Contains (r : Range) (cell : Nat) : Prop :=
  r.first ≤ cell ∧ cell ≤ r.last

/-- A spatial interpretation of the disjoint-union premise of C3 Slice.
Children are ordered by position. Both are nonempty by Range.valid. -/
inductive Partition : Range → List Range → Prop where
  | leaf (r : Range) : Partition r [r]
  | cut {r left right : Range} {xs ys : List Range} :
      left.first = r.first → left.last + 1 = right.first → right.last = r.last →
      Partition left xs → Partition right ys → Partition r (xs ++ ys)

variable {root : Range} {leaves : List Range}

/-- Repeated cuts cover exactly the initial cells, including both endpoints. -/
theorem covers (tree : Partition root leaves) (cell : Nat) :
    Contains root cell ↔ ∃ r ∈ leaves, Contains r cell := by
  induction tree with
  | leaf r => simp
  | @cut r left right xs ys start adjacent stop _ _ ihL ihR =>
    have hl := left.valid
    have hr := right.valid
    simp only [List.mem_append, or_and_right, exists_or]
    rw [← ihL, ← ihR]
    have gap : left.last < right.first := Nat.lt_of_succ_le (Nat.le_of_eq adjacent)
    unfold Contains
    rw [← start, ← stop]
    constructor
    · rintro ⟨lo, hi⟩
      by_cases h : cell ≤ left.last
      · exact .inl ⟨lo, h⟩
      · exact .inr ⟨Nat.le_trans (Nat.le_of_eq adjacent.symm) (Nat.lt_of_not_ge h), hi⟩
    · rintro (⟨lo, hi⟩ | ⟨lo, hi⟩)
      · exact ⟨lo, Nat.le_trans hi (Nat.le_trans (Nat.le_of_lt gap) hr)⟩
      · exact ⟨Nat.le_trans hl (Nat.le_trans (Nat.le_of_lt gap) lo), hi⟩

/-- Any two leaves, including leaves from different depths, are disjoint. -/
theorem disjoint_leaves (tree : Partition root leaves) :
    leaves.Pairwise Disjoint := by
  induction tree with
  | leaf r => simp
  | cut _ adjacent _ left right ihL ihR =>
    refine List.pairwise_append.mpr ⟨ihL, ihR, ?_⟩
    intro a ha b hb
    have h₁ := (covers left a.last).mpr ⟨a, ha, a.valid, le_rfl⟩
    have h₂ := (covers right b.first).mpr ⟨b, hb, le_rfl, b.valid⟩
    exact Or.inl (Nat.lt_of_succ_le
      (Nat.le_trans (Nat.succ_le_succ h₁.2) (Nat.le_trans (Nat.le_of_eq adjacent) h₂.1)))

/-- A location determines at most one capability index in the leaf vector. -/
theorem unique_index (tree : Partition root leaves) {cell : Nat}
    {i j : Fin leaves.length} (hi : Contains (leaves.get i) cell)
    (hj : Contains (leaves.get j) cell) : i = j := by
  have pair := List.pairwise_iff_getElem.mp (disjoint_leaves tree)
  change Contains leaves[i.val] cell at hi
  change Contains leaves[j.val] cell at hj
  have against {a b : Range} (ha : Contains a cell) (hb : Contains b cell) :
      ¬ Disjoint a b := by
    rintro (lt | lt)
    · exact (Nat.not_lt_of_ge (Nat.le_trans hb.1 ha.2)) lt
    · exact (Nat.not_lt_of_ge (Nat.le_trans ha.1 hb.2)) lt
  apply Fin.ext
  rcases Nat.lt_trichotomy i.val j.val with h | h | h
  · exact (against hi hj (pair _ _ i.isLt j.isLt h)).elim
  · exact h
  · exact (against hj hi (pair _ _ j.isLt i.isLt h)).elim

#print axioms K7PL.Proofs.Structural.Arena.covers
#print axioms K7PL.Proofs.Structural.Arena.disjoint_leaves
#print axioms K7PL.Proofs.Structural.Arena.unique_index

end K7PL.Proofs.Structural.Arena
