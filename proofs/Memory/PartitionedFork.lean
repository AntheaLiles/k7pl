-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Spec.C3.EffectiveKernel
import Structural.ArenaPartition
import Memory.SnapshotJoin

/-!
# From bounded C3 usage contexts to separated write histories

One binding per leaf of a single prior partition. Only a full unit of usage
licenses mutation in this interpretation. These are explicit side conditions
on the projected kernel, which has no Slice, Par or write constructor.
-/

namespace K7PL.Proofs.Memory.Partitioned

open K7pl.Spec.C3.EffectiveKernel
open K7pl.MemoryRange
open K7PL.Proofs.Structural.Arena
open K7PL.Proofs.Metatheory
open K7PL.Proofs.Memory.Snapshot

universe u

variable {Key : Type} {Val : Type u}

/-- The aggregate uses the kernel's pointwise addition, without assuming
anything about the distinct effect-indexed ContextComposition. -/
def total (cs : List (UsageContext Key)) : UsageContext Key :=
  cs.foldr addContext zeroContext

def Bounded (cs : List (UsageContext Key)) : Prop :=
  ∀ i, total cs i ≤ 1

private theorem below_total {cs : List (UsageContext Key)}
    {c : UsageContext Key} (mem : c ∈ cs) (i : Key) :
    c i ≤ total cs i := by
  induction cs with
  | nil => cases mem
  | cons d ds ih =>
    change c i ≤ d i + total ds i
    cases List.mem_cons.mp mem with
    | inl eq => subst c; exact le_self_add ..
    | inr h => exact (ih h).trans (le_add_self ..)

/-- Two full uses of one key cannot fit under the aggregate unit bound. -/
theorem exclusive_keys {cs : List (UsageContext Key)} (bound : Bounded cs) :
    cs.Pairwise (fun c d => ∀ i, c i = 1 → d i ≠ 1) := by
  induction cs with
  | nil => exact .nil
  | cons c cs ih =>
    change ∀ i, c i + total cs i ≤ 1 at bound
    refine .cons ?_ (ih (fun i => (le_add_self ..).trans (bound i)))
    intro d mem i hc hd
    have lower : (1 : Usage) + 1 ≤ c i + total cs i := by
      exact add_le_add (le_of_eq hc.symm) (hd.symm.le.trans (below_total mem i))
    have impossible := lower.trans (bound i)
    have two : (1 : ℚ≥0) < 1 + 1 := by rw [one_add_one_eq_two]; exact one_lt_two
    exact (not_lt_of_ge impossible) (WithTop.coe_lt_coe.mpr two)

/-- ValueTyping records two uses. It does not impose the unit bound. -/
theorem repeated_variable (A : ValueType) :
    let env : TypeEnv Unit := fun _ => some A
    let c := singletonContext ()
    ValueTyping env (addContext c c) (.pair (.var ()) (.var ())) (.tensor A A) ∧
      ¬ Bounded [c, c] := by
  intro env c
  refine ⟨.pair (.var rfl) (.var rfl), ?_⟩
  intro bound
  have clash := (List.pairwise_cons.mp (exclusive_keys bound)).1 c List.mem_cons_self ()
  have full : c () = 1 := by simp [c, singletonContext]
  exact clash full full

structure Slot (n : Nat) (Val : Type u) where
  ctx : UsageContext (Fin n)
  history : List (Nat × Val)

variable {n : Nat} {root : Range} {rs : List Range}

def start (c : UsageContext (Fin n)) : Slot n Val := ⟨c, []⟩

/-- Newest first. Writing the base value still creates a history entry. -/
def delta (s : Slot n Val) : Delta Nat Val :=
  fun l => s.history.lookup l

def CanWrite (ranges : List Range) (s : Slot ranges.length Val) (l : Nat) : Prop :=
  ∃ i, s.ctx i = 1 ∧ Contains (ranges.get i) l

