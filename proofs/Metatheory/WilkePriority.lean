-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.WilkeSegments

/-!
# Priorities for re-entry into a fixed point

Thomas Wilke, wilkeAlternatingTreeAutomata, §2.3.3, equations (54)–(56)
and the two infinite branch cases following (63), pp. 376–378.
https://doi.org/10.36045/bbms/1102714178

Read the component in the graph *after* adjoining the entry and routing
the returns: the fresh entry does not occur in the old graph. Start its
priority at zero. Component membership requires a nonempty return path.
The list recursion implements the finite reachability test locally.
No assumption of image finiteness on the Kripke model is needed.
-/

namespace K7PL.Proofs.Metatheory.Wilke.Priority

variable {Q W : Type} {n : Nat}

def targets : Condition Q (Fin n) → List (Fin n)
  | .jump s | .diamond s | .box s => [s]
  | .either s t | .both s t => [s, t]
  | _ => []

variable (A : Automaton Q n)

def edge (x y : Fin n) : Prop := y ∈ targets (A.delta x)

theorem legal_edge (K : Model W Q) (w : W) (x : Fin n) (y : W × Fin n)
    (h : move K w (A.delta x) y) : edge A x y.2 := by
  unfold edge
  generalize A.delta x = d at *
  cases d <;> simp [move, targets] at * <;> grind

/-- Only intermediate vertices, never endpoints, are restricted by the list. -/
def via : List (Fin n) → Fin n → Fin n → Bool
  | [], x, y => (targets (A.delta x)).contains y
  | a :: xs, x, y => via xs x y || (via xs x a && via xs a y)

inductive Path : Fin n → Fin n → Prop where
  | one {x y} : edge A x y → Path x y
  | join {x y z} : Path x y → Path y z → Path x z

private theorem sound (xs : List (Fin n)) (x y : Fin n) :
    via A xs x y → Path A x y := by
  induction xs generalizing x y with
  | nil =>
    intro h
    exact .one (by simpa [via, edge] using h)
  | cons a xs ih =>
    simp only [via, Bool.or_eq_true, Bool.and_eq_true]
    rintro (e | ⟨l,r⟩)
    · exact ih x y e
    · exact .join (ih x a l) (ih a y r)

private theorem through (xs : List (Fin n)) (x y z : Fin n)
    (m : y ∈ xs) (l : via A xs x y) (r : via A xs y z) : via A xs x z := by
  induction xs generalizing x z with
  | nil => contradiction
  | cons a xs ih =>
    simp only [via, Bool.or_eq_true, Bool.and_eq_true] at l r ⊢
    rcases List.mem_cons.mp m with h | h
    · subst y
      exact .inr ⟨l.elim id And.left, r.elim id And.right⟩
    · rcases l with l | ⟨p,q⟩ <;> rcases r with r | ⟨s,t⟩
      · exact .inl (ih x z h l r)
      · exact .inr ⟨ih x a h l s, t⟩
      · exact .inr ⟨p, ih a z h q r⟩
      · exact .inr ⟨p,t⟩

def reaches := via A (List.finRange n)

theorem reaches_iff (x y : Fin n) : reaches A x y ↔ Path A x y := by
  refine ⟨sound A _ x y, ?_⟩
  intro p
  induction p with
  | @one x y e =>
    unfold reaches
    suffices ∀ xs, via A xs x y by apply this
    intro xs
    induction xs with
    | nil => simpa [via, edge] using e
    | cons a xs ih => simp only [via, ih, Bool.true_or]
  | join _ _ l r => exact through A _ _ _ _ (List.mem_finRange _) l r

def maximum := ((List.finRange n).map A.priority).foldr max 0

private theorem bounded (s : Fin n) : A.priority s ≤ maximum A := by
  suffices ∀ xs : List (Fin n), s ∈ xs → A.priority s ≤ (xs.map A.priority).foldr max 0 from
    this _ (List.mem_finRange _)
  intro xs h
  induction xs with
  | nil => contradiction
  | cons a xs ih =>
    simp only [List.map, List.foldr]
    rcases List.mem_cons.mp h with rfl | m
    · exact Nat.le_max_left _ _
    · exact Nat.le_trans (ih m) (Nat.le_max_right _ _)

def shares (s : Fin n) := reaches A A.start s && reaches A s A.start

def atTop := (List.finRange n).any (fun s => shares A s && decide (A.priority s = maximum A))

-- The Boolean is true for the least fixed point.
def assign (mu : Bool) (m : Nat) (hit : Bool) : Nat :=
  if m % 2 = mu.toNat then m else if hit || m == 0 then m + 1 else m - 1

def rank (mu : Bool) : Nat :=
  if reaches A A.start A.start then assign mu (maximum A) (atTop A) else 0

def install (mu : Bool) : Automaton Q n :=
  { A with priority := fun x => if x = A.start then rank A mu else A.priority x }

private theorem arithmetic (mu hit : Bool) (m j : Nat) (le : j ≤ m) (eq : j = m → hit) :
    (assign mu m hit) % 2 = mu.toNat ∧ j ≤ assign mu m hit := by
  cases mu <;> cases hit <;> simp [assign] at * <;> split <;> (try split) <;> omega

