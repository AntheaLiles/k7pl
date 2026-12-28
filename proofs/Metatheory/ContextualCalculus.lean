-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
# Contextual abstraction in the function model

Hasegawa (hasegawaDecomposing1995), §3, author PDF pp. 8–9,
https://www.kurims.kyoto-u.ac.jp/~hassei/papers/ctcs95.pdf#page=8.
The terminal object is Unit. A global arrow Unit → C is represented by its
value. A family C → (A → B) interprets a body with a free parameter.
This instantiates the two equations and Proposition 4. It does not derive
cartesianness in an arbitrary contextually complete category (Prop. 3),
termination (Prop. 5), or correctness for a K7PL compiler.
-/

namespace K7PL.Proofs.Metatheory.ContextualCalculus

variable {A B C D : Type}

def lift (x : C) (a : A) : C × A := (x, a)

def kappa (f : C → A → B) : C × A → B :=
  fun p => f p.1 p.2

-- Section 3: κ+ substitutes the supplied parameter. In κ− the arrow h
-- is independent of the bound parameter.
theorem substitute (f : C → A → B) (c : C) :
    kappa f ∘ lift c = f c := rfl

theorem contract (h : C × A → B) :
    kappa (fun x => h ∘ lift x) = h := rfl

-- Proposition 4, in source order. Independence is expressed by the
-- absence of a parameter in the type of the constant arrow.
theorem lift_identity :
    kappa (fun x : C => lift (A := A) x) = id := rfl

theorem independent (f : A → B) :
    kappa (fun _ : C => f) = f ∘ Prod.snd := rfl

theorem compose (f : C → A → B) (g : C → B → D) :
    kappa (fun x => g x ∘ f x) =
      kappa g ∘ kappa (fun x => lift x ∘ f x) := rfl

theorem compose_independent (f : C → A → B) (g : B → D) :
    kappa (fun x => g ∘ f x) = g ∘ kappa f := rfl

#print axioms substitute
#print axioms contract
#print axioms lift_identity
#print axioms independent
#print axioms compose
#print axioms compose_independent

end K7PL.Proofs.Metatheory.ContextualCalculus
