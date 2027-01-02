-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
Laneve and Victor, Solos in concert (laneveSolos2003), §2.2, Table 1
and the catalyst example immediately following it.
https://user.it.uu.se/~victor/tr/solos-final.pdf#page=6

The two tuples xx and yz generate x=y and x=z. Scope binds x and y.
Transcribe the substitution side conditions and the equality on free
occurrences of R, with x fresh for R. No process syntax, transition
closure, hyperbisimulation or K7PL session typing is assumed here.
-/

namespace K7PL.Proofs.Metatheory.FusionCatalyst

inductive Name where
  | x | y | z
  | other (i : Nat)

open Name

def bound (a : Name) : Prop := a = x ∨ a = y

def fuse : Name → Name
  | x | y => z
  | a => a

def replaceY : Name → Name
  | y => z
  | a => a

/-- Least equivalence containing the two payload equations. -/
def generated (a b : Name) : Prop :=
  ∀ E : Name → Name → Prop, Equivalence E → E x y → E x z → E a b

private theorem toRep (E : Name → Name → Prop) (h : Equivalence E)
    (xy : E x y) (xz : E x z) (a : Name) : E a (fuse a) := by
  cases a with
  | x => exact xz
  | y => exact h.trans (h.symm xy) xz
  | z | other _ => exact h.refl _

theorem catalyst (r : List Name) (fresh : x ∉ r) :
    (∀ a b, generated a b ↔ fuse a = fuse b) ∧
    (∀ a, fuse a ≠ a ↔ bound a) ∧
    (∀ a, ¬ bound (fuse a)) ∧
    r.map fuse = r.map replaceY := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro a b
    constructor
    · intro gen
      exact gen (fun i j => fuse i = fuse j)
        ⟨fun _ => rfl, fun e => e.symm, fun h k => h.trans k⟩ rfl rfl
    · intro same E h xy xz
      have step : E a (fuse b) := Eq.subst (motive := E a) same (toRep E h xy xz a)
      exact h.trans step (h.symm (toRep E h xy xz b))
  · intro a
    cases a with
    | x => exact ⟨fun _ => .inl rfl, fun _ e => nomatch e⟩
    | y => exact ⟨fun _ => .inr rfl, fun _ e => nomatch e⟩
    | z | other _ => exact ⟨fun ne => False.elim (ne rfl), fun h => nomatch h⟩
  · intro a
    cases a <;> intro h <;> cases h <;> contradiction
  · induction r with
    | nil => rfl
    | cons a t ih =>
      have tail := ih (fun hx => fresh (.tail _ hx))
      have head : fuse a = replaceY a := by
        cases a with
        | x => exact False.elim (fresh (.head _))
        | y | z | other _ => rfl
      exact (congrArg (fun b => b :: t.map fuse) head).trans
        (congrArg (List.cons (replaceY a)) tail)

#print axioms catalyst

end K7PL.Proofs.Metatheory.FusionCatalyst
