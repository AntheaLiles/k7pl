-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
# Exception handlers and the boundary of algebraicity

Plotkin and Pretnar (plotkinHandlersAlgebraicEffects2009), §2, the
exception example and its generalization. https://doi.org/10.1007/978-3-642-00590-9_7
The free carrier is X + E. The target model supplies a point for each
exception. No other operations, equations, recursion or ambient effects.

Piróg et al. (pirogSyntaxScopes2018), §1, equation (1) and the example
immediately below it. https://doi.org/10.1145/3209108.3209166
Ordered finite results interpret failure as [] and choice as append.
This is the list instance, not a K7PL handler semantics.
-/

namespace K7PL.Proofs.Metatheory.Handlers

variable {X E M : Type}

def handle (ret : X → M) (raise : E → M) : Sum X E → M :=
  Sum.elim ret raise

def Extends (ret : X → M) (raise : E → M) (h : Sum X E → M) : Prop :=
  (∀ x, h (.inl x) = ret x) ∧ (∀ e, h (.inr e) = raise e)

theorem handle_unique (ret : X → M) (raise : E → M) :
    Extends ret raise (handle ret raise) ∧
    ∀ h, Extends ret raise h → h = handle ret raise := by
  refine ⟨⟨fun _ => rfl, fun _ => rfl⟩, ?_⟩
  intro h laws
  funext t
  cases t with
  | inl x => exact laws.1 x
  | inr e => exact laws.2 e

theorem choice_bind (p q : List X) (k : X → List M) :
    (p ++ q).flatMap k = p.flatMap k ++ q.flatMap k :=
  List.flatMap_append

def once (p : List X) : List X := p.take 1

theorem once_choice (p q : List X) :
    once (p ++ q) = if (once p).isEmpty then once q else once p := by
  cases p <;> rfl

theorem once_not_algebraic :
    ¬ (∀ (p : List Nat) (k : Nat → List Nat),
      (once p).flatMap k = once (p.flatMap k)) := by
  intro eq
  have bad := eq ([1] ++ [5]) (fun x => [x, x+1])
  simp [once] at bad

#print axioms handle_unique
#print axioms choice_bind
#print axioms once_choice
#print axioms once_not_algebraic

end K7PL.Proofs.Metatheory.Handlers
