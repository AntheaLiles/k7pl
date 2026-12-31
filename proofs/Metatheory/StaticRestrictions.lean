-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ExposedSteps

/-!
# Pulling the restrictions of a reduction context to the outside

Van Glabbeek, Lemma 4, https://arxiv.org/pdf/1802.09182#page=3.
Only restrictions on the path to the communicating pair are moved.
The residual process need not be plain and vacuous names can remain.
The same rearrangement works before and after the communication.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

inductive Restrictions (M : Type) : Type → Type 1 where
  | empty : Restrictions M M
  | bind {N : Type} : Restrictions M (Option N) → Restrictions M N

variable {N M : Type} {p q : Proc N} {m : Bool}

def Restrictions.wrap {N : Type} : Restrictions M N → Proc M → Proc N
  | .empty, t => t
  | .bind c, t => hide (c.wrap t)

def Restrictions.weaken {N : Type} : Restrictions M N → Proc N → Proc M
  | .empty, u => u
  | .bind c, u => c.weaken (rename some u)

theorem Restrictions.congr (c : Restrictions M N) {s t : Proc M} (h : Cong m s t) :
    Cong m (c.wrap s) (c.wrap t) := by
  induction c with
  | empty => exact h
  | bind _ ih => exact .hideCtx ih

theorem Restrictions.outside (c : Restrictions M N) (t : Proc M) (u : Proc N) :
    Cong m (par (c.wrap t) u) (c.wrap (par t (c.weaken u))) := by
  induction c with
  | empty => exact .refl _
  | bind c ih =>
    exact .trans (.comm _ _) (.trans (.symm (.extrude _ _))
      (.hideCtx (.trans (.comm _ _) (ih (rename some u)))))

theorem Frame.collect (c : Frame M N) :
    ∃ (d : Restrictions M N) (u : Proc M), ∀ (mode : Bool) (t : Proc M),
      Cong mode (c.fill t) (d.wrap (par t u)) := by
  induction c with
  | hole => exact ⟨.empty,zero,fun _ _ => .symm (.unit _)⟩
  | side c v ih =>
    obtain ⟨d,u,e⟩ := ih
    refine ⟨d,par u (d.weaken v),fun mode t => ?_⟩
    exact .trans (.parCtx (e mode t) (.refl _))
      (.trans (d.outside _ v) (d.congr (.symm (.assoc _ _ _))))
  | bind c ih =>
    obtain ⟨d,u,e⟩ := ih
    exact ⟨.bind d,u,fun mode t => .hideCtx (e mode t)⟩

def Restrictions.frame {N : Type} : Restrictions M N → Frame M N
  | .empty => .hole
  | .bind c => .bind c.frame

theorem Restrictions.fill (c : Restrictions M N) (s : Proc M) :
    c.frame.fill s = c.wrap s := by
  induction c with
  | empty => rfl
  | bind c ih => exact congrArg hide ih

theorem collected_step : Step true p q ↔
    ∃ (M : Type) (d : Restrictions M N) (x y : M) (r : Proc (Option M)) (u : Proc M),
      Cong true p (d.wrap (par (pair x y r) u)) ∧
      Cong true (d.wrap (par (result y r) u)) q := by
  constructor
  · intro step
    obtain ⟨M,c,x,y,r,l,k⟩ := expose_step.mp step
    obtain ⟨d,u,e⟩ := c.collect
    exact ⟨M,d,x,y,r,u,.trans l (e _ _),.trans (.symm (e _ _)) k⟩
  · rintro ⟨M,d,x,y,r,u,l,k⟩
    rw [← d.fill] at l k
    exact .via l (d.frame.reduce (.left _ (.sync x y zero r (fun _ => rfl)))) k

theorem collected_inert : Inert p q ↔
    ∃ (M : Type) (d : Restrictions M N) (y : M) (r : Proc (Option M)) (u : Proc M),
      Cong true p (d.wrap (par (isolated y r) u)) ∧
      Cong true (d.wrap (par (rename (plug y) r) u)) q := by
  constructor
  · intro step
    obtain ⟨M,c,y,r,l,k⟩ := expose_inert.mp step
    obtain ⟨d,u,e⟩ := c.collect
    exact ⟨M,d,y,r,u,.trans l (e _ _),.trans (.symm (e _ _)) k⟩
  · rintro ⟨M,d,y,r,u,l,k⟩
    rw [← d.fill] at l k
    exact .via l (d.frame.privateStep (.left _ (.fire y r))) k

#print axioms Frame.collect
#print axioms collected_step
#print axioms collected_inert

end K7PL.Proofs.Metatheory.Boudol
