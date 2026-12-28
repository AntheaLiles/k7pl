-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
Bagrel and Spiwack, bagrelDestinationCalculusLinear2025, Figure 4 and §5.1.
https://arxiv.org/pdf/2503.07489#page=10
Operations on modes. No context conversion, heap semantics or transfer of
Theorems 6.1 and 6.2. The age unit is distinct from an absent binding.
-/

namespace K7PL.Proofs.Metatheory.DestinationModes

inductive Age where
  | scoped (depth : Nat)
  | infinity

inductive Multiplicity where
  | one
  | many

abbrev Mode := Multiplicity × Age

def share : Age → Age → Age
  | .scoped i, .scoped j => if i = j then .scoped i else .infinity
  | _, _ => .infinity

def nest : Age → Age → Age
  | .scoped i, .scoped j => .scoped (i + j)
  | _, _ => .infinity

def add (x y : Mode) : Mode := (.many, share x.2 y.2)

def scale (x y : Mode) : Mode :=
  (match x.1, y.1 with
    | .one, .one => .one
    | _, _ => .many, nest x.2 y.2)

theorem same_scope (i : Nat) :
    add (.one, .scoped i) (.one, .scoped i) = (.many, .scoped i) := by
  unfold add share
  exact congrArg (fun a => (Multiplicity.many, a)) (ite_eq_left rfl)

theorem distinct_scopes (i j : Nat) (h : i ≠ j) :
    share (.scoped i) (.scoped j) = .infinity := by
  unfold share
  exact ite_eq_right h

theorem enter_scope (i : Nat) :
    scale (.one, .scoped i) (.one, .scoped 1) = (.one, .scoped (i + 1)) := rfl

theorem insensitive (a : Age) : nest .infinity a = .infinity := by
  cases a <;> rfl

#print axioms same_scope
#print axioms distinct_scopes
#print axioms enter_scope
#print axioms insensitive

end K7PL.Proofs.Metatheory.DestinationModes
