-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Memory.PartitionedFork

/-! Regression checks for a two-cell fork in one abstract arena. -/

namespace K7PL.Proofs.Memory.Partitioned.Examples

open K7pl.Spec.C3.EffectiveKernel
open K7pl.MemoryRange
open K7PL.Proofs.Structural.Arena
open K7PL.Proofs.Metatheory
open K7PL.Proofs.Memory.Snapshot

private def whole : Range := ⟨0, 1, by decide⟩
private def first : Range := ⟨0, 0, by decide⟩
private def last : Range := ⟨1, 1, by decide⟩
private def slices : List Range := [first, last]
private def left : UsageContext (Fin 2) := singletonContext 0
private def right : UsageContext (Fin 2) := singletonContext 1

private theorem within_budget : Bounded [left, right] := by
  intro i
  change left i + (right i + 0) ≤ 1
  by_cases h : i = 0
  · subst i
    simp [left, right, singletonContext]
  · simp [left, right, singletonContext, h]
    split <;> simp

private theorem split_ok : Partition whole slices :=
  .cut (left := first) (right := last) (xs := [first]) (ys := [last])
    rfl rfl rfl (.leaf _) (.leaf _)

/-- The right slot writes first. The left slot overwrites a value with the
base value and then releases its binding. Both cells stay in the support. -/
example :
    let a : Slot 2 Nat := ⟨eraseContext 0 left, [(0, 0), (0, 7)]⟩
    let b : Slot 2 Nat := ⟨right, [(1, 9)]⟩
    let base : Nat → Nat := fun _ => 0
    MultiStep (Interleave (Step slices)) [start left, start right] [a, b] ∧
      delta a 0 = some 0 ∧ delta b 1 = some 9 ∧
      Merged base [delta a, delta b] ([delta a, delta b].foldr view base) := by
  intro a b base
  have run : MultiStep (Interleave (Step slices)) [start left, start right] [a, b] := by
    refine .step (.tail (.head (.store (l := 1) 9 ?_))) ?_
    · exact ⟨(1 : Fin 2), by simp [start, right, singletonContext], by unfold Contains; decide⟩
    refine .step (.head (.store (l := 0) 7 ?_)) ?_
    · exact ⟨(0 : Fin 2), by simp [start, left, singletonContext], by unfold Contains; decide⟩
    refine .step (.head (.store (l := 0) 0 ?_)) ?_
    · exact ⟨(0 : Fin 2), by simp [start, left, singletonContext], by unfold Contains; decide⟩
    refine .step (.head (.release (ranges := slices) (0 : Fin 2) ?_)) (.refl _)
    simp [start, left, singletonContext]
  exact ⟨run, rfl, rfl, (separated_join split_ok within_budget run base).2⟩

/-- Distinct, individually bounded keys do not prevent two grants for the
same location when the proposed ranges overlap. The tree rejects them. -/
theorem alias_witness :
    Bounded [left, right] ∧
    CanWrite [whole, last] (start (Val := Nat) left) 1 ∧
    CanWrite [whole, last] (start (Val := Nat) right) 1 ∧
    ¬ Partition whole [whole, last] := by
  refine ⟨within_budget, ⟨0, ?_, ?_⟩, ⟨1, ?_, ?_⟩, ?_⟩
  · simp [start, left, singletonContext]
  · unfold Contains; decide
  · simp [start, right, singletonContext]
  · unfold Contains; decide
  · intro tree
    have d := (List.pairwise_cons.mp (disjoint_leaves tree)).1 last List.mem_cons_self
    exact (by unfold K7pl.MemoryRange.Disjoint; decide : ¬ K7pl.MemoryRange.Disjoint whole last) d

/-- For any vector of length at least two, a singleton function context
plus a scaled empty input fits the pointwise bound. Giving its full grant
to every invocation does not. This is a context calculation only. -/
theorem vmap_capture_gap (k : Nat) :
    let c := singletonContext ()
    let n := k + 2
    (∀ i, addContext c (scaleContext (n : Usage) zeroContext) i ≤ 1) ∧
      ¬ Bounded (List.replicate n c) := by
  intro c n
  constructor
  · intro i
    cases i
    simp [addContext, scaleContext, zeroContext, c, singletonContext]
  · intro bound
    have pairs := exclusive_keys bound
    change List.Pairwise _ (List.replicate (k + 2) c) at pairs
    rw [List.replicate_succ, List.replicate_succ] at pairs
    have full : c () = 1 := by simp [c, singletonContext]
    exact (List.pairwise_cons.mp pairs).1 c List.mem_cons_self () full full

#print axioms K7PL.Proofs.Memory.Partitioned.Examples.vmap_capture_gap
#print axioms K7PL.Proofs.Memory.Partitioned.Examples.alias_witness

end K7PL.Proofs.Memory.Partitioned.Examples
