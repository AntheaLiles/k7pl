-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
# Jay and Kesner, First-Class Patterns, Example 3.2

jayFirstClassPatterns2009, pp. 198–199 and 205–206, doi:10.1017/S0956796808007144.
Only the nullary True pattern and the open scrutinee case are modelled.
The empty binding list makes a successful substitution empty. The outer
variable is fresh for the constant branch by representation. Failure
applied to the body returns the identity case. Waiting cannot be applied.
This is not Theorem 3.1 or an interpretation of a K7PL join.
-/

namespace K7PL.Proofs.Metatheory.PatternBranch

inductive Subject where
  | yes | no | freeVariable

inductive Match where
  | empty | fail | wait

def matchTrue : Subject → Match
  | .yes => .empty
  | .no => .fail
  | .freeVariable => .wait

variable {A : Type}

inductive Case (A : Type) where
  | constant : A → Case A
  | identity : Case A

def applyMatch (body : Case A) : Match → Option (Case A)
  | .empty => some body
  | .fail => some .identity
  | .wait => none

def applyCase (r : A) : Case A → A
  | .constant s => s
  | .identity => r

def branch (b : Subject) (s r : A) : Option A :=
  (applyMatch (.constant s) (matchTrue b)).map (applyCase r)

theorem true_case (s r : A) : branch .yes s r = some s := rfl
theorem false_case (s r : A) : branch .no s r = some r := rfl
theorem waiting_match (s r : A) : branch .freeVariable s r = none := rfl

#print axioms true_case
#print axioms false_case
#print axioms waiting_match

end K7PL.Proofs.Metatheory.PatternBranch
