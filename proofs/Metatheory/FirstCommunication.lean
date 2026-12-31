-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.CommunicationForm
import Metatheory.ReplicationReflection

/-!
# Recovering a source communication from recognised prefixes

Van Glabbeek, Lemmas 5–8 and Observation 4, pp. 4–5,
https://arxiv.org/pdf/1802.09182#page=4. Preparation and Recognition
are premises. The former sorts replication expansions, and the latter
extracts the source prefixes and their scoped continuations. Neither
premise is discharged by the forward three-communication path.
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

def Frame.target {N : Type} : Frame M N → Frame M N
  | .hole => .hole
  | .side c v => .side c.target (encode v)
  | .bind c => .bind c.target

theorem Frame.encode_fill (c : Frame M N) (t : Proc M) :
    encode (c.fill t) = c.target.fill (encode t) := by
  induction c with
  | hole => rfl
  | side _ _ i => exact congrArg (fun z => par z (encode _)) i
  | bind _ i => exact congrArg hide i

/-- Only the post-communication part of the prefix identification needed
here. The auxiliary input still carries its binder and the zero is present. -/
def Recognised (s t : Proc N) :=
  ∃ (M : Type) (c : Frame M N) (x y : M) (a : Proc M) (b : Proc (Option M))
    (r : Proc (Option (Option M))) (u : Proc (Option M)),
    Cong false s (c.fill (par (send x y a) (recv x b))) ∧
    Cong true r (rename (Option.map some) (receiverReply b)) ∧
    Cong true u (senderWait y a) ∧ Cong true t (c.target.fill (hide (after none r u)))

private theorem expose_pending (y : M) (a : Proc M) (b : Proc (Option M))
    {r : Proc (Option (Option M))} {u : Proc (Option M)}
    (hr : Cong true r (rename (Option.map some) (receiverReply b))) (hu : Cong true u (senderWait y a)) :
    Cong true (hide (after none r u)) (pending y a b) := by
  have eq : plug (none : Option M) ∘ Option.map some = id := by
    funext z
    cases z <;> rfl
  have e := congr_rename hr (plug none)
  rw [rename_comp,eq,rename_self] at e
  exact .hideCtx (.trans (.comm _ _) (.parCtx hu
    (.trans (.comm _ _) (.trans (.unit _) e))))

theorem recognise_pair (c : Frame M N) (x y : M) (a : Proc M) (b : Proc (Option M)) :
    Recognised (c.fill (par (send x y a) (recv x b))) (c.target.fill (pending y a b)) :=
  ⟨M,c,x,y,a,b,_,_,.refl _,.refl _,.refl _,c.target.congr
    (.symm (expose_pending y a b (.refl _) (.refl _)))⟩

theorem finish_recognised (h : Recognised p q) :
    ∃ s t, Step false p s ∧ Inert q t ∧ Inert t (encode s) := by
  obtain ⟨A,c,x,y,a,b,r,u,l,hr,hu,k⟩ := h
  obtain ⟨_,v,i,j⟩ := private_pair_at x y a b
  refine ⟨c.fill (par a (rename (plug y) b)),c.target.fill v,?_,?_,?_⟩
  · exact .via l (c.reduce (.sync x y a b (by simp))) (.refl _)
  · exact .via (.trans k (c.target.congr (expose_pending y a b hr hu))) (c.target.privateStep i) (.refl _)
  · rw [c.encode_fill]
    exact c.target.privateStep j

/-- Lemma 5. Moving expansions to the front is stronger than normal_step. -/
def Preparation (N : Type) :=
  ∀ p q : Proc N, Async p → Step true p q →
    ∃ (s : Proc N) (M : Type) (d : Restrictions M N) (x y : M) (r : Proc (Option M)) (u : Proc M),
      MultiStep Expand p s ∧ Rigid s (d.wrap (before x y r u)) ∧ Plain u ∧
      d.Used (before x y r u) ∧ Cong true (d.wrap (after y r u)) q

/-- Required prefix identification from Lemma 7, with scoped weakening. -/
def Recognition (N : Type) :=
  ∀ (s : Proc N) (M : Type) (d : Restrictions M N) (x y : M) (r : Proc (Option M)) (u : Proc M),
    Rigid (encode s) (d.wrap (before x y r u)) → Plain u → d.Used (before x y r u) →
    Recognised s (d.wrap (after y r u))

private theorem expansions_congr (h : MultiStep Expand p q) : Cong false p q := by
  induction h with
  | refl => exact .refl _
  | step s _ ih => exact .trans (expand_congr s) ih

theorem recover_first (prep : Preparation N) (origin : Recognition N)
    (step : Step true (encode p) q) :
    ∃ s t, Step false p s ∧ Inert q t ∧ Inert t (encode s) := by
  obtain ⟨a,A,d,x,y,r,u,e,k,pl,live,last⟩ := prep _ _ (encode_async p) step
  obtain ⟨w,exp,rfl⟩ := reflect_expansions p e
  obtain ⟨s,t,src,i,j⟩ := finish_recognised (origin w A d x y r u k pl live)
  exact ⟨s,t,.via (expansions_congr exp) src (.refl _),.via (.symm last) i (.refl _),j⟩

theorem first_on_classes (prep : Preparation N) (origin : Recognition N) :
    InertPaths.First (move false) (move true) hiddenMove (translation (N := N)) := by
  apply first_of_recovery
  intro s A d x y r l
  exact recover_first prep origin
    (.via l (d.reduce (.sync x y zero r (fun _ => rfl))) (.refl _))

#print axioms private_pair_at
#print axioms recognise_pair
#print axioms finish_recognised
#print axioms recover_first
#print axioms first_on_classes

end K7PL.Proofs.Metatheory.Boudol
