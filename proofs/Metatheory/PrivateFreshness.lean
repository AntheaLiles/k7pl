-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.CommunicationNames

/-!
# Negative control for the freshness side condition

Van Glabbeek, Definition 5, p. 5,
https://trustworthy.systems/publications/full_text/vanGlabbeek_18.pdf#page=5.
Test the displayed post-substitution condition alone. With an unused
argument it permits the subject itself as payload. This local test
makes no claim that such a pair is reachable from an encoding, or that
the paper intends to allow aliasing between the two metavariables.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M : Type} {p q : Proc N}

private def Other {N : Type} : Proc N → Prop
  | send x y _ => x ≠ y
  | par a b => Other a ∨ Other b
  | hide a | rep a => Other a
  | _ => False

private theorem other_map (a : Proc N) (f : N → M) (inj : Function.Injective f) :
    Other (rename f a) ↔ Other a := by
  induction a generalizing M with
  | send x y _ => exact ⟨fun h e => h (congrArg f e),fun h e => h (inj e)⟩
  | par _ _ i j => exact or_congr (i f inj) (j f inj)
  | hide _ i => exact i _ (map_inj _ inj)
  | rep _ i => exact i f inj
  | _ => exact Iff.rfl

private theorem other_congr (h : Cong true p q) : Other p ↔ Other q := by
  induction h with
  | refl | recvCtx | hideZero => exact Iff.rfl
  | sendCtx _ _ e => cases e
  | symm _ i => exact i.symm
  | trans _ _ i j => exact i.trans j
  | parCtx _ _ i j => exact or_congr i j
  | hideCtx _ i | repCtx _ i => exact i
  | assoc => exact or_assoc.symm
  | comm => exact or_comm
  | unit => exact ⟨fun k => k.elim id False.elim,Or.inl⟩
  | unfoldRep => exact or_self_iff.symm
  | exchange t => exact (other_map t swap swap_inj).symm
  | extrude t _ => exact or_congr (other_map t some (fun _ _ h => Option.some.inj h)) Iff.rfl

private theorem private_other (h : Inert p q) : Other p := by
  induction h with
  | fire => exact .inl (by simp [Other])
  | left _ _ i => exact .inl i
  | under _ i => exact i
  | via l _ _ i => exact (other_congr l).mpr i

def selfAt (A : Type) : Proc A := hide (pair none none zero)

def selfPayload : Proc Empty := selfAt Empty

/-- With both the neighbour and receiver body zero, neither contains
the private name after substitution. The ordinary target step exists.
No structural conversion can provide a private step of the local rule. -/
theorem self_payload_boundary_at (A : Type) :
    let y : Option A := none
    let r : Proc (Option (Option A)) := zero
    ¬ Free y zero ∧ ¬ Free y (rename (plug y) r) ∧ Async (selfAt A) ∧
    Step true (selfAt A) zero ∧ ¬ ∃ t, Inert (selfAt A) t := by
  refine ⟨id,id,⟨rfl,trivial⟩,?_,?_⟩
  · exact .via (.refl _) (.hideCtx (.sync none none zero zero (fun _ => rfl)))
      (.trans (.hideCtx (.unit _)) .hideZero)
  · rintro ⟨_,i⟩
    exact (private_other i).elim (fun h => h rfl) id

theorem self_payload_boundary :
    let y : Option Empty := none
    let r : Proc (Option (Option Empty)) := zero
    ¬ Free y zero ∧ ¬ Free y (rename (plug y) r) ∧ Async selfPayload ∧
    Step true selfPayload zero ∧ ¬ ∃ t, Inert selfPayload t :=
  self_payload_boundary_at Empty

theorem zero_no_inert (t : Proc N) : ¬ Inert zero t :=
  fun h => private_other h

#print axioms self_payload_boundary

end K7PL.Proofs.Metatheory.Boudol
