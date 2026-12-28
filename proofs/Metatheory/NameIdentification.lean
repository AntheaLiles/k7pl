-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.HennessyMilner

/-!
# Identifying subjects can introduce a communication

Milner, Parrow and Walker, A Calculus of Mobile Processes, II (1992),
pp. 46–51, Tables 2 and 3, Definition 9, equations (6) and (7).
Key: milnerCalculusMobileProcessesII1992. https://doi.org/10.1016/0890-5401(92)90009-5

Specialise to inputs discarding their argument, free outputs and no restriction.
The fresh input placeholder is immaterial: every instantiation of the derivative
is the same term. Thus the input clause in Table 3 reduces here to an ordinary
match on the subject. Outputs retain their payload. Neither a general nominal
bisimulation nor a K7PL encoding is defined here.
-/

namespace K7PL.Proofs.Metatheory.NameIdentification

inductive Label where
  | tau
  | send (subject payload : Nat)
  | recv (subject : Nat)

inductive Term where
  | zero
  | pre (l : Label) (p : Term)
  | alt (p q : Term)
  | par (p q : Term)

open Label Term

inductive Step : Label → Term → Term → Prop where
  | act {l p} : Step l (pre l p) p
  | altL {l p q r} : Step l p r → Step l (alt p q) r
  | altR {l p q r} : Step l q r → Step l (alt p q) r
  | parL {l p q r} : Step l p r → Step l (par p q) (par r q)
  | parR {l p q r} : Step l q r → Step l (par p q) (par p r)
  | comL {x b p q r s} :
      Step (send x b) p r → Step (recv x) q s → Step tau (par p q) (par r s)
  | comR {x b p q r s} :
      Step (recv x) p r → Step (send x b) q s → Step tau (par p q) (par r s)

def Bisimilar (p q : Term) : Prop :=
  ∃ R : Term → Term → Prop, R p q ∧ ∀ s t, R s t → HennessyMilner.E Step R s t

def parallel (x y b : Nat) := par (pre (send x b) zero) (pre (recv y) zero)
def orders (x y b : Nat) :=
  alt (pre (send x b) (pre (recv y) zero)) (pre (recv y) (pre (send x b) zero))

private inductive Pair (x y b : Nat) : Term → Term → Prop where
  | initial : Pair x y b (parallel x y b) (orders x y b)
  | afterSend : Pair x y b (par zero (pre (recv y) zero)) (pre (recv y) zero)
  | afterRecv : Pair x y b (par (pre (send x b) zero) zero) (pre (send x b) zero)
  | done : Pair x y b (par zero zero) zero

/-- Equation (6): distinct subjects admit exactly the two interleavings. -/
theorem distinct (x y b : Nat) (ne : x ≠ y) :
    Bisimilar (parallel x y b) (orders x y b) := by
  refine ⟨Pair x y b, .initial, ?_⟩
  intro s t pair
  cases pair with
  | initial =>
    constructor
    · intro l u h
      cases h with
      | parL a => cases a; exact ⟨_, .altL .act, .afterSend⟩
      | parR a => cases a; exact ⟨_, .altR .act, .afterRecv⟩
      | comL a c => cases a; cases c; exact False.elim (ne rfl)
      | comR a _ => cases a
    · intro l u h
      cases h with
      | altL a => cases a; exact ⟨_, .parL .act, .afterSend⟩
      | altR a => cases a; exact ⟨_, .parR .act, .afterRecv⟩
  | afterSend =>
    constructor
    · intro l u h
      cases h with
      | parR a => cases a; exact ⟨_, .act, .done⟩
      | parL a | comL a _ | comR a _ => cases a
    · intro l u h
      cases h
      exact ⟨_, .parR .act, .done⟩
  | afterRecv =>
    constructor
    · intro l u h
      cases h with
      | parL a => cases a; exact ⟨_, .act, .done⟩
      | parR a | comL _ a | comR _ a => cases a
    · intro l u h
      cases h
      exact ⟨_, .parL .act, .done⟩
  | done =>
    constructor
    · intro l u h
      cases h with
      | parL a | parR a | comL a _ | comR a _ => cases a
    · intro l u h
      cases h

/-- Equation (7): the sum cannot match the new internal communication. -/
theorem identified (x b : Nat) :
    ¬ Bisimilar (parallel x x b) (orders x x b) := by
  rintro ⟨R, pair, bisim⟩
  have move : Step tau (parallel x x b) (par zero zero) := .comL .act .act
  obtain ⟨_, h, _⟩ := (bisim _ _ pair).1 _ _ move
  cases h with
  | altL a | altR a => cases a

end K7PL.Proofs.Metatheory.NameIdentification

#print axioms K7PL.Proofs.Metatheory.NameIdentification.distinct
#print axioms K7PL.Proofs.Metatheory.NameIdentification.identified
