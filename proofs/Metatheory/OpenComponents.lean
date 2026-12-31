-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ScopeRenaming

/-!
# Opening the active restrictions of a parallel term

Van Glabbeek, Observation 1, p. 4,
https://trustworthy.systems/publications/full_text/vanGlabbeek_18.pdf#page=4.
Local proof device: split the supply of names across siblings.
An unused binder may receive none, even over an empty outer type.
A later freshness check rules out that marker on every live binder.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M L : Type} {p q : Proc N}

theorem Rigid.map (h : Rigid p q) (f : N → M) :
    Rigid (rename f p) (rename f q) := by
  induction h generalizing M with
  | refl => exact .refl _
  | symm _ ih => exact .symm (ih f)
  | trans _ _ i j => exact .trans (i f) (j f)
  | recvCtx _ _ ih => exact .recvCtx _ (ih (Option.map f))
  | parCtx _ _ i j => exact .parCtx (i f) (j f)
  | hideCtx _ ih => exact .hideCtx (ih (Option.map f))
  | repCtx _ ih => exact .repCtx (ih f)
  | assoc => exact .assoc _ _ _
  | comm => exact .comm _ _
  | unit => exact .unit _
  | hideZero => exact .hideZero
  | @exchange N p =>
    have e : Option.map (Option.map f) ∘ swap = swap ∘ Option.map (Option.map f) := by
      funext a
      rcases a with _ | (_ | a) <;> rfl
    simp only [rename, rename_comp, e]
    simpa only [rename_comp] using Rigid.exchange (rename (Option.map (Option.map f)) p)
  | extrude p q =>
    have e : Option.map f ∘ some = some ∘ f := by funext a; rfl
    simp only [rename, rename_comp, e]
    simpa only [rename_comp] using Rigid.extrude (rename f p) (rename (Option.map f) q)

namespace Opening

structure Split (s a b : M → Prop) : Prop where
  left : ∀ i, a i → s i
  right : ∀ i, b i → s i
  apart : ∀ i, a i → b i → False

variable {s a b c d : M → Prop}

theorem Split.flip (h : Split s a b) : Split s b a :=
  ⟨h.right,h.left,fun i x y => h.apart i y x⟩

theorem Split.group (h : Split s a d) (k : Split d b c) :
    ∃ e, Split s e c ∧ Split e a b := by
  refine ⟨fun i => a i ∨ b i,⟨?_,fun i x => h.right i (k.right i x),?_⟩,
    fun _ x => .inl x,fun _ x => .inr x,fun i x y => h.apart i x (k.left i y)⟩
  · exact fun i x => x.elim (h.left i) (fun y => h.right i (k.left i y))
  · exact fun i x z => x.elim (fun y => h.apart i y (k.right i z)) (fun y => k.apart i y z)

theorem Split.shift (h : Split s a d) (k : Split d b c) :
    ∃ e, Split s b e ∧ Split e a c := by
  obtain ⟨e,l,m⟩ := h.group k.flip
  exact ⟨e,l.flip,m⟩

def slot (x : Option M) (i : M) := some i = x

def put (f : N → Option M) (x : Option M) (z : Option N) := Option.elim z x f

def Opens {N : Type} (f : N → Option M) (s : M → Prop) :
    Proc N → Proc (Option M) → Prop
  | par p q, t => ∃ a b u v, Split s a b ∧ Opens f a p u ∧ Opens f b q v ∧ t = par u v
  | hide p, t => ∃ x b, Split s (slot x) b ∧ Opens (put f x) b p t
  | p, t => t = rename f p

theorem plain_iff (p : Proc N) (pl : Plain p) (f : N → Option M) (s : M → Prop)
    (t : Proc (Option M)) : Opens f s p t ↔ t = rename f p := by
  induction p generalizing s t with
  | hide => exact False.elim pl
  | par p q i j =>
    constructor
    · rintro ⟨a,b,u,v,_,l,r,rfl⟩
      rw [(i pl.1 f a u).mp l,(j pl.2 f b v).mp r]
      rfl
    · rintro rfl
      exact ⟨s,fun _ => False,_,_,⟨fun _ h => h,fun _ h => h.elim,fun _ _ h => h⟩,
        (i pl.1 f _ _).mpr rfl,(j pl.2 f _ _).mpr rfl,rfl⟩
  | _ => exact Iff.rfl

