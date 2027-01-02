-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ProcessReduction

/-!
# Self-payload exclusion throughout a translated process

Local invariant for the Boudol clauses in vanGlabbeekValidity2018, §4.2,
https://arxiv.org/pdf/1802.09182v2. It tests the boundary of Definition 5.
The three sorts below track the three successive messages of a handshake.
They impose no restriction on the source, which can send x on x.
Unlike the active occurrences used for Lemma 7, the invariant descends
through guards and replication. It does not type arbitrary target contexts.
-/

namespace K7PL.Proofs.Metatheory.Boudol.Handshake

open Proc

variable {N M : Type} {p q : Proc N}

inductive Role where
  | source | request | reply

def payload : Role → Role
  | .source => .request
  | .request => .reply
  | .reply => .source

def bindRole (g : N → Role) (b : Role) (a : Option N) := Option.elim a b g

def Sorted {N : Type} : Proc N → (N → Role) → Prop
  | zero, _ | success, _ => True
  | send x y t, g => g y = payload (g x) ∧ Sorted t g
  | recv x t, g => Sorted t (bindRole g (payload (g x)))
  | par a b, g => Sorted a g ∧ Sorted b g
  | hide t, g => ∃ b, Sorted t (bindRole g b)
  | rep t, g => Sorted t g

private theorem lift_map (g : M → Role) (b : Role) (f : N → M) :
    bindRole g b ∘ Option.map f = bindRole (g ∘ f) b := by
  funext x
  cases x <;> rfl

/-- No injectivity premise. The communication substitution may identify names. -/
theorem sorted_map (p : Proc N) (g : M → Role) (f : N → M) :
    Sorted (rename f p) g ↔ Sorted p (g ∘ f) := by
  induction p generalizing M with
  | zero | success => exact Iff.rfl
  | send _ _ _ i => exact and_congr Iff.rfl (i g f)
  | recv x t i =>
    have h := i (bindRole g (payload (g (f x)))) (Option.map f)
    rw [lift_map] at h
    exact h
  | par _ _ i j => exact and_congr (i g f) (j g f)
  | hide _ i =>
    apply exists_congr
    intro b
    have h := i (bindRole g b) (Option.map f)
    rw [lift_map] at h
    exact h
  | rep _ i => exact i g f

theorem sorted_encode (s : Proc N) : Sorted (encode s) (fun _ => .source) := by
  induction s with
  | zero | success => trivial
  | par _ _ i j => exact ⟨i,j⟩
  | rep _ i => exact i
  | hide _ i =>
    refine ⟨.source,?_⟩
    have e : ∀ {A : Type}, bindRole (fun _ : A => .source) .source = fun _ => .source := by
      intro A
      funext a
      cases a <;> rfl
    rw [e]
    exact i
  | send x y s i =>
    refine ⟨.request,⟨rfl,trivial⟩,⟨rfl,trivial⟩,?_⟩
    exact (sorted_map _ _ _).mpr i
  | @recv A x s i =>
    refine ⟨.reply,⟨rfl,trivial⟩,?_⟩
    let g := bindRole (bindRole (bindRole (fun _ : A => .source) .request) .reply) .source
    have e : g ∘ Option.map (fun z => some (some z)) = fun _ : Option A => .source := by
      funext a
      cases a <;> rfl
    exact (sorted_map (encode s) g _).mpr (e.symm ▸ i)

theorem sorted_congr (h : Cong true p q) (g : N → Role) : Sorted p g ↔ Sorted q g := by
  induction h with
  | refl => exact Iff.rfl
  | symm _ i => exact (i g).symm
  | trans _ _ i j => exact (i g).trans (j g)
  | sendCtx _ _ e => cases e
  | recvCtx _ _ i => exact i _
  | parCtx _ _ i j => exact and_congr (i g) (j g)
  | hideCtx _ i => exact exists_congr fun _ => i _
  | repCtx _ i => exact i g
  | assoc => exact and_assoc.symm
  | comm => exact and_comm
  | unit => exact ⟨And.left,fun a => ⟨a,trivial⟩⟩
  | unfoldRep => exact ⟨fun a => ⟨a,a⟩,And.left⟩
  | hideZero => exact ⟨fun _ => trivial,fun _ => ⟨.source,trivial⟩⟩
  | exchange t =>
    have e (b c : Role) : Sorted (rename swap t) (bindRole (bindRole g c) b) ↔
        Sorted t (bindRole (bindRole g b) c) := by
      rw [sorted_map]
      have eq : bindRole (bindRole g c) b ∘ swap = bindRole (bindRole g b) c := by
        funext x
        rcases x with _ | (_ | a) <;> rfl
      rw [eq]
    exact ⟨fun ⟨b,c,k⟩ => ⟨c,b,(e b c).mpr k⟩,fun ⟨c,b,k⟩ => ⟨b,c,(e b c).mp k⟩⟩
  | extrude a _ =>
    have e (b : Role) : Sorted (rename some a) (bindRole g b) ↔ Sorted a g :=
      sorted_map a (bindRole g b) some
    exact ⟨fun ⟨b,k,l⟩ => ⟨(e b).mp k,b,l⟩,fun ⟨k,b,l⟩ => ⟨b,(e b).mpr k,l⟩⟩

theorem sorted_step (h : Step true p q) (g : N → Role) : Sorted p g → Sorted q g := by
  induction h with
  | sync x y _ r _ =>
    rintro ⟨⟨eq,h⟩,k⟩
    have e : g ∘ plug y = bindRole g (payload (g x)) := by
      funext a
      cases a
      · exact eq
      · rfl
    refine ⟨h,(sorted_map r g (plug y)).mpr ?_⟩
    rw [e]
    exact k
  | left _ _ i => exact fun h => ⟨i _ h.1,h.2⟩
  | hideCtx _ i => exact fun ⟨b,k⟩ => ⟨b,i _ k⟩
  | via l _ r i => exact fun k => (sorted_congr r g).mp (i g ((sorted_congr l g).mp k))

def DistinctOutputs {N : Type} : Proc N → Prop
  | zero | success => True
  | send x y t => x ≠ y ∧ DistinctOutputs t
  | par a b => DistinctOutputs a ∧ DistinctOutputs b
  | recv _ t | hide t | rep t => DistinctOutputs t

private theorem distinct (p : Proc N) (g : N → Role) (h : Sorted p g) : DistinctOutputs p := by
  induction p with
  | zero | success => trivial
  | send x y _ i =>
    refine ⟨fun eq => ?_,i g h.2⟩
    have bad : g x = payload (g x) := (congrArg g eq).trans h.1
    cases e : g x <;> rw [e] at bad <;> cases bad
  | recv _ _ i | rep _ i => exact i _ h
  | hide _ i => obtain ⟨_,k⟩ := h; exact i _ k
  | par _ _ i j => exact ⟨i _ h.1,j _ h.2⟩

theorem no_self_subterm (s : Proc N) (path : MultiStep (Step true) (encode s) p)
    (last : Cong true p q) : DistinctOutputs q := by
  have h := preservesInvariant (fun t => Sorted t (fun _ => .source))
    (fun step => sorted_step step _) path (sorted_encode s)
  exact distinct q _ ((sorted_congr last _).mp h)

#print axioms sorted_map
#print axioms sorted_encode
#print axioms sorted_congr
#print axioms sorted_step
#print axioms no_self_subterm

end K7PL.Proofs.Metatheory.Boudol.Handshake
