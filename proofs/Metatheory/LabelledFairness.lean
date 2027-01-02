-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ActionFairness

/-!
# Labelled paths and action fairness

Local representation lemma for the labelled formulas in C6 and the state
pairs of lamportTemporalLogicActions1994, §5.3 (17)–(18).
Record the last label in the target state. The original observation
continues to decide stuttering. One labelled step gives one pair.
-/

namespace K7PL.Proofs.Metatheory.LabelledFairness

open ActionFairness

variable {S L V : Type} (f : S → V) (edge member : S → L → S → Prop)
  (s : Trace S) (label : Trace L)

def active (x : S) (a : L) (y : S) :=
  edge x a y ∧ member x a y ∧ f y ≠ f x

def occurs (n : Nat) := active f edge member (s n) (label n) (s (n+1))

def off (n : Nat) := ¬ ∃ a y, active f edge member (s n) a y

def record (n : Nat) : S × Option L :=
  (s n, match n with
    | 0 => none
    | i+1 => some (label i))

def action (x y : S × Option L) :=
  ∃ a, y.2 = some a ∧ edge x.1 a y.1 ∧ member x.1 a y.1

theorem taken_record :
    taken (f ∘ Prod.fst) (action edge member) (record s label) = occurs f edge member s label := by
  funext n
  apply propext
  constructor
  · rintro ⟨⟨a,eq,e,m⟩,d⟩
    have h : label n = a := Option.some.inj eq
    exact ⟨h.symm ▸ e,h.symm ▸ m,d⟩
  · rintro ⟨e,m,d⟩
    exact ⟨⟨label n,rfl,e,m⟩,d⟩

theorem disabled_record :
    disabled (f ∘ Prod.fst) (action edge member) (record s label) = off f edge member s := by
  funext n
  apply propext
  apply not_congr
  constructor
  · rintro ⟨y,⟨a,_,e,m⟩,d⟩
    exact ⟨a,y.1,e,m,d⟩
  · rintro ⟨a,y,e,m,d⟩
    exact ⟨(y,some a),⟨a,rfl,e,m⟩,d⟩

theorem weak_record :
    weak (f ∘ Prod.fst) (action edge member) (record s label) ↔
      infinitelyOften (occurs f edge member s label) ∨ infinitelyOften (off f edge member s) := by
  rw [weak,taken_record,disabled_record]

theorem strong_record :
    strong (f ∘ Prod.fst) (action edge member) (record s label) ↔
      infinitelyOften (occurs f edge member s label) ∨ eventuallyAlways (off f edge member s) := by
  rw [strong,taken_record,disabled_record]

/-- Erasing the label is exact for occurrences on every legal step
iff membership is constant on parallel edges that change the projection.
There is no uniformity requirement for stutters. -/
def endpoints (x y : S) := ∃ a, edge x a y ∧ member x a y

theorem erase_iff :
    (∀ x a y, edge x a y →
      (changes f (endpoints edge member) x y ↔ active f edge member x a y)) ↔
    (∀ x a b y, edge x a y → edge x b y → f y ≠ f x →
      (member x a y ↔ member x b y)) := by
  constructor
  · intro h x a b y ea eb d
    exact ⟨fun m => ((h x b y eb).mp ⟨⟨a,ea,m⟩,d⟩).2.1,
      fun m => ((h x a y ea).mp ⟨⟨b,eb,m⟩,d⟩).2.1⟩
  · intro h x a y e
    constructor
    · rintro ⟨⟨b,k,m⟩,d⟩
      exact ⟨e,(h x a b y e k d).mpr m,d⟩
    · rintro ⟨_,m,d⟩
      exact ⟨⟨a,e,m⟩,d⟩

theorem disabled_endpoints :
    disabled f (endpoints edge member) s = off f edge member s := by
  funext n
  apply propext
  apply not_congr
  constructor
  · rintro ⟨y,⟨a,e,m⟩,d⟩
    exact ⟨a,y,e,m,d⟩
  · rintro ⟨a,y,e,m,d⟩
    exact ⟨y,⟨a,e,m⟩,d⟩

#print axioms taken_record
#print axioms disabled_record
#print axioms weak_record
#print axioms strong_record
#print axioms erase_iff
#print axioms disabled_endpoints

end K7PL.Proofs.Metatheory.LabelledFairness
