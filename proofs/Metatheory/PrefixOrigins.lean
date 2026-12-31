-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.HandshakeShapes
import Metatheory.ParallelOccurrences

/-!
# Prefix origins after exposing the first communication

Van Glabbeek, Lemma 7, pp. 4–5, https://arxiv.org/pdf/1802.09182#page=4.
Distinguish the real receiver from the sender waiting on the private
name. In the exposed scope, recover both continuation shapes and
extract the waiting input from the residual. This is not yet a
decomposition of the original source into one common static context.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M : Type} {g : N → Bool} {p q : Proc N}

theorem open_roles (d : Restrictions M N) (t : Proc M) (h : Roles (d.wrap t) g) :
    ∃ k, Roles t k ∧ (∀ a, k (d.embed a) = g a) ∧
      ∀ a, k a = true → (∀ b, d.embed b ≠ a) → Balanced a t := by
  induction d with
  | empty => exact ⟨g,h,fun _ => rfl,fun a _ n => False.elim (n a rfl)⟩
  | bind d ih =>
    obtain ⟨v,u,l⟩ := h
    obtain ⟨k,tags,e,i⟩ := ih u
    refine ⟨k,tags,fun a => e (some a),?_⟩
    intro a ha outside
    by_cases inner : ∀ b, d.embed b ≠ a
    · exact i a ha inner
    by_cases eqn : d.embed none = a
    · subst a
      have eq : v = true := (e none).symm.trans ha
      simpa only [Balanced,count_wrap] using l eq
    · exact False.elim (inner (fun | none => eqn | some b => outside b))

theorem Pick.rigid {a : Proc N} (k : Pick a p q) : Rigid p (par a q) := by
  induction k with
  | input | output => exact .symm (.unit _)
  | left _ _ i => exact .trans (.parCtx i (.refl _)) (.symm (.assoc _ _ _))
  | right _ _ i =>
    exact .trans (.comm _ _) (.trans (.parCtx i (.refl _))
      (.trans (.symm (.assoc _ _ _)) (.parCtx (.refl _) (.comm _ _))))

private theorem pick_input (t : Proc N) (a : N) (pl : Plain t) (h : count .input a t = 1) :
    ∃ r v, Pick (recv a r) t v ∧ Plain v := by
  induction t with
  | zero | success | send | rep => cases h
  | hide => exact False.elim pl
  | recv x r =>
    by_cases eq : x = a
    · subst x
      exact ⟨r,zero,.input _ _,trivial⟩
    · simp [count,occurrence,eq] at h
  | par u v i j =>
    change count .input a u + count .input a v = 1 at h
    by_cases left : count .input a u = 1
    · obtain ⟨_,_,k,pv⟩ := i a pl.1 left
      exact ⟨_,_,.left _ k,pv,pl.2⟩
    · obtain ⟨_,_,k,pv⟩ := j a pl.2 (by omega)
      exact ⟨_,_,.right _ k,pl.1,pv⟩

private theorem unused (t : Proc N) (a : N) (aux : g a = true) (tags : Roles t g)
    (pl : Plain t) (ok : Async t) (o : count .payload a t = 0) (i : count .input a t = 0) :
    ¬ Free a t := by
  induction t with
  | zero | success => exact id
  | hide => exact False.elim pl
  | rep u => exact fun h => Bool.noConfusion (aux.symm.trans (tags a h))
  | recv x r =>
    rintro (rfl | f)
    · simp [count,occurrence] at i
    · exact Bool.noConfusion (aux.symm.trans (tags.2 _ f))
  | send x y u =>
    change u = zero at ok
    subst u
    rintro (rfl | rfl | f)
    · exact Bool.noConfusion (aux.symm.trans tags.1)
    · simp [count,occurrence] at o
    · exact f
  | par u v l r =>
    simp only [count] at i o
    exact fun h => h.elim (l a aux tags.1 pl.1 ok.1 (by omega) (by omega))
      (r a aux tags.2 pl.2 ok.2 (by omega) (by omega))

theorem prefix_origins {s : Proc N} {d : Restrictions M N} {x y : M}
    {r : Proc (Option M)} {u : Proc M}
    (h : Rigid (encode s) (d.wrap (before x y r u))) (pl : Plain u) :
    x ≠ y ∧ (∀ a, d.embed a ≠ y) ∧
    ∃ (b : Proc (Option M)) (z : M) (p : Proc M) (w : Proc M),
      Cong true r (receiverReply b) ∧ Cong true u (par (recv y (sendBody z p)) w) ∧
      Plain w ∧ ¬ Free y w ∧ ¬ Free (some y) (receiverReply b) ∧ ¬ Free (some y) (sendBody z p) := by
  obtain ⟨k,tags,e,balance⟩ := open_roles d _ ((roles_rigid h _).mp (roles_encode s))
  have ok := (d.async_wrap _).mp ((async_congr h.congr).mp (encode_async s))
  have hx : k x = false := tags.1.1.1
  have hy : k y = true := tags.1.1.2
  have ne : x ≠ y := by intro eq; rw [eq,hy] at hx; cases hx
  have bnd := bound_payload h
  have vals := balance y hy bnd
  have shape : Shape (k x) r := tags.1.2.1
  rw [hx] at shape
  obtain ⟨b,hr⟩ := shape
  simp [Balanced,before,pair,count,occurrence,ne] at vals
  obtain ⟨t,w,pick,pw⟩ := pick_input u y pl vals.2
  have tw := (roles_rigid pick.rigid k).mp tags.2
  have sh : Shape (k y) t := tw.1.1
  rw [hy] at sh
  obtain ⟨z,p,hp⟩ := sh
  refine ⟨ne,bnd,b,z,p,w,hr,?_,pw,?_,?_,?_⟩
  · exact .trans pick.rigid.congr (.parCtx (.recvCtx _ hp) (.refl _))
  · have aw := (async_congr pick.rigid.congr).mp ok.2
    have l := count_rigid pick.rigid .payload y
    have m := count_rigid pick.rigid .input y
    simp [count,occurrence] at l m
    exact unused w y hy tw.2 pw aw.2 (by omega) (by omega)
  · exact fun f => Bool.noConfusion (hy.symm.trans (tags.1.2.2 _ ((free_congr hr _).mpr f)))
  · exact fun f => Bool.noConfusion (hy.symm.trans (tw.1.2 _ ((free_congr hp _).mpr f)))

#print axioms open_roles
#print axioms Pick.rigid
#print axioms prefix_origins

end K7PL.Proofs.Metatheory.Boudol
