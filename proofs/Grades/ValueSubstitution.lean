-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Spec.C3.EffectiveKernel

/-!
# Substitution in the projected C3 value fragment

Values have no binders. We substitute into values only, including the value
returned by a lambda body. Neither the general computation substitution
lemma nor a law of layer-indexed context composition is assumed.
-/

namespace K7PL.Proofs.Grades.ValueSubstitution

open K7pl.Spec.C3.EffectiveKernel

universe u v w z l
variable {V : Type u} [DecidableEq V]

def substVal (x : V) (w : Value V) : Value V → Value V
  | .var y => if y = x then w else .var y
  | .unit => .unit
  | .pair a b => .pair (substVal x w a) (substVal x w b)

def rename {W : Type v} (f : V → W) : Value V → Value W
  | .var y => .var (f y)
  | .unit => .unit
  | .pair a b => .pair (rename f a) (rename f b)

/-- A concrete binder-free instance of the C2 commutation schema. -/
theorem rename_subst {W : Type v} [DecidableEq W] (f : V → W)
    (inj : Function.Injective f) (x : V) (w a : Value V) :
    rename f (substVal x w a) = substVal (f x) (rename f w) (rename f a) := by
  induction a with
  | var y =>
    by_cases h : y = x
    · simp [substVal, rename, h]
    · simp [substVal, rename, h, inj.ne h]
  | unit => rfl
  | pair a b ha hb => simp only [substVal, rename, ha, hb]

/-- Merging two names can redirect substitution even without binders. -/
theorem collision :
    let f : Bool → Unit := fun _ => ()
    rename f (substVal false .unit (.var true)) ≠
      substVal (f false) (rename f .unit) (rename f (.var true)) := by
  decide

/-- Charge the replacement once per occurrence, retaining all other demand. -/
def replaceUsage (x : V) (Γ Δ : UsageContext V) : UsageContext V :=
  addContext (eraseContext x Γ) (scaleContext (Γ x) Δ)

theorem replace_pair (x : V) (Γ Θ Δ : UsageContext V) :
    replaceUsage x (addContext Γ Θ) Δ =
      addContext (replaceUsage x Γ Δ) (replaceUsage x Θ Δ) := by
  funext y
  by_cases h : y = x <;>
    simp [replaceUsage, eraseContext, addContext, scaleContext, h, add_mul, add_assoc,
      add_comm, add_left_comm]

variable {env : TypeEnv V} {Γ Δ : UsageContext V} {x : V} {a b : Value V}
  {A B : ValueType}

/-- Exact typed substitution for every derivation of Var, Unit and Pair. -/
theorem typed_subst (body : ValueTyping (extendTypeEnv env x A) Γ a B)
    (arg : ValueTyping env Δ b A) :
    ValueTyping env (replaceUsage x Γ Δ) (substVal x b a) B := by
  induction body with
  | @var y T lookup =>
    by_cases h : y = x
    · subst y
      simp [extendTypeEnv] at lookup
      subst T
      have eq : replaceUsage x (singletonContext x) Δ = Δ := by
        funext z
        by_cases e : z = x <;>
          simp [replaceUsage, addContext, scaleContext, singletonContext, eraseContext, e]
      simp only [eq, substVal, ↓reduceIte]
      exact arg
    · have eq : replaceUsage x (singletonContext y) Δ = singletonContext y := by
        funext z
        by_cases e : z = x <;>
          simp [replaceUsage, addContext, scaleContext, singletonContext, eraseContext, Ne.symm h, e]
      simp only [eq, substVal, h, ↓reduceIte]
      exact .var (by simpa [extendTypeEnv, h] using lookup)
  | unit =>
    have eq : replaceUsage x zeroContext Δ = zeroContext := by
      funext y
      simp [replaceUsage, addContext, scaleContext, eraseContext, zeroContext]
    rw [eq]
    exact .unit
  | pair _ _ ha hb =>
    rw [replace_pair]
    exact .pair ha hb

/-- A redex with body Ret a and its contracted return have the same indices
when the particular App composition agrees with addition and the effect
unit is idempotent. No operational semantics is built into this statement. -/
theorem return_beta {M : Type v} {L : Type w} {E : Type z} {Layer : Type l}
    (layer : Layer) (combine : ContextComposition V E Layer)
    (one : E) (mul : E → E → E) (r : Grade M L)
    (fresh : env x = none) (demand : Γ x = piU r)
    (body : ValueTyping (extendTypeEnv env x A) Γ a B)
    (arg : ValueTyping env Δ b A)
    (compose : combine layer one (eraseContext x Γ) (scaleContext (piU r) Δ) =
      addContext (eraseContext x Γ) (scaleContext (piU r) Δ))
    (unitLaw : mul one one = one) :
    let typed := ComputationTyping (Monotonicity := M) (Level := L) layer combine one mul
    typed env (replaceUsage x Γ Δ) (.app (.lam x A r (.ret a)) b) (.returned one B) one ∧
    typed env (replaceUsage x Γ Δ) (.ret (substVal x b a)) (.returned one B) one := by
  constructor
  · have redex := ComputationTyping.app (layer := layer) (contextCombine := combine)
      (effectOne := one) (effectMul := mul)
      (.lam fresh demand (.ret body)) arg
    rw [compose, unitLaw, ← demand] at redex
    exact redex
  · exact .ret (typed_subst body arg)

#print axioms K7PL.Proofs.Grades.ValueSubstitution.rename_subst
#print axioms K7PL.Proofs.Grades.ValueSubstitution.collision
#print axioms K7PL.Proofs.Grades.ValueSubstitution.replace_pair
#print axioms K7PL.Proofs.Grades.ValueSubstitution.typed_subst
#print axioms K7PL.Proofs.Grades.ValueSubstitution.return_beta

end K7PL.Proofs.Grades.ValueSubstitution
