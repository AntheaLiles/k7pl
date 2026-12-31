-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.PlainPeak

/-!
# Matching prefix occurrences in plain parallel compositions

Van Glabbeek, Observation 1 and Lemma 9, pp. 4–6,
https://arxiv.org/pdf/1802.09182#page=6.
Match retains multiplicity, treating terms under guards and replication
up to rigid conversion. The scope alignment needed to obtain such a
match from an arbitrary conversion is a separate obligation.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N : Type} {p q t : Proc N}

/-- The outer laws of parallel composition with rigid changes inside guards. -/
inductive Match : Proc N → Proc N → Prop where
  | refl (a : Proc N) : Match a a
  | symm {a b : Proc N} : Match a b → Match b a
  | trans {a b c : Proc N} : Match a b → Match b c → Match a c
  | recvCtx (x : N) {a b : Proc (Option N)} : Rigid a b → Match (recv x a) (recv x b)
  | repCtx {a b : Proc N} : Rigid a b → Match (rep a) (rep b)
  | parCtx {a b c d : Proc N} : Match a b → Match c d → Match (par a c) (par b d)
  | assoc (a b c : Proc N) : Match (par a (par b c)) (par (par a b) c)
  | comm (a b : Proc N) : Match (par a b) (par b a)
  | unit (a : Proc N) : Match (par a zero) a

theorem Match.rigid (h : Match p q) : Rigid p q := by
  induction h with
  | refl => exact .refl _
  | symm _ i => exact .symm i
  | trans _ _ i j => exact .trans i j
  | recvCtx _ h => exact .recvCtx _ h
  | repCtx h => exact .repCtx h
  | parCtx _ _ i j => exact .parCtx i j
  | assoc => exact .assoc _ _ _
  | comm => exact .comm _ _
  | unit => exact .unit _

private inductive Correspond : Proc N → Proc N → Prop where
  | output (x y : N) : Correspond (send x y zero) (send x y zero)
  | input (x : N) {a b : Proc (Option N)} : Rigid a b → Correspond (recv x a) (recv x b)

private theorem Correspond.trans (l : Correspond p q) (r : Correspond q t) : Correspond p t := by
  cases l <;> cases r
  · exact .output _ _
  · exact .input _ (.trans (by assumption) (by assumption))

private def Follows (p q : Proc N) :=
  ∀ {a u}, Pick a p u → ∃ b v, Pick b q v ∧ Correspond a b ∧ Match u v

private theorem fixed {a u : Proc N} (k : Pick a p u) : Correspond a a := by
  induction k with
  | output => exact .output _ _
  | input => exact .input _ (.refl _)
  | left _ _ i | right _ _ i => exact i

private theorem follows_trans (i : Follows p q) (j : Follows q t) : Follows p t := by
  intro _ _ k
  obtain ⟨_,_,l,a,b⟩ := i k
  obtain ⟨_,_,m,c,d⟩ := j l
  exact ⟨_,_,m,a.trans c,.trans b d⟩

private theorem follows_par {u v : Proc N} (h : Match p q) (g : Match u v)
    (i : Follows p q) (j : Follows u v) : Follows (par p u) (par q v) := by
  intro _ _ k
  cases k with
  | left _ l =>
    obtain ⟨_,_,m,a,b⟩ := i l
    exact ⟨_,_,.left _ m,a,.parCtx b g⟩
  | right _ l =>
    obtain ⟨_,_,m,a,b⟩ := j l
    exact ⟨_,_,.right _ m,a,.parCtx h b⟩

private theorem follows_comm (a b : Proc N) : Follows (par a b) (par b a) := by
  intro _ _ k
  cases k with
  | left _ l => exact ⟨_,_,.right _ l,fixed l,.comm _ _⟩
  | right _ l => exact ⟨_,_,.left _ l,fixed l,.comm _ _⟩

private theorem follows_input {a b : Proc (Option N)} (x : N) (h : Rigid a b) :
    Follows (recv x a) (recv x b) := by
  intro _ _ k
  cases k
  exact ⟨_,_,.input _ _,.input _ h,.refl _⟩

private theorem follows (h : Match p q) : Follows p q ∧ Follows q p := by
  induction h with
  | refl => exact ⟨fun k => ⟨_,_,k,fixed k,.refl _⟩,fun k => ⟨_,_,k,fixed k,.refl _⟩⟩
  | symm _ i => exact i.symm
  | trans _ _ i j => exact ⟨follows_trans i.1 j.1,follows_trans j.2 i.2⟩
  | recvCtx x l => exact ⟨follows_input x l,follows_input x (.symm l)⟩
  | repCtx => constructor <;> intro _ _ k <;> cases k
  | parCtx l r i j =>
    exact ⟨follows_par l r i.1 j.1,follows_par (.symm l) (.symm r) i.2 j.2⟩
  | comm => exact ⟨follows_comm _ _,follows_comm _ _⟩
  | unit =>
    constructor
    · intro _ _ k
      cases k with
      | left _ l => exact ⟨_,_,l,fixed l,.unit _⟩
      | right _ l => cases l
    · exact fun k => ⟨_,_,.left _ k,fixed k,.symm (.unit _)⟩
  | assoc =>
    constructor
    · intro _ _ k
      cases k with
      | left _ l => exact ⟨_,_,.left _ (.left _ l),fixed l,.assoc _ _ _⟩
      | right _ l =>
        cases l with
        | left _ m => exact ⟨_,_,.left _ (.right _ m),fixed m,.assoc _ _ _⟩
        | right _ m => exact ⟨_,_,.right _ m,fixed m,.assoc _ _ _⟩
    · intro _ _ k
      cases k with
      | right _ l => exact ⟨_,_,.right _ (.right _ l),fixed l,.symm (.assoc _ _ _)⟩
      | left _ l =>
        cases l with
        | left _ m => exact ⟨_,_,.left _ m,fixed m,.symm (.assoc _ _ _)⟩
        | right _ m => exact ⟨_,_,.right _ (.left _ m),fixed m,.symm (.assoc _ _ _)⟩

