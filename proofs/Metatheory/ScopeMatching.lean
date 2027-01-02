-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.LiveNames

/-!
# Matching the components of two scoped normal forms

Van Glabbeek, Observation 1, p. 4,
https://trustworthy.systems/publications/full_text/vanGlabbeek_18.pdf#page=4.
Forget the unused-name marker by reflecting the outer matching laws
along weakening. Reclosing a restriction under replication works even
when there is no outer name to substitute for the marker.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M : Type} {p q : Proc N}

theorem rename_injective (f : N → M) (inj : Function.Injective f) :
    Function.Injective (rename f) := by
  intro t
  induction t generalizing M with
  | zero | success => intro u h; cases u <;> simp_all only [rename,reduceCtorEq]
  | par _ _ i j =>
    intro u h
    cases u <;> simp only [rename,reduceCtorEq,Proc.par.injEq] at h
    rw [i _ inj h.1,j _ inj h.2]
  | send _ _ _ i =>
    intro u h
    cases u <;> simp only [rename,reduceCtorEq,Proc.send.injEq] at h
    simp only [Proc.send.injEq]
    exact ⟨inj h.1,inj h.2.1,i _ inj h.2.2⟩
  | recv _ _ i =>
    intro u h
    cases u <;> simp only [rename,reduceCtorEq,Proc.recv.injEq] at h
    rw [inj h.1,i _ (map_inj _ inj) h.2]
  | hide _ i =>
    intro u h
    cases u <;> simp only [rename,reduceCtorEq,Proc.hide.injEq] at h
    exact congrArg hide (i _ (map_inj _ inj) h)
  | rep _ i =>
    intro u h
    cases u <;> simp only [rename,reduceCtorEq,Proc.rep.injEq] at h
    exact congrArg rep (i _ inj h)

private theorem unpair {a b : Proc (Option N)} (eq : rename some p = par a b) :
    ∃ u v, p = par u v ∧ rename some u = a ∧ rename some v = b := by
  cases p <;> simp only [rename,reduceCtorEq,Proc.par.injEq] at eq
  exact ⟨_,_,rfl,eq⟩

private theorem unzero (eq : rename some p = zero) : p = zero := by
  cases p <;> simp_all only [rename,reduceCtorEq]

private theorem lower_match {s t : Proc (Option N)} (h : Match s t)
    (l : rename some p = s) (r : rename some q = t) : Match p q := by
  have inj := rename_injective (some (α := N)) (fun _ _ k => Option.some.inj k)
  induction h generalizing p q with
  | refl => rw [inj (l.trans r.symm)]; exact .refl _
  | symm _ i => exact .symm (i r l)
  | @trans a b c m _ i j =>
    have fresh : ¬ Free none b := by
      intro f
      have g := (free_congr m.rigid.congr none).mpr f
      rw [← l] at g
      exact private_fresh p g
    obtain ⟨v,e⟩ := factor_names b some (by
      rintro (_ | k) hk
      · exact False.elim (fresh hk)
      · exact ⟨k,rfl⟩)
    exact .trans (i l e) (j e r)
  | parCtx _ _ i j =>
    obtain ⟨_,_,rfl,a,b⟩ := unpair l
    obtain ⟨_,_,rfl,c,d⟩ := unpair r
    exact .parCtx (i a c) (j b d)
  | repCtx k =>
    cases p <;> simp only [rename,reduceCtorEq,Proc.rep.injEq] at l
    cases q <;> simp only [rename,reduceCtorEq,Proc.rep.injEq] at r
    rw [← l,← r] at k
    exact .repCtx (.trans (.symm (Rigid.discard _)) (.trans (.hideCtx k) (Rigid.discard _)))
  | recvCtx x k =>
    cases p <;> simp only [rename,reduceCtorEq,Proc.recv.injEq] at l
    cases q <;> simp only [rename,reduceCtorEq,Proc.recv.injEq] at r
    have e := Option.some.inj (l.1.trans r.1.symm)
    rw [← l.2,← r.2] at k
    have lifted := k.map (plug (none : Option N))
    have f : plug (none : Option N) ∘ Option.map some = id := by funext a; cases a <;> rfl
    simp only [rename_comp,f,rename_self] at lifted
    rw [e]
    exact .recvCtx _ lifted
  | unit =>
    obtain ⟨_,_,rfl,a,b⟩ := unpair l
    rw [unzero b,inj (a.trans r.symm)]
    exact .unit _
  | comm =>
    obtain ⟨_,_,rfl,a,b⟩ := unpair l
    obtain ⟨_,_,rfl,c,d⟩ := unpair r
    rw [inj (a.trans d.symm),inj (b.trans c.symm)]
    exact .comm _ _
  | assoc =>
    obtain ⟨_,_,rfl,a,z⟩ := unpair l
    obtain ⟨_,_,rfl,b,c⟩ := unpair z
    obtain ⟨_,_,rfl,w,g⟩ := unpair r
    obtain ⟨_,_,rfl,d,e⟩ := unpair w
    rw [inj (a.trans d.symm),inj (b.trans e.symm),inj (c.trans g.symm)]
    exact .assoc _ _ _

