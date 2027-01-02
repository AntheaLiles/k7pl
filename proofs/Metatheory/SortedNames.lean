-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
Borgström et al., borgstromSortedSemanticFramework2016, Theorem 2.11(1)
https://arxiv.org/pdf/1510.01044#page=11
Name-only specialization with the variable pattern of Example 2.6. Locally
nameless binders implement the freshness convention. Only exact-sort
free-name substitutions, no assertions beyond the unit, no transition theorem.
-/

namespace K7PL.Proofs.Metatheory.SortedNames

variable {S : Type}

inductive Name (S : Type) where
  | free (sort : S) (index : Nat)
  | bound (index : Nat)

inductive Agent (S : Type) where
  | stop
  | out (channel value : Name S) (body : Agent S)
  | input (channel : Name S) (sort : S) (body : Agent S)
  | restrict (sort : S) (body : Agent S)
  | par (left right : Agent S)

def Name.sort (env : List S) : Name S → Option S
  | .free s _ => some s
  | .bound i => env[i]?

def Name.sub (σ : S → Nat → Nat) : Name S → Name S
  | .free s i => .free s (σ s i)
  | .bound i => .bound i

def sub (σ : S → Nat → Nat) : Agent S → Agent S
  | .stop => .stop
  | .out c v p => .out (c.sub σ) (v.sub σ) (sub σ p)
  | .input c s p => .input (c.sub σ) s (sub σ p)
  | .restrict s p => .restrict s (sub σ p)
  | .par p q => .par (sub σ p) (sub σ q)

variable (send recv : S → S → Prop) (privateSort : S → Prop)

inductive WF : List S → Agent S → Prop where
  | stop {Γ} : WF Γ .stop
  | out {Γ c v p s t} : Name.sort Γ c = some s → Name.sort Γ v = some t →
      send s t → WF Γ p → WF Γ (.out c v p)
  | input {Γ c s t p} : Name.sort Γ c = some s → recv s t →
      WF (t :: Γ) p → WF Γ (.input c t p)
  | restrict {Γ s p} : privateSort s → WF (s :: Γ) p → WF Γ (.restrict s p)
  | par {Γ p q} : WF Γ p → WF Γ q → WF Γ (.par p q)

theorem substitution {Γ : List S} {p : Agent S} (σ : S → Nat → Nat)
    (h : WF send recv privateSort Γ p) : WF send recv privateSort Γ (sub σ p) := by
  have preserve (env : List S) (x : Name S) : (x.sub σ).sort env = x.sort env := by
    cases x <;> rfl
  induction h with
  | stop => exact .stop
  | out hc hv hs _ ih => exact .out ((preserve _ _).trans hc) ((preserve _ _).trans hv) hs ih
  | input hc hr _ ih => exact .input ((preserve _ _).trans hc) hr ih
  | restrict hr _ ih => exact .restrict hr ih
  | par _ _ hp hq => exact .par hp hq

#print axioms substitution

end K7PL.Proofs.Metatheory.SortedNames
