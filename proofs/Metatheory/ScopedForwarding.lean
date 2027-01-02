-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
# Sequencing and forwarding for once

Bosman, van den Berg, Tang and Schrijvers, A Calculus for Scoped Effects
& Handlers (bosmanCalculusScoped2024), §§2.2, 3.1, 7.1, 7.4 and Figs. 7–8.
https://arxiv.org/pdf/2304.09697

Well-founded trees, ordered list results, unit arguments erased. The
index of the scoped body is independent of the final result. We specialize
the two state-handler clauses to an outer list handler. No row inference,
general handler soundness, time bound or K7PL transfer is asserted.
-/

namespace K7PL.Proofs.Metatheory.ScopedForwarding

inductive Tree : Type → Type 1 where
  | ret {A : Type} (x : A) : Tree A
  | choose {A : Type} (k : Bool → Tree A) : Tree A
  | once {A B : Type} (body : Tree B) (k : B → Tree A) : Tree A

variable {A B C : Type}
open Tree

def seqTree (t : Tree A) (f : A → Tree B) : Tree B :=
  match t with
  | ret a => f a
  | choose k => choose (fun b => seqTree (k b) f)
  | once p k => once p (fun x => seqTree (k x) f)

def select (xs : List A) (k : A → List B) : List B :=
  match xs with
  | [] => []
  | x :: _ => k x

def answers {A : Type} : Tree A → List A
  | ret a => [a]
  | choose k => answers (k true) ++ answers (k false)
  | once p k => select (answers p) (fun x => answers (k x))

/-- The scoped body is unchanged. Only its continuation is sequenced. -/
theorem scoped_seq (body : Tree C) (k : C → Tree A) (f : A → Tree B) :
    seqTree (once body k) f = once body (fun x => seqTree (k x) f) := by
  rw [seqTree]

theorem answers_seq (t : Tree A) (f : A → Tree B) :
    answers (seqTree t f) = (answers t).flatMap (fun x => answers (f x)) := by
  induction t with
  | ret a => simp [seqTree, answers]
  | choose k ih => simp only [seqTree, answers, ih, List.flatMap_append]
  | once p k _ ih =>
    rw [scoped_seq, answers, answers]
    cases answers p with
    | nil => rfl
    | cons x _ => exact ih x f

def coin := choose (fun b => ret b)
def pair (x : Bool) := choose (fun y => ret (x, y))

theorem delimitation :
    answers (once coin pair) = [(true, true), (true, false)] ∧
    answers (once (seqTree coin pair) ret) = [(true, true)] := by
  constructor <;> rfl

abbrev Suspended (A : Type) := Int → List (A × Int)

def forceAll (ps : List (Suspended A)) (s : Int) := ps.flatMap (fun p => p s)

def increment (k : Int → List (Suspended A)) : List (Suspended A) :=
  [fun s => forceAll (k (s + 1)) (s + 1)]

def resume (k : A → List (Suspended B)) (z : A × Int) := forceAll (k z.1) z.2

-- Bind forwards a suspended computation as the value returned inside once.
def viaBind (p : List (Suspended A)) (k : A → List (Suspended B)) : List (Suspended B) :=
  select p (fun x => [fun s => (x s).flatMap (resume k)])

-- Generalized forwarding applies the state while still inside once.
def viaFwd (p : List (Suspended A)) (k : A → List (Suspended B)) : List (Suspended B) :=
  [fun s => select (forceAll p s) (resume k)]

def pureState (x : A) : List (Suspended A) := [fun s => [(x, s)]]

def inner := increment (fun _ => pureState true ++ pureState false)

theorem bind_escape :
    forceAll (viaBind inner pureState) 0 = [(true, 1), (false, 1)] := by rfl

theorem forwarded :
    forceAll (viaFwd inner pureState) 0 = [(true, 1)] := by rfl

#print axioms scoped_seq
#print axioms answers_seq
#print axioms delimitation
#print axioms bind_escape
#print axioms forwarded

end K7PL.Proofs.Metatheory.ScopedForwarding
