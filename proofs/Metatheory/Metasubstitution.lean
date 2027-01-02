-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
# Metasubstitution under one binder

Fiore and Szamozvancev (fioreFormalMetatheorySecondorder2022), §3.6,
https://arxiv.org/pdf/2201.03504#page=15, worked example, steps 1 to 5.
Only the natural-number fragment under one outer abstraction is represented.
The object variables and formal parameters have separate indices. No
K7PL macro typing, general interchange law or reduction theorem is assumed.
-/

namespace K7PL.Proofs.Metatheory.Metasubstitution

variable {n m p : Nat}

/-- Target body with p formal parameters, n ordinary variables and one unary metavariable. -/
inductive Body (n p : Nat) where
  | var : Fin n → Body n p
  | param : Fin p → Body n p
  | one : Body n p
  | add : Body n p → Body n p → Body n p
  | mul : Body n p → Body n p → Body n p
  | c : Body n p → Body n p

def rename (ρ : Fin n → Fin m) : Body n p → Body m p
  | .var i => .var (ρ i)
  | .param i => .param i
  | .one => .one
  | .add s t => .add (rename ρ s) (rename ρ t)
  | .mul s t => .mul (rename ρ s) (rename ρ t)
  | .c s => .c (rename ρ s)

def instantiate (args : Fin p → Body n 0) : Body n p → Body n 0
  | .var i => .var i
  | .param i => args i
  | .one => .one
  | .add s t => .add (instantiate args s) (instantiate args t)
  | .mul s t => .mul (instantiate args s) (instantiate args t)
  | .c s => .c (instantiate args s)

structure Mapping (n : Nat) where
  a : Body n 2
  b : Body n 1

def weaken (ζ : Mapping n) : Mapping (n + 1) :=
  ⟨rename Fin.succ ζ.a, rename Fin.succ ζ.b⟩

inductive Source (n : Nat) where
  | var : Fin n → Source n
  | one : Source n
  | add : Source n → Source n → Source n
  | a : Source n → Source n → Source n
  | b : Source n → Source n

def expand (ζ : Mapping n) : Source n → Body n 0
  | .var i => .var i
  | .one => .one
  | .add s t => .add (expand ζ s) (expand ζ t)
  | .a s t =>
    let u := expand ζ s
    let v := expand ζ t
    instantiate (fun i => if i.val = 0 then u else v) ζ.a
  | .b s => instantiate (fun _ => expand ζ s) ζ.b

inductive Abstraction (n : Nat) where
  | lam : Body (n + 1) 0 → Abstraction n

def underBinder (ζ : Mapping n) (body : Source (n + 1)) : Abstraction n :=
  .lam (expand (weaken ζ) body)

def assignment : Mapping 1 :=
  ⟨.mul (.c (.param 0)) (.param 1), .c (.add (.param 0) (.var 0))⟩

-- Step 1: the free x moves past y, while the parameter m does not move.
theorem weakened_body :
    (weaken assignment).b = .c (.add (.param 0) (.var 1)) := rfl

-- Steps 1–5: λy.a⟨x+1,b⟨y⟩⟩ becomes λy.c⟨x+1⟩ × c⟨y+x⟩.
theorem worked_example :
    underBinder assignment (.a (.add (.var 1) .one) (.b (.var 0))) =
      .lam (.mul (.c (.add (.var 1) .one)) (.c (.add (.var 0) (.var 1)))) := rfl

#print axioms weakened_body
#print axioms worked_example

end K7PL.Proofs.Metatheory.Metasubstitution
