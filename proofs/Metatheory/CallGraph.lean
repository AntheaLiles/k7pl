-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Finset.SDiff

/-!
# Case study III: positive reachability on a finite call graph

Relations are sets of pairs, without proof counts. Round zero contains
the supplied edges. One round appends one edge on the right of a known
nonempty path. There is no implicit reflexivity.
-/

namespace K7PL.Proofs.Metatheory.CallGraph

universe u
variable {V : Type u} [DecidableEq V]
abbrev Rel (V : Type u) := Finset (V × V)

def extend (vertices : Finset V) (edges facts : Rel V) : Rel V :=
  (vertices ×ˢ vertices).filter fun pair =>
    ∃ y ∈ vertices, (pair.1, y) ∈ facts ∧ (y, pair.2) ∈ edges

def step (vertices : Finset V) (edges facts : Rel V) : Rel V :=
  facts ∪ extend vertices edges facts

def round (vertices : Finset V) (edges : Rel V) : Nat → Rel V
  | 0 => edges
  | k + 1 => step vertices edges (round vertices edges k)

variable {v : Finset V} {e s t : Rel V}

theorem monotone_step (inc : s ⊆ t) : step v e s ⊆ step v e t := by
  intro pair h
  apply Finset.mem_union.mpr
  rcases Finset.mem_union.mp h with old | new
  · exact .inl (inc old)
  obtain ⟨mem, y, hy, first, last⟩ := Finset.mem_filter.mp new
  exact .inr (Finset.mem_filter.mpr ⟨mem, y, hy, inc first, last⟩)

private theorem grows : s ⊆ step v e s :=
  fun _ h => Finset.mem_union.mpr (.inl h)

/-- Only the newest facts need to join the base edges. The inclusion
hypothesis states exactly why reprocessing older facts is redundant. -/
theorem delta_step (done : extend v e s ⊆ t) :
    step v e t = t ∪ extend v e (t \ s) := by
  apply Finset.Subset.antisymm
  · intro pair h
    apply Finset.mem_union.mpr
    rcases Finset.mem_union.mp h with old | new
    · exact .inl old
    obtain ⟨mem, y, hy, first, last⟩ := Finset.mem_filter.mp new
    by_cases earlier : (pair.1, y) ∈ s
    · exact .inl (done (Finset.mem_filter.mpr ⟨mem, y, hy, earlier, last⟩))
    · exact .inr (Finset.mem_filter.mpr
        ⟨mem, y, hy, Finset.mem_sdiff.mpr ⟨first, earlier⟩, last⟩)
  · intro pair h
    apply Finset.mem_union.mpr
    rcases Finset.mem_union.mp h with old | new
    · exact .inl old
    obtain ⟨mem, y, hy, first, last⟩ := Finset.mem_filter.mp new
    exact .inr (Finset.mem_filter.mpr
      ⟨mem, y, hy, (Finset.mem_sdiff.mp first).1, last⟩)

/-- The delta identity holds unconditionally at successive rounds. -/
theorem delta_round (v : Finset V) (e : Rel V) (k : Nat) :
    round v e (k + 2) = round v e (k + 1) ∪
      extend v e (round v e (k + 1) \ round v e k) := by
  exact delta_step (fun _ h => Finset.mem_union.mpr (.inr h))

private theorem bounded (domain : e ⊆ v ×ˢ v) (k : Nat) : round v e k ⊆ v ×ˢ v := by
  induction k with
  | zero => exact domain
  | succ k ih =>
    intro pair h
    rcases Finset.mem_union.mp h with old | new
    · exact ih old
    · exact (Finset.mem_filter.mp new).1

private theorem seed (v : Finset V) (e : Rel V) (k : Nat) : e ⊆ round v e k := by
  induction k with
  | zero => exact fun _ h => h
  | succ k ih => exact Finset.Subset.trans ih grows

/-- At most |V|² - |E| strict growth rounds. Testing equality may perform
one further round. The resulting relation is least among closed supersets. -/
theorem saturation (domain : e ⊆ v ×ˢ v) :
    ∃ k ≤ v.card * v.card - e.card,
      step v e (round v e k) = round v e k ∧ e ⊆ round v e k ∧
        ∀ r, e ⊆ r → step v e r ⊆ r → round v e k ⊆ r := by
  have stop (fuel k : Nat) (room : v.card * v.card ≤ (round v e k).card + fuel) :
      ∃ j ≤ k + fuel, step v e (round v e j) = round v e j := by
    induction fuel generalizing k with
    | _ =>
      by_cases fixed : step v e (round v e k) = round v e k
      · exact ⟨k, by omega, fixed⟩
      have strict : (round v e k).card < (round v e (k + 1)).card :=
        Finset.card_lt_card ⟨grows, fun rev => fixed (Finset.Subset.antisymm rev grows)⟩
      have cap := Finset.card_le_card (bounded domain (k + 1))
      rw [Finset.card_product] at cap
      first
      | omega
      | rename_i fuel ih
        obtain ⟨j, le, eq⟩ := ih (k + 1) (by omega)
        exact ⟨j, by omega, eq⟩
  obtain ⟨k, le, fixed⟩ := stop (v.card * v.card - e.card) 0 (by rw [round]; omega)
  refine ⟨k, by omega, fixed, seed v e k, ?_⟩
  intro r base closed
  clear le fixed
  induction k with
  | zero => exact base
  | succ k ih => exact Finset.Subset.trans (monotone_step ih) closed

inductive Path (e : Rel V) : V → V → Prop
  | edge {x y} : (x, y) ∈ e → Path e x y
  | snoc {x y z} : Path e x y → (y, z) ∈ e → Path e x z

/-- At any stable round, membership is equivalent to existence of a
nonempty directed path. Self-pairs therefore require a cycle. -/
theorem exact_paths (domain : e ⊆ v ×ˢ v) {k : Nat}
    (fixed : step v e (round v e k) = round v e k) (x z : V) :
    (x, z) ∈ round v e k ↔ Path e x z := by
  constructor
  · clear fixed
    induction k generalizing z with
    | zero => exact Path.edge
    | succ k ih =>
      intro h
      rcases Finset.mem_union.mp h with old | new
      · exact ih _ old
      obtain ⟨_, y, _, first, last⟩ := Finset.mem_filter.mp new
      exact .snoc (ih y first) last
  · intro path
    induction path with
    | edge h => exact seed v e k h
    | @snoc y z _ last ih =>
      have xy := Finset.mem_product.mp (bounded domain k ih)
      have yz := Finset.mem_product.mp (domain last)
      rw [← fixed]
      exact Finset.mem_union.mpr (.inr (Finset.mem_filter.mpr
        ⟨Finset.mem_product.mpr ⟨xy.1, yz.2⟩, y, xy.2, ih, last⟩))

#print axioms K7PL.Proofs.Metatheory.CallGraph.monotone_step
#print axioms K7PL.Proofs.Metatheory.CallGraph.delta_step
#print axioms K7PL.Proofs.Metatheory.CallGraph.delta_round
#print axioms K7PL.Proofs.Metatheory.CallGraph.saturation
#print axioms K7PL.Proofs.Metatheory.CallGraph.exact_paths

end K7PL.Proofs.Metatheory.CallGraph
