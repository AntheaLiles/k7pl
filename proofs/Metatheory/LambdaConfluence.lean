-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.STLC

/-!
# Full beta confluence on preterms with arrow annotations

Loader (loaderNotes1998), §1.7 and §2.1, Theorem 1.18 and Corollary 1.19.
PLFA 22.08 (wadlerPLFA2022), Confluence, from parallel substitution to
the triangle and the strip argument: https://plfa.github.io/22.08/Confluence/
We work on extrinsically typed syntax, modulo alpha by construction.
Parallel contraction is a proof device, not a concurrent K7PL step.
-/

namespace K7PL.Proofs.Metatheory.STLC

open Term
variable {s t u v : Term}

private theorem renRen (t : Term) (f g : Nat → Nat) :
    rename f (rename g t) = rename (f ∘ g) t := by
  induction t generalizing f g with
  | var => rfl
  | app _ _ a b => simp only [rename, a, b]
  | lam _ _ ih =>
    have e : up f ∘ up g = up (f ∘ g) := by funext i; cases i <;> rfl
    simp only [rename, ih, e]

private theorem renSub (t : Term) (f : Nat → Nat) (σ : Nat → Term) :
    rename f (subst σ t) = subst (rename f ∘ σ) t := by
  induction t generalizing f σ with
  | var => rfl
  | app _ _ a b => simp only [rename, subst, a, b]
  | lam _ _ ih =>
    have e : rename (up f) ∘ liftSub σ = liftSub (rename f ∘ σ) := by
      funext i
      cases i with
      | zero => rfl
      | succ i => simp only [Function.comp_apply, liftSub, renRen]; rfl
    simp only [rename, subst, ih, e]

private theorem subRen (t : Term) (σ : Nat → Term) (f : Nat → Nat) :
    subst σ (rename f t) = subst (σ ∘ f) t := by
  induction t generalizing f σ with
  | var => rfl
  | app _ _ a b => simp only [rename, subst, a, b]
  | lam _ _ ih =>
    have e : liftSub σ ∘ up f = liftSub (σ ∘ f) := by funext i; cases i <;> rfl
    simp only [rename, subst, ih, e]

private theorem subSub (t : Term) (σ τ : Nat → Term) :
    subst σ (subst τ t) = subst (subst σ ∘ τ) t := by
  induction t generalizing σ τ with
  | var => rfl
  | app _ _ a b => simp only [subst, a, b]
  | lam _ _ ih =>
    have e : subst (liftSub σ) ∘ liftSub τ = liftSub (subst σ ∘ τ) := by
      funext i
      cases i with
      | zero => rfl
      | succ i => simp only [Function.comp_apply, liftSub, subRen, renSub]; rfl
    simp only [subst, ih, e]

theorem subst_identity (t : Term) : subst var t = t := by
  induction t with
  | var => rfl
  | app _ _ a b => simp only [subst, a, b]
  | lam _ _ ih =>
    have e : liftSub var = var := by funext i; cases i <;> rfl
    simp only [subst, e, ih]

theorem open_lift (t x : Term) (σ : Nat → Term) :
    subst (single x) (subst (liftSub σ) t) = subst (fun i => Nat.casesOn i x σ) t := by
  rw [subSub]
  apply congrArg (fun τ => subst τ t)
  funext i
  cases i with
  | zero => rfl
  | succ i =>
    change subst (single x) (rename Nat.succ (σ i)) = σ i
    rw [subRen]
    exact subst_identity _

theorem subst_contract (t x : Term) (σ : Nat → Term) :
    subst σ (subst (single x) t) =
      subst (single (subst σ x)) (subst (liftSub σ) t) := by
  rw [subSub, open_lift]
  apply congrArg (fun τ => subst τ t)
  funext i
  cases i <;> rfl

private theorem renContract (t x : Term) (f : Nat → Nat) :
    rename f (subst (single x) t) =
      subst (single (rename f x)) (rename (up f) t) := by
  rw [renSub, subRen]
  apply congrArg (fun τ => subst τ t)
  funext i
  cases i <;> rfl


inductive Par : Term → Term → Prop where
  | var (i : Nat) : Par (.var i) (.var i)
  | lam {a : Ty} {p q : Term} : Par p q → Par (.lam a p) (.lam a q)
  | app {f g x y : Term} : Par f g → Par x y → Par (.app f x) (.app g y)
  | beta {a : Ty} {p q x y : Term} :
      Par p q → Par x y → Par (.app (.lam a p) x) (subst (single y) q)

private theorem same (t : Term) : Par t t := by
  induction t with
  | var i => exact .var i
  | lam _ _ i => exact .lam i
  | app _ _ i j => exact .app i j

private theorem parRename (h : Par s t) (f : Nat → Nat) : Par (rename f s) (rename f t) := by
  induction h generalizing f with
  | var => exact .var _
  | lam _ i => exact .lam (i _)
  | app _ _ i j => exact .app (i _) (j _)
  | beta _ _ i j =>
    rw [renContract]
    exact .beta (i _) (j _)

