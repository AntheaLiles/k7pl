-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Memory.SnapshotJoin

/-!
# Exclusive ownership at each instant need not separate write histories

A two-slot, one-location example. The local acquire rule is intentionally
unguarded. We exhibit one schedule that acquires only after release. We do
not claim that every possible schedule of this relation is exclusive.
-/

namespace K7PL.Proofs.Memory.Snapshot.Witness

open K7PL.Proofs.Metatheory

inductive Slot where
  | idle | owns | wrote

open Slot

def permit (s : Slot) (_ : Unit) : Prop := s = owns

def record (s : Slot) (_ : Unit) : Option Nat :=
  match s with
  | wrote => some 1
  | _ => none

inductive Local : Slot → Slot → Prop where
  | commit : Local owns wrote
  | acquire : Local idle owns

def Exclusive (xs : List Slot) : Prop :=
  xs.Pairwise (fun a b => ∀ l, permit a l → ¬ permit b l)

private theorem initially_empty : ∀ s ∈ [owns, idle], ∀ l, record s l = none := by
  intro s h l
  simp only [List.mem_cons, List.not_mem_nil, or_false] at h
  rcases h with rfl | rfl <;> rfl

/-- Each write is authorized. Each state on this path is exclusive. Nevertheless
both branches retain a write to the same cell. Acquisition breaks restriction. -/
theorem handoff_overlap :
    (∀ s ∈ [owns, idle], ∀ l, record s l = none) ∧
    (∀ {s t : Slot}, Local s t → ∀ l, record t l = record s l ∨ permit s l) ∧
    Interleave Local [owns, idle] [wrote, idle] ∧
    Interleave Local [wrote, idle] [wrote, owns] ∧
    Interleave Local [wrote, owns] [wrote, wrote] ∧
    Exclusive [owns, idle] ∧ Exclusive [wrote, idle] ∧
    Exclusive [wrote, owns] ∧ Exclusive [wrote, wrote] ∧
    ¬ WriteDiscipline Local record permit ∧
    ¬ ([wrote, wrote].map record).Pairwise Separate := by
  refine ⟨initially_empty, ?_, .head .commit, .tail (.head .acquire),
    .tail (.head .commit), ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro s t h l
    cases h with
    | commit => exact .inr rfl
    | acquire => exact .inl rfl
  · simp [Exclusive, List.pairwise_cons, permit]
  · simp [Exclusive, List.pairwise_cons, permit]
  · simp [Exclusive, List.pairwise_cons, permit]
  · simp [Exclusive, List.pairwise_cons, permit]
  · intro law
    have impossible := law.restrict .acquire () rfl
    cases impossible
  · intro h
    have clash := (List.pairwise_cons.mp h).1 _ List.mem_cons_self ()
    cases clash with
    | inl bad => cases bad
    | inr bad => cases bad

/-- Positive control with the same initial rights and no acquisition. -/
inductive Fixed : Slot → Slot → Prop where
  | commit : Fixed owns wrote

example : ([wrote, idle].map record).Pairwise Separate := by
  have law : WriteDiscipline Fixed record permit := by
    constructor
    · intro s t h l p
      cases h
      cases p
    · intro s t h l
      cases h
      exact .inr rfl
  have path : MultiStep (Interleave Fixed) [owns, idle] [wrote, idle] :=
    .step (.head .commit) (.refl _)
  exact separation_of_fork law path initially_empty (by simp [List.pairwise_cons, permit])

#print axioms K7PL.Proofs.Memory.Snapshot.Witness.handoff_overlap

end K7PL.Proofs.Memory.Snapshot.Witness