theorem Match.reflect_some (h : Match (rename some p) (rename some q)) : Match p q :=
  lower_match h rfl rfl

theorem scope_bijection {L : Type} (d : Restrictions M N) (e : Restrictions L N)
    (a : Proc M) (b : Proc L) (pa : Plain a) (pb : Plain b)
    (left : d.Used a) (right : e.Used b) (h : Rigid (d.wrap a) (e.wrap b)) :
    ∃ f : L → M, Function.Injective f ∧ (∀ y, ∃ x, f x = y) ∧ (∀ n, f (e.embed n) = d.embed n) ∧
      (∀ i, Opening.reserve e i ↔ Opening.reserve d (f i)) ∧ Match (rename f b) a ∧
      ∀ v, Cong true (d.wrap (rename f v)) (e.wrap v) := by
  obtain ⟨f,inj,fix,k⟩ := Opening.live_injection d e a b pa pb right h
  have matched := k.reflect_some
  refine ⟨f,inj,?_,fix,?_,.symm matched,d.transport e f inj fix⟩
  · intro y
    by_cases outer : ∃ n, d.embed n = y
    · obtain ⟨n,rfl⟩ := outer
      exact ⟨_,fix n⟩
    have used := left y (fun n eq => outer ⟨n,eq⟩)
    obtain ⟨x,eq,_⟩ := free_origin _ _ _ ((free_congr matched.rigid.congr y).mp used)
    exact ⟨x,eq⟩
  · intro i
    exact ⟨fun v n eq => v n (inj ((fix n).trans eq)),
      fun v n eq => v n ((fix n).symm.trans (congrArg f eq))⟩

theorem scope_matching (N : Type) : ScopeMatching N := by
  intro M L d e a b pa pb left right h
  obtain ⟨f,inj,_,_,_,k,u⟩ := scope_bijection d e a b pa pb left right h
  exact ⟨f,inj,k,u⟩

/-- Keeping a vacuous restriction on the side to be mapped defeats the injection.
The processes themselves are rigidly congruent. -/
theorem vacuous_scope :
    Rigid (zero : Proc Empty) (hide zero) ∧
    ¬ (Restrictions.bind Restrictions.empty : Restrictions (Option Empty) Empty).Used zero ∧
    ¬ ∃ f : Option Empty → Empty, Function.Injective f := by
  refine ⟨.symm .hideZero,fun h => h none (fun a => nomatch a),?_⟩
  rintro ⟨f,_⟩
  exact nomatch f none

#print axioms vacuous_scope
#print axioms rename_injective
#print axioms Match.reflect_some
#print axioms scope_bijection
#print axioms scope_matching

end K7PL.Proofs.Metatheory.Boudol
