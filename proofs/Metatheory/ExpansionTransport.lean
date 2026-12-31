-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ExpansionConfluence
import Metatheory.FirstCommunication

/-!
# Moving rule (4) through the other structural rules

Van Glabbeek, Lemma 5, p. 4, https://arxiv.org/pdf/1802.09182#page=4.
Rigid contains neither expansion nor folding. A single forward expansion
can be replayed on either representative. In the extrusion and exchange
cases the replay lifts through renaming, including under input binders.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M : Type} {p q r s : Proc N}

theorem Expand.map (h : Expand p q) (f : N → M) : Expand (rename f p) (rename f q) := by
  induction h generalizing M with
  | copy => exact .copy _
  | sendBody _ _ _ i => exact .sendBody _ _ (i _)
  | recvBody _ _ i => exact .recvBody _ (i _)
  | left _ _ i => exact .left _ (i _)
  | right _ _ i => exact .right _ (i _)
  | under _ i => exact .under (i _)
  | body _ i => exact .body (i _)

def Replay (p q : Proc N) := ∀ {t}, Expand p t → ∃ v, Expand q v ∧ Rigid t v

private theorem sequence (a : Replay p q) (b : Replay q r) : Replay p r := by
  intro t h
  obtain ⟨_,i,j⟩ := a h
  obtain ⟨_,k,l⟩ := b i
  exact ⟨_,k,.trans j l⟩

private theorem input (x : N) {u v : Proc (Option N)} (a : Replay u v) :
    Replay (recv x u) (recv x v) := by
  intro t h
  cases h with
  | recvBody _ k =>
    obtain ⟨_,i,j⟩ := a k
    exact ⟨_,.recvBody _ i,.recvCtx _ j⟩

private theorem restrict {u v : Proc (Option N)} (a : Replay u v) :
    Replay (hide u) (hide v) := by
  intro t h
  cases h with
  | under k =>
    obtain ⟨_,i,j⟩ := a k
    exact ⟨_,.under i,.hideCtx j⟩

private theorem replicate (e : Rigid p q) (a : Replay p q) : Replay (rep p) (rep q) := by
  intro t h
  cases h with
  | copy => exact ⟨_,.copy _,.parCtx e (.repCtx e)⟩
  | body k =>
    obtain ⟨_,i,j⟩ := a k
    exact ⟨_,.body i,.repCtx j⟩

private theorem parallel (e : Rigid p q) (k : Rigid r s) (a : Replay p q) (b : Replay r s) :
    Replay (par p r) (par q s) := by
  intro t h
  cases h with
  | left _ l =>
    obtain ⟨_,i,j⟩ := a l
    exact ⟨_,.left _ i,.parCtx j k⟩
  | right _ l =>
    obtain ⟨_,i,j⟩ := b l
    exact ⟨_,.right _ i,.parCtx e j⟩

private theorem commute (u v : Proc N) : Replay (par u v) (par v u) := by
  intro t h
  cases h with
  | left _ k => exact ⟨_,.right _ k,.comm _ _⟩
  | right _ k => exact ⟨_,.left _ k,.comm _ _⟩

private theorem associate (u v w : Proc N) :
    Replay (par u (par v w)) (par (par u v) w) ∧ Replay (par (par u v) w) (par u (par v w)) := by
  constructor <;> intro t h
  · cases h with
    | left _ k => exact ⟨_,.left _ (.left _ k),.assoc _ _ _⟩
    | right _ l =>
      cases l with
      | left _ k => exact ⟨_,.left _ (.right _ k),.assoc _ _ _⟩
      | right _ k => exact ⟨_,.right _ k,.assoc _ _ _⟩
  · cases h with
    | right _ k => exact ⟨_,.right _ (.right _ k),.symm (.assoc _ _ _)⟩
    | left _ l =>
      cases l with
      | left _ k => exact ⟨_,.left _ k,.symm (.assoc _ _ _)⟩
      | right _ k => exact ⟨_,.right _ (.left _ k),.symm (.assoc _ _ _)⟩

private theorem extrude (u : Proc N) (v : Proc (Option N)) :
    Replay (hide (par (rename some u) v)) (par u (hide v)) ∧
    Replay (par u (hide v)) (hide (par (rename some u) v)) := by
  constructor <;> intro t h
  · cases h with
    | under l =>
      cases l with
      | left _ k =>
        obtain ⟨w,e,rfl⟩ := unmap_expansion u _ k
        exact ⟨_,.left _ e,.extrude _ _⟩
      | right _ k => exact ⟨_,.right _ (.under k),.extrude _ _⟩
  · cases h with
    | left _ k => exact ⟨_,.under (.left _ (k.map some)),.symm (.extrude _ _)⟩
    | right _ l =>
      cases l with
      | under k => exact ⟨_,.under (.right _ k),.symm (.extrude _ _)⟩

