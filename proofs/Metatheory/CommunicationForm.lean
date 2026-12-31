-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.LiveRestrictions

/-!
# Normal form of an asynchronous communication

Van Glabbeek, Lemma 4, pp. 3–4, https://arxiv.org/pdf/1802.09182#page=3.
One scope, pair and plain residual work for both endpoints. The input
binder is index none, so substitution is the renaming plug. Live indices
are tested on the unreduced body, as in the lemma. The stronger
replication discipline of Lemma 5 is not assumed or established here.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M : Type} {p q : Proc N}

def before (x y : N) (r : Proc (Option N)) (u : Proc N) := par (pair x y r) u
def after (y : N) (r : Proc (Option N)) (u : Proc N) := par (result y r) u

theorem rename_before (f : N → M) (x y : N) (r : Proc (Option N)) (u : Proc N) :
    rename f (before x y r u) =
      before (f x) (f y) (rename (Option.map f) r) (rename f u) := rfl

theorem rename_after (f : N → M) (y : N) (r : Proc (Option N)) (u : Proc N) :
    rename f (after y r u) = after (f y) (rename (Option.map f) r) (rename f u) := by
  have eq : f ∘ plug y = plug (f y) ∘ Option.map f := by funext a; cases a <;> rfl
  simp only [after,result,rename,rename_comp,eq]

private theorem invert_par {f : M → N} {t : Proc M} (h : rename f t = par p q) :
    ∃ a b, t = par a b ∧ rename f a = p ∧ rename f b = q := by
  cases t <;> simp [rename] at h ⊢
  exact ⟨_,_,⟨rfl,rfl⟩,h⟩

theorem invert_before {f : M → N} (hf : Function.Injective f) {t : Proc M}
    {x y : N} {r : Proc (Option N)} {u : Proc N} (h : rename f t = before x y r u) :
    ∃ (a b : M) (s : Proc (Option M)) (v : Proc M),
      t = before a b s v ∧ rename f (after b s v) = after y r u := by
  obtain ⟨w,v,rfl,hw,rfl⟩ := invert_par h
  obtain ⟨l,k,rfl,hl,hk⟩ := invert_par hw
  cases l <;> simp only [rename,reduceCtorEq,Proc.send.injEq] at hl
  case send a b z =>
    obtain ⟨rfl,rfl,hz⟩ := hl
    cases z <;> simp only [rename,reduceCtorEq] at hz
    cases k <;> simp only [rename,reduceCtorEq,Proc.recv.injEq] at hk
    case recv c s =>
      obtain ⟨e,rfl⟩ := hk
      have := hf e
      subst c
      exact ⟨a,b,s,v,rfl,rename_after _ _ _ _⟩

private theorem shared_plain (step : Step true p q) :
    ∃ (M : Type) (d : Restrictions M N) (x y : M) (r : Proc (Option M)) (u : Proc M),
      Plain u ∧ Cong true p (d.wrap (before x y r u)) ∧ Cong true (d.wrap (after y r u)) q := by
  obtain ⟨A,c,x,y,r,u,l,k⟩ := collected_step.mp step
  obtain ⟨B,d,v,pl,h⟩ := plain_form u
  have move (t : Proc A) : Cong true (par t u) (d.wrap (par (rename d.embed t) v)) := by
    rw [← d.weaken_eq]
    exact .trans (.parCtx (.refl _) h) (d.inside _ _)
  refine ⟨B,c.append d,d.embed x,d.embed y,rename (Option.map d.embed) r,v,pl,?_,?_⟩
  · rw [Restrictions.append_wrap]
    exact .trans l (c.congr (move (pair x y r)))
  · rw [Restrictions.append_wrap]
    have eq : rename d.embed (result y r) = result (d.embed y) (rename (Option.map d.embed) r) :=
      (Proc.par.inj (rename_after d.embed y r zero)).1
    have e := move (result y r)
    rw [eq] at e
    exact .trans (.symm (c.congr e)) k

/-- Lemma 4. The central step is a single synchronisation in the displayed context. -/
theorem normal_step (a : Async p) (step : Step true p q) :
    ∃ (M : Type) (d : Restrictions M N) (x y : M) (r : Proc (Option M)) (u : Proc M),
      Async r ∧ Async u ∧ Plain u ∧ d.Used (before x y r u) ∧
      Cong true p (d.wrap (before x y r u)) ∧
      Step true (d.wrap (before x y r u)) (d.wrap (after y r u)) ∧
      Cong true (d.wrap (after y r u)) q := by
  obtain ⟨A,c,x,y,r,u,pl,l,k⟩ := shared_plain step
  obtain ⟨M,d,f,t,hf,eq,live,uniform⟩ := c.trim (before x y r u)
  obtain ⟨i,j,s,v,rfl,out⟩ := invert_before hf eq
  have pre := uniform (before i j s v)
  have post := uniform (after j s v)
  rw [eq] at pre
  rw [out] at post
  have start := Cong.trans l pre
  have ok := (d.async_wrap _).mp ((async_congr start).mp a)
  have pv : Plain v := by
    rw [rename_before] at eq
    exact (plain_rename f v).mp ((Proc.par.inj eq).2.symm ▸ pl)
  refine ⟨M,d,i,j,s,v,ok.1.2,ok.2,pv,live,start,?_,.trans (.symm post) k⟩
  rw [← d.fill,← d.fill]
  exact d.frame.reduce (.left v (.sync i j zero s (fun _ => rfl)))

-- The only bound name can disappear when the communication fires.
-- Demanding the same support after firing would reject this valid presentation.
example :
    let d : Restrictions (Option Empty) Empty := .bind .empty
    let s := before (none : Option Empty) none zero zero
    let t := after (none : Option Empty) zero zero
    d.Used s ∧ Step true (d.wrap s) (d.wrap t) ∧ ¬ d.Used t := by
  refine ⟨?_,.hideCtx (.left zero (.sync none none zero zero (fun _ => rfl))),?_⟩
  · rintro (_ | b) _
    · exact .inl (.inl (.inl rfl))
    · exact nomatch b
  · intro h
    have impossible := h none (fun b => nomatch b)
    simp [after,result,Free,rename] at impossible

#print axioms rename_after
#print axioms invert_before
#print axioms normal_step

end K7PL.Proofs.Metatheory.Boudol
