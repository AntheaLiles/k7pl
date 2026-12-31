-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.AnalyticDiagonal
import Metatheory.WilkeCompiler

/-!
# Recurrence on the full binary tree

On the topological complexity of tree languages, Example 2.3,
https://www.mimuw.edu.pl/~niwinski/Prace/lobo_d.pdf#page=3.
Compare Hummel, Proposition 2.4 (unary blocks separated by left edges),
https://cgi.cse.unsw.edu.au/~eptcs/paper.cgi?GandALF2012.19.pdf=.
Local representation: a vertex records completed blocks and the current
right run. Only boundaries with all prefix tests successful are marked.
This targets Wilke's existential recurrence, not Hummel's full language.
-/

namespace K7PL.Proofs.Metatheory.Diagonal

open Wilke Wilke.Segments

abbrev Vertex := List Nat × Nat
def more (w : Vertex) : Vertex := (w.1, w.2 + 1)
def commit (w : Vertex) : Vertex := (w.1 ++ [w.2], 0)
def edge (w v : Vertex) := v = more w ∨ v = commit w
def good (x : Seq) (s : List Nat) := ∀ n : Nat, n ≤ s.length → test x x (s.take n)
def marked (x : Seq) (w : Vertex) := w.2 = 0 ∧ good x w.1
def model (x : Seq) : Model Vertex Unit := ⟨edge,fun w _ => marked x w⟩

theorem marked_both (w : Vertex) : Both (fun x => marked x w) := by
  refine (constant (w.2 = 0)).inter (all_both (fun n => ?_))
  exact ((constant (¬ n ≤ w.1.length)).union (test_both (w.1.take n))).congr
    (fun _ => by simp [imp_iff_not_or])

private theorem back {x : Seq} {u v : Vertex} (e : edge u v) (g : good x v.1) :
    good x u.1 := by
  rcases e with rfl | rfl
  · exact g
  · intro n hn
    have h := g n (by simp [commit]; omega)
    simpa only [commit,List.take_append_of_le_length hn] using h

def visits (x : Seq) (s : List Nat) := Paths.recurring edge (marked x) (s,0)

private theorem extract {x : Seq} {s : List Nat} (h : visits x s) :
    good x s ∧ ∃ k, visits x (s ++ [k]) := by
  obtain ⟨p,⟨root,step⟩,often⟩ := (Paths.recurring_iff _ _ _).mp h
  obtain ⟨j,hj,hp⟩ := often 1
  constructor
  · have aux (i : Nat) : good x (p i).1 → good x s := by
      induction i with
      | zero => rw [root]; exact id
      | succ i ih => exact fun g => ih (back (step i) g)
    exact aux j hp.2
  · have first : ∃ k i, p i = (s ++ [k],0) := by
      by_contra miss
      have right (i : Nat) : p i = (s,i) := by
        induction i with
        | zero => exact root
        | succ i ih =>
          have e := step i
          rw [ih] at e
          exact e.resolve_right (fun l => miss ⟨i,i+1,l⟩)
      have z := hp.1
      rw [right j] at z
      exact Nat.ne_of_gt hj z
    obtain ⟨k,i,e⟩ := first
    refine ⟨k,(Paths.recurring_iff _ _ _).mpr ⟨fun n => p (i+n),⟨e,fun n => step (i+n)⟩,?_⟩⟩
    intro n
    obtain ⟨l,hl,q⟩ := often (i+n)
    exact ⟨l-i,by omega,by simpa only [Nat.add_sub_of_le (by omega : i ≤ l)] using q⟩

private theorem decode {x : Seq} (h : visits x []) : universal x x := by
  classical
  let S := {s : List Nat // visits x s}
  let digit (s : S) := Classical.choose (extract s.property).2
  let next (s : S) : S := ⟨s.val ++ [digit s],Classical.choose_spec (extract s.property).2⟩
  let trace : Nat → S := Nat.rec ⟨[],h⟩ (fun _ => next)
  let y (i : Nat) := digit (trace i)
  refine ⟨y,fun n => ?_⟩
  have eq : initial y n = (trace n).val := by
    induction n with
    | zero => rfl
    | succ n ih =>
      have e : initial y (n+1) = initial y n ++ [y n] := by simp [initial,List.range_succ]
      rw [e,ih]
  rw [eq]
  simpa only [List.take_length] using
    (extract (trace n).property).1 (trace n).val.length (Nat.le_refl _)

private theorem take_initial (y : Seq) (m n : Nat) (h : m ≤ n) :
    (initial y n).take m = initial y m := by
  induction n with
  | zero => have : m = 0 := by omega
            subst m
            rfl
  | succ n ih =>
    by_cases e : m = n+1
    · subst m
      exact List.take_of_length_le (by simp [initial])
    · have eq : initial y (n+1) = initial y n ++ [y n] := by simp [initial,List.range_succ]
      rw [eq,List.take_append_of_le_length (by simp [initial]; omega)]
      exact ih (by omega)

private theorem encode {x : Seq} (h : universal x x) : visits x [] := by
  obtain ⟨y,hy⟩ := h
  let Z (v : Vertex) := ∃ n, v = (initial y n,0)
  let hit (v : Vertex) := Z v ∧ marked x v
  refine ⟨Z,⟨0,rfl⟩,?_⟩
  rintro _ ⟨n,rfl⟩
  have endBlock : hit (initial y (n+1),0) := by
    refine ⟨⟨_,rfl⟩,rfl,?_⟩
    intro m le
    change test x x ((initial y (n+1)).take m)
    rw [take_initial y m _ (by simpa [initial] using le)]
    exact hy m
  have loop (d k : Nat) (e : k+d = y n) :
      Paths.diamond edge (Paths.eventually edge hit) (initial y n,k) := by
    induction d generalizing k with
    | zero =>
      refine ⟨(initial y (n+1),0),.inr ?_,fun _ c => c _ (.inl endBlock)⟩
      simp [commit,initial,List.range_succ,show k = y n from e]
    | succ d ih =>
      obtain ⟨u,eu,t⟩ := ih (k+1) (by omega)
      exact ⟨_,.inl rfl,fun X c => c _ (.inr ⟨u,eu,t X c⟩)⟩
  exact loop (y n) 0 (Nat.zero_add _)

theorem recurrence_diagonal (x : Seq) (ρ : Env Vertex) :
    Sat (model x) (Compiler.recurrence ()) ρ ([],0) ↔ universal x x :=
  ⟨decode,encode⟩

#print axioms marked_both
#print axioms recurrence_diagonal

end K7PL.Proofs.Metatheory.Diagonal
