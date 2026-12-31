-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.PrivateSteps

/-!
# Exposing communications through static contexts

Van Glabbeek, Lemma 4, Definition 5 and Lemma 9,
https://arxiv.org/pdf/1802.09182#page=5.
We keep nested restrictions and parallel contexts in place. This
factorisation isolates one communication up to endpoint congruence;
it does not sort restrictions or give the plain form of Lemma 4.
Replication unfolding can occur in the endpoint congruences.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

inductive Frame (M : Type) : Type → Type 1 where
  | hole : Frame M M
  | side {N : Type} : Frame M N → Proc N → Frame M N
  | bind {N : Type} : Frame M (Option N) → Frame M N

variable {M N : Type} {m : Bool} {p q : Proc N}

def Frame.fill {N : Type} : Frame M N → Proc M → Proc N
  | .hole, t => t
  | .side c u, t => par (c.fill t) u
  | .bind c, t => hide (c.fill t)

theorem Frame.congr (c : Frame M N) {s t : Proc M} (h : Cong m s t) :
    Cong m (c.fill s) (c.fill t) := by
  induction c with
  | hole => exact h
  | side _ _ ih => exact .parCtx ih (.refl _)
  | bind _ ih => exact .hideCtx ih

theorem Frame.reduce (c : Frame M N) {s t : Proc M} (h : Step m s t) :
    Step m (c.fill s) (c.fill t) := by
  induction c with
  | hole => exact h
  | side _ _ ih => exact .left _ ih
  | bind _ ih => exact .hideCtx ih

theorem Frame.privateStep (c : Frame M N) {s t : Proc M} (h : Inert s t) :
    Inert (c.fill s) (c.fill t) := by
  induction c with
  | hole => exact h
  | side _ _ ih => exact .left _ ih
  | bind _ ih => exact .under ih

def pair (x y : M) (r : Proc (Option M)) := par (send x y zero) (recv x r)
def result (y : M) (r : Proc (Option M)) := par zero (rename (plug y) r)

theorem expose_step : Step true p q ↔
    ∃ (M : Type) (c : Frame M N) (x y : M) (r : Proc (Option M)),
      Cong true p (c.fill (pair x y r)) ∧ Cong true (c.fill (result y r)) q := by
  constructor
  · intro h
    induction h with
    | sync x y s r guard =>
      have e := guard rfl
      subst s
      exact ⟨_,.hole,x,y,r,.refl _,.refl _⟩
    | left u _ ih =>
      obtain ⟨M,c,x,y,r,l,t⟩ := ih
      exact ⟨M,.side c u,x,y,r,.parCtx l (.refl _),.parCtx t (.refl _)⟩
    | hideCtx _ ih =>
      obtain ⟨M,c,x,y,r,l,t⟩ := ih
      exact ⟨M,.bind c,x,y,r,.hideCtx l,.hideCtx t⟩
    | via a _ b ih =>
      obtain ⟨M,c,x,y,r,l,t⟩ := ih
      exact ⟨M,c,x,y,r,.trans a l,.trans t b⟩
  · rintro ⟨M,c,x,y,r,l,t⟩
    exact .via l (c.reduce (.sync x y zero r (fun _ => rfl))) t

def isolated (y : M) (r : Proc (Option M)) :=
  hide (pair none (some y) (rename (Option.map some) r))

theorem expose_inert : Inert p q ↔
    ∃ (M : Type) (c : Frame M N) (y : M) (r : Proc (Option M)),
      Cong true p (c.fill (isolated y r)) ∧ Cong true (c.fill (rename (plug y) r)) q := by
  constructor
  · intro h
    induction h with
    | fire y r => exact ⟨_,.hole,y,r,.refl _,.refl _⟩
    | left u _ ih =>
      obtain ⟨M,c,y,r,l,t⟩ := ih
      exact ⟨M,.side c u,y,r,.parCtx l (.refl _),.parCtx t (.refl _)⟩
    | under _ ih =>
      obtain ⟨M,c,y,r,l,t⟩ := ih
      exact ⟨M,.bind c,y,r,.hideCtx l,.hideCtx t⟩
    | via a _ b ih =>
      obtain ⟨M,c,y,r,l,t⟩ := ih
      exact ⟨M,c,y,r,.trans a l,.trans t b⟩
  · rintro ⟨M,c,y,r,l,t⟩
    exact .via l (c.privateStep (.fire y r)) t

