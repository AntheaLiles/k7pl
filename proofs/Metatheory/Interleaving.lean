-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.MultiStep

/-!
# Finite paths of independent branches

An index is a position in the list. A step changes exactly one slot according
to its local relation (which may itself stutter). A slot can include a private
overlay and a local history. There is no shared mutable state or rendezvous.
-/

namespace K7PL.Proofs.Metatheory

universe u
variable {State : Type u} {Step : State → State → Prop}

/-- One scheduler choice, preserving the positions of all other branches. -/
inductive Interleave (Step : State → State → Prop) :
    List State → List State → Prop where
  | head {x y xs} : Step x y → Interleave Step (x :: xs) (y :: xs)
  | tail {x xs ys} : Interleave Step xs ys → Interleave Step (x :: xs) (x :: ys)

/-- Macro premise with an independent finite derivation at each index. -/
inductive BranchPaths (Step : State → State → Prop) :
    List State → List State → Prop where
  | nil : BranchPaths Step [] []
  | cons {x y xs ys} : MultiStep Step x y → BranchPaths Step xs ys →
      BranchPaths Step (x :: xs) (y :: ys)

variable {xs ys zs : List State}

private theorem prependChoice (choice : Interleave Step xs ys)
    (paths : BranchPaths Step ys zs) : BranchPaths Step xs zs := by
  induction choice generalizing zs with
  | head h =>
    cases paths with
    | cons p ps => exact .cons (.step h p) ps
  | tail _ ih =>
    cases paths with
    | cons p ps => exact .cons p (ih ps)

/-- Every finite interleaving projects to local paths in input order. -/
theorem project_branches (path : MultiStep (Interleave Step) xs ys) :
    BranchPaths Step xs ys := by
  induction path with
  | refl states =>
    induction states with
    | nil => exact .nil
    | cons x _ ih => exact .cons (.refl x) ih
  | step h _ ih => exact prependChoice h ih

private theorem keepHead (x : State) (path : MultiStep (Interleave Step) xs ys) :
    MultiStep (Interleave Step) (x :: xs) (x :: ys) := by
  induction path with
  | refl _ => exact .refl _
  | step h _ ih => exact .step (.tail h) ih

private theorem runHead {x y : State} (p : MultiStep Step x y)
    (rest : MultiStep (Interleave Step) xs ys) :
    MultiStep (Interleave Step) (x :: xs) (y :: ys) := by
  induction p with
  | refl _ => exact keepHead _ rest
  | step h _ ih => exact .step (.head h) ih

/-- One witnessing schedule runs each local path to its specified endpoint. -/
theorem schedule_branches (paths : BranchPaths Step xs ys) :
    MultiStep (Interleave Step) xs ys := by
  induction paths with
  | nil => exact .refl _
  | cons p _ ih => exact runHead p ih

/-- A join predicate can check results, terminality and separation jointly.
It is an endpoint condition only. No fairness or completion is inferred. -/
theorem join_reachable_iff (initial : List State) (accept : List State → Prop) :
    (∃ final, MultiStep (Interleave Step) initial final ∧ accept final) ↔
    (∃ final, BranchPaths Step initial final ∧ accept final) := by
  constructor
  · rintro ⟨final, p, h⟩
    exact ⟨final, project_branches p, h⟩
  · rintro ⟨final, p, h⟩
    exact ⟨final, schedule_branches p, h⟩

#print axioms K7PL.Proofs.Metatheory.project_branches
#print axioms K7PL.Proofs.Metatheory.schedule_branches
#print axioms K7PL.Proofs.Metatheory.join_reachable_iff

end K7PL.Proofs.Metatheory
