-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.StaticRestrictions

/-!
# Structural rearrangements without replication expansion or folding

Van Glabbeek, Lemma 5, p. 4, https://arxiv.org/pdf/1802.09182#page=4.
The two rules for changing bound names are implicit in the scoped syntax.
A replication body can be rearranged without expanding the replication.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M : Type} {p q : Proc N}

/-- The target structural rules without folding or unfolding replication. -/
inductive Rigid : {N : Type} → Proc N → Proc N → Prop where
  | refl {N : Type} (p : Proc N) : Rigid p p
  | symm {N : Type} {p q : Proc N} : Rigid p q → Rigid q p
  | trans {N : Type} {p q r : Proc N} : Rigid p q → Rigid q r → Rigid p r
  | recvCtx {N : Type} (x : N) {p q : Proc (Option N)} : Rigid p q → Rigid (recv x p) (recv x q)
  | parCtx {N : Type} {p q r s : Proc N} : Rigid p q → Rigid r s → Rigid (par p r) (par q s)
  | hideCtx {N : Type} {p q : Proc (Option N)} : Rigid p q → Rigid (hide p) (hide q)
  | repCtx {N : Type} {p q : Proc N} : Rigid p q → Rigid (rep p) (rep q)
  | assoc {N : Type} (p q r : Proc N) : Rigid (par p (par q r)) (par (par p q) r)
  | comm {N : Type} (p q : Proc N) : Rigid (par p q) (par q p)
  | unit {N : Type} (p : Proc N) : Rigid (par p zero) p
  | hideZero {N : Type} : Rigid (N := N) (hide zero) zero
  | exchange {N : Type} (p : Proc (Option (Option N))) :
      Rigid (hide (hide p)) (hide (hide (rename swap p)))
  | extrude {N : Type} (p : Proc N) (q : Proc (Option N)) :
      Rigid (hide (par (rename some p) q)) (par p (hide q))

theorem Rigid.congr (h : Rigid p q) : Cong true p q := by
  induction h with
  | refl => exact .refl _
  | symm _ i => exact .symm i
  | trans _ _ i j => exact .trans i j
  | recvCtx _ _ i => exact .recvCtx _ i
  | parCtx _ _ i j => exact .parCtx i j
  | hideCtx _ i => exact .hideCtx i
  | repCtx _ i => exact .repCtx i
  | assoc => exact .assoc _ _ _
  | comm => exact .comm _ _
  | unit => exact .unit _
  | hideZero => exact .hideZero
  | exchange => exact .exchange _
  | extrude => exact .extrude _ _

namespace Rigid

theorem scope (d : Restrictions M N) {u v : Proc M} (h : Rigid u v) :
    Rigid (d.wrap u) (d.wrap v) := by
  induction d with
  | empty => exact h
  | bind _ ih => exact .hideCtx ih

theorem outside (d : Restrictions M N) (t : Proc M) (u : Proc N) :
    Rigid (par (d.wrap t) u) (d.wrap (par t (d.weaken u))) := by
  induction d with
  | empty => exact .refl _
  | bind c ih =>
    exact .trans (.comm _ _) (.trans (.symm (.extrude _ _))
      (.hideCtx (.trans (.comm _ _) (ih (rename some u)))))

theorem inside (d : Restrictions M N) (t : Proc M) (v : Proc N) :
    Rigid (par v (d.wrap t)) (d.wrap (par (d.weaken v) t)) :=
  .trans (.comm _ _) (.trans (outside d _ _) (scope d (.comm _ _)))

theorem discard (p : Proc N) : Rigid (hide (rename some p)) p :=
  .trans (.hideCtx (.symm (.unit _))) (.trans (.extrude p zero)
    (.trans (.parCtx (.refl _) .hideZero) (.unit _)))

end Rigid

#print axioms Rigid.congr
#print axioms Rigid.outside

end K7PL.Proofs.Metatheory.Boudol
