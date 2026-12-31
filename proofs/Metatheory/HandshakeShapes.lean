-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.PrefixCounts

/-!
# Recognising the two kinds of active receiver

Van Glabbeek, Lemma 7, https://arxiv.org/pdf/1802.09182#page=5.
The Boolean records whether the subject was introduced by an output
translation. The shapes use the local scoped representation. No inverse
of encode or uniqueness of the source continuation is postulated.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M : Type}

def sendBody (y : N) (p : Proc N) : Proc (Option N) :=
  par (send none (some y) zero) (rename some (encode p))

def Shape (aux : Bool) (r : Proc (Option N)) :=
  if aux then ∃ y p, Cong true r (sendBody y p)
  else ∃ b, Cong true r (receiverReply b)

theorem shape_congr {r t : Proc (Option N)} (a : Bool) (h : Cong true r t) :
    Shape a r ↔ Shape a t := by
  cases a <;> simp only [Shape,Bool.false_eq_true,ite_false,ite_true]
  · exact ⟨fun ⟨b,e⟩ => ⟨b,.trans (.symm h) e⟩,fun ⟨b,e⟩ => ⟨b,.trans h e⟩⟩
  · exact ⟨fun ⟨y,p,e⟩ => ⟨y,p,.trans (.symm h) e⟩,fun ⟨y,p,e⟩ => ⟨y,p,.trans h e⟩⟩

theorem map_sendBody (f : N → M) (y : N) (p : Proc N) :
    rename (Option.map f) (sendBody y p) = sendBody (f y) (rename f p) := by
  simp only [sendBody,rename,encode_rename,rename_comp]
  rfl

theorem map_reply (f : N → M) (b : Proc (Option N)) :
    rename (Option.map f) (receiverReply b) = receiverReply (rename (Option.map f) b) := by
  simp only [receiverReply,rename,encode_rename,rename_comp,Option.map_comp_map]
  rfl

theorem shape_map {a : Bool} {r : Proc (Option N)} (h : Shape a r) (f : N → M) :
    Shape a (rename (Option.map f) r) := by
  cases a
  · obtain ⟨b,e⟩ := h
    exact ⟨rename (Option.map f) b,by rw [← map_reply]; exact congr_rename e _⟩
  · obtain ⟨y,p,e⟩ := h
    exact ⟨f y,rename f p,by rw [← map_sendBody]; exact congr_rename e _⟩

theorem shape_map_iff (a : Bool) (r : Proc (Option N)) (f : N → M)
    (inv : M → N) (e : ∀ n, inv (f n) = n) :
    Shape a (rename (Option.map f) r) ↔ Shape a r := by
  refine ⟨fun h => ?_,fun h => shape_map h f⟩
  have eq : Option.map inv ∘ Option.map f = id := by
    funext n
    cases n <;> simp [e]
  have k := shape_map h inv
  rwa [rename_comp,eq,rename_self] at k

/-- Auxiliary names have exactly one active sender message and one waiting input.
The output subject is a source name. Replicated bodies are inactive until expanded. -/
def Balanced (a : N) (t : Proc N) := count .payload a t = 1 ∧ count .input a t = 1

def extend (g : N → Bool) (b : Bool) (a : Option N) := Option.elim a b g

def Clean (g : N → Bool) (t : Proc N) := ∀ a, Free a t → g a = false

private theorem clean_congr {p q : Proc N} (h : Rigid p q) (g : N → Bool) :
    Clean g p ↔ Clean g q :=
  ⟨fun k x e => k x ((free_congr h.congr x).mpr e),
    fun k x e => k x ((free_congr h.congr x).mp e)⟩

private theorem clean_map (p : Proc N) (g : M → Bool) (f : N → M) (i : Function.Injective f) :
    Clean g (rename f p) ↔ Clean (g ∘ f) p := by
  constructor
  · exact fun h x k => h (f x) ((free_rename p x f i).mpr k)
  · intro h b e
    obtain ⟨a,rfl,k⟩ := free_origin _ _ _ e
    exact h a k

def Roles {N : Type} : Proc N → (N → Bool) → Prop
  | zero, _ | success, _ => True
  | rep t, g => Clean g t
  | send x y _, g => g x = false ∧ g y = true
  | recv x r, g => Shape (g x) r ∧ Clean (extend g false) r
  | par p q, g => Roles p g ∧ Roles q g
  | hide t, g => ∃ b, Roles t (extend g b) ∧ (b = true → Balanced none t)

private theorem balanced_map (t : Proc N) (x : N) (f : N → M) (i : Function.Injective f) :
    Balanced (f x) (rename f t) ↔ Balanced x t := by
  simp only [Balanced,count_map _ _ _ _ i]