/-- Case 2 of Lemma 9 after isolating both reductions in separate components. -/
def Separate (p q r : Proc N) :=
  ∃ (M : Type) (c : Frame M N) (a b u v : Proc M),
    Inert a b ∧ Step true u v ∧ Cong true p (c.fill (par a u)) ∧
    Cong true (c.fill (par b u)) q ∧ Cong true (c.fill (par a v)) r

theorem separate_square {r : Proc N} (h : Separate p q r) :
    Inert p q ∧ Step true p r ∧ ∃ t, Step true q t ∧ Inert r t := by
  obtain ⟨M,c,a,b,u,v,i,s,start,l,k⟩ := h
  have right (d : Proc M) : Step true (par d u) (par d v) :=
    .via (.comm _ _) (.left d s) (.comm _ _)
  exact ⟨.via start (c.privateStep (.left u i)) l,
    .via start (c.reduce (right a)) k,c.fill (par b v),
    .via (.symm l) (c.reduce (right b)) (.refl _),
    .via (.symm k) (c.privateStep (.left v i)) (.refl _)⟩

/-- Missing joint decomposition: compare two possibly different presentations
of the very same term, including all intervening structural laws. -/
def Alignment (N : Type) :=
  ∀ (M L : Type) (c : Frame M N) (d : Frame L N) (y : M) (r : Proc (Option M))
    (x z : L) (s : Proc (Option L)),
    Cong true (c.fill (isolated y r)) (d.fill (pair x z s)) →
    Cong true (c.fill (rename (plug y) r)) (d.fill (result z s)) ∨
      Separate (c.fill (isolated y r)) (c.fill (rename (plug y) r)) (d.fill (result z s))

theorem commutes_of_alignment (joint : Alignment N) :
    InertPaths.Commutes (move true) (hiddenMove (N := N)) := by
  intro a b f i s neq
  obtain ⟨p,q,rfl,rfl,h⟩ := i
  obtain ⟨r,rfl⟩ := Quotient.exists_rep f
  obtain ⟨M,c,y,t,l,k⟩ := expose_inert.mp h
  obtain ⟨L,d,x,z,u,j,g⟩ := expose_step.mp ((move_iff true).mp s)
  rcases joint M L c d y t x z u (.trans (.symm l) j) with same | diff
  · exact False.elim (neq (Quotient.sound (Cong.symm (Cong.trans (Cong.symm k) (Cong.trans same g)))))
  · obtain ⟨_,_,v,step,priv⟩ := separate_square diff
    exact ⟨cls true v,(move_iff true).mpr (.via (.symm k) step (.refl _)),
      hidden_iff.mpr (.via (.symm g) priv (.refl _))⟩

/-- Lemma 8 with Observation 4, still needed for arbitrary exposures.
The initial class may use a different representative from the encoding. -/
def Recovery (N : Type) :=
  ∀ (p : Proc N) (M : Type) (d : Frame M N) (x y : M) (r : Proc (Option M)),
    Cong true (encode p) (d.fill (pair x y r)) →
    ∃ (q t : Proc N), Step false p q ∧ Inert (d.fill (result y r)) t ∧ Inert t (encode q)

theorem first_of_recovery (recover : Recovery N) :
    InertPaths.First (move false) (move true) hiddenMove (translation (N := N)) := by
  intro a b s
  obtain ⟨p,rfl⟩ := Quotient.exists_rep a
  obtain ⟨v,rfl⟩ := Quotient.exists_rep b
  have h : Step true (encode p) v := (move_iff true).mp s
  obtain ⟨M,d,x,y,r,l,k⟩ := expose_step.mp h
  obtain ⟨q,t,src,i,j⟩ := recover p M d x y r l
  exact ⟨cls false q,(move_iff false).mpr src,
    .step (hidden_iff.mpr (.via (.symm k) i (.refl _))) (.step (hidden_iff.mpr j) (.refl _))⟩

#print axioms expose_step
#print axioms expose_inert
#print axioms separate_square
#print axioms commutes_of_alignment
#print axioms first_of_recovery

end K7PL.Proofs.Metatheory.Boudol
