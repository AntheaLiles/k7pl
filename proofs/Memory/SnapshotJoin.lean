-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.Interleaving

/-!
# Candidate fork-time snapshots and disjoint write deltas

A write of the existing value still occupies its location. The fold is a
total implementation detail. Only separated lists are admitted at a join.
The source typing rules must establish separation independently.
-/

namespace K7PL.Proofs.Memory.Snapshot

open K7PL.Proofs.Metatheory

universe u v w

abbrev Delta (Loc : Type u) (Val : Type v) := Loc → Option Val

variable {Loc : Type u} {Val : Type v} {State : Type w}

def view (d : Delta Loc Val) (base : Loc → Val) : Loc → Val :=
  fun l => (d l).getD (base l)

def Separate (d e : Delta Loc Val) : Prop :=
  ∀ l, d l = none ∨ e l = none

/-- An extensional specification independent of any traversal order. -/
def Merged (base : Loc → Val) (ds : List (Delta Loc Val)) (out : Loc → Val) : Prop :=
  (∀ d ∈ ds, ∀ l v, d l = some v → out l = v) ∧
  (∀ l, (∀ d ∈ ds, d l = none) → out l = base l)

variable {ds es : List (Delta Loc Val)} {base out : Loc → Val}

theorem fold_merged (sep : ds.Pairwise Separate) :
    Merged base ds (ds.foldr view base) := by
  induction sep with
  | nil =>
    constructor
    · intro d hd
      cases hd
    · intro _ _
      rfl
  | @cons d ds apart _ ih =>
    constructor
    · intro e he l v hv
      cases List.mem_cons.mp he with
      | inl eq =>
        subst e
        simp only [List.foldr_cons, view, hv, Option.getD_some]
      | inr mem =>
        have empty := (apart e mem l).resolve_right (by rw [hv]; exact nofun)
        change (d l).getD _ = _
        rw [empty]
        exact ih.1 e mem l v hv
    · intro l untouched
      change (d l).getD _ = _
      rw [untouched d List.mem_cons_self]
      exact ih.2 l (fun e h => untouched e (List.mem_cons_of_mem _ h))

/-- The two clauses determine every location, even for an empty fork. -/
theorem merged_eq_fold (h : Merged base ds out) : out = ds.foldr view base := by
  have point : ∀ l, (∀ d ∈ ds, ∀ v, d l = some v → out l = v) →
      ((∀ d ∈ ds, d l = none) → out l = base l) →
      out l = ds.foldr view base l := by
    intro l
    clear h
    induction ds with
    | nil =>
      intro _ untouched
      exact untouched (by intro d hd; cases hd)
    | cons d ds ih =>
      intro written untouched
      change out l = (d l).getD _
      cases hd : d l with
      | some v => exact written d List.mem_cons_self v hd
      | none =>
        apply ih (fun e he => written e (List.mem_cons_of_mem _ he))
        intro tail
        apply untouched
        intro e he
        cases List.mem_cons.mp he with
        | inl eq => exact eq.symm ▸ hd
        | inr mem => exact tail e mem
  exact funext fun l => point l (fun d hd => h.1 d hd l) (h.2 l)

/-- Reordering a separated family cannot affect the resulting arena. -/
theorem merge_perm (p : ds.Perm es) (sep : ds.Pairwise Separate) :
    ds.foldr view base = es.foldr view base := by
  have h := fold_merged (base := base) sep
  apply merged_eq_fold
  exact ⟨fun d hd => h.1 d (p.mem_iff.mpr hd),
    fun l he => h.2 l (fun d hd => he d (p.mem_iff.mp hd))⟩

/-- The same post-state can come from different write supports. -/
theorem same_value_write (v : Val) :
    view (fun _ : Unit => some v) (fun _ => v) = view (fun _ => none) (fun _ => v) ∧
    ¬ Separate (fun _ : Unit => some v) (fun _ => some v) := by
  refine ⟨rfl, fun h => ?_⟩
  cases h () with
  | inl impossible => cases impossible
  | inr impossible => cases impossible

/-- For fixed start and end slots, implementation and relational macro
premises agree on the arena. Terminal results can be read from the same
end slots. Which branch computations are legal is a parameter. -/
theorem snapshot_join_iff (step : State → State → Prop)
    (delta : State → Delta Loc Val) (terminal : State → Prop)
    (initial final : List State) :
    (MultiStep (Interleave step) initial final ∧
      (∀ s ∈ final, terminal s) ∧ (final.map delta).Pairwise Separate ∧
      out = (final.map delta).foldr view base) ↔
    (BranchPaths step initial final ∧
      (∀ s ∈ final, terminal s) ∧ (final.map delta).Pairwise Separate ∧
      Merged base (final.map delta) out) := by
  constructor
  · rintro ⟨path, done, sep, rfl⟩
    exact ⟨project_branches path, done, sep, fold_merged sep⟩
  · rintro ⟨paths, done, sep, merged⟩
    exact ⟨schedule_branches paths, done, sep, merged_eq_fold merged⟩

#print axioms K7PL.Proofs.Memory.Snapshot.fold_merged
#print axioms K7PL.Proofs.Memory.Snapshot.merged_eq_fold
#print axioms K7PL.Proofs.Memory.Snapshot.merge_perm
#print axioms K7PL.Proofs.Memory.Snapshot.same_value_write
#print axioms K7PL.Proofs.Memory.Snapshot.snapshot_join_iff

end K7PL.Proofs.Memory.Snapshot
