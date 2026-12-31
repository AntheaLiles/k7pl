-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Mathlib.Data.Nat.Pairing

/-!
# A diagonal projection on Baire space

Elements of set theory, §4.6, Lemma 4.6.2 and the diagonal argument
preceding Theorem 4.6.3, https://people.clas.ufl.edu/zapletal/files/notesset.pdf.
We use prefix cylinders to code closed relations and explicit witnesses
for countable operations. Only the easy inclusion (two projections
for each Borel test) is needed. No converse separation theorem is assumed.
-/

namespace K7PL.Proofs.Metatheory.Diagonal

abbrev Seq := Nat → Nat
abbrev Test := Seq → Prop

def converges (u : Nat → Seq) (x : Seq) :=
  ∀ i, ∃ k, ∀ j, k ≤ j → u j i = x i

def ClosedPair (R : Seq → Seq → Prop) :=
  ∀ (u v : Nat → Seq) (x y : Seq), converges u x → converges v y →
    (∀ i, R (u i) (v i)) → R x y

def Projection (P : Test) :=
  ∃ R, ClosedPair R ∧ ∀ x, P x ↔ ∃ y, R x y

def Both (P : Test) := Projection P ∧ Projection (fun x => ¬ P x)

def Stable (P : Test) :=
  ∀ (u : Nat → Seq) (x : Seq), converges u x → ∃ k, ∀ j, k ≤ j → (P (u j) ↔ P x)

private theorem closed_of_stable {P : Test} (h : Stable P) : Projection P := by
  refine ⟨fun x _ => P x, ?_, fun _ => ⟨fun p => ⟨fun _ => 0,p⟩,fun ⟨_,p⟩ => p⟩⟩
  intro u _ x _ c _ all
  obtain ⟨k,e⟩ := h u x c
  exact (e k (Nat.le_refl _)).mp (all k)

theorem stable_both {P : Test} (h : Stable P) : Both P := by
  refine ⟨closed_of_stable h, closed_of_stable ?_⟩
  intro u x c
  obtain ⟨k,e⟩ := h u x c
  exact ⟨k,fun j a => not_congr (e j a)⟩

theorem constant (p : Prop) : Both (fun _ => p) :=
  stable_both (fun _ _ _ => ⟨0,fun _ _ => Iff.rfl⟩)

theorem exists_projection {P : Nat → Test} (h : ∀ i, Projection (P i)) :
    Projection (fun x => ∃ i, P i x) := by
  obtain ⟨R,r⟩ := Classical.axiomOfChoice h
  refine ⟨fun x y => R (y 0) x (fun j => y (j+1)), ?_, ?_⟩
  · intro u v x y a b all
    obtain ⟨k,e⟩ := b 0
    apply (r (y 0)).1 (fun j => u (k+j)) (fun j i => v (k+j) (i+1))
    · intro i
      obtain ⟨m,hm⟩ := a i
      exact ⟨m,fun j hj => hm _ (by omega)⟩
    · intro i
      obtain ⟨m,hm⟩ := b (i+1)
      exact ⟨m,fun j hj => hm _ (by omega)⟩
    · intro j
      have q := all (k+j)
      dsimp only at q
      rw [e (k+j) (by omega)] at q
      exact q
  · intro x
    constructor
    · rintro ⟨i,p⟩
      obtain ⟨y,hy⟩ := ((r i).2 x).mp p
      exact ⟨fun j => Nat.casesOn j i y,hy⟩
    · rintro ⟨y,hy⟩
      exact ⟨y 0,((r _).2 x).mpr ⟨_,hy⟩⟩

theorem forall_projection {P : Nat → Test} (h : ∀ i, Projection (P i)) :
    Projection (fun x => ∀ i, P i x) := by
  obtain ⟨R,r⟩ := Classical.axiomOfChoice h
  refine ⟨fun x y => ∀ i, R i x (fun j => y (Nat.pair i j)), ?_, ?_⟩
  · intro u v x y a b all i
    exact (r i).1 u (fun k j => v k (Nat.pair i j)) x _ a
      (fun j => b (Nat.pair i j)) (fun k => all k i)
  · intro x
    constructor
    · intro p
      obtain ⟨Y,hy⟩ := Classical.axiomOfChoice (fun i => ((r i).2 x).mp (p i))
      refine ⟨fun k => Y k.unpair.1 k.unpair.2,fun i => ?_⟩
      simpa only [Nat.unpair_pair] using hy i
    · exact fun ⟨y,hy⟩ i => ((r i).2 x).mpr ⟨_,hy i⟩

variable {P Q : Test}

theorem Both.congr (h : Both P) (e : ∀ x, P x ↔ Q x) : Both Q :=
  (show P = Q from funext (fun x => propext (e x))) ▸ h

theorem Both.neg (h : Both P) : Both (fun x => ¬ P x) := by
  refine ⟨h.2, ?_⟩
  simpa only [not_not] using h.1

