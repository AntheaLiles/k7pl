-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ProcessPaths

/-!
# Negative control for the literal completion contract

Compare van Glabbeek, §4.3, Theorem 1 and the discussion on p. 8, https://arxiv.org/pdf/1802.09182.
This is a local regression witness about Step.via and syntactic equality
in the scoped representation. It is not attributed to the paper.
A final parallel swap can leave an irreducible representative outside
the literal image of encode. The same process is in the image on classes.
-/

namespace K7PL.Proofs.Metatheory.Boudol.Literal

open Proc

variable {N M : Type} {p q : Proc N}

-- A sufficient check for deadlock: every active subject has a single polarity.
-- Guarded continuations are not inspected.
def split {N : Type} : Proc N → (N → Bool) → Prop
  | zero, _ | success, _ => True
  | send x _ _, g => g x = true
  | recv x _, g => g x = false
  | par s t, g => split s g ∧ split t g
  | rep s, g => split s g
  | hide s, g => ∃ b, split s (fun a => Option.elim a b g)

private theorem split_map (p : Proc N) (f : N → M) (g : M → Bool) :
    split (rename f p) g ↔ split p (g ∘ f) := by
  induction p generalizing M with
  | zero | success | send | recv => exact Iff.rfl
  | par _ _ i j => exact and_congr (i f g) (j f g)
  | rep _ i => exact i f g
  | hide _ i =>
    apply exists_congr
    intro b
    have e : (fun a => Option.elim a b g) ∘ Option.map f =
        (fun a => Option.elim a b (g ∘ f)) := by funext a; cases a <;> rfl
    rw [i,e]

private theorem split_congr (h : Cong true p q) (g : N → Bool) : split p g ↔ split q g := by
  induction h with
  | refl | recvCtx => exact Iff.rfl
  | symm _ i => exact (i g).symm
  | trans _ _ i j => exact (i g).trans (j g)
  | sendCtx _ _ e => cases e
  | parCtx _ _ i j => exact and_congr (i g) (j g)
  | hideCtx _ i => exact exists_congr (fun _ => i _)
  | repCtx _ i => exact i g
  | assoc => exact and_assoc.symm
  | comm => exact and_comm
  | unit => exact ⟨And.left,fun t => ⟨t,trivial⟩⟩
  | unfoldRep => exact ⟨fun a => ⟨a,a⟩,And.left⟩
  | hideZero => exact ⟨fun _ => trivial,fun _ => ⟨false,trivial⟩⟩
  | @exchange A t =>
    let extend (b c : Bool) (x : Option (Option A)) :=
      Option.elim x c (fun a => Option.elim a b g)
    have e (b c : Bool) : split (rename swap t) (extend b c) ↔ split t (extend c b) := by
      have eq : extend b c ∘ swap = extend c b := by
        funext x
        rcases x with _ | (_ | a) <;> rfl
      rw [split_map,eq]
    exact ⟨fun ⟨b,c,h⟩ => ⟨c,b,(e c b).mpr h⟩,fun ⟨b,c,h⟩ => ⟨c,b,(e b c).mp h⟩⟩
  | extrude a b =>
    have e (c : Bool) : split (rename some a) (fun v => Option.elim v c g) ↔ split a g :=
      split_map _ _ _
    exact ⟨fun ⟨c,u,v⟩ => ⟨(e c).mp u,c,v⟩,fun ⟨u,c,v⟩ => ⟨c,(e c).mpr u,v⟩⟩

private theorem blocked (h : Step true p q) (g : N → Bool) : ¬ split p g := by
  induction h with
  | sync => exact fun k => Bool.noConfusion (k.1.symm.trans k.2)
  | left _ _ i => exact fun k => i g k.1
  | hideCtx _ i => exact fun ⟨_,k⟩ => i _ k
  | via l _ _ i => exact fun k => i _ ((split_congr l g).mp k)

def out : Proc Unit := send () () zero
def source : Proc Unit := par (send () () out) (recv () zero)

def swapped : Proc Unit :=
  hide (par (recv none (par (send none (some (some ())) zero) zero)) (send (some ()) none zero))

theorem representative : Cong true (encode out) swapped := .hideCtx (.comm _ _)

theorem reachable : MultiStep (Step true) (encode source) swapped := by
  have h : Step false source (par out zero) := .sync () () out zero (by simp)
  obtain ⟨a,b,i,j,k⟩ := three_steps h
  exact .step i (.step j (.step (.via (.refl _) k (.trans (.unit _) representative)) (.refl _)))

/-- The same source step admits the literal endpoint on a chosen path.
The last communication absorbs the congruence before choosing its result. -/
theorem chosen_endpoint : Step false source out ∧
    MultiStep (Step true) (encode source) (encode out) ∧ cls true swapped = translation (cls false out) := by
  have h : Step false source (par out zero) := .sync () () out zero (by simp)
  have s : Step false source out := .via (.refl _) h (.unit _)
  exact ⟨s,operational_completeness s,Quotient.sound (Cong.symm representative)⟩

theorem terminal (t : Proc Unit) : ¬ Step true swapped t :=
  fun h => blocked h (fun _ => true) ⟨false,rfl,rfl⟩

private theorem no_bare (p : Proc N) (x y : N) : encode p ≠ send x y zero := by
  cases p <;> simp [encode]

theorem outside (p : Proc Unit) : encode p ≠ swapped := by
  intro h
  cases p <;> simp only [swapped,encode,reduceCtorEq,Proc.hide.injEq,Proc.par.injEq] at h
  case send => exact h.1
  case hide t =>
    cases t <;> simp only [encode,reduceCtorEq,Proc.par.injEq] at h
    exact no_bare _ _ _ h.2

theorem no_completion (p : Proc Unit) : ¬ MultiStep (Step true) swapped (encode p) := by
  intro h
  generalize e : encode p = t at h
  cases h with
  | refl => exact outside p e
  | step s _ => exact terminal _ s

theorem literal_fails : ¬ (∀ (s t : Proc Unit), MultiStep (Step true) (encode s) t →
    ∃ r, MultiStep (Step false) s r ∧ MultiStep (Step true) t (encode r)) := by
  intro h
  obtain ⟨r,_,k⟩ := h source swapped reachable
  exact no_completion r k

#print axioms chosen_endpoint
#print axioms representative
#print axioms reachable
#print axioms terminal
#print axioms outside
#print axioms literal_fails

end K7PL.Proofs.Metatheory.Boudol.Literal
