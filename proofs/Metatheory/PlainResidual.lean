-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.RigidStructure

/-!
# Plain residuals in the asynchronous pi-calculus

Van Glabbeek, Definition 4 and Lemma 4, pp. 3–4,
https://arxiv.org/pdf/1802.09182#page=3. A plain term is a parallel
composition of prefixes, success, inaction or replications. Neither
replication nor guarded continuations are opened to obtain this form.
Unused restrictions are handled separately.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M L : Type} {p q : Proc N}

def Plain {N : Type} : Proc N → Prop
  | .hide _ => False
  | .par s t => Plain s ∧ Plain t
  | _ => True

theorem plain_rename (f : N → M) (t : Proc N) : Plain (rename f t) ↔ Plain t := by
  induction t generalizing M <;> simp_all only [Plain,rename]

private theorem rename_zero_iff (f : N → M) (t : Proc N) :
    rename f t = zero ↔ t = zero := by
  cases t <;> simp [rename]

theorem async_rename_iff (f : N → M) (t : Proc N) : Async (rename f t) ↔ Async t := by
  induction t generalizing M <;> simp_all only [Async,rename,rename_zero_iff]

theorem async_congr (h : Cong true p q) : Async p ↔ Async q := by
  induction h with
  | refl | hideZero => exact Iff.rfl
  | symm _ ih => exact ih.symm
  | trans _ _ i j => exact i.trans j
  | sendCtx _ _ e => cases e
  | recvCtx _ _ i | hideCtx _ i | repCtx _ i => exact i
  | parCtx _ _ i j => exact and_congr i j
  | assoc => exact and_assoc.symm
  | comm => exact and_comm
  | unit => exact ⟨And.left,fun a => ⟨a,trivial⟩⟩
  | unfoldRep => exact ⟨fun a => ⟨a,a⟩,And.left⟩
  | exchange t => exact (async_rename_iff swap t).symm
  | extrude t _ => exact and_congr (async_rename_iff some t) Iff.rfl

theorem async_step (h : Step true p q) : Async p → Async q := by
  induction h with
  | sync _ y t r e =>
    have eq := e rfl
    subst t
    exact fun a => ⟨trivial,(async_rename_iff (plug y) r).mpr a.2⟩
  | left _ _ ih => exact fun a => ⟨ih a.1,a.2⟩
  | hideCtx _ ih => exact ih
  | via l _ r ih => exact fun a => (async_congr r).mp (ih ((async_congr l).mp a))

theorem rename_self (t : Proc N) : rename id t = t := by
  induction t <;> simp_all only [rename,id_eq,Option.map_id_fun]

namespace Restrictions

def append {N M L : Type} : Restrictions M N → Restrictions L M → Restrictions L N
  | .empty, e => e
  | .bind d, e => .bind (d.append e)

theorem append_wrap (d : Restrictions M N) (e : Restrictions L M) (u : Proc L) :
    (d.append e).wrap u = d.wrap (e.wrap u) := by
  induction d with
  | empty => rfl
  | bind _ ih => exact congrArg hide ih

def embed {M N : Type} : Restrictions M N → N → M
  | .empty, a => a
  | .bind d, a => d.embed (some a)

theorem weaken_eq (d : Restrictions M N) (t : Proc N) : d.weaken t = rename d.embed t := by
  induction d with
  | empty => exact (rename_self t).symm
  | bind d ih =>
    simp only [weaken,ih,rename_comp]
    rfl

theorem preserves_plain (d : Restrictions M N) (t : Proc N) :
    Plain (d.weaken t) ↔ Plain t := by
  induction d with
  | empty => exact Iff.rfl
  | bind _ ih => exact (ih _).trans (plain_rename some t)

theorem async_wrap (d : Restrictions M N) (t : Proc M) : Async (d.wrap t) ↔ Async t := by
  induction d with
  | empty => exact Iff.rfl
  | bind _ ih => exact ih

theorem inside (d : Restrictions M N) (t : Proc M) (v : Proc N) :
    Cong true (par v (d.wrap t)) (d.wrap (par (d.weaken v) t)) :=
  .trans (.comm _ _) (.trans (d.outside _ _) (d.congr (.comm _ _)))

end Restrictions

private theorem mapped_form (t : Proc N) (f : N → L) :
    ∃ (M : Type) (d : Restrictions M L) (u : Proc M), Plain u ∧ Rigid (rename f t) (d.wrap u) := by
  induction t generalizing L with
  | hide _ ih =>
    obtain ⟨M,d,u,pl,h⟩ := ih (Option.map f)
    exact ⟨M,.bind d,u,pl,.hideCtx h⟩
  | par s t ih jh =>
    obtain ⟨M,d,u,pl,h⟩ := ih f
    obtain ⟨K,e,v,pr,k⟩ := jh (d.embed ∘ f)
    refine ⟨K,d.append e,par (e.weaken u) v,⟨(e.preserves_plain u).mpr pl,pr⟩,?_⟩
    rw [Restrictions.append_wrap]
    apply Rigid.trans (.parCtx h (.refl _))
    apply Rigid.trans (Rigid.outside d _ _)
    apply Rigid.scope d
    rw [Restrictions.weaken_eq,rename_comp]
    exact .trans (.parCtx (.refl _) k) (Rigid.inside e _ _)
  | _ => refine ⟨_,.empty,_,?_,.refl _⟩; trivial

theorem rigid_plain (t : Proc N) :
    ∃ (M : Type) (d : Restrictions M N) (u : Proc M), Plain u ∧ Rigid t (d.wrap u) := by
  simpa only [rename_self] using mapped_form t id

theorem plain_form (t : Proc N) :
    ∃ (M : Type) (d : Restrictions M N) (u : Proc M), Plain u ∧ Cong true t (d.wrap u) := by
  obtain ⟨A,d,u,pl,h⟩ := rigid_plain t
  exact ⟨A,d,u,pl,h.congr⟩

#print axioms async_congr
#print axioms async_step
#print axioms plain_form

end K7PL.Proofs.Metatheory.Boudol
