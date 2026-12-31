-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.PreparedReduction
import Metatheory.PrivateOverlap

/-!
# Replication in competing asynchronous reductions

Van Glabbeek, Lemma 9, pp. 5–6, https://arxiv.org/pdf/1802.09182#page=6.
Move the replication rules out of the conversion between the two redexes.
The private binder remains explicit on its side. The two presentations
still have different scopes and need not share an occurrence tree.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M : Type} {p q t : Proc N}

private theorem isolated_copy (y : M) (r : Proc (Option M)) (u v : Proc M)
    (h : Expand (par (isolated y r) u) v) (ar : Async r) (au : Async u) :
    ∃ s w, v = par (isolated y s) w ∧ Cong true r s ∧ Cong true u w := by
  cases h with
  | right _ k => exact ⟨r,_,rfl,.refl _,k.asynchronous au⟩
  | left _ k =>
    cases k with
    | under e =>
      cases e with
      | left _ l =>
        cases l with
        | sendBody _ _ g => cases g
      | right _ l =>
        cases l with
        | recvBody _ g =>
          obtain ⟨s,a,rfl⟩ := unmap_expansion r (Option.map some) g
          exact ⟨s,u,rfl,a.asynchronous ar,.refl _⟩

theorem expand_private (d : Restrictions M N) (y : M) (r : Proc (Option M)) (u : Proc M)
    (ar : Async r) (au : Async u) (h : Expands (d.wrap (par (isolated y r) u)) q) :
    ∃ s v, q = d.wrap (par (isolated y s) v) ∧
      Cong true (d.wrap (par (rename (plug y) s) v)) (d.wrap (par (rename (plug y) r) u)) := by
  generalize eq : d.wrap (par (isolated y r) u) = a at h
  induction h generalizing r u with
  | refl => exact ⟨r,u,eq.symm,.refl _⟩
  | step k _ ih =>
    subst_vars
    obtain ⟨_,e,rfl⟩ := open_step d k
    obtain ⟨s,v,rfl,l,w⟩ := isolated_copy y r u _ e ar au
    obtain ⟨s',v',t,g⟩ := ih s v ((async_congr l).mp ar) ((async_congr w).mp au) rfl
    exact ⟨s',v',t,.trans g (.symm (d.congr (.parCtx (congr_rename l (plug y)) w)))⟩

theorem expands_async_congr (h : Expands p q) (a : Async p) : Cong true p q := by
  induction h with
  | refl => exact .refl _
  | step k _ ih =>
    have l := k.asynchronous a
    exact .trans l (ih ((async_congr l).mp a))

def RigidPeak (p q t : Proc N) :=
  ∃ (M L : Type) (d : Restrictions M N) (e : Restrictions L N)
    (y : M) (r : Proc (Option M)) (u : Proc M)
    (x z : L) (s : Proc (Option L)) (v : Proc L),
    Cong true p (d.wrap (par (isolated y r) u)) ∧
    Rigid (d.wrap (par (isolated y r) u)) (e.wrap (before x z s v)) ∧
    Cong true (d.wrap (par (rename (plug y) r) u)) q ∧
    Cong true (e.wrap (after z s v)) t

theorem rigid_peak (a : Async p) (i : Inert p q) (j : Step true p t) : RigidPeak p q t := by
  obtain ⟨M,d,y,r,u,l,k⟩ := collected_inert.mp i
  obtain ⟨L,e,x,z,s,v,f,g⟩ := collected_step.mp j
  obtain ⟨_,_,left,mid,right⟩ := factor_congruence (.trans (.symm l) f)
  have ad := (async_congr l).mp a
  have ai := (d.async_wrap _).mp ad
  have aj := (e.async_wrap _).mp ((async_congr f).mp a)
  have ar := (async_rename_iff (Option.map some) r).mp ai.1.2
  have start := expands_async_congr left ad
  obtain ⟨b,w,rfl,post⟩ := expand_private d y r u ar ai.2 left
  obtain ⟨c,h,rfl,last⟩ := postpone_folds e x z s v aj.1.2 aj.2 right
  exact ⟨M,L,d,e,y,b,w,x,z,c,h,.trans l start,mid,.trans post k,.trans last g⟩

#print axioms expand_private
#print axioms expands_async_congr
#print axioms rigid_peak

end K7PL.Proofs.Metatheory.Boudol
