-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
Curien, curienSemanticsSyntax2022, p. 10, transitions one to six.
https://curien.galene.org/papers/French-school-PLC.pdf#page=10
Typed instances on products. The rest of the code is implicit and unchanged.
Neither closures nor the correctness of compilation are asserted here.
-/

namespace K7PL.Proofs.Metatheory.CartesianMachine

inductive Op : Type → Type → Type 1
  | skip {A : Type} : Op A A
  | cdr {A B S : Type} : Op ((A × B) × S) (A × S)
  | car {A B S : Type} : Op ((A × B) × S) (B × S)
  | push {A S : Type} : Op (A × S) (A × (A × S))
  | swap {A B S : Type} : Op (A × (B × S)) (B × (A × S))
  | cons {A B S : Type} : Op (B × (A × S)) ((A × B) × S)

def step {X Y : Type} : Op X Y → X → Y
  | .skip, state => state
  | .cdr, ((a, _), s) => (a, s)
  | .car, ((_, b), s) => (b, s)
  | .push, (a, s) => (a, a, s)
  | .swap, (a, b, s) => (b, a, s)
  | .cons, (b, a, s) => ((a, b), s)

variable {A B S : Type} (a : A) (b : B) (s : S)

theorem skip : step .skip (a, s) = (a, s) := rfl
theorem cdr : step .cdr ((a, b), s) = (a, s) := rfl
theorem car : step .car ((a, b), s) = (b, s) := rfl
theorem push : step .push (a, s) = (a, a, s) := rfl
theorem swap : step .swap (a, b, s) = (b, a, s) := rfl
theorem cons : step .cons (b, a, s) = ((a, b), s) := rfl

#print axioms skip
#print axioms cdr
#print axioms car
#print axioms push
#print axioms swap
#print axioms cons

end K7PL.Proofs.Metatheory.CartesianMachine
