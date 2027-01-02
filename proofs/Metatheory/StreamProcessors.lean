-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
# Representation by nested stream processors

ghaniStreamProcessors2009, Theorems 2.1 and 3.1, pp. 7–11,
https://lmcs.episciences.org/713/pdf. Discrete alphabets, infinite input.
The discrete proof uses classical choice along the bad branch. For the
stream proof we present a producer by a coalgebra and an initial state,
and compare all finite observations of its unfold. No terminality claim
about a Lean type of coalgebras, effective synthesis or mailbox semantics.
-/

namespace K7PL.Proofs.Metatheory.StreamProcessors

abbrev Seq (A : Type) := Nat → A

variable {A B X : Type}

def cons (a : A) (s : Seq A) : Seq A
  | 0 => a
  | i+1 => s i

def tail (s : Seq A) : Seq A := fun i => s (i+1)

def Continuous (f : Seq A → B) :=
  ∀ s, ∃ n : Nat, ∀ t, (∀ i, i < n → t i = s i) → f t = f s

inductive Tree (A B : Type) where
  | ret : B → Tree A B
  | get : (A → Tree A B) → Tree A B

def eat : Tree A B → Seq A → B × Seq A
  | .ret b, s => (b,s)
  | .get k, s => eat (k (s 0)) (tail s)

def Represents (f : Seq A → B) := ∃ t : Tree A B, ∀ s, (eat t s).1 = f s

private theorem next_bad (f : Seq A → B) (h : ¬ Represents f) :
    ∃ a : A, ¬ Represents (fun s => f (cons a s)) := by
  apply Classical.byContradiction
  intro no
  have good (a : A) : Represents (fun s => f (cons a s)) :=
    Classical.byContradiction fun bad => no ⟨a,bad⟩
  apply h
  refine ⟨.get (fun a => Classical.choose (good a)),fun s => ?_⟩
  have e : cons (s 0) (tail s) = s := by funext i; cases i <;> rfl
  exact (Classical.choose_spec (good (s 0)) (tail s)).trans (congrArg f e)

