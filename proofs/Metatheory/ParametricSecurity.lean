-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
# Relational security module

Algehed and Bernardy, Simple Noninterference from Parametricity,
doi:10.1145/3341693, §4, pp. 89:10–11 (algehedSimpleNoninterferenceParametricity2019).
https://research.chalmers.se/publication/527412/file/527412_Fulltext.pdf

This is the concrete S level A = A interpretation, with Prop-valued
relations. Return and up erase to identity and bind to application.
The closing argument of Theorem 2 is transcribed conditional on the
instance of Lemma 1 for the client. A Lean function A → Bool alone
does not satisfy that premise. No K7PL interpretation is assumed.
-/

namespace K7PL.Proofs.Metatheory.ParametricSecurity

variable {L A A' B B' : Type} {flow : L → L → Prop} {level higher observer : L}

def Protected (flow : L → L → Prop) (observer level : L)
    (R : A → A' → Prop) (x : A) (y : A') : Prop :=
  flow level observer → R x y

variable {R : A → A' → Prop} {S : B → B' → Prop} {x : A} {y : A'}

theorem related_return (h : R x y) : Protected flow observer level R x y :=
  fun _ => h

theorem related_bind {f : A → B} {g : A' → B'}
    (h : Protected flow observer level R x y)
    (k : ∀ a b, R a b → Protected flow observer level S (f a) (g b)) :
    Protected flow observer level S (f x) (g y) :=
  fun visible => k x y (h visible) visible

theorem related_up
    (trans : ∀ {i j k}, flow i j → flow j k → flow i k)
    (allowed : flow level higher) (h : Protected flow observer level R x y) :
    Protected flow observer higher R x y :=
  fun visible => h (trans allowed visible)

theorem noninterference_of_parametricity (refl : flow observer observer)
    (hidden : ¬ flow level observer) (f : A → Bool) (input : A → A → Prop)
    (parametric : ∀ a b, Protected flow observer level input a b →
      Protected flow observer observer Eq (f a) (f b)) (a b : A) :
    f a = f b :=
  parametric a b (fun visible => (hidden visible).elim) refl

#print axioms related_return
#print axioms related_bind
#print axioms related_up
#print axioms noninterference_of_parametricity

end K7PL.Proofs.Metatheory.ParametricSecurity