theorem dominates (mu : Bool) (s : Fin n) (h : shares A s) :
    rank A mu % 2 = mu.toNat ∧ A.priority s ≤ rank A mu := by
  obtain ⟨l,r⟩ := Bool.and_eq_true_iff.mp h
  have cycle := (reaches_iff A A.start A.start).mpr
    (.join ((reaches_iff A _ _).mp l) ((reaches_iff A _ _).mp r))
  simp only [rank, cycle, ite_true]
  apply arithmetic mu _ _ _ (bounded A s)
  intro e
  exact List.any_eq_true.mpr ⟨s, List.mem_finRange s, by simp [e,h]⟩

def returns (b : Nat → Fin n) := ∀ i, ∃ j, i ≤ j ∧ b j = A.start

private theorem along (b : Nat → Fin n) (step : ∀ i, edge A (b i) (b (i+1)))
    {i j : Nat} (h : i < j) : Path A (b i) (b j) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le (show i + 1 ≤ j from h)
  clear h
  induction k with
  | zero => exact .one (step i)
  | succ k ih => exact .join ih (.one (step _))

/-- A branch with infinitely many returns visits only the entry component
after its first return. This discharges the dominance premise of return_parity. -/
theorem recurrent (mu : Bool) (b : Nat → Fin n)
    (step : ∀ i, edge A (b i) (b (i+1))) (r : returns A b) :
    Parity (fun i => (install A mu).priority (b i)) ↔ mu = false := by
  obtain ⟨i, _, ei⟩ := r 0
  have inside (j : Nat) (ij : i < j) : shares A (b j) := by
    obtain ⟨k, jk, ek⟩ := r (j+1)
    have l := along A b step ij
    have u := along A b step (show j < k from jk)
    rw [ei] at l
    rw [ek] at u
    exact Bool.and_eq_true_iff.mpr ⟨(reaches_iff A _ _).mpr l, (reaches_iff A _ _).mpr u⟩
  have inf : Repeats (fun j => (install A mu).priority (b j)) (rank A mu) := by
    intro t
    obtain ⟨j, tj, ej⟩ := r t
    exact ⟨j,tj,by simp [install,ej]⟩
  have upper : ∀ k, Repeats (fun j => (install A mu).priority (b j)) k → k ≤ rank A mu := by
    intro k h
    obtain ⟨j,ij,e⟩ := h (i+1)
    rw [← e]
    simp only [install]
    split
    · exact Nat.le_refl _
    · exact (dominates A mu _ (inside j ij)).2
  rw [Segments.return_parity _ _ inf upper, (dominates A mu _ (inside (i+1) (Nat.lt_succ_self _))).1]
  cases mu <;> decide

/-- Adding or cutting a finite prefix does not change parity. -/
theorem suffix (p q : Nat → Nat) (m : Nat) (e : ∀ i, p (m+i) = q i) :
    Parity p ↔ Parity q := by
  have iff (k : Nat) : Repeats p k ↔ Repeats q k := by
    constructor
    · intro r i
      obtain ⟨j, hj, hjk⟩ := r (m+i)
      obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le (show m ≤ j by omega)
      exact ⟨l, by omega, (e l).symm.trans hjk⟩
    · intro r i
      obtain ⟨j, hj, hjk⟩ := r i
      exact ⟨m+j, by omega, (e j).trans hjk⟩
  simp only [Parity, iff]

theorem finite_returns (mu : Bool) (b : Nat → Fin n) (h : ¬ returns A b) :
    ∃ m, (∀ i, b (m+i) ≠ A.start) ∧
      (Parity (fun i => (install A mu).priority (b i)) ↔
        Parity (fun i => A.priority (b (m+i)))) := by
  classical
  unfold returns at h
  replace h := Classical.not_forall.mp h
  obtain ⟨m, hm⟩ := h
  have avoids (i : Nat) : b (m+i) ≠ A.start := fun e => hm ⟨_, by omega, e⟩
  exact ⟨m, avoids, suffix _ _ m (fun i => by simp [install, avoids])⟩

-- Executable boundary checks. The state with priority four is reachable
-- from the entry in both examples, but only one has a path back from it.
private def sample (back : Bool) : Automaton Unit 3 where
  start := 0
  delta
    | 0 => .jump 1
    | 1 => .either 0 2
    | _ => if back then .jump 0 else .jump 2
  priority i := if i = 2 then 4 else 0

example : rank (sample false) true = 3 ∧ rank (sample true) true = 5 := by decide
example : assign true 0 false = 1 ∧ assign false 0 false = 0 := by decide
example : assign false 3 false = 2 ∧ assign false 3 true = 4 := by decide
example : rank (Q := Unit) (n := 2)
    ⟨0, fun _ => .jump 1, fun _ => 0⟩ true = 0 := by decide

#print axioms legal_edge
#print axioms reaches_iff
#print axioms dominates
#print axioms recurrent
#print axioms suffix
#print axioms finite_returns

end K7PL.Proofs.Metatheory.Wilke.Priority