theorem Match.select {x y : N} {r : Proc (Option N)} {u : Proc N}
    (h : Match p q) (i : Select x y r p u) :
    ∃ s v, Select x y s q v ∧ Rigid r s ∧ Match u v := by
  obtain ⟨_,a,b⟩ := i
  obtain ⟨_,_,a',l,m⟩ := (follows h).1 a
  obtain ⟨_,_,b',k,n⟩ := (follows m).1 b
  cases l
  cases k with
  | input _ d => exact ⟨_,_,⟨_,a',b'⟩,d,n⟩

theorem select_before (x y : N) (r : Proc (Option N)) (u : Proc N) :
    Select x y r (before x y r u) (par (par zero zero) u) :=
  ⟨_,.left _ (.left _ (.output _ _)),.left _ (.right _ (.input _ _))⟩

private theorem drop_units (u : Proc N) : Cong true (par (par zero zero) u) u :=
  .trans (.parCtx (.unit _) (.refl _)) (.trans (.comm _ _) (.unit _))

theorem Match.project {x y : N} {r : Proc (Option N)} {u : Proc N}
    (h : Match (before x y r u) q) :
    ∃ s v, Select x y s q v ∧ Cong true (after y s v) (after y r u) := by
  obtain ⟨s,v,i,a,b⟩ := h.select (select_before x y r u)
  exact ⟨s,v,i,.parCtx (.parCtx (.refl _) (congr_rename (.symm a.congr) _))
    (.trans (.symm b.rigid.congr) (drop_units _))⟩

/-- Scoped form of the remaining renaming obligation in Observation 1.
No reduction or competing choice appears in the premise. -/
def ScopeMatching (N : Type) :=
  ∀ {M L : Type} (d : Restrictions M N) (e : Restrictions L N) (a : Proc M) (b : Proc L),
    Plain a → Plain b → d.Used a → e.Used b → Rigid (d.wrap a) (e.wrap b) →
      ∃ f : L → M, Function.Injective f ∧ Match (rename f b) a ∧
        ∀ v, Cong true (d.wrap (rename f v)) (e.wrap v)

theorem shared_of_matching (scope : ScopeMatching N) (a : Async p)
    (i : Inert p q) (j : Step true p t) : Shared p q t := by
  obtain ⟨M,_,d,e,y,r,u,x,z,s,v,pu,pv,live,used,start,mid,left,right⟩ := plain_peak a i j
  have pl : Plain (privateBody y r u) := ⟨⟨trivial,trivial⟩,(plain_rename some u).mpr pu⟩
  have pr : Plain (before x z s v) := ⟨⟨trivial,trivial⟩,pv⟩
  obtain ⟨f,_,h,uniform⟩ := scope d.inner e _ _ pl pr live used mid
  rw [rename_before] at h
  obtain ⟨b,w,k,post⟩ := h.project
  have move := uniform (after z s v)
  rw [rename_after,Restrictions.inner_wrap] at move
  rw [Restrictions.inner_wrap] at start left
  refine ⟨M,d.frame,y,r,privateBody y r u,_,w,f x,f z,b,select_before _ _ _ _,?_,k,?_,?_,?_⟩
  · exact fun g => private_fresh u ((free_congr (drop_units _) _).mp g)
  · rw [d.fill]
    exact start
  · rw [d.fill]
    exact .trans (d.congr (.hideCtx (.parCtx (.refl _) (drop_units _)))) left
  · rw [d.fill]
    exact .trans (d.congr (.hideCtx post)) (.trans move right)

theorem outcome_of_matching (scope : ScopeMatching N) (a : Async p)
    (i : Inert p q) (j : Step true p t) :
    Cong true q t ∨ ∃ v, Step true q v ∧ Inert t v := by
  rcases shared_outcome (shared_of_matching scope a i j) with same | diff
  · exact .inl same
  obtain ⟨_,_,v,k,l⟩ := separate_square diff
  exact .inr ⟨v,k,l⟩

#print axioms Match.rigid
#print axioms Match.select
#print axioms select_before
#print axioms Match.project
#print axioms shared_of_matching
#print axioms outcome_of_matching

end K7PL.Proofs.Metatheory.Boudol
