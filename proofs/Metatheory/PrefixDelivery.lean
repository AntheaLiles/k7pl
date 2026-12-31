-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.PrefixOrigins
import Metatheory.PreparedReduction

/-!
# Private completion on the target side

Van Glabbeek, Lemmas 7 and 8, https://arxiv.org/pdf/1802.09182#page=5.
Rebind the fresh name inside the exposed scope. The two private
steps deliver the payload even before proving that the remaining
context comes from a common source decomposition.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M : Type}

private def Rebind (d : Restrictions M N) :=
  ∀ y, (∀ a, d.embed a ≠ y) → ∀ t : Proc (Option M), ¬ Free (some y) t →
    Cong true (d.wrap (rename (plug y) t)) (d.wrap (hide t))

private theorem add_binder (d : Restrictions M N) (ih : Rebind d) : Rebind d.inner := by
  rintro (_ | y) bd t fresh
  · obtain ⟨v,rfl⟩ := factor_names t (Option.map (some (α := M))) (by
      rintro (_ | _ | a) f
      · exact ⟨none,rfl⟩
      · exact False.elim (fresh f)
      · exact ⟨some a,rfl⟩)
    rw [Restrictions.inner_wrap,Restrictions.inner_wrap,rename_comp,
      show plug none ∘ Option.map (some (α := M)) = id by funext a; cases a <;> rfl,rename_self]
    exact d.congr (.symm (discard (hide v)))
  · have ext : ∀ a, d.embed a ≠ y := by
      intro a eq
      apply bd a
      rw [Restrictions.inner_embed,eq]
    have f : ¬ Free (some y) (hide (rename swap t)) :=
      fun h => fresh ((free_rename t (some (some y)) swap swap_inj).mp h)
    have h := ih y ext _ f
    rw [rename,rename_comp,show Option.map (plug y) ∘ swap = plug (some y) by
      funext a; rcases a with _ | _ | a <;> rfl] at h
    rw [Restrictions.inner_wrap,Restrictions.inner_wrap]
    exact .trans h (d.congr (.symm (.exchange _)))

theorem rebind_private (d : Restrictions M N) (y : M) (bd : ∀ a, d.embed a ≠ y)
    (t : Proc (Option M)) (fresh : ¬ Free (some y) t) :
    Cong true (d.wrap (rename (plug y) t)) (d.wrap (hide t)) :=
  Restrictions.from_inside d (fun {_} k => Rebind k)
    (fun a h => False.elim (h a rfl)) (fun k i => add_binder k i) y bd t fresh

private theorem regroup (d : Restrictions M N) (y z : M) (p w : Proc M)
    (r b : Proc (Option M)) (u : Proc M) (bd : ∀ a, d.embed a ≠ y)
    (hr : Cong true r (receiverReply b)) (hu : Cong true u (par (recv y (sendBody z p)) w))
    (fw : ¬ Free y w) (fb : ¬ Free (some y) (receiverReply b)) (fp : ¬ Free (some y) (sendBody z p)) :
    Cong true (d.wrap (after y r u)) (d.wrap (par (pending z p b) w)) := by
  let t := par (rename some w) (par (senderWait z p) (receiverReply b))
  have inj : Function.Injective (some (α := M)) := fun _ _ h => Option.some.inj h
  have fresh : ¬ Free (some y) t := by
    rintro (f | (f | f) | f)
    · exact fw ((free_rename w y some inj).mp f)
    · cases f
    · exact fp ((free_rename (sendBody z p) (some y) _ (map_inj _ inj)).mp f)
    · exact fb f
  refine .trans (d.congr ?_) (.trans (rebind_private d y bd t fresh)
    (d.congr (.trans (.extrude w _) (.comm _ _))))
  have e : rename (plug y) t =
      par w (par (recv y (sendBody z p)) (rename (plug y) (receiverReply b))) := by
    change par (rename (plug y) (rename some w))
        (par (recv y (rename (Option.map (plug y)) (rename (Option.map some) (sendBody z p)))) _) = _
    rw [rename_comp,rename_comp,show plug y ∘ some = id by rfl,
        show Option.map (plug y) ∘ Option.map some = id by funext a; cases a <;> rfl,
        rename_self,rename_self]
  rw [e]
  have first : Cong true (result y r) (rename (plug y) (receiverReply b)) :=
    .trans (.comm _ _) (.trans (.unit _) (congr_rename hr _))
  exact .trans (.parCtx first hu) (.trans (.comm _ _)
    (.trans (.parCtx (.comm _ _) (.refl _)) (.symm (.assoc _ _ _))))

/-- The residual w is shared by the two private steps. No inverse translation of w is assumed. -/
theorem first_private {s q : Proc N} (h : Step true (encode s) q) :
    ∃ (M : Type) (d : Restrictions M N) (z : M) (a w : Proc M) (b : Proc (Option M)) (m : Proc N),
      Plain w ∧ Cong true q (d.wrap (par (pending z a b) w)) ∧ Inert q m ∧
      Inert m (d.wrap (par (encode (par a (rename (plug z) b))) w)) := by
  obtain ⟨_,A,d,x,y,r,u,e,k,pl,_,last⟩ := preparation N _ _ (encode_async s) h
  obtain ⟨_,_,rfl⟩ := reflect_expansions s e
  obtain ⟨_,bd,b,z,a,w,hr,hu,pw,fw,fb,fa⟩ := prefix_origins k pl
  have start := Cong.trans (Cong.symm last) (regroup d y z a w r b u bd hr hu fw fb fa)
  obtain ⟨c,i,j⟩ := (private_pair_at x z a b).2
  refine ⟨A,d,z,a,w,b,d.wrap (par c w),pw,start,.via start ?_ (.refl _),?_⟩
  · rw [← d.fill,← d.fill]
    exact d.frame.privateStep (.left w i)
  · rw [← d.fill,← d.fill]
    exact d.frame.privateStep (.left w j)

#print axioms rebind_private
#print axioms first_private

end K7PL.Proofs.Metatheory.Boudol
