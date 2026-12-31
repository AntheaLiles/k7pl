-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.PlainResidual

/-!
# Removing vacuous restrictions before a communication

Van Glabbeek, Lemma 4, pp. 3–4, https://arxiv.org/pdf/1802.09182#page=3.
A locally bound index is outside the image of the surrounding scope.
Trimming produces a single injection that works for the whole redex
and any derivative using only retained names. No default element of the
outer scope is needed, even for a closed process.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M L : Type}

private theorem under_map {p : Proc (Option N)} {f : M → N}
    (h : ∀ a, Free (some a) p → ∃ b, f b = a) :
    ∀ a, Free a p → ∃ b, Option.map f b = a := by
  rintro (_ | a) hp
  · exact ⟨none,rfl⟩
  obtain ⟨b,rfl⟩ := h a hp
  exact ⟨some b,rfl⟩

theorem factor_names (p : Proc N) (f : M → N) (h : ∀ a, Free a p → ∃ b, f b = a) :
    ∃ q, rename f q = p := by
  induction p generalizing M with
  | zero => exact ⟨zero,rfl⟩
  | success => exact ⟨success,rfl⟩
  | send x y p ih =>
    obtain ⟨u,rfl⟩ := h x (.inl rfl)
    obtain ⟨v,rfl⟩ := h y (.inr (.inl rfl))
    obtain ⟨q,rfl⟩ := ih f (fun a ha => h a (.inr (.inr ha)))
    exact ⟨send u v q,rfl⟩
  | recv x p ih =>
    obtain ⟨u,rfl⟩ := h x (.inl rfl)
    obtain ⟨q,rfl⟩ := ih (Option.map f) (under_map (fun a ha => h a (.inr ha)))
    exact ⟨recv u q,rfl⟩
  | par p q i j =>
    obtain ⟨s,rfl⟩ := i f (fun a ha => h a (.inl ha))
    obtain ⟨t,rfl⟩ := j f (fun a ha => h a (.inr ha))
    exact ⟨par s t,rfl⟩
  | hide p ih =>
    obtain ⟨q,rfl⟩ := ih (Option.map f) (under_map h)
    exact ⟨hide q,rfl⟩
  | rep p ih =>
    obtain ⟨q,rfl⟩ := ih f h
    exact ⟨rep q,rfl⟩

namespace Restrictions

def Used (d : Restrictions M N) (t : Proc M) :=
  ∀ a, (∀ b, d.embed b ≠ a) → Free a t

def inner (d : Restrictions M N) : Restrictions (Option M) N := d.append (.bind .empty)

theorem inner_wrap (d : Restrictions M N) (t : Proc (Option M)) :
    d.inner.wrap t = d.wrap (hide t) := d.append_wrap _ _

theorem inner_embed (d : Restrictions M N) (b : N) : d.inner.embed b = some (d.embed b) := by
  induction d with
  | empty => rfl
  | bind _ ih => exact ih (some b)

private theorem from_inside (d : Restrictions M N)
    (P : ∀ {A : Type}, Restrictions A N → Prop) (base : P .empty)
    (add : ∀ {A : Type} (e : Restrictions A N), P e → P e.inner) : P d := by
  induction d with
  | empty => exact base
  | bind e ih =>
    exact ih (fun {_} k => P (.bind k)) (add .empty base) (fun k s => add (.bind k) s)

private def Trimmable (d : Restrictions M N) :=
  ∀ t : Proc M, ∃ (L : Type) (e : Restrictions L N) (f : L → M) (u : Proc L),
    Function.Injective f ∧ rename f u = t ∧ e.Used u ∧
    ∀ v, Rigid (d.wrap (rename f v)) (e.wrap v)

private theorem add_inner (d : Restrictions M N) (ih : Trimmable d) : Trimmable d.inner := by
  intro t
  by_cases used : Free none t
  · obtain ⟨A,e,f,v,hf,hv,live,uniform⟩ := ih (hide t)
    cases v <;> simp only [rename,Proc.hide.injEq,reduceCtorEq] at hv
    case hide u =>
      subst t
      refine ⟨Option A,e.inner,Option.map f,u,map_inj _ hf,rfl,?_,?_⟩
      · rintro (_ | a) outside
        · exact (free_rename u none _ (map_inj _ hf)).mp used
        · apply live a
          intro b eq
          apply outside b
          rw [inner_embed,eq]
      · intro w
        rw [inner_wrap,inner_wrap]
        exact uniform (hide w)
  · obtain ⟨v,rfl⟩ := factor_names t some (by
      rintro (_ | a) ha
      · exact False.elim (used ha)
      · exact ⟨a,rfl⟩)
    obtain ⟨A,e,f,u,hf,hu,live,uniform⟩ := ih v
    refine ⟨A,e,some ∘ f,u,fun _ _ h => hf (Option.some.inj h),?_,live,?_⟩
    · rw [← rename_comp,hu]
    · intro w
      rw [inner_wrap,← rename_comp]
      exact .trans (Rigid.scope d (Rigid.discard _)) (uniform w)

theorem rigid_trim (d : Restrictions M N) (t : Proc M) :
    ∃ (L : Type) (e : Restrictions L N) (f : L → M) (u : Proc L),
      Function.Injective f ∧ rename f u = t ∧ e.Used u ∧
      ∀ v, Rigid (d.wrap (rename f v)) (e.wrap v) := by
  have base : Trimmable (empty : Restrictions N N) := by
    intro p
    refine ⟨N,.empty,id,p,fun _ _ h => h,rename_self _,?_,?_⟩
    · exact fun a h => False.elim (h a rfl)
    · intro v
      rw [rename_self]
      exact .refl _
  exact from_inside d (fun {_} k => Trimmable k) base (fun k h => add_inner k h) t

theorem trim (d : Restrictions M N) (t : Proc M) :
    ∃ (L : Type) (e : Restrictions L N) (f : L → M) (u : Proc L),
      Function.Injective f ∧ rename f u = t ∧ e.Used u ∧
      ∀ v, Cong true (d.wrap (rename f v)) (e.wrap v) := by
  obtain ⟨A,e,f,u,hf,eq,live,k⟩ := d.rigid_trim t
  exact ⟨A,e,f,u,hf,eq,live,fun v => (k v).congr⟩

end Restrictions

#print axioms factor_names
#print axioms Restrictions.trim

end K7PL.Proofs.Metatheory.Boudol
