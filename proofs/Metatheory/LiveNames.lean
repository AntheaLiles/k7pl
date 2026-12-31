-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.OpenComponents

/-!
# Naming precisely the live restrictions

Van Glabbeek, Observation 1, p. 4,
https://trustworthy.systems/publications/full_text/vanGlabbeek_18.pdf#page=4.
A partial assignment separates all allocated names. Every bound name
in a trimmed scope occurs in the body, so the marker cannot survive
when matching an opening of a plain body with no free marker.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M L : Type}

theorem free_image (t : Proc N) (a : N) (g : N → M) (h : Free a t) :
    Free (g a) (rename g t) := by
  induction t generalizing M with
  | zero | success => cases h
  | send x y _ ih =>
    rcases h with rfl | rfl | k
    · exact .inl rfl
    · exact .inr (.inl rfl)
    · exact .inr (.inr (ih a g k))
  | recv x _ ih =>
    rcases h with rfl | k
    · exact .inl rfl
    · exact .inr (ih (some a) (Option.map g) k)
  | hide _ ih => exact ih (some a) (Option.map g) h
  | rep _ ih => exact ih a g h
  | par _ _ i j => exact Or.imp (i a g) (j a g) h

namespace Opening

def reserve (d : Restrictions M N) (i : M) := ∀ n, d.embed n ≠ i

theorem canonical (d : Restrictions M N) (t : Proc M) (pl : Plain t) :
    Opens (some ∘ d.embed) (reserve d) (d.wrap t) (rename some t) := by
  induction d with
  | empty => exact (plain_iff t pl _ _ _).mpr rfl
  | bind d ih =>
    refine ⟨some (d.embed none),reserve d,⟨?_,?_,?_⟩,?_⟩
    · intro i eq a h
      have e := d.embed_injective (h.trans (Option.some.inj eq))
      cases e
    · exact fun _ h a => h (some a)
    · exact fun _ e h => h none (Option.some.inj e).symm
    · have eq : put (some ∘ (Restrictions.bind d).embed) (some (d.embed none)) =
          some ∘ d.embed := by funext a; cases a <;> rfl
      rw [eq]
      exact ih

structure Valid (f : N → Option M) (s : M → Prop) : Prop where
  unique : ∀ a b i, f a = some i → f b = some i → a = b
  outside : ∀ a i, f a = some i → s i → False

private theorem Valid.add {f : N → Option M} {s b : M → Prop} {x : Option M}
    (h : Valid f s) (k : Split s (slot x) b) : Valid (put f x) b := by
  constructor
  · rintro (_ | a) (_ | c) i e l
    · rfl
    · exact False.elim (h.outside c i l (k.left i e.symm))
    · exact False.elim (h.outside a i e (k.left i l.symm))
    · exact congrArg some (h.unique a c i e l)
  · rintro (_ | a) i e z
    · exact k.apart i e.symm z
    · exact h.outside a i e (k.right i z)

/-- Stop after the outer restrictions, leaving any inner openings to their own supply. -/
theorem peel (e : Restrictions L N) (b : Proc L)
    (f : N → Option M) (s : M → Prop) (t : Proc (Option M)) (v : Valid f s)
    (h : Opens f s (e.wrap b) t) :
    ∃ g u, (∀ a, g (e.embed a) = f a) ∧ Valid g u ∧ Opens g u b t := by
  induction e generalizing s with
  | empty => exact ⟨f,s,fun _ => rfl,v,h⟩
  | bind d ih =>
    obtain ⟨x,u,k,l⟩ := h
    obtain ⟨g,w,i,j,r⟩ := ih _ u (v.add k) l
    exact ⟨g,w,fun a => i (some a),j,r⟩

theorem read_scope (e : Restrictions L N) (b : Proc L) (pl : Plain b)
    (f : N → Option M) (s : M → Prop) (t : Proc (Option M)) (v : Valid f s)
    (h : Opens f s (e.wrap b) t) :
    ∃ g : L → Option M, (∀ a, g (e.embed a) = f a) ∧
      (∀ a b i, g a = some i → g b = some i → a = b) ∧ t = rename g b := by
  obtain ⟨g,u,i,j,k⟩ := peel e b f s t v h
  exact ⟨g,i,j.unique,(plain_iff b pl g u _).mp k⟩

theorem live_injection (d : Restrictions M N) (e : Restrictions L N)
    (a : Proc M) (b : Proc L) (pa : Plain a) (pb : Plain b) (used : e.Used b)
    (h : Rigid (d.wrap a) (e.wrap b)) :
    ∃ f : L → M, Function.Injective f ∧ (∀ n, f (e.embed n) = d.embed n) ∧
      Match (rename some a) (rename some (rename f b)) := by
  obtain ⟨t,k,m⟩ := (tracks h).1 _ _ _ (canonical d a pa)
  have valid : Valid (some ∘ d.embed) (reserve d) :=
    ⟨fun _ _ _ x y => d.embed_injective (Option.some.inj (x.trans y.symm)),
      fun n _ x r => r n (Option.some.inj x)⟩
  obtain ⟨g,fix,inj,rfl⟩ := read_scope e b pb _ _ t valid k
  have allocated (i : L) : ∃ j, g i = some j := by
    cases eq : g i with
    | some j => exact ⟨j,rfl⟩
    | none =>
      have live := used i (by
        intro n l
        subst i
        rw [fix] at eq
        cases eq)
      have bad := free_image b i g live
      rw [eq] at bad
      exact False.elim (private_fresh a ((free_congr m.rigid.congr none).mpr bad))
  obtain ⟨f,ef⟩ := Classical.axiomOfChoice allocated
  refine ⟨f,fun i j eq => inj i j _ ((ef i).trans (congrArg some eq)) (ef j),?_,?_⟩
  · exact fun n => Option.some.inj ((ef _).symm.trans (fix n))
  · rw [rename_comp,show some ∘ f = g by exact (funext ef).symm]
    exact m

end Opening

#print axioms free_image
#print axioms Opening.canonical
#print axioms Opening.read_scope
#print axioms Opening.live_injection

end K7PL.Proofs.Metatheory.Boudol