theorem all_both {F : Nat → Test} (h : ∀ i, Both (F i)) : Both (fun x => ∀ i, F i x) := by
  refine ⟨forall_projection (fun i => (h i).1), ?_⟩
  simpa only [not_forall] using exists_projection (fun i => (h i).2)

theorem ex_both {F : Nat → Test} (h : ∀ i, Both (F i)) : Both (fun x => ∃ i, F i x) :=
  (all_both (fun i => (h i).neg)).neg.congr (fun _ => by simp)

theorem Both.inter (a : Both P) (b : Both Q) : Both (fun x => P x ∧ Q x) := by
  let F : Nat → Test := fun i => if i = 0 then P else Q
  have h (i : Nat) : Both (F i) := by unfold F; split <;> assumption
  apply (all_both h).congr
  intro x
  exact ⟨fun f => ⟨f 0,f 1⟩,fun ⟨l,r⟩ i => by unfold F; split <;> assumption⟩

theorem Both.union (a : Both P) (b : Both Q) : Both (fun x => P x ∨ Q x) :=
  (a.neg.inter b.neg).neg.congr (fun x => by tauto)

def initial (x : Seq) (n : Nat) := (List.range n).map x

theorem prefix_limit {u : Nat → Seq} {x : Seq} (h : converges u x) (n : Nat) :
    ∃ k, ∀ j, k ≤ j → initial (u j) n = initial x n := by
  induction n with
  | zero => exact ⟨0,fun _ _ => rfl⟩
  | succ n ih =>
    obtain ⟨k,ek⟩ := ih
    obtain ⟨l,el⟩ := h n
    exact ⟨max k l,fun j hj => by
      simp only [initial,List.range_succ,List.map_append,List.map_cons,List.map_nil]
      rw [el j (by omega)]
      exact congrArg (· ++ [x n]) (ek j (by omega))⟩

def number : List Nat → Nat
  | [] => 0
  | i :: l => Nat.pair i (number l) + 1

private theorem unique {s t : List Nat} (e : number s = number t) : s = t := by
  induction s generalizing t with
  | nil => cases t <;> simp_all [number]
  | cons i l ih =>
    cases t with
    | nil => simp [number] at e
    | cons j r =>
      have h := Nat.pair_eq_pair.mp (Nat.succ.inj e)
      rw [h.1, ih h.2]

def test (c x : Seq) (s : List Nat) :=
  c (Nat.pair (number (initial x s.length)) (number s)) = 1

def universal (c x : Seq) := ∃ y, ∀ n, test c x (initial y n)

theorem codes {P : Test} (a : Projection P) : ∃ c, ∀ x, P x ↔ universal c x := by
  classical
  obtain ⟨R,cl,r⟩ := a
  let C := fun k => ∃ (x y : Seq) (n : Nat),
    k = Nat.pair (number (initial x n)) (number (initial y n)) ∧ R x y
  refine ⟨fun k => if C k then 1 else 0, ?_⟩
  intro x
  rw [r]
  unfold universal
  apply exists_congr
  intro y
  simp only [test,show ∀ j, (initial y j).length = j from fun j => by simp [initial],
    ite_eq_left_iff, Nat.zero_ne_one, imp_false, not_not]
  constructor
  · exact fun h n => ⟨x,y,n,rfl,h⟩
  · intro h
    have pick (n : Nat) : ∃ p : Seq × Seq,
        initial x n = initial p.1 n ∧ initial y n = initial p.2 n ∧ R p.1 p.2 := by
      obtain ⟨u,v,k,e,t⟩ := h n
      obtain ⟨a,b⟩ := Nat.pair_eq_pair.mp e
      have l := congrArg List.length (unique b)
      simp [initial] at l
      subst k
      exact ⟨(u,v),unique a,unique b,t⟩
    obtain ⟨z,hz⟩ := Classical.axiomOfChoice pick
    apply cl (fun i => (z i).1) (fun i => (z i).2) x y _ _ (fun i => (hz i).2.2)
    · exact fun i => ⟨i+1, fun j e => (List.map_inj_left.mp (hz j).1 i (List.mem_range.mpr e)).symm⟩
    · exact fun i => ⟨i+1, fun j e => (List.map_inj_left.mp (hz j).2.1 i (List.mem_range.mpr e)).symm⟩

theorem diagonal : ¬ Projection (fun x => ¬ universal x x) := by
  intro h
  obtain ⟨c,e⟩ := codes h
  exact (iff_not_self (e c).symm)

theorem test_both (s : List Nat) : Both (fun x => test x x s) := by
  apply stable_both
  intro u x c
  obtain ⟨i,e⟩ := prefix_limit c s.length
  obtain ⟨k,h⟩ := c (Nat.pair (number (initial x s.length)) (number s))
  exact ⟨max i k,fun j hj => by simp only [test]; rw [e j (by omega), h j (by omega)]⟩

#print axioms exists_projection
#print axioms forall_projection
#print axioms codes
#print axioms diagonal
#print axioms test_both

end K7PL.Proofs.Metatheory.Diagonal
