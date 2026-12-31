-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.SourceOccurrences

/-!
# Common source context after an arbitrary prepared communication

Van Glabbeek, Lemma 7, pp. 4–5,
https://trustworthy.systems/publications/full_text/vanGlabbeek_18.pdf#page=5.
The scoped formulation recovers the source pair and its actual residual,
and relates the given derivative to the pending handshake in the
translation of that very context. It does not choose a preferred run.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc Opening

variable {N M L : Type}

theorem map_pending (f : L → M) (y : L) (a : Proc L) (b : Proc (Option L)) :
    rename f (pending y a b) = pending (f y) (rename f a) (rename (Option.map f) b) := by
  simp only [pending,rename,map_reply,senderWait,encode_rename,rename_comp]
  rfl

private theorem restore_pair (d : Restrictions M N) (e : Restrictions L N)
    (f : L → M) (inj : Function.Injective f) (fix : ∀ n, f (e.embed n) = d.embed n)
    (s : M → Prop) (apart : Apart f s) (p : Proc L) (w : Proc M)
    (layout : Layout f s p w) (x z : M) (r : Proc (Option M)) (u : Proc M)
    (choice : Select x z r w u) :
    ∃ (i y : L) (a : Proc L) (b : Proc (Option L)) (v : Proc L),
      f i = x ∧ s z ∧ Cong false p (par (par (send i y a) (recv i b)) v) ∧
      Cong true (d.wrap (after z r u)) (e.wrap (par (pending y a b) (encode v))) := by
  obtain ⟨aux,i,y,a,b,v,t,eq,src,rfl,wait,res,clean⟩ := select_source_pair layout inj apart choice
  have off := apart.off aux
  have bd (n : N) : d.embed n ≠ z := fun h => off _ ((fix n).trans h)
  have last := res.restore d e inj fix apart (pending y a b)
  rw [map_pending] at last
  have hu := wait.expose
  rw [map_sendBody] at hu
  refine ⟨i,y,a,b,v,eq,aux,src,.trans ?_ last⟩
  apply regroup d z (f y) (rename f a) t _ (rename (Option.map f) b) u bd _ hu clean
  · rw [← map_reply]
    exact avoid_lift f z off _
  · rw [← map_sendBody]
    exact avoid_lift f z off _
  · rw [map_reply]
    exact .refl _

theorem source_context (s : Proc N) (d : Restrictions M N) (x z : M)
    (r : Proc (Option M)) (u : Proc M) (h : Rigid (encode s) (d.wrap (before x z r u)))
    (pl : Plain u) :
    ∃ (L : Type) (e : Restrictions L N) (f : L → M) (i y : L)
      (a : Proc L) (b : Proc (Option L)) (v : Proc L),
      Function.Injective f ∧ (∀ n, f (e.embed n) = d.embed n) ∧ f i = x ∧ (∀ j, f j ≠ z) ∧
      Cong false s (e.wrap (par (par (send i y a) (recv i b)) v)) ∧
      Cong true (d.wrap (after z r u)) (e.wrap (par (pending y a b) (encode v))) := by
  obtain ⟨L,e,p,f,A,w,pb,src,inj,fix,apart,op,matched⟩ :=
    source_allocation s d (before x z r u) ⟨⟨trivial,trivial⟩,pl⟩ h
  have layout := layout_of_opening p w pb op
  obtain ⟨r',u',sel,k⟩ := matched.project
  obtain ⟨i,y,a,b,v,eq,aux,start,last⟩ := restore_pair d e f inj fix A apart p w layout x z r' u' sel
  exact ⟨L,e,f,i,y,a,b,v,inj,fix,eq,apart.off aux,
    .trans src (e.congr start),.trans (d.congr (.symm k)) last⟩

def Restrictions.neighbour {N : Type} : Restrictions L N → Proc L → Frame L N
  | .empty, v => .side .hole v
  | .bind d, v => .bind (d.neighbour v)

private theorem fill_neighbour (e : Restrictions L N) (v t : Proc L) :
    (e.neighbour v).fill t = e.wrap (par t v) := by
  induction e with
  | empty => rfl
  | bind _ k => exact congrArg hide k

private theorem target_neighbour (e : Restrictions L N) (v t : Proc L) :
    (e.neighbour v).target.fill t = e.wrap (par t (encode v)) := by
  induction e with
  | empty => rfl
  | bind _ k => exact congrArg hide k

theorem recognition (N : Type) : Recognition N := by
  intro s M d x z r u h pl _
  obtain ⟨L,e,_,i,y,a,b,v,_,_,_,_,start,last⟩ := source_context s d x z r u h pl
  rw [← fill_neighbour] at start
  rw [← target_neighbour] at last
  obtain ⟨A,c,j,k,p,q,m,w,l,o,t,g⟩ := recognise_pair (e.neighbour v) i y a b
  exact ⟨A,c,j,k,p,q,m,w,.trans start l,o,t,.trans last g⟩

#print axioms regroup
#print axioms map_pending
#print axioms source_context
#print axioms recognition

end K7PL.Proofs.Metatheory.Boudol
