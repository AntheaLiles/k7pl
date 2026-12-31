-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ScopeMatching

/-!
# Separating source restrictions from translated output binders

Van Glabbeek, Lemma 7, pp. 4–5,
https://trustworthy.systems/publications/full_text/vanGlabbeek_18.pdf#page=4.
Normalise the source first. A matching opening of its encoding then
partitions the available names between source binders and auxiliaries.
No choice of a particular reaction is assumed.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc Opening

variable {N M L : Type} {p q : Proc N}

theorem Rigid.source (h : Rigid p q) : Cong false p q := by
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

theorem Rigid.encoded (h : Rigid p q) : Rigid (encode p) (encode q) := by
  induction h with
  | refl => exact .refl _
  | symm _ i => exact .symm i
  | trans _ _ i j => exact .trans i j
  | recvCtx _ _ i =>
    exact .recvCtx _ (.hideCtx (.parCtx (.refl _) (.recvCtx _
      (i.map (Option.map (fun z => some (some z)))))))
  | parCtx _ _ i j => exact .parCtx i j
  | hideCtx _ i => exact .hideCtx i
  | repCtx _ i => exact .repCtx i
  | assoc => exact .assoc _ _ _
  | comm => exact .comm _ _
  | unit => exact .unit _
  | hideZero => exact .hideZero
  | exchange p =>
    simp only [encode,encode_rename]
    exact .exchange _
  | extrude p q =>
    simp only [encode,encode_rename]
    exact .extrude _ _

theorem Restrictions.encode_wrap (e : Restrictions L N) (t : Proc L) :
    encode (e.wrap t) = e.wrap (encode t) := by
  induction e with
  | empty => rfl
  | bind _ i => exact congrArg hide i

private theorem normal_source (s : Proc N) :
    ∃ (L : Type) (e : Restrictions L N) (b : Proc L),
      Plain b ∧ e.Used b ∧ Rigid s (e.wrap b) := by
  obtain ⟨_,d,t,pl,h⟩ := rigid_plain s
  obtain ⟨L,e,f,b,_,eq,live,k⟩ := d.rigid_trim t
  subst t
  exact ⟨L,e,b,(plain_rename f b).mp pl,live,.trans h (k b)⟩

theorem Opening.free {f : N → Option M} {s : M → Prop} {t : Proc (Option M)}
    (h : Opens f s p t) (i : N) (a : Free i p) : Free (f i) t := by
  induction p generalizing s t with
  | par _ _ l r =>
    obtain ⟨_,_,_,_,_,j,k,rfl⟩ := h
    exact Or.imp (l j i) (r k i) a
  | hide _ ih =>
    obtain ⟨_,_,_,l⟩ := h
    exact ih l (some i) a
  | _ =>
    rw [show t = rename f _ from h]
    exact free_image _ i _ a

def Apart (f : L → M) (s : M → Prop) := ∀ n, ¬ s (f n)

theorem source_allocation (p : Proc N) (d : Restrictions M N) (t : Proc M)
    (pl : Plain t) (h : Rigid (encode p) (d.wrap t)) :
    ∃ (L : Type) (e : Restrictions L N) (b : Proc L) (f : L → M) (s : M → Prop) (w : Proc M),
      Plain b ∧ Cong false p (e.wrap b) ∧ Function.Injective f ∧ (∀ n, f (e.embed n) = d.embed n) ∧
      Apart f s ∧ Opens (some ∘ f) s (encode b) (rename some w) ∧ Match t w := by
  obtain ⟨L,e,b,pb,live,k⟩ := normal_source p
  have m := Rigid.trans (.symm h) k.encoded
  rw [Restrictions.encode_wrap] at m
  obtain ⟨v,a,l⟩ := (tracks m).1 _ _ _ (canonical d t pl)
  have valid : Valid (some ∘ d.embed) (reserve d) :=
    ⟨fun _ _ _ x y => d.embed_injective (Option.some.inj (x.trans y.symm)),
      fun n _ x r => r n (Option.some.inj x)⟩
  obtain ⟨g,s,fix,ok,op⟩ := peel e _ _ _ _ valid a
  have fresh : ¬ Free none v :=
    fun z => private_fresh t ((free_congr l.rigid.congr none).mpr z)
  have alloc (i : L) : ∃ j, g i = some j := by
    cases eq : g i with
    | some j => exact ⟨j,rfl⟩
    | none =>
      have used := live i (by
        intro n l
        subst i
        rw [fix] at eq
        cases eq)
      have bad := Opening.free op i ((free_iff b i).mpr used)
      rw [eq] at bad
      exact False.elim (fresh bad)
  obtain ⟨f,ef⟩ := Classical.axiomOfChoice alloc
  obtain ⟨w,rfl⟩ := factor_names v some (by
    rintro (_ | b) k
    · exact False.elim (fresh k)
    · exact ⟨b,rfl⟩)
  exact ⟨L,e,b,f,s,w,pb,k.source,fun i j eq => ok.unique i j _ ((ef i).trans (congrArg some eq)) (ef j),
    fun n => Option.some.inj ((ef _).symm.trans (fix n)),fun i => ok.outside i _ (ef i),
    (show g = some ∘ f from funext ef) ▸ op,l.reflect_some⟩

#print axioms Opening.peel
#print axioms Rigid.source
#print axioms Rigid.encoded
#print axioms Restrictions.encode_wrap
#print axioms Opening.free
#print axioms source_allocation

end K7PL.Proofs.Metatheory.Boudol
