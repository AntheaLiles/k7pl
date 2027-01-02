-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

/-!
# Wilke (2001), Example 1, the three path queries

Thomas Wilke, Alternating Tree Automata, Parity Games, and Modal μ-Calculus,
§2.1, Example 1. Key: wilkeAlternatingTreeAutomata.
https://doi.org/10.36045/bbms/1102714178

The formulas and claims are Wilke's. The Lean encoding uses Tarski's
intersection/union semantics on predicates and counts down finite paths
between successive visits. For the progress argument compare Defining
Winning Strategies in Fixed-Point Logic, §IV, Büchi games
(https://www.logic.rwth-aachen.de/pub/graedel/CGLP15.pdf).
Only existential choices are needed here. There is no finite-state bound,
fairness restriction or automaton compiler in these statements.
-/

namespace K7PL.Proofs.Metatheory.Wilke.Paths

variable {W : Type}

-- Tarski (1955), Theorem 1, for the monotone bodies in this example.
def least (F : (W → Prop) → W → Prop) (s : W) : Prop :=
  ∀ X : W → Prop, (∀ x, F X x → X x) → X s

def greatest (F : (W → Prop) → W → Prop) (s : W) : Prop :=
  ∃ X : W → Prop, X s ∧ ∀ x, X x → F X x

variable (R : W → W → Prop)

def infinite (s : W) (p : Nat → W) : Prop :=
  p 0 = s ∧ ∀ i, R (p i) (p (i+1))

def diamond (X : W → Prop) (x : W) : Prop := ∃ y, R x y ∧ X y

/-- Formula 0, μX.□X. In particular a dead end satisfies this formula. -/
theorem termination_iff (s : W) :
    least (fun X x => ∀ y, R x y → X y) s ↔ ¬ ∃ p, infinite R s p := by
  classical
  constructor
  · intro h
    apply h (fun x => ¬ ∃ p, infinite R x p)
    rintro x all ⟨p, rfl, step⟩
    exact all _ (step 0) ⟨fun i => p (i+1), rfl, fun i => step (i+1)⟩
  · intro h X closed
    apply Classical.byContradiction
    intro start
    have progress (x : {x // ¬ X x}) : ∃ y : {x // ¬ X x}, R x.val y.val := by
      apply Classical.byContradiction
      intro none
      apply x.property
      apply closed
      intro y e
      exact Classical.byContradiction (fun bad => none ⟨⟨y,bad⟩,e⟩)
    let step := fun x => Classical.choose (progress x)
    let p : Nat → {x // ¬ X x} := Nat.rec ⟨s,start⟩ (fun _ x => step x)
    exact h ⟨fun i => (p i).val, rfl, fun i => Classical.choose_spec (progress (p i))⟩

variable (P : W → Prop)

def reaches : Nat → W → Prop
  | 0 => P
  | i+1 => diamond R (reaches i)

def eventually (s : W) := least (fun Y x => P x ∨ diamond R Y x) s

/-- Formula 1, μY.(P ∨ ◇Y). The witness length may be zero. -/
theorem eventually_iff (s : W) : eventually R P s ↔ ∃ k, reaches R P k s := by
  constructor
  · intro h
    apply h (fun x => ∃ k, reaches R P k x)
    rintro x (a | ⟨y,e,k,r⟩)
    · exact ⟨0,a⟩
    · exact ⟨k+1,y,e,r⟩
  · rintro ⟨k,h⟩ X closed
    induction k generalizing s with
    | zero => exact closed s (.inl h)
    | succ k ih =>
      obtain ⟨y,e,r⟩ := h
      exact closed s (.inr ⟨y,e,ih y r⟩)

def recurring (s : W) :=
  greatest (fun Z => diamond R (eventually R (fun x => Z x ∧ P x))) s

-- A visit must be followed by a real edge. Keep its finite remaining
-- distance as part of the witness, without requiring a uniform bound.
private theorem follow (Z : W → Prop) (s : W) (start : Z s)
    (out : ∀ x, Z x → diamond R (eventually R (fun t => Z t ∧ P t)) x) :
    ∃ p, infinite R s p ∧ ∀ i, ∃ j, i ≤ j ∧ P (p j) := by
  let goal := fun t => Z t ∧ P t
  let Point := {z : W × Nat // reaches R goal z.2 z.1}
  have reset (x) (hx : Z x) : ∃ y : Point, R x y.val.1 := by
    obtain ⟨y,e,h⟩ := out x hx
    obtain ⟨k,r⟩ := (eventually_iff R goal y).mp h
    exact ⟨⟨(y,k),r⟩,e⟩
  have next (x : Point) :
      ∃ y : Point, R x.val.1 y.val.1 ∧ (P x.val.1 ∨ y.val.2 < x.val.2) := by
    rcases x with ⟨⟨x, _ | k⟩,r⟩
    · obtain ⟨y,e⟩ := reset x r.1
      exact ⟨y,e,.inl r.2⟩
    · obtain ⟨y,e,h⟩ := r
      exact ⟨⟨(y,k),h⟩,e,.inr (Nat.lt_succ_self k)⟩
  obtain ⟨first,e⟩ := reset s start
  let walk : Nat → Point := Nat.rec first (fun _ x => Classical.choose (next x))
  have step (i : Nat) : R (walk i).val.1 (walk (i+1)).val.1 ∧
      (P (walk i).val.1 ∨ (walk (i+1)).val.2 < (walk i).val.2) :=
    Classical.choose_spec (next (walk i))
  have visit (k i : Nat) (bound : (walk i).val.2 < k) :
      ∃ j, i ≤ j ∧ P (walk j).val.1 := by
    induction k generalizing i with
    | zero => exact False.elim (Nat.not_lt_zero _ bound)
    | succ k ih =>
      rcases (step i).2 with ok | down
      · exact ⟨i,Nat.le_refl _,ok⟩
      · obtain ⟨j,hj,h⟩ := ih (i+1) (Nat.lt_of_lt_of_le down (Nat.le_of_lt_succ bound))
        exact ⟨j,Nat.le_trans (Nat.le_succ i) hj,h⟩
  let p : Nat → W := fun i => Nat.casesOn i s (fun j => (walk j).val.1)
  refine ⟨p, ⟨rfl, ?_⟩, ?_⟩
  · intro i
    cases i with
    | zero => exact e
    | succ i => exact (step i).1
  · intro i
    obtain ⟨j,hj,h⟩ := visit _ i (Nat.lt_succ_self _)
    exact ⟨j+1,Nat.le_trans hj (Nat.le_succ j),h⟩

/-- Formula 2, νZ.◇(μY.((Z ∧ P) ∨ ◇Y)). The visits share one path. -/
theorem recurring_iff (s : W) :
    recurring R P s ↔ ∃ p, infinite R s p ∧ ∀ i, ∃ j, i ≤ j ∧ P (p j) := by
  constructor
  · rintro ⟨Z,h,out⟩
    exact follow R P Z s h out
  · rintro ⟨p,⟨rfl,step⟩,often⟩
    let Z := fun x => ∃ i, p i = x
    refine ⟨Z,⟨0,rfl⟩,?_⟩
    rintro _ ⟨i,rfl⟩
    refine ⟨p (i+1),step i,?_⟩
    obtain ⟨j,hj,hit⟩ := often (i+1)
    obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hj
    have back (m l : Nat) (ok : P (p (l+m))) :
        eventually R (fun x => Z x ∧ P x) (p l) := by
      intro X closed
      induction m generalizing l with
      | zero => exact closed _ (.inl ⟨⟨l,rfl⟩,ok⟩)
      | succ m ih =>
        rw [Nat.add_comm m 1, ← Nat.add_assoc] at ok
        exact closed _ (.inr ⟨_,step l,ih (l+1) ok⟩)
    exact back k (i+1) hit

#print axioms K7PL.Proofs.Metatheory.Wilke.Paths.termination_iff
#print axioms K7PL.Proofs.Metatheory.Wilke.Paths.eventually_iff
#print axioms K7PL.Proofs.Metatheory.Wilke.Paths.recurring_iff

end K7PL.Proofs.Metatheory.Wilke.Paths
