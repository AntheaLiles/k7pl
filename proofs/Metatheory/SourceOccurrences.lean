-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.RecloseOutputs

/-!
# Recovering the two source occurrences in Lemma 7

Van Glabbeek, Lemma 7, pp. 4–5,
https://trustworthy.systems/publications/full_text/vanGlabbeek_18.pdf#page=5.
An output selects its own private wait. A competing input on the
original subject cannot be that wait. Keep positions even when
several source prefixes are syntactically identical.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc Opening

variable {N M : Type} {s : M → Prop} {f : N → M}
variable {p : Proc N} {t u : Proc M} {x z : M} {r : Proc (Option M)}

private theorem from_right (p : Proc N) {q a b : Proc N} (k : Cong false q (par a b)) :
    Cong false (par p q) (par a (par p b)) :=
  .trans (.parCtx (.refl _) k)
    (.trans (.assoc _ _ _) (.trans (.parCtx (.comm _ _) (.refl _)) (.symm (.assoc _ _ _))))

private theorem from_left (p : Proc N) {q a b : Proc N} (k : Cong false q (par a b)) :
    Cong false (par q p) (par a (par b p)) :=
  .trans (.parCtx k (.refl _)) (.symm (.assoc _ _ _))

theorem select_output (l : Layout f s p t) (apart : Apart f s) (k : Pick (send x z zero) t u) :
    s z ∧ ∃ (i y : N) (a v : Proc N) (w : Proc M),
      f i = x ∧ Cong false p (par (send i y a) v) ∧
      Pick (recv z (rename (Option.map f) (sendBody y a))) u w ∧
      Layout f s v w ∧ ¬ Free z w := by
  induction l generalizing u with
  | zero | success | rep | input => cases k
  | @output s i y a b h =>
    cases k with
    | right _ j => cases j
    | left _ j =>
      cases j
      refine ⟨h,i,y,a,par zero zero,_,rfl,?_,.right _ (.input _ _),?_,?_⟩
      · exact .trans (.symm (.unit _)) (.parCtx (.refl _) (.symm (.unit _)))
      · exact .par (l := fun _ => False) (r := fun _ => False)
          ⟨fun _ h => h.elim,fun _ h => h.elim,fun _ h => h.elim⟩ .zero .zero
      · exact fun g => g.elim id id
  | par split a b i j =>
    cases k with
    | left _ k =>
      obtain ⟨h,c,y,v,p',w,e,d,m,r,fresh⟩ := i (fun n g => apart n (split.left _ g)) k
      have off := apart.off (split.left _ h)
      exact ⟨split.left _ h,c,y,v,_,_,e,from_left _ d,.left _ m,.par split r b,
        fun g => g.elim fresh (b.avoid z off (split.apart z h))⟩
    | right _ k =>
      obtain ⟨h,c,y,v,p',w,e,d,m,r,fresh⟩ := j (fun n g => apart n (split.right _ g)) k
      have off := apart.off (split.right _ h)
      exact ⟨split.right _ h,c,y,v,_,_,e,from_right _ d,.right _ m,.par split a r,
        fun g => g.elim (a.avoid z off (split.flip.apart z h)) fresh⟩

theorem select_input (l : Layout f s p t) (inj : Function.Injective f) (apart : Apart f s)
    (i : N) (k : Pick (recv (f i) r) t u) :
    ∃ (b : Proc (Option N)) (v : Proc N), r = rename (Option.map f) (receiverReply b) ∧
      Cong false p (par (recv i b) v) ∧ Layout f s v u := by
  induction l generalizing u with
  | zero | success | rep => cases k
  | input c b =>
    generalize eq : f i = y at k
    cases k
    have e := inj eq
    subst c
    exact ⟨b,zero,rfl,.symm (.unit _),.zero⟩
  | output x y a z h =>
    cases k with
    | left _ j => cases j
    | right _ j =>
      generalize eq : f i = c at j
      cases j
      exact False.elim (apart i (eq.symm ▸ h))
  | par split a b l r =>
    cases k with
    | left _ k =>
      obtain ⟨t,v,e,d,w⟩ := l (fun n g => apart n (split.left _ g)) k
      exact ⟨t,_,e,from_left _ d,.par split w b⟩
    | right _ k =>
      obtain ⟨t,v,e,d,w⟩ := r (fun n g => apart n (split.right _ g)) k
      exact ⟨t,_,e,from_right _ d,.par split a w⟩

theorem select_source_pair (l : Layout f s p t) (inj : Function.Injective f) (apart : Apart f s)
    (k : Select x z r t u) :
    s z ∧ ∃ (i y : N) (a : Proc N) (b : Proc (Option N)) (v : Proc N) (w : Proc M),
      f i = x ∧ Cong false p (par (par (send i y a) (recv i b)) v) ∧
      r = rename (Option.map f) (receiverReply b) ∧
      Pick (recv z (rename (Option.map f) (sendBody y a))) u w ∧
      Layout f s v w ∧ ¬ Free z w := by
  obtain ⟨_,out,other⟩ := k
  obtain ⟨h,i,y,a,m,_,rfl,d,wait,rest,fresh⟩ := select_output l apart out
  have ne := apart.off h i
  obtain ⟨w,recvPick,waitPick⟩ := wait.move other (by
    intro e
    exact ne (Proc.recv.inj e).1.symm)
  obtain ⟨b,v,eq,e,layout⟩ := select_input rest inj apart i recvPick
  have clean : ¬ Free z w :=
    fun g => fresh ((free_congr recvPick.expose z).mpr (.inr g))
  exact ⟨h,i,y,a,b,v,w,rfl,.trans d (.trans (.parCtx (.refl _) e) (.assoc _ _ _)),
    eq,waitPick,layout,clean⟩

#print axioms select_output
#print axioms select_input
#print axioms select_source_pair

end K7PL.Proofs.Metatheory.Boudol