/-- A minimal local machine. Releasing a binding keeps its prior writes. -/
inductive Step (ranges : List Range) : Slot ranges.length Val → Slot ranges.length Val → Prop where
  | store {s l} (v : Val) (ok : CanWrite ranges s l) :
      Step ranges s { s with history := (l, v) :: s.history }
  | release {s : Slot ranges.length Val} (i : Fin ranges.length) (held : s.ctx i = 1) :
      Step ranges s { s with ctx := eraseContext i s.ctx }

/-- The support is exactly the set of locations ever written in this slot. -/
theorem support (s : Slot n Val) (l : Nat) :
    delta s l = none ↔ l ∉ s.history.map Prod.fst := by
  rw [delta, List.lookup_eq_none_iff]
  constructor
  · intro h mem
    obtain ⟨entry, present, eq⟩ := List.mem_map.mp mem
    have absent := h entry present
    simp [eq] at absent
  · intro h entry present
    have ne : l ≠ entry.fst := fun eq => h (List.mem_map.mpr ⟨entry, present, eq.symm⟩)
    simpa using ne

theorem discipline (ranges : List Range) :
    WriteDiscipline (Step (Val := Val) ranges) delta (CanWrite ranges) := by
  constructor
  · intro s t h l ht
    cases h with
    | store _ _ => exact ht
    | release i _ =>
      obtain ⟨j, full, cell⟩ := ht
      change eraseContext i s.ctx j = 1 at full
      by_cases eq : j = i
      · simp [eraseContext, eq] at full
      · exact ⟨j, by simpa [eraseContext, eq] using full, cell⟩
  · intro s t h l
    cases h with
    | @store k v ok =>
      by_cases eq : l = k
      · exact .inr (eq.symm ▸ ok)
      · left
        simp [delta, List.lookup_cons, beq_eq_false_iff_ne.mpr eq]
    | release _ _ => exact .inl rfl

variable {cs : List (UsageContext (Fin rs.length))} {final : List (Slot rs.length Val)}

/-- Bindings at different positions cannot alias one abstract cell. -/
theorem exclusive_cells (tree : Partition root rs) (bounded : Bounded cs) :
    (cs.map (start (Val := Val))).Pairwise
      (fun a b => ∀ l, CanWrite rs a l → ¬ CanWrite rs b l) := by
  apply List.pairwise_map.mpr
  apply (exclusive_keys bounded).imp
  intro a b apart l ha hb
  obtain ⟨i, hi, ci⟩ := ha
  obtain ⟨j, hj, cj⟩ := hb
  have eq := unique_index tree ci cj
  subst j
  exact apart i hi hj

/-- Apply the generic snapshot theorem without assuming its separation guard. -/
theorem separated_join (tree : Partition root rs) (bounded : Bounded cs)
    (run : MultiStep (Interleave (Step rs)) (cs.map start) final) (base : Nat → Val) :
    (final.map delta).Pairwise Separate ∧
    Merged base (final.map delta) ((final.map delta).foldr view base) := by
  have empty : ∀ s ∈ cs.map (start (Val := Val)), ∀ l, delta s l = none := by
    intro s mem l
    obtain ⟨c, _, rfl⟩ := List.mem_map.mp mem
    rfl
  have sep := separation_of_fork (discipline rs) run empty (exclusive_cells tree bounded)
  exact ⟨sep, fold_merged sep⟩

#print axioms K7PL.Proofs.Memory.Partitioned.exclusive_keys
#print axioms K7PL.Proofs.Memory.Partitioned.repeated_variable
#print axioms K7PL.Proofs.Memory.Partitioned.support
#print axioms K7PL.Proofs.Memory.Partitioned.discipline
#print axioms K7PL.Proofs.Memory.Partitioned.exclusive_cells
#print axioms K7PL.Proofs.Memory.Partitioned.separated_join

end K7PL.Proofs.Memory.Partitioned
