-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.RigidPeak

/-!
# Plain residuals for both sides of Lemma 9

Van Glabbeek, Lemma 9 and Observation 1, pp. 4–6,
https://arxiv.org/pdf/1802.09182#page=6. Expose live restrictions
after removing expansion rules. On the private side, keep the last
binder separate and weaken the residual to exclude capture.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M : Type} {p q t : Proc N}

private theorem isolated_map (f : M → N) (y : M) (r : Proc (Option M)) :
    rename f (isolated y r) = isolated (f y) (rename (Option.map f) r) := by
  have eq : Option.map (Option.map f) ∘ Option.map some =
      Option.map some ∘ Option.map f := by funext a; cases a <;> rfl
  simp only [isolated,pair,rename,rename_comp,eq,Option.map]

private theorem plug_map (f : M → N) (y : M) (r : Proc (Option M)) :
    rename f (rename (plug y) r) = rename (plug (f y)) (rename (Option.map f) r) := by
  rw [rename_comp,rename_comp,show f ∘ plug y = plug (f y) ∘ Option.map f by funext a; cases a <;> rfl]

private theorem lower_private {f : M → N} (y : N) (r : Proc (Option N)) (w : Proc N)
    (covers : ∀ a, Free a (par (isolated y r) w) → ∃ b, f b = a) :
    ∃ (z : M) (s : Proc (Option M)) (v : Proc M),
      rename f (par (isolated z s) v) = par (isolated y r) w ∧
      rename f (par (rename (plug z) s) v) = par (rename (plug y) r) w ∧ rename f v = w := by
  obtain ⟨z,rfl⟩ := covers y (.inl (.inl (.inr (.inl rfl))))
  obtain ⟨v,rfl⟩ := factor_names w f (fun a h => covers a (.inr h))
  obtain ⟨s,rfl⟩ := factor_names r (Option.map f) (by
    rintro (_ | a) h
    · exact ⟨none,rfl⟩
    · have inj : Function.Injective (some (α := N)) := fun _ _ e => Option.some.inj e
      have inside := (free_rename r (some a) _ (map_inj _ inj)).mpr h
      obtain ⟨b,e⟩ := covers a (.inl (.inr (.inr inside)))
      exact ⟨some b,congrArg some e⟩)
  exact ⟨z,s,v,congrArg (fun a => par a (rename f v)) (isolated_map f z s),
    congrArg (fun a => par a (rename f v)) (plug_map f z s),rfl⟩

theorem private_normal (d : Restrictions M N) (y : M) (r : Proc (Option M)) (u : Proc M) :
    ∃ (L : Type) (e : Restrictions L N) (z : L) (s : Proc (Option L)) (v : Proc L),
      Rigid (d.wrap (par (isolated y r) u)) (e.wrap (par (isolated z s) v)) ∧ Plain v ∧
      e.Used (par (isolated z s) v) ∧
      Rigid (e.wrap (par (rename (plug z) s) v)) (d.wrap (par (rename (plug y) r) u)) := by
  obtain ⟨B,c,w,pl,h⟩ := rigid_plain u
  have move (t : Proc M) : Rigid (par t u) (c.wrap (par (rename c.embed t) w)) := by
    rw [← c.weaken_eq]
    exact .trans (.parCtx (.refl _) h) (Rigid.inside _ _ _)
  let a := c.embed y
  let b := rename (Option.map c.embed) r
  have pre := Rigid.scope d (move (isolated y r))
  have post := Rigid.scope d (move (rename (plug y) r))
  rw [isolated_map,← Restrictions.append_wrap] at pre
  rw [plug_map,← Restrictions.append_wrap] at post
  obtain ⟨L,e,f,j,hf,eq,live,uniform⟩ := (d.append c).rigid_trim (par (isolated a b) w)
  obtain ⟨z,s,v,left,right,ew⟩ := lower_private (f := f) a b w (by
    intro i fi
    rw [← eq] at fi
    obtain ⟨k,g,_⟩ := free_origin _ _ _ fi
    exact ⟨k,g⟩)
  have l := uniform (par (isolated z s) v)
  have k := uniform (par (rename (plug z) s) v)
  rw [left] at l
  rw [right] at k
  refine ⟨L,e,z,s,v,.trans pre l,(plain_rename f v).mp (ew.symm ▸ pl),?_,.symm (.trans post k)⟩
  intro i hi
  apply (free_rename _ i f hf).mp
  rw [left,← eq]
  exact (free_rename _ i f hf).mpr (live i hi)

def privateBody (y : M) (r : Proc (Option M)) (u : Proc M) :=
  before none (some y) (rename (Option.map some) r) (rename some u)

private theorem inner_used (d : Restrictions M N) (y : M) (r : Proc (Option M)) (u : Proc M)
    (live : d.Used (par (isolated y r) u)) : d.inner.Used (privateBody y r u) := by
  rintro (_ | i) h
  · exact .inl (.inl (.inl rfl))
  have outside : ∀ a, d.embed a ≠ i := by
    intro a eq
    apply h a
    rw [Restrictions.inner_embed,eq]
  rcases live i outside with f | f
  · exact .inl f
  · exact .inr ((free_rename u i some (fun _ _ k => Option.some.inj k)).mpr f)

def PlainPeak (p q t : Proc N) :=
  ∃ (M L : Type) (d : Restrictions M N) (e : Restrictions L N)
    (y : M) (r : Proc (Option M)) (u : Proc M)
    (x z : L) (s : Proc (Option L)) (v : Proc L),
    Plain u ∧ Plain v ∧ d.inner.Used (privateBody y r u) ∧ e.Used (before x z s v) ∧
    Cong true p (d.inner.wrap (privateBody y r u)) ∧
    Rigid (d.inner.wrap (privateBody y r u)) (e.wrap (before x z s v)) ∧
    Cong true (d.inner.wrap (after (some y) (rename (Option.map some) r) (rename some u))) q ∧
    Cong true (e.wrap (after z s v)) t

theorem plain_peak (a : Async p) (i : Inert p q) (j : Step true p t) : PlainPeak p q t := by
  obtain ⟨_,_,d,e,y,r,u,x,z,s,v,start,mid,left,right⟩ := rigid_peak a i j
  obtain ⟨M,c,k,b,w,pre,pw,cused,post⟩ := private_normal d y r u
  obtain ⟨L,h,o,l,g,n,pre',pn,hused,post'⟩ := rigid_normal e x z s v
  have move : Rigid (par (isolated k b) w) (hide (privateBody k b w)) :=
    .trans (.comm _ _) (.trans (.symm (.extrude w _)) (.hideCtx (.comm _ _)))
  have rearrange := Rigid.scope c move
  have finish : Cong true (hide (after (some k) (rename (Option.map some) b) (rename some w)))
      (par (rename (plug k) b) w) := by
    rw [← rename_after]
    exact .trans (discard _) (.parCtx (.trans (.comm _ _) (.unit _)) (.refl _))
  refine ⟨M,L,c,h,k,b,w,o,l,g,n,pw,pn,inner_used c k b w cused,hused,?_⟩
  rw [Restrictions.inner_wrap,Restrictions.inner_wrap]
  have first := Rigid.trans pre rearrange
  exact ⟨.trans start first.congr,.trans (.symm first) (.trans mid pre'),
    .trans (c.congr finish) (.trans post.congr left),.trans post'.congr right⟩

#print axioms private_normal
#print axioms plain_peak

end K7PL.Proofs.Metatheory.Boudol