theorem rigid_replay (h : Rigid p q) : Replay p q ∧ Replay q p := by
  induction h with
  | refl => exact ⟨fun k => ⟨_,k,.refl _⟩,fun k => ⟨_,k,.refl _⟩⟩
  | symm _ i => exact i.symm
  | trans _ _ i j => exact ⟨sequence i.1 j.1,sequence j.2 i.2⟩
  | recvCtx x _ i => exact ⟨input x i.1,input x i.2⟩
  | hideCtx _ i => exact ⟨restrict i.1,restrict i.2⟩
  | repCtx e i => exact ⟨replicate e i.1,replicate (.symm e) i.2⟩
  | parCtx e k i j => exact ⟨parallel e k i.1 j.1,parallel (.symm e) (.symm k) i.2 j.2⟩
  | comm => exact ⟨commute _ _,commute _ _⟩
  | assoc => exact associate _ _ _
  | extrude => exact extrude _ _
  | unit =>
    constructor <;> intro t k
    · cases k with
      | left _ e => exact ⟨_,e,.unit _⟩
      | right _ e => cases e
    · exact ⟨_,.left _ k,.symm (.unit _)⟩
  | hideZero =>
    constructor <;> intro t k
    · cases k with
      | under e => cases e
    · cases k
  | exchange u =>
    constructor <;> intro t k <;> cases k with
    | under e =>
      cases e with
      | under l =>
        first
        | exact ⟨_,.under (.under (l.map swap)),.exchange _⟩
        | obtain ⟨w,j,rfl⟩ := unmap_expansion u _ l
          exact ⟨_,.under (.under j),.symm (.exchange _)⟩

theorem replay_many (h : Rigid p q) (k : Expands p r) : ∃ t, Expands q t ∧ Rigid r t := by
  induction k generalizing q with
  | refl => exact ⟨_,.refl _,h⟩
  | step e _ i =>
    obtain ⟨_,a,b⟩ := (rigid_replay h).1 e
    obtain ⟨_,c,d⟩ := i b
    exact ⟨_,.step a c,d⟩

def Joined (p q : Proc N) := ∃ a b, Expands p a ∧ Rigid a b ∧ Expands q b

private theorem Joined.trans (h : Joined p q) (k : Joined q r) : Joined p r := by
  obtain ⟨_,_,a,b,c⟩ := h
  obtain ⟨_,_,d,e,f⟩ := k
  obtain ⟨_,i,j⟩ := expansion_join c d
  obtain ⟨_,l,m⟩ := replay_many (.symm b) i
  obtain ⟨_,n,o⟩ := replay_many e j
  exact ⟨_,_,Expands.chain a l,.trans (.symm m) o,Expands.chain f n⟩

private theorem simple (h : Rigid p q) : Joined p q := ⟨p,q,.refl _,h,.refl _⟩

/-- All expansions can be placed first and all folds last. -/
theorem factor_congruence (h : Cong true p q) : Joined p q := by
  induction h with
  | refl => exact simple (.refl _)
  | trans _ _ i j => exact i.trans j
  | symm _ i =>
    obtain ⟨_,_,a,b,c⟩ := i
    exact ⟨_,_,c,.symm b,a⟩
  | sendCtx _ _ e => cases e
  | recvCtx x _ i =>
    obtain ⟨_,_,a,b,c⟩ := i
    exact ⟨_,_,Expands.lift a (recv x) (Expand.recvBody _),.recvCtx _ b,Expands.lift c (recv x) (Expand.recvBody _)⟩
  | hideCtx _ i =>
    obtain ⟨_,_,a,b,c⟩ := i
    exact ⟨_,_,Expands.lift a hide Expand.under,.hideCtx b,Expands.lift c hide Expand.under⟩
  | repCtx _ i =>
    obtain ⟨_,_,a,b,c⟩ := i
    exact ⟨_,_,Expands.lift a rep Expand.body,.repCtx b,Expands.lift c rep Expand.body⟩
  | parCtx _ _ i j =>
    obtain ⟨_,_,a,b,c⟩ := i
    obtain ⟨_,_,d,e,f⟩ := j
    exact ⟨_,_,Expands.parallel a d,.parCtx b e,Expands.parallel c f⟩
  | unfoldRep => exact ⟨_,_,.step (.copy _) (.refl _),.refl _,.refl _⟩
  | comm => exact simple (.comm _ _)
  | assoc => exact simple (.assoc _ _ _)
  | unit => exact simple (.unit _)
  | exchange => exact simple (.exchange _)
  | extrude => exact simple (.extrude _ _)
  | hideZero => exact simple .hideZero

#print axioms rigid_replay
#print axioms replay_many
#print axioms factor_congruence

end K7PL.Proofs.Metatheory.Boudol