theorem mapped (p : Proc N) (g : N → L) (f : L → Option M) (s : M → Prop)
    (t : Proc (Option M)) : Opens f s (rename g p) t ↔ Opens (f ∘ g) s p t := by
  induction p generalizing s f L t with
  | par p q i j =>
    simp only [rename,Opens,i,j]
  | hide p ih =>
    have eq (x : Option M) : put f x ∘ Option.map g = put (f ∘ g) x := by
      funext a; cases a <;> rfl
    simp only [rename,Opens,ih,eq]
  | _ => simp only [Opens,← rename_comp]; rfl

private theorem enlarge {f : N → Option M} {t : Proc (Option M)} (h : Opens f a p t)
    (k : ∀ i, a i → s i) : Opens f s p t := by
  cases p with
  | par =>
    obtain ⟨_,_,_,_,d,l,r,rfl⟩ := h
    exact ⟨_,_,_,_,⟨fun i x => k i (d.left i x),fun i x => k i (d.right i x),d.apart⟩,l,r,rfl⟩
  | hide =>
    obtain ⟨_,_,d,l⟩ := h
    exact ⟨_,_,⟨fun i x => k i (d.left i x),fun i x => k i (d.right i x),d.apart⟩,l⟩
  | _ => exact h

def Tracks (M : Type) (p q : Proc N) :=
  ∀ (f : N → Option M) s t, Opens f s p t → ∃ u, Opens f s q u ∧ Match t u

private theorem chain (h : Tracks M p q) {r : Proc N} (k : Tracks M q r) : Tracks M p r := by
  intro f s t l
  obtain ⟨_,a,b⟩ := h f s t l
  obtain ⟨_,c,d⟩ := k f s _ a
  exact ⟨_,c,.trans b d⟩

private theorem both {r v : Proc N} (h : Tracks M p q) (k : Tracks M r v) :
    Tracks M (par p r) (par q v) := by
  rintro f s t ⟨a,b,u,w,d,l,r,rfl⟩
  obtain ⟨_,i,j⟩ := h f a u l
  obtain ⟨_,o,m⟩ := k f b w r
  exact ⟨_,⟨_,_,_,_,d,i,o,rfl⟩,.parCtx j m⟩

private theorem under {p' q' : Proc (Option N)} (h : Tracks M (N := Option N) p' q') :
    Tracks M (hide p') (hide q') := by
  rintro f s t ⟨x,b,d,l⟩
  obtain ⟨_,i,j⟩ := h (put f x) b t l
  exact ⟨_,⟨_,_,d,i⟩,j⟩

private theorem commute (p q : Proc N) : Tracks M (par p q) (par q p) := by
  rintro f s t ⟨_,_,_,_,d,l,r,rfl⟩
  exact ⟨_,⟨_,_,_,_,d.flip,r,l,rfl⟩,.comm _ _⟩

private theorem exchange_iff (p : Proc (Option (Option N))) (f : N → Option M) (s : M → Prop)
    (t : Proc (Option M)) :
    Opens f s (hide (hide p)) t ↔ Opens f s (hide (hide (rename swap p))) t := by
  have eq (x y : Option M) : put (put f x) y ∘ swap = put (put f y) x := by
    funext a; rcases a with _ | _ | a <;> rfl
  simp only [Opens,mapped,eq]
  constructor <;> rintro ⟨x,_,a,y,_,b,h⟩ <;>
    obtain ⟨_,i,j⟩ := a.shift b <;> exact ⟨y,_,i,x,_,j,h⟩

