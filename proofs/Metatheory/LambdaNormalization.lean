-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.LambdaConfluence

/-!
# Strong normalisation for the arrow fragment

Girard, Proofs and Types (girardProofsTypes1989), §§6.1–6.3, in particular
§6.2.3, the abstraction lemma of §6.3.2 and the proposition and corollary
of §6.3.3. https://www.paultaylor.eu/stable/Proofs%2BTypes.html
Compare Loader (loaderNotes1998), §3, Theorem 3.8.
The logical predicate is on raw terms. Typing enters at the fundamental
lemma. Nested accessibility inductions replace induction on the sum of
two reduction heights. No appeal to a bound on the number of steps.
-/

namespace K7PL.Proofs.Metatheory.STLC

open Term
variable {s t u : Term} {a b : Ty} {Γ : Ctx}

abbrev SN (t : Term) := Acc (fun next current => Beta current next) t

def Red : Ty → Term → Prop
  | .base, t => SN t
  | .arr a b, t => ∀ x, Red a x → Red b (app t x)

def Neutral : Term → Prop
  | lam _ _ => False
  | _ => True

-- CR1, CR2 and CR3. In particular every application is neutral,
-- even when its function is a lambda.
structure Criteria (a : Ty) : Prop where
  terminates : ∀ {t}, Red a t → SN t
  closed : ∀ {s t}, Red a s → Beta s t → Red a t
  expand : ∀ {t}, Neutral t → (∀ u, Beta t u → Red a u) → Red a t

private theorem variableRed (c : Criteria a) (i : Nat) : Red a (var i) :=
  c.expand True.intro (by intro u h; cases h)

private theorem reflectSN (f : Term → Term)
    (map : ∀ {u v}, Beta u v → Beta (f u) (f v)) (h : SN (f t)) : SN t := by
  generalize he : f t = z at h
  induction h generalizing t with
  | intro z _ ih =>
    subst z
    exact .intro _ fun u step => ih _ (map step) rfl

theorem reducibility_criteria (a : Ty) : Criteria a := by
  induction a with
  | base =>
    constructor
    · exact fun h => h
    · exact fun h step => Acc.inv h step
    · exact fun _ next => Acc.intro _ next
  | arr a b ca cb =>
    constructor
    · intro t h
      exact reflectSN (fun f => app f (var 0)) (fun s => .left s)
        (cb.terminates (h _ (variableRed ca 0)))
    · intro s t h step x hx
      exact cb.closed (h x hx) (.left step)
    · intro f nf next x hx
      have sn := ca.terminates hx
      induction sn with
      | intro x _ ih =>
        apply cb.expand
        · exact True.intro
        intro u step
        cases step with
        | contract => exact False.elim nf
        | left h => exact next _ h x hx
        | right h => exact ih _ h (ca.closed hx h)

private theorem subStep (h : Beta s t) (σ : Nat → Term) :
    Beta (subst σ s) (subst σ t) := by
  induction h generalizing σ with
  | contract => rw [subst_contract]; exact .contract
  | left _ i => exact .left (i _)
  | right _ i => exact .right (i _)
  | under _ i => exact .under (i _)

theorem abstraction (body : ∀ x, Red a x → Red b (subst (single x) t)) :
    Red (.arr a b) (lam a t) := by
  have ca := reducibility_criteria a
  have cb := reducibility_criteria b
  have st : SN t := reflectSN (subst (single (var 0))) (fun h => subStep h _)
    (cb.terminates (body _ (variableRed ca 0)))
  induction st with
  | intro t _ outer =>
    intro x hx
    have sx := ca.terminates hx
    induction sx with
    | intro x _ inner =>
      apply cb.expand
      · exact True.intro
      intro u step
      cases step with
      | contract => exact body _ hx
      | left h =>
        cases h with
        | under r =>
          exact outer _ r (fun y hy => cb.closed (body y hy) (subStep r _)) x hx
      | right h => exact inner _ h (ca.closed hx h)

theorem fundamental (h : Has Γ t a) (σ : Nat → Term)
    (env : ∀ i d, Γ i = some d → Red d (σ i)) : Red a (subst σ t) := by
  induction h generalizing σ with
  | var he => exact env _ _ he
  | app _ _ f x => exact f σ env _ (x σ env)
  | lam _ ih =>
    apply abstraction
    intro x hx
    rw [open_lift]
    apply ih
    intro i d e
    cases i with
    | zero =>
      change some _ = some d at e
      cases e
      exact hx
    | succ i => exact env i d e

theorem reducible (h : Has Γ t a) : Red a t := by
  have r := fundamental h var (fun i d _ => variableRed (reducibility_criteria d) i)
  rwa [subst_identity] at r

theorem strong_normalization (h : Has Γ t a) : SN t :=
  (reducibility_criteria a).terminates (reducible h)

-- Split constructively on the existence of a successor, by syntax.
private theorem classify (t : Term) : Normal t ∨ ∃ u, Beta t u := by
  induction t with
  | var => exact .inl (by intro u h; cases h)
  | lam _ _ ih =>
    rcases ih with n | ⟨_, h⟩
    · exact .inl (by intro u h; cases h with | under r => exact n _ r)
    · exact .inr ⟨_, .under h⟩
  | app f x left right =>
    rcases left with nf | ⟨_, r⟩
    · rcases right with nx | ⟨_, r⟩
      · cases f with
        | lam => exact .inr ⟨_, .contract⟩
        | var | app =>
          left
          intro u h
          cases h with
          | left r => exact nf _ r
          | right r => exact nx _ r
      · exact .inr ⟨_, .right r⟩
    · exact .inr ⟨_, .left r⟩

-- Loader, Exercise 1.10 (forward implication).
theorem normal_exists (h : SN t) : ∃ u, MultiStep Beta t u ∧ Normal u := by
  induction h with
  | intro t _ ih =>
    rcases classify t with n | ⟨u, step⟩
    · exact ⟨t, .refl _, n⟩
    · obtain ⟨v, path, n'⟩ := ih u step
      exact ⟨v, .step step path, n'⟩

#print axioms normal_exists
#print axioms reducibility_criteria
#print axioms abstraction
#print axioms fundamental
#print axioms reducible
#print axioms strong_normalization

end K7PL.Proofs.Metatheory.STLC
