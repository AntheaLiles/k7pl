-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

/-!
# Modal boundary conditions on finite linear executions

The list records the truth of p along a finite path. Nonempty suffixes
are states. The empty suffix supplies the boundary value of next.
There is no branching, fairness, time metric or interpretation of types.
-/

namespace K7PL.Proofs.Metatheory.FiniteModal

abbrev Predicate := List Bool → Prop

def update (combine : Prop → Prop → Prop) (boundary : Prop)
    (X : Predicate) : Predicate
  | [] => boundary
  | b :: rest => combine (b = true) (X rest)

def foldPath (combine : Prop → Prop → Prop) (boundary : Prop) : Predicate
  | [] => boundary
  | b :: rest => combine (b = true) (foldPath combine boundary rest)

/-- With a given end convention, structural recursion gives the unique
fixed point. Thus least and greatest coincide for the same functional. -/
theorem fixed_iff (op : Prop → Prop → Prop) (last : Prop) (X : Predicate) :
    update op last X = X ↔ X = foldPath op last := by
  constructor
  · intro eq
    funext trace
    induction trace with
    | nil => exact (congrFun eq []).symm
    | cons b tail ih =>
      rw [← congrFun eq (b :: tail)]
      simp only [update, foldPath, ih]
  · rintro rfl
    funext trace
    cases trace <;> rfl

/-- Weak next at the end gives the usual finite-path invariant. -/
theorem always_weak (trace : List Bool) :
    foldPath And True trace ↔ ∀ b ∈ trace, b = true := by
  induction trace with
  | nil => simp [foldPath]
  | cons b tail ih => simp [foldPath, ih]

/-- Strong next at the end gives finite-path eventuality. -/
theorem eventually_strong (trace : List Bool) :
    foldPath Or False trace ↔ true ∈ trace := by
  induction trace with
  | nil => simp [foldPath]
  | cons b tail ih => simp [foldPath, ih, eq_comm]

/-- Reusing the opposite boundary makes each test degenerate. -/
theorem wrong_boundary (trace : List Bool) :
    ¬ foldPath And False trace ∧ foldPath Or True trace := by
  induction trace with
  | nil => simp [foldPath]
  | cons b tail ih => simp [foldPath, ih.1, ih.2]

#print axioms K7PL.Proofs.Metatheory.FiniteModal.fixed_iff
#print axioms K7PL.Proofs.Metatheory.FiniteModal.always_weak
#print axioms K7PL.Proofs.Metatheory.FiniteModal.eventually_strong
#print axioms K7PL.Proofs.Metatheory.FiniteModal.wrong_boundary

end K7PL.Proofs.Metatheory.FiniteModal
