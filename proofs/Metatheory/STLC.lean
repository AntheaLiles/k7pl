-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.MultiStep

/-!
# Simply typed lambda calculus, arrow fragment

Loader (loaderNotes1998), §§2.1–2.2, Lemmas 2.3, 2.7 and 2.9.
For the substitution exercise (2.8) we use the simultaneous construction
of PLFA 22.08 (wadlerPLFA2022), DeBruijn (rename, subst, single substitution).
https://plfa.github.io/22.08/DeBruijn/ and /Properties/ (preserve).
https://www.lfcs.inf.ed.ac.uk/reports/98/ECS-LFCS-98-381/ECS-LFCS-98-381.pdf
Here typing is extrinsic. Zero denotes the last binder. We separate unrestricted beta
from the weak call-by-value steps of PLFA (progress, lambda cases).
No constants, products, recursion, grades or K7PL typing assumptions.
-/

namespace K7PL.Proofs.Metatheory.STLC

inductive Ty where
  | base
  | arr (dom cod : Ty)

inductive Term where
  | var (i : Nat)
  | lam (dom : Ty) (body : Term)
  | app (fn arg : Term)

abbrev Ctx := Nat → Option Ty

def push (Γ : Ctx) (a : Ty) : Ctx
  | 0 => some a
  | i + 1 => Γ i

inductive Has : Ctx → Term → Ty → Prop where
  | var {Γ : Ctx} {i : Nat} {a : Ty} : Γ i = some a → Has Γ (.var i) a
  | lam {Γ : Ctx} {a c : Ty} {b : Term} : Has (push Γ a) b c → Has Γ (.lam a b) (.arr a c)
  | app {Γ : Ctx} {a c : Ty} {f x : Term} : Has Γ f (.arr a c) → Has Γ x a → Has Γ (.app f x) c

def up (ρ : Nat → Nat) : Nat → Nat
  | 0 => 0
  | i + 1 => ρ i + 1

def rename (ρ : Nat → Nat) : Term → Term
  | .var i => .var (ρ i)
  | .lam a b => .lam a (rename (up ρ) b)
  | .app f x => .app (rename ρ f) (rename ρ x)

variable {Γ Δ : Ctx} {t u : Term} {a c : Ty}

theorem rename_typed (h : Has Γ t a) (ρ : Nat → Nat)
    (ok : ∀ i d, Γ i = some d → Δ (ρ i) = some d) : Has Δ (rename ρ t) a := by
  induction h generalizing Δ ρ with
  | var e => exact .var (ok _ _ e)
  | lam _ ih =>
    apply Has.lam
    apply ih
    intro i d e
    cases i with
    | zero => exact e
    | succ i => exact ok i d e
  | app _ _ ihf ihx => exact .app (ihf _ ok) (ihx _ ok)

theorem weakening (h : Has Γ t a) (d : Ty) : Has (push Γ d) (rename Nat.succ t) a :=
  rename_typed h _ (fun _ _ e => e)

def liftSub (σ : Nat → Term) : Nat → Term
  | 0 => .var 0
  | i + 1 => rename Nat.succ (σ i)

def subst (σ : Nat → Term) : Term → Term
  | .var i => σ i
  | .lam a b => .lam a (subst (liftSub σ) b)
  | .app f x => .app (subst σ f) (subst σ x)

theorem simultaneous (h : Has Γ t a) (σ : Nat → Term)
    (ok : ∀ i d, Γ i = some d → Has Δ (σ i) d) : Has Δ (subst σ t) a := by
  induction h generalizing Δ σ with
  | var e => exact ok _ _ e
  | lam _ ih =>
    apply Has.lam
    apply ih
    intro i d e
    cases i with
    | zero => exact .var e
    | succ i => exact weakening (ok i d e) _
  | app _ _ ihf ihx => exact .app (ihf _ ok) (ihx _ ok)

def single (x : Term) : Nat → Term
  | 0 => x
  | i + 1 => .var i

theorem substitution (body : Has (push Γ a) t c) (arg : Has Γ u a) :
    Has Γ (subst (single u) t) c := by
  apply simultaneous body
  intro i d e
  cases i with
  | zero =>
    change some a = some d at e
    cases e
    exact arg
  | succ i => exact .var e

inductive Beta : Term → Term → Prop where
  | contract {domain : Ty} {b x : Term} : Beta (.app (.lam domain b) x) (subst (single x) b)
  | left {f g x : Term} : Beta f g → Beta (.app f x) (.app g x)
  | right {f x y : Term} : Beta x y → Beta (.app f x) (.app f y)
  | under {d : Ty} {x y : Term} : Beta x y → Beta (.lam d x) (.lam d y)

theorem preservation (s : Beta t u) (h : Has Γ t a) : Has Γ u a := by
  induction s generalizing Γ a with
  | contract =>
    cases h with
    | app f x => cases f with
      | lam b => exact substitution b x
  | left _ ih => cases h with
    | app f x => exact .app (ih f) x
  | right _ ih => cases h with
    | app f x => exact .app f (ih x)
  | under _ ih => cases h with
    | lam b => exact .lam (ih b)

theorem subjectReduction (s : MultiStep Beta t u) (h : Has Γ t a) : Has Γ u a :=
  preservesInvariant (fun x => Has Γ x a) (fun step => preservation step) s h

inductive Value : Term → Prop where
  | lam {domain : Ty} {b : Term} : Value (.lam domain b)

inductive Eval : Term → Term → Prop where
  | contract {domain : Ty} {b x : Term} : Value x → Eval (.app (.lam domain b) x) (subst (single x) b)
  | left {f g x : Term} : Eval f g → Eval (.app f x) (.app g x)
  | right {f x y : Term} : Value f → Eval x y → Eval (.app f x) (.app f y)

abbrev empty : Ctx := fun _ => none

theorem progress (h : Has empty t a) : Value t ∨ ∃ u, Eval t u := by
  induction t generalizing a with
  | var i => cases h with
    | var e => contradiction
  | lam => exact .inl .lam
  | app f x ihf ihx =>
    cases h with
    | app hf hx =>
      cases ihf hf with
      | inr s => obtain ⟨g, step⟩ := s; exact .inr ⟨_, .left step⟩
      | inl v =>
        cases ihx hx with
        | inr s => obtain ⟨y, step⟩ := s; exact .inr ⟨_, .right v step⟩
        | inl w => cases v; exact .inr ⟨_, .contract w⟩

theorem eval_preservation (s : Eval t u) (h : Has Γ t a) : Has Γ u a := by
  apply preservation _ h
  clear h
  induction s with
  | contract => exact .contract
  | left _ ih => exact .left ih
  | right _ _ ih => exact .right ih

#print axioms rename_typed
#print axioms weakening
#print axioms simultaneous
#print axioms substitution
#print axioms preservation
#print axioms subjectReduction
#print axioms progress
#print axioms eval_preservation

end K7PL.Proofs.Metatheory.STLC