theorem roles_map (t : Proc N) (g : M → Bool) (f : N → M) (i : Function.Injective f) :
    Roles (rename f t) g ↔ Roles t (g ∘ f) := by
  induction t generalizing M with
  | zero | success | send => exact Iff.rfl
  | rep p => exact clean_map p g f i
  | recv x t =>
    classical
    let inv (b : M) := if h : ∃ a, f a = b then Classical.choose h else x
    have e (a) : inv (f a) = a := by
      unfold inv
      split
      · rename_i h
        exact i (Classical.choose_spec h)
      · rename_i h
        exact False.elim (h ⟨a,rfl⟩)
    have k := clean_map t (extend g false) _ (map_inj _ i)
    have eq : extend g false ∘ Option.map f = extend (g ∘ f) false := by funext a; cases a <;> rfl
    rw [eq] at k
    exact and_congr (shape_map_iff _ _ _ inv e) k
  | par _ _ j k => exact and_congr (j g f i) (k g f i)
  | hide t j =>
    apply exists_congr
    intro b
    have e : extend g b ∘ Option.map f = extend (g ∘ f) b := by funext a; cases a <;> rfl
    have a := j (extend g b) _ (map_inj _ i)
    rw [e] at a
    exact and_congr a (imp_congr_right (fun _ => balanced_map t none _ (map_inj _ i)))

private theorem balance_rigid {s t : Proc N} (h : Rigid s t) (x : N) :
    Balanced x s ↔ Balanced x t := by
  simp only [Balanced,count_rigid h]

theorem roles_rigid {p q : Proc N} (h : Rigid p q) (g : N → Bool) : Roles p g ↔ Roles q g := by
  induction h with
  | refl => exact Iff.rfl
  | repCtx e _ => exact clean_congr e g
  | symm _ i => exact (i g).symm
  | trans _ _ i j => exact (i g).trans (j g)
  | recvCtx _ e _ => exact and_congr (shape_congr _ e.congr) (clean_congr e _)
  | parCtx _ _ i j => exact and_congr (i g) (j g)
  | hideCtx e i =>
    exact exists_congr fun _ => and_congr (i _) (imp_congr_right (fun _ => balance_rigid e _))
  | comm => exact and_comm
  | assoc => exact and_assoc.symm
  | unit => exact ⟨And.left,fun a => ⟨a,trivial⟩⟩
  | hideZero => exact ⟨fun _ => trivial,fun _ => ⟨false,trivial,by simp⟩⟩
  | @exchange A t =>
    have e (b c : Bool) : Roles (rename swap t) (extend (extend g c) b) ↔
        Roles t (extend (extend g b) c) := by
      have eq : extend (extend g c) b ∘ swap = extend (extend g b) c := by
        funext x
        rcases x with _ | (_ | a) <;> rfl
      rw [roles_map _ _ _ swap_inj,eq]
    have l := balanced_map t none swap swap_inj
    have r := balanced_map t (some none) swap swap_inj
    constructor
    · rintro ⟨b,⟨c,k,i⟩,j⟩
      exact ⟨c,⟨b,(e b c).mpr k,fun h => r.mpr (j h)⟩,fun h => l.mpr (i h)⟩
    · rintro ⟨c,⟨b,k,j⟩,i⟩
      exact ⟨b,⟨c,(e b c).mp k,fun h => l.mp (i h)⟩,fun h => r.mp (j h)⟩
  | extrude a b =>
    have e (v : Bool) : Roles (rename some a) (extend g v) ↔ Roles a g :=
      roles_map _ _ _ (fun _ _ h => Option.some.inj h)
    have l : Balanced none (par (rename some a) b) ↔ Balanced none b := by
      simp only [Balanced,count,count_absent _ _ _ (private_fresh a),Nat.zero_add]
    exact ⟨fun ⟨v,⟨i,j⟩,k⟩ => ⟨(e v).mp i,v,j,fun h => l.mp (k h)⟩,
      fun ⟨i,v,j,k⟩ => ⟨v,⟨(e v).mpr i,j⟩,fun h => l.mpr (k h)⟩⟩

theorem roles_encode (s : Proc N) : Roles (encode s) (fun _ => false) := by
  induction s with
  | zero | success => trivial
  | rep => exact fun _ _ => rfl
  | par _ _ i j => exact ⟨i,j⟩
  | recv x b =>
    refine ⟨⟨b,?_⟩,?_⟩
    · simp only [receiverReply,rename,rename_comp,Option.map_comp_map]
      exact .refl _
    · rintro (_ | t) _ <;> rfl
  | @hide A t i =>
    have eq : extend (fun _ => false) false = (fun _ : Option A => false) := by
      funext a
      cases a <;> rfl
    refine ⟨false,?_,by simp⟩
    rw [eq]
    exact i
  | send x y t _ =>
    refine ⟨true,⟨⟨rfl,rfl⟩,⟨?inbox,?clean⟩⟩,?_⟩
    case inbox =>
      refine ⟨some y,rename some t,?_⟩
      simp only [sendBody,encode_rename,rename_comp]
      exact .refl _
    case clean =>
      rintro (_ | (_ | a)) h
      · rfl
      · simp [Free] at h
        obtain ⟨_,e,_⟩ := free_origin _ _ _ h
        cases e
      · rfl
    · intro _
      simp [Balanced,count,occurrence]

#print axioms roles_rigid
#print axioms roles_encode

end K7PL.Proofs.Metatheory.Boudol