theorem parallel_substitution (h : Par s t) {σ τ : Nat → Term}
    (env : ∀ i, Par (σ i) (τ i)) : Par (subst σ s) (subst τ t) := by
  have lift : ∀ {f g : Nat → Term}, (∀ i, Par (f i) (g i)) →
      ∀ i, Par (liftSub f i) (liftSub g i) := by
    intro f g e i
    cases i with
    | zero => exact .var 0
    | succ i => exact parRename (e i) Nat.succ
  induction h generalizing σ τ with
  | var => exact env _
  | lam _ i => exact .lam (i (lift env))
  | app _ _ i j => exact .app (i env) (j env)
  | beta _ _ i j =>
    rw [subst_contract]
    exact .beta (i (lift env)) (j env)

def develop : Term → Term
  | var i => var i
  | lam a b => lam a (develop b)
  | app (lam _ b) x => subst (single (develop x)) (develop b)
  | app f x => app (develop f) (develop x)

theorem triangle (h : Par s t) : Par t (develop s) := by
  induction h with
  | var i => exact .var i
  | lam _ i => exact .lam i
  | beta _ _ i j =>
    apply parallel_substitution i
    intro n
    cases n with
    | zero => exact j
    | succ => exact .var _
  | @app f g x y hf _ i j =>
    cases f with
    | var | app => exact .app i j
    | lam =>
      cases hf
      cases i with
      | lam b => exact .beta b j

theorem parallel_diamond (h : Par s t) (k : Par s u) : ∃ v, Par t v ∧ Par u v :=
  ⟨_, triangle h, triangle k⟩

private theorem toPar (h : Beta s t) : Par s t := by
  induction h with
  | contract => exact .beta (same _) (same _)
  | left _ i => exact .app i (same _)
  | right _ i => exact .app (same _) i
  | under _ i => exact .lam i

private theorem append {R : Term → Term → Prop}
    (h : MultiStep R s t) (k : MultiStep R t u) : MultiStep R s u := by
  induction h with
  | refl => exact k
  | step a _ i => exact .step a (i k)

private theorem mapSteps {R S : Term → Term → Prop} (f : Term → Term)
    (lift : ∀ {x y}, R x y → S (f x) (f y)) (h : MultiStep R s t) : MultiStep S (f s) (f t) := by
  induction h with
  | refl => exact .refl _
  | step a _ i => exact .step (lift a) i

theorem parallel_steps (h : Par s t) : MultiStep Beta s t := by
  have applyBoth : ∀ {f g x y}, MultiStep Beta f g → MultiStep Beta x y →
      MultiStep Beta (app f x) (app g y) := by
    intro f g x y a b
    exact append (mapSteps (app f) (fun h => Beta.right h) b)
      (mapSteps (fun z => app z y) (fun h => Beta.left h) a)
  induction h with
  | var => exact .refl _
  | @lam a _ _ _ i => exact mapSteps (lam a) (fun h => Beta.under h) i
  | app _ _ i j => exact applyBoth i j
  | @beta a _ _ _ _ _ _ i j =>
    exact append (applyBoth (mapSteps (lam a) (fun h => Beta.under h) i) j)
      (.step .contract (.refl _))

private theorem strip (h : MultiStep Par s t) (k : Par s u) :
    ∃ v, Par t v ∧ MultiStep Par u v := by
  induction h generalizing u with
  | refl => exact ⟨_, k, .refl _⟩
  | step a _ i =>
    obtain ⟨_, b, c⟩ := parallel_diamond a k
    obtain ⟨_, d, e⟩ := i b
    exact ⟨_, d, .step c e⟩

private theorem join (h : MultiStep Par s t) (k : MultiStep Par s u) :
    ∃ v, MultiStep Par t v ∧ MultiStep Par u v := by
  induction h generalizing u with
  | refl => exact ⟨_, k, .refl _⟩
  | step a _ i =>
    obtain ⟨_, b, c⟩ := strip k a
    obtain ⟨_, d, e⟩ := i c
    exact ⟨_, d, .step b e⟩

theorem confluence (h : MultiStep Beta s t) (k : MultiStep Beta s u) :
    ∃ v, MultiStep Beta t v ∧ MultiStep Beta u v := by
  have convert : ∀ {a b}, MultiStep Par a b → MultiStep Beta a b := by
    intro a b l
    induction l with
    | refl => exact .refl _
    | step x _ i => exact append (parallel_steps x) i
  obtain ⟨_, i, j⟩ := join (mapSteps id (fun x => toPar x) h) (mapSteps id (fun x => toPar x) k)
  exact ⟨_, convert i, convert j⟩

def Normal (t : Term) : Prop := ∀ u, ¬ Beta t u

private theorem fixed (n : Normal s) (h : MultiStep Beta s t) : s = t := by
  cases h with
  | refl => rfl
  | step a => exact (n _ a).elim

theorem normal_unique (h : MultiStep Beta s t) (k : MultiStep Beta s u)
    (nt : Normal t) (nu : Normal u) : t = u := by
  obtain ⟨_, i, j⟩ := confluence h k
  exact (fixed nt i).trans (fixed nu j).symm

#print axioms normal_unique
#print axioms subst_identity
#print axioms open_lift
#print axioms subst_contract
#print axioms parallel_substitution
#print axioms triangle
#print axioms parallel_diamond
#print axioms parallel_steps
#print axioms confluence

end K7PL.Proofs.Metatheory.STLC