/-- Theorem 2.1. Every continuous discrete observation admits a tree. -/
theorem discrete (f : Seq A → B) (hf : Continuous f) : Represents f := by
  apply Classical.byContradiction
  intro bad
  let Bad := {g : Seq A → B // ¬ Represents g}
  let pick (g : Bad) := Classical.choose (next_bad g.val g.property)
  let step (g : Bad) : Bad :=
    ⟨fun s => g.val (cons (pick g) s),Classical.choose_spec (next_bad g.val g.property)⟩
  let path : Nat → Bad := Nat.rec ⟨f,bad⟩ (fun _ g => step g)
  let s : Seq A := fun i => pick (path i)
  let splice (n : Nat) (t : Seq A) : Seq A := fun i => if i < n then s i else t (i-n)
  have relate (n : Nat) (t : Seq A) : (path n).val t = f (splice n t) := by
    induction n generalizing t with
    | zero =>
      have e : splice 0 t = t := by funext i; simp [splice]
      rw [e]
      rfl
    | succ n ih =>
      change (path n).val (cons (s n) t) = _
      rw [ih]
      apply congrArg f
      funext i
      unfold splice
      by_cases h : i < n
      · rw [ite_eq_left h,ite_eq_left (Nat.lt_succ_of_lt h)]
      rw [ite_eq_right h]
      by_cases eq : i = n
      · subst i
        simp [cons]
      rw [ite_eq_right (by omega),show i - n = (i - (n+1)) + 1 by omega]
      rfl
  obtain ⟨n,k⟩ := hf s
  apply (path n).property
  exact ⟨.ret (f s),fun t => ((relate n t).trans
    (k _ (fun i h => ite_eq_left h))).symm⟩

/-- Continuity of each discrete output coordinate. -/
abbrev State (A B : Type) :=
  {f : Seq A → Seq B // ∀ i, Continuous (fun s => f s i)}

def advance (f : State A B) (a : A) : State A B :=
  ⟨fun s => f.val (cons a s),by
    intro i s
    obtain ⟨n,h⟩ := f.property i (cons a s)
    refine ⟨n,fun t agree => h (cons a t) ?_⟩
    intro j lt
    cases j with
    | zero => rfl
    | succ j => exact agree j (Nat.lt_of_succ_lt lt)⟩

def rest (f : State A B) : State A B :=
  ⟨fun s => tail (f.val s),fun i => f.property (i+1)⟩

/-- Section 3.2, ρ. Remember the consumed input in the next state. -/
def decorate : Tree A B → State A B → Tree A (B × State A B)
  | .ret b, f => .ret (b,f)
  | .get k, f => .get (fun a => decorate (k a) (advance f a))

theorem fast_forward (t : Tree A B) (f : State A B) (s : Seq A) :
    let r := eat (decorate t f) s
    r.1.1 = (eat t s).1 ∧ r.1.2.val r.2 = f.val s := by
  induction t generalizing f s with
  | ret => exact ⟨rfl,rfl⟩
  | get k ih =>
    obtain ⟨b,e⟩ := ih (s 0) (advance f (s 0)) (tail s)
    have eq : cons (s 0) (tail s) = s := by funext i; cases i <;> rfl
    exact ⟨b,e.trans (congrArg f.val eq)⟩

def run (out : X → Tree A (B × X)) (x : X) (s : Seq A) : Seq B
  | 0 => (eat (out x) s).1.1
  | n+1 =>
    let r := eat (out x) s
    run out r.1.2 r.2 n

private theorem through_tree (t : Tree A X) (k : X → Seq A → B)
    (h : ∀ x, Continuous (k x)) :
    Continuous (fun s => k (eat t s).1 (eat t s).2) := by
  induction t with
  | ret x => exact h x
  | get f ih =>
    intro s
    obtain ⟨n,e⟩ := ih (s 0) (tail s)
    refine ⟨n+1,fun u same => ?_⟩
    simp only [eat,same 0 (Nat.zero_lt_succ n)]
    exact e (tail u) (fun i lt => same (i+1) (Nat.succ_lt_succ lt))

/-- Each observation consumes only a finite prefix, depending on the input. -/
theorem continuous_run (out : X → Tree A (B × X)) (x : X) (i : Nat) :
    Continuous (fun s => run out x s i) := by
  induction i generalizing x with
  | zero =>
    exact through_tree (out x) (fun p _ => p.1) (fun _ _ => ⟨0,fun _ _ => rfl⟩)
  | succ i ih =>
    exact through_tree (out x) (fun p s => run out p.2 s i) (fun p => ih p.2)

noncomputable def headTree (f : State A B) : Tree A B :=
  Classical.choose (discrete _ (f.property 0))

noncomputable def produce (f : State A B) := decorate (headTree f) (rest f)

/-- Theorem 3.1, right inverse at every input and output coordinate. -/
theorem complete (f : State A B) : run produce f = f.val := by
  funext s n
  induction n generalizing f s with
  | zero =>
    exact (fast_forward (headTree f) (rest f) s).1.trans
      (Classical.choose_spec (discrete _ (f.property 0)) s)
  | succ n ih =>
    rw [run,ih]
    exact congrFun (fast_forward (headTree f) (rest f) s).2 n

/-- Local control. Read one symbol and then apply the original tail
function to the unread input, without advancing it past that symbol.
The next output on 0,1,2,... would skip 1. -/
theorem skipped_symbol :
    let t : Tree Nat Nat := .get Tree.ret
    let s : Seq Nat := id
    (eat t s).1 = s 0 ∧ tail (eat t s).2 0 ≠ s 1 := by
  exact ⟨rfl,by decide⟩

#print axioms discrete
#print axioms continuous_run
#print axioms skipped_symbol
#print axioms fast_forward
#print axioms complete

end K7PL.Proofs.Metatheory.StreamProcessors
