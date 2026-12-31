-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ExpansionTransport

/-!
# Preparing the first target step

Van Glabbeek, Lemma 5, p. 4, https://arxiv.org/pdf/1802.09182#page=4.
A fold following the rigid segment can be postponed until after
the communication. Expanding a replicated residual may expose a new
restriction, so we normalise and trim once more with rigid laws only.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M : Type} {p q : Proc N}

theorem Expand.asynchronous (e : Expand p q) (a : Async p) : Cong true p q := by
  induction e with
  | copy => exact .unfoldRep _
  | sendBody x y k =>
    change _ = zero at a
    subst_vars
    cases k
  | recvBody _ _ i => exact .recvCtx _ (i a)
  | left _ _ i => exact .parCtx (i a.1) (.refl _)
  | right _ _ i => exact .parCtx (.refl _) (i a.2)
  | under _ i => exact .hideCtx (i a)
  | body _ i => exact .repCtx (i a)

private theorem open_step (d : Restrictions M N) {t : Proc M} (h : Expand (d.wrap t) q) :
    ∃ v, Expand t v ∧ d.wrap v = q := by
  induction d with
  | empty => exact ⟨_,h,rfl⟩
  | bind d ih =>
    cases h with
    | under e =>
      obtain ⟨v,k,rfl⟩ := ih e
      exact ⟨v,k,rfl⟩

private theorem fixed_pair {x y : M} {r : Proc (Option M)} {u t : Proc M}
    (h : Expand (before x y r u) t) (ar : Async r) (au : Async u) :
    ∃ s v, t = before x y s v ∧ Cong true r s ∧ Cong true u v := by
  cases h with
  | right _ k => exact ⟨r,_,rfl,.refl _,k.asynchronous au⟩
  | left _ k =>
    cases k with
    | left _ l =>
      cases l with
      | sendBody _ _ e => cases e
    | right _ l =>
      cases l with
      | recvBody _ e => exact ⟨_,u,rfl,e.asynchronous ar,.refl _⟩

theorem postpone_folds (d : Restrictions M N) (x y : M) (r : Proc (Option M)) (u : Proc M)
    (ar : Async r) (au : Async u) (h : Expands (d.wrap (before x y r u)) q) :
    ∃ s v, q = d.wrap (before x y s v) ∧ Cong true (d.wrap (after y s v)) (d.wrap (after y r u)) := by
  generalize eq : d.wrap (before x y r u) = a at h
  induction h generalizing r u with
  | refl => exact ⟨r,u,eq.symm,.refl _⟩
  | step k _ ih =>
    subst_vars
    obtain ⟨_,e,rfl⟩ := open_step d k
    obtain ⟨s,v,rfl,l,w⟩ := fixed_pair e ar au
    obtain ⟨s',v',t,g⟩ := ih s v ((async_congr l).mp ar) ((async_congr w).mp au) rfl
    exact ⟨s',v',t,.trans g (.symm (d.congr (.parCtx
      (.parCtx (.refl _) (congr_rename l (plug y))) w)))⟩

theorem rigid_normal (d : Restrictions M N) (x y : M) (r : Proc (Option M)) (u : Proc M) :
    ∃ (L : Type) (e : Restrictions L N) (i j : L) (s : Proc (Option L)) (v : Proc L),
      Rigid (d.wrap (before x y r u)) (e.wrap (before i j s v)) ∧ Plain v ∧
      e.Used (before i j s v) ∧ Rigid (e.wrap (after j s v)) (d.wrap (after y r u)) := by
  obtain ⟨B,c,w,pl,h⟩ := rigid_plain u
  have move (t : Proc M) : Rigid (par t u) (c.wrap (par (rename c.embed t) w)) := by
    rw [← c.weaken_eq]
    exact .trans (.parCtx (.refl _) h) (Rigid.inside _ _ _)
  let a := c.embed x
  let b := c.embed y
  let t := rename (Option.map c.embed) r
  have pre : Rigid (d.wrap (before x y r u)) ((d.append c).wrap (before a b t w)) := by
    rw [Restrictions.append_wrap]
    exact Rigid.scope d (move (pair x y r))
  have post : Rigid (d.wrap (after y r u)) ((d.append c).wrap (after b t w)) := by
    have eq : rename c.embed (result y r) = result b t :=
      (Proc.par.inj (rename_after c.embed y r zero)).1
    have k := move (result y r)
    rw [eq] at k
    rw [Restrictions.append_wrap]
    exact Rigid.scope d k
  obtain ⟨L,e,f,z,hf,eq,live,uniform⟩ := (d.append c).rigid_trim (before a b t w)
  obtain ⟨i,j,s,v,rfl,out⟩ := invert_before hf eq
  have l := uniform (before i j s v)
  have k := uniform (after j s v)
  rw [eq] at l
  rw [out] at k
  rw [rename_before] at eq
  have pv := (plain_rename f v).mp ((Proc.par.inj eq).2.symm ▸ pl)
  exact ⟨L,e,i,j,s,v,.trans pre l,pv,live,.symm (.trans post k)⟩

theorem preparation (N : Type) : Preparation N := by
  intro p q a step
  obtain ⟨M,d,x,y,r,u,ar,au,_,_,start,_,last⟩ := normal_step a step
  obtain ⟨s,t,first,middle,back⟩ := factor_congruence start
  obtain ⟨k,v,rfl,post⟩ := postpone_folds d x y r u ar au back
  obtain ⟨L,e,i,j,w,z,pre,pl,live,tail⟩ := rigid_normal d x y k v
  exact ⟨s,L,e,i,j,w,z,first,.trans middle pre,pl,live,.trans tail.congr (.trans post last)⟩

theorem first_of_recognition (origin : Recognition N) :
    InertPaths.First (move false) (move true) hiddenMove (translation (N := N)) :=
  first_on_classes (preparation N) origin

-- Plainness is not invariant under expansion. The normalisation in preparation matters.
example :
    let a : Proc Empty := hide zero
    Plain (rep a) ∧ Expand (rep a) (par a (rep a)) ∧ ¬ Plain (par a (rep a)) :=
  ⟨trivial,.copy _,fun h => h.1⟩

#print axioms rigid_plain
#print axioms Restrictions.rigid_trim
#print axioms postpone_folds
#print axioms rigid_normal
#print axioms preparation
#print axioms first_of_recognition

end K7PL.Proofs.Metatheory.Boudol