private theorem extrude_iff (p : Proc N) (q : Proc (Option N)) (f : N → Option M)
    (s : M → Prop) (t : Proc (Option M)) :
    Opens f s (hide (par (rename some p) q)) t ↔ Opens f s (par p (hide q)) t := by
  constructor
  · rintro ⟨x,_,h,_,_,_,_,k,l,r,rfl⟩
    obtain ⟨_,i,j⟩ := h.shift k
    exact ⟨_,_,_,_,i,(mapped p some (put f x) _ _).mp l,⟨x,_,j,r⟩,rfl⟩
  · rintro ⟨_,_,_,_,h,l,⟨x,_,k,r⟩,rfl⟩
    obtain ⟨_,i,j⟩ := h.shift k
    exact ⟨x,_,i,_,_,_,_,j,(mapped _ _ _ _ _).mpr l,r,rfl⟩

theorem tracks (h : Rigid p q) : Tracks M p q ∧ Tracks M q p := by
  induction h with
  | refl => exact ⟨fun _ _ _ k => ⟨_,k,.refl _⟩,fun _ _ _ k => ⟨_,k,.refl _⟩⟩
  | symm _ i => exact i.symm
  | trans _ _ i j => exact ⟨chain i.1 j.1,chain j.2 i.2⟩
  | parCtx _ _ i j => exact ⟨both i.1 j.1,both i.2 j.2⟩
  | hideCtx _ i => exact ⟨under i.1,under i.2⟩
  | repCtx k =>
    constructor <;> intro f s t l <;> simp only [Opens,rename] at l ⊢ <;> subst t
    · exact ⟨_,rfl,.repCtx (k.map _)⟩
    · exact ⟨_,rfl,.repCtx (.symm (k.map _))⟩
  | recvCtx x k =>
    constructor <;> intro f s t l <;> simp only [Opens,rename] at l ⊢ <;> subst t
    · exact ⟨_,rfl,.recvCtx _ (k.map _)⟩
    · exact ⟨_,rfl,.recvCtx _ (.symm (k.map _))⟩
  | comm => exact ⟨commute _ _,commute _ _⟩
  | assoc =>
    constructor
    · rintro f s t ⟨_,_,_,_,h,l,⟨_,_,_,_,k,r,v,rfl⟩,rfl⟩
      obtain ⟨_,i,j⟩ := h.group k
      exact ⟨_,⟨_,_,_,_,i,⟨_,_,_,_,j,l,r,rfl⟩,v,rfl⟩,.assoc _ _ _⟩
    · rintro f s t ⟨_,_,_,_,h,⟨_,_,_,_,k,l,r,rfl⟩,v,rfl⟩
      obtain ⟨_,i,j⟩ := h.flip.group k.flip
      exact ⟨_,⟨_,_,_,_,i.flip,l,⟨_,_,_,_,j.flip,r,v,rfl⟩,rfl⟩,.symm (.assoc _ _ _)⟩
  | unit =>
    constructor
    · rintro f s t ⟨_,_,_,_,h,l,r,rfl⟩
      change _ = zero at r
      subst_vars
      exact ⟨_,enlarge l h.left,.unit _⟩
    · intro f s t l
      exact ⟨_,⟨s,fun _ => False,_,zero,⟨fun _ x => x,fun _ x => x.elim,fun _ _ x => x⟩,l,rfl,rfl⟩,
        .symm (.unit _)⟩
  | hideZero =>
    constructor
    · rintro f s t ⟨_,_,_,l⟩
      exact ⟨_,l,.refl _⟩
    · intro f s t l
      exact ⟨t,⟨none,s,⟨fun _ x => (by cases x),fun _ x => x,fun _ x => (by cases x)⟩,l⟩,.refl _⟩
  | exchange p =>
    exact ⟨fun _ _ _ l => ⟨_,(exchange_iff p _ _ _).mp l,.refl _⟩,
      fun _ _ _ l => ⟨_,(exchange_iff p _ _ _).mpr l,.refl _⟩⟩
  | extrude p q =>
    exact ⟨fun _ _ _ l => ⟨_,(extrude_iff p q _ _ _).mp l,.refl _⟩,
      fun _ _ _ l => ⟨_,(extrude_iff p q _ _ _).mpr l,.refl _⟩⟩

end Opening

#print axioms Rigid.map
#print axioms Opening.plain_iff
#print axioms Opening.mapped
#print axioms Opening.tracks

end K7PL.Proofs.Metatheory.Boudol
