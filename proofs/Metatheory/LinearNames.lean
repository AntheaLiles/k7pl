-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.LocalNames

/-!
Philippe de Groote and Vincent Tourneur, A Typing System for the Linear
Lambda-Calculus in de Bruijn Notation, Figure 4, Definition 4, Lemmas 4–5,
Proposition 3. https://eptcs.org/paper.cgi?LFSA2026.5.pdf
Zero is the newest slot. The two weakenings use a single optional slot.
Free atoms of Pitts Example 2.11 stand for constants of fixed type.
The opening check below combines the two representations locally. Neither
paper is credited with a theorem on K7PL branches or graded extrusion.
-/

namespace K7PL.Proofs.Metatheory.LinearNames
open LocalNames LocalNames.Term

inductive Ty where
  | base
  | arr (dom cod : Ty)

abbrev Ctx := List (Option Ty)

inductive Checks (τ : Nat → Ty) : Ctx → Term → Ty → Ctx → Prop where
  | atom {Γ a} : Checks τ Γ (.fvar a) (τ a) Γ
  | use {Γ A} : Checks τ (some A :: Γ) (.bvar 0) A (none :: Γ)
  | skip {Γ Δ i A} (slot : Option Ty) : Checks τ Γ (.bvar i) A Δ →
      Checks τ (slot :: Γ) (.bvar (i+1)) A (slot :: Δ)
  | apply {Γ Δ Θ f x A B} : Checks τ Γ f (.arr A B) Δ → Checks τ Δ x A Θ →
      Checks τ Γ (.app f x) B Θ
  | bind {Γ Δ x A B} : Checks τ (some A :: Γ) x B (none :: Δ) →
      Checks τ Γ (.lam x) (.arr A B) Δ

def occ (i : Nat) : Term → Nat
  | bvar j => if i = j then 1 else 0
  | fvar _ => 0
  | lam t => occ (i+1) t
  | app t u => occ i t + occ i u

def live : Ctx → Nat → Nat
  | [], _ => 0
  | a :: _, 0 => if a.isSome then 1 else 0
  | _ :: Γ, i+1 => live Γ i

variable {τ : Nat → Ty} {Γ Δ : Ctx} {t : Term} {A : Ty}

/-- Lemma 4, including preservation of the actual type of each surviving slot. -/
theorem residual (h : Checks τ Γ t A Δ) :
    Γ.length = Δ.length ∧ ∀ (i : Nat) (B : Ty), Δ[i]? = some (some B) → Γ[i]? = some (some B) := by
  induction h with
  | atom => exact ⟨rfl, fun _ _ e => e⟩
  | use => exact ⟨rfl, by intro i; cases i <;> simp⟩
  | skip _ _ ih =>
    refine ⟨congrArg Nat.succ ih.1, ?_⟩
    intro i B e
    cases i with
    | zero => exact e
    | succ i => exact ih.2 i B e
  | apply _ _ l r => exact ⟨l.1.trans r.1, fun i B e => l.2 i B (r.2 i B e)⟩
  | bind _ ih => exact ⟨Nat.succ.inj ih.1, fun i B e => ih.2 (i+1) B e⟩

/-- Lemma 5. The two cases of the intermediate context telescope at application. -/
theorem uses (h : Checks τ Γ t A Δ) (i : Nat) :
    occ i t + live Δ i = live Γ i := by
  induction h generalizing i with
  | atom => simp [occ]
  | use => cases i <;> simp [occ, live]
  | skip _ _ ih =>
    cases i with
    | zero => simp [occ,live]
    | succ i => simpa [occ,live] using ih i
  | apply _ _ l r => rw [occ, Nat.add_assoc, r, l]
  | bind _ ih => exact ih (i+1)

/-- Figure 4, well-scopedness implicit in finite contexts. -/
theorem in_scope (h : Checks τ Γ t A Δ) : Scoped Γ.length t := by
  induction h with
  | atom => trivial
  | use => exact Nat.zero_lt_succ _
  | skip _ _ ih => exact Nat.succ_lt_succ ih
  | apply f _ l r => exact ⟨l, (residual f).1.symm ▸ r⟩
  | bind _ ih => exact ih

def Once : Term → Prop
  | lam t => occ 0 t = 1 ∧ Once t
  | app f x => Once f ∧ Once x
  | _ => True

/-- Proposition 3, binder clause. The free-index clause follows from Lemma 5. -/
theorem binders (h : Checks τ Γ t A Δ) : Once t := by
  induction h with
  | bind h ih => exact ⟨by simpa [live] using uses h 0, ih⟩
  | apply _ _ l r => exact ⟨l,r⟩
  | _ => trivial

def count (a : Nat) : Term → Nat
  | bvar _ => 0
  | fvar b => if a = b then 1 else 0
  | lam u => count a u
  | app u v => count a u + count a v

-- Representation check for Definition 4 on Pitts' opened terms.
private theorem opened (u : Term) (i a : Nat) (fresh : Fresh a u) (bound : Scoped (i+1) u) :
    count a (expose i a u) = occ i u ∧ Scoped i (expose i a u) := by
  induction u generalizing i with
  | bvar j =>
    change j < i+1 at bound
    by_cases h : i = j
    · simp [expose,h,count,occ,Scoped]
    · simp [expose,h,count,occ,Scoped]; omega
  | fvar b => simp [expose,count,occ,Scoped,show a ≠ b from fresh]
  | lam _ ih => exact ih (i+1) fresh bound
  | app _ _ l r =>
    obtain ⟨a1,a2⟩ := l i fresh.1 bound.1
    obtain ⟨b1,b2⟩ := r i fresh.2 bound.2
    exact ⟨by simp only [expose,count,occ,a1,b1],a2,b2⟩

/-- Consume the newest slot, open it with a fresh atom, and recover the same body.
The occurrence count follows from Lemma 5. The inverse is Pitts, Corollary 2.5. -/
theorem fresh_use {B : Ty} {a : Nat}
    (h : Checks τ [some B] t A [none]) (fresh : Fresh a t) :
    count a (expose 0 a t) = 1 ∧ Scoped 0 (expose 0 a t) ∧ bindAt 0 a (expose 0 a t) = t := by
  obtain ⟨c,s⟩ := opened t 0 a fresh (in_scope h)
  exact ⟨c.trans (by simpa [live] using uses h 0), s, close_open t 0 a fresh⟩

-- A fresh function is used once below another binder. The new binder
-- takes index zero, so the function must have index one in the application.
example (τ : Nat → Ty) :
    Checks τ [some (.arr .base .base)] (.lam (.app (.bvar 1) (.bvar 0)))
      (.arr .base .base) [none] :=
  .bind (.apply (.skip _ .use) .use)

-- The same slot cannot serve both leaves, even when both are in scope.
example (τ : Nat → Ty) (X Y : Ty) :
    ¬ Checks τ [some X] (.app (.bvar 0) (.bvar 0)) Y [none] := by
  intro h
  have two := uses h 0
  simp [live,occ] at two

#print axioms residual
#print axioms uses
#print axioms in_scope
#print axioms binders
#print axioms fresh_use
end K7PL.Proofs.Metatheory.LinearNames
