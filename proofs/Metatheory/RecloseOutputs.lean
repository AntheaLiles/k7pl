-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.OutputLayout

/-!
# Recovering the translation of the residual in Lemma 7

Van Glabbeek, Lemma 7, pp. 4–5,
https://trustworthy.systems/publications/full_text/vanGlabbeek_18.pdf#page=5.
Reclose each auxiliary binder while preserving an arbitrary neighbour
that does not use any of the allocated names. The same outer restrictions
are kept on both sides, including binders that have become vacuous.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc Opening

variable {N M L : Type} {s : M → Prop} {f : L → M} {p : Proc L} {t : Proc M}

theorem Apart.off (h : Apart f s) {z : M} (a : s z) : ∀ i, f i ≠ z :=
  fun i e => h i (e.symm ▸ a)

private theorem close_offer (d : Restrictions M N) (x y : L) (a : Proc L) (z : M)
    (bound : reserve d z) (off : ∀ i, f i ≠ z) (w : Proc M) (hw : ¬ Free z w) :
    Cong true (d.wrap (Proc.par (exposed f x y a z) w))
      (d.wrap (Proc.par (rename f (encode (send x y a))) w)) := by
  let body := rename (Option.map f) (offer x y a)
  have fresh : ¬ Free (some z) (Proc.par (rename some w) body) := by
    rintro (l | r)
    · exact hw ((free_rename w z some (fun _ _ h => Option.some.inj h)).mp l)
    · exact avoid_lift f z off _ r
  have eq := rebind_private d z bound _ fresh
  change Cong true (d.wrap (Proc.par (rename (plug z) (rename some w))
    (rename (plug z) (rename (Option.map f) (offer x y a))))) _ at eq
  rw [rename_comp,show plug z ∘ some = id by rfl,rename_self,expose_offer] at eq
  rw [encode_offer]
  exact .trans (d.congr (.comm _ _)) (.trans eq
    (d.congr (.trans (.extrude w body) (.comm _ _))))

theorem Layout.reclose (h : Layout f s p t) (d : Restrictions M N)
    (apart : Apart f s) (bound : ∀ z, s z → reserve d z) (w : Proc M)
    (avoid : ∀ z, s z → ¬ Free z w) :
    Cong true (d.wrap (Proc.par t w)) (d.wrap (Proc.par (rename f (encode p)) w)) := by
  induction h generalizing w with
  | zero | success | rep => exact .refl _
  | input x b =>
    rw [encode_reply]
    exact .refl _
  | output x y p z a => exact close_offer d x y p z (bound z a) (apart.off a) w (avoid z a)
  | @par s l r p q t u k a b i j =>
    have left := i (fun n v => apart n (k.left _ v)) (fun z v => bound z (k.left z v))
      (Proc.par u w) (by
        intro z v g
        exact g.elim (b.avoid z (apart.off (k.left z v)) (k.apart z v)) (avoid z (k.left z v)))
    have right := j (fun n v => apart n (k.right _ v)) (fun z v => bound z (k.right z v))
      (Proc.par (rename f (encode p)) w) (by
        intro z v g
        exact g.elim (avoid_map f z (apart.off (k.right z v)) _) (avoid z (k.right z v)))
    refine .trans (d.congr (.symm (.assoc _ _ _))) (.trans left
      (.trans (d.congr ?_) (.trans right (d.congr ?_))))
    · exact .trans (.assoc _ _ _) (.trans (.parCtx (.comm _ _) (.refl _)) (.symm (.assoc _ _ _)))
    · exact .trans (.assoc _ _ _) (.parCtx (.comm _ _) (.refl _))

/-- The neighbour may be a pending handshake over the source interface. -/
theorem Layout.restore (h : Layout f s p t) (d : Restrictions M N) (e : Restrictions L N)
    (inj : Function.Injective f) (fix : ∀ n, f (e.embed n) = d.embed n)
    (apart : Apart f s) (w : Proc L) :
    Cong true (d.wrap (Proc.par (rename f w) t)) (e.wrap (Proc.par w (encode p))) := by
  have bound (z : M) (k : s z) : reserve d z := by
    intro n eq
    exact apart.off k _ ((fix n).trans eq)
  have l := h.reclose d apart bound (rename f w) (fun z k => avoid_map f z (apart.off k) w)
  exact .trans (d.congr (.comm _ _)) (.trans l
    (.trans (d.congr (.comm _ _)) (d.transport e f inj fix (Proc.par w (encode p)))))

#print axioms Layout.reclose
#print axioms Layout.restore

end K7PL.Proofs.Metatheory.Boudol
