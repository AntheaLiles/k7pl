-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CC0-1.0

/-!
Pitts (2023), Locally Nameless Sets, pittsLocallyNameless2023,
https://doi.org/10.1145/3571210, Example 2.11 and Corollaries 2.5, 2.8.
Specialise to the syntax in (9), with natural numbers as free atoms.
Use the structural predicates of Propositions 4.2 and 4.3. No assumption
of the opening/closing axioms, no grade or typed K7PL substitution.
-/

namespace K7PL.Proofs.Metatheory.LocalNames

inductive Term where
  | bvar (index : Nat)
  | fvar (atom : Nat)
  | lam (body : Term)
  | app (fn arg : Term)
  deriving DecidableEq

open Term

def expose (i a : Nat) : Term → Term
  | bvar j => if i = j then fvar a else bvar j
  | fvar b => fvar b
  | lam t => lam (expose (i + 1) a t)
  | app t u => app (expose i a t) (expose i a u)

def bindAt (i a : Nat) : Term → Term
  | bvar j => bvar j
  | fvar b => if a = b then bvar i else fvar b
  | lam t => lam (bindAt (i + 1) a t)
  | app t u => app (bindAt i a t) (bindAt i a u)

def Fresh (a : Nat) : Term → Prop
  | bvar _ => True
  | fvar b => a ≠ b
  | lam t => Fresh a t
  | app t u => Fresh a t ∧ Fresh a u

def Scoped (i : Nat) : Term → Prop
  | bvar j => j < i
  | fvar _ => True
  | lam t => Scoped (i + 1) t
  | app t u => Scoped i t ∧ Scoped i u

/-- Corollary 2.5. Closing after opening requires a fresh atom. -/
theorem close_open (t : Term) (i a : Nat) (h : Fresh a t) :
    bindAt i a (expose i a t) = t := by
  induction t generalizing i with
  | bvar j =>
    by_cases e : i = j
    · subst j; simp [expose, bindAt]
    · simp [expose, bindAt, e]
  | fvar b => exact ite_eq_right (show a ≠ b from h)
  | lam t ih => exact congrArg lam (ih (i + 1) h)
  | app t u ht hu => simp only [expose, bindAt, ht i h.1, hu i h.2]

/-- Corollary 2.8. Opening after closing requires the index bound. -/
theorem open_close (t : Term) (i a : Nat) (h : Scoped i t) :
    expose i a (bindAt i a t) = t := by
  induction t generalizing i with
  | bvar j => exact ite_eq_right (Nat.ne_of_gt (show j < i from h))
  | fvar b =>
    by_cases e : a = b
    · subst b; simp [expose, bindAt]
    · simp [expose, bindAt, e]
  | lam t ih => exact congrArg lam (ih (i + 1) h)
  | app t u ht hu => simp only [expose, bindAt, ht i h.1, hu i h.2]

#print axioms close_open
#print axioms open_close

end K7PL.Proofs.Metatheory.LocalNames
