-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ProcessReduction

/-!
# Reflection of expansion of replication

Van Glabbeek, Lemma 6, https://arxiv.org/pdf/1802.09182#page=4.
One expansion is rule (4) from left to right, anywhere in the syntax.
It is not a reduction. Its closure contains neither folding nor any of
the other laws of structural congruence.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

inductive Expand : {N : Type} → Proc N → Proc N → Prop where
  | copy {N : Type} (p : Proc N) : Expand (rep p) (par p (rep p))
  | sendBody {N : Type} (x y : N) {p q : Proc N} : Expand p q → Expand (send x y p) (send x y q)
  | recvBody {N : Type} (x : N) {p q : Proc (Option N)} : Expand p q → Expand (recv x p) (recv x q)
  | left {N : Type} {p q : Proc N} (t : Proc N) : Expand p q → Expand (par p t) (par q t)
  | right {N : Type} {p q : Proc N} (t : Proc N) : Expand p q → Expand (par t p) (par t q)
  | under {N : Type} {p q : Proc (Option N)} : Expand p q → Expand (hide p) (hide q)
  | body {N : Type} {p q : Proc N} : Expand p q → Expand (rep p) (rep q)

variable {N M : Type} {p q : Proc N}

theorem expand_congr (h : Expand p q) : Cong false p q := by
  induction h with
  | copy => exact .unfoldRep _
  | sendBody _ _ _ i => exact .sendCtx _ _ rfl i
  | recvBody _ _ i => exact .recvCtx _ i
  | under _ i => exact .hideCtx i
  | body _ i => exact .repCtx i
  | left _ _ i => exact .parCtx i (.refl _)
  | right _ _ i => exact .parCtx (.refl _) i

theorem unmap_expansion (p : Proc N) (f : N → M) {t : Proc M} (h : Expand (rename f p) t) :
    ∃ q, Expand p q ∧ rename f q = t := by
  induction p generalizing M with
  | zero | success => cases h
  | send x y _ ih =>
    cases h with
    | sendBody _ _ s =>
      obtain ⟨q,e,rfl⟩ := ih _ s
      exact ⟨_,.sendBody _ _ e,rfl⟩
  | recv x _ ih =>
    cases h with
    | recvBody _ s =>
      obtain ⟨q,e,rfl⟩ := ih _ s
      exact ⟨_,.recvBody _ e,rfl⟩
  | par _ _ i j =>
    cases h with
    | left _ s =>
      obtain ⟨q,e,rfl⟩ := i _ s
      exact ⟨_,.left _ e,rfl⟩
    | right _ s =>
      obtain ⟨q,e,rfl⟩ := j _ s
      exact ⟨_,.right _ e,rfl⟩
  | rep _ ih =>
    cases h with
    | copy => exact ⟨_,.copy _,rfl⟩
    | body s =>
      obtain ⟨q,e,rfl⟩ := ih _ s
      exact ⟨_,.body e,rfl⟩
  | hide _ ih =>
    cases h with
    | under s =>
      obtain ⟨q,e,rfl⟩ := ih _ s
      exact ⟨_,.under e,rfl⟩

private theorem no_message {x y : N} (h : Expand (send x y zero) q) : False := by
  cases h with
  | sendBody _ _ s => cases s

theorem reflect_expansion (p : Proc N) (h : Expand (encode p) q) :
    ∃ r, Expand p r ∧ encode r = q := by
  induction p with
  | zero | success => cases h
  | send x y p ih =>
    cases h with
    | under a =>
      cases a with
      | left _ s => exact False.elim (no_message s)
      | right _ s =>
        cases s with
        | recvBody _ b =>
          cases b with
          | left _ e => exact False.elim (no_message e)
          | right _ e =>
            obtain ⟨t,step,rfl⟩ := unmap_expansion (encode p) _ e
            obtain ⟨r,k,rfl⟩ := ih step
            exact ⟨_,.sendBody _ _ k,rfl⟩
  | recv x p ih =>
    cases h with
    | recvBody _ a =>
      cases a with
      | under b =>
        cases b with
        | left _ s => exact False.elim (no_message s)
        | right _ s =>
          cases s with
          | recvBody _ e =>
            obtain ⟨t,step,rfl⟩ := unmap_expansion (encode p) _ e
            obtain ⟨r,k,rfl⟩ := ih step
            exact ⟨_,.recvBody _ k,rfl⟩
  | par _ _ i j =>
    cases h with
    | left _ s =>
      obtain ⟨r,k,rfl⟩ := i s
      exact ⟨_,.left _ k,rfl⟩
    | right _ s =>
      obtain ⟨r,k,rfl⟩ := j s
      exact ⟨_,.right _ k,rfl⟩
  | hide _ ih =>
    cases h with
    | under s =>
      obtain ⟨r,k,rfl⟩ := ih s
      exact ⟨_,.under k,rfl⟩
  | rep _ ih =>
    cases h with
    | copy => exact ⟨_,.copy _,rfl⟩
    | body s =>
      obtain ⟨r,k,rfl⟩ := ih s
      exact ⟨_,.body k,rfl⟩

theorem reflect_expansions (p : Proc N) (h : MultiStep Expand (encode p) q) :
    ∃ r, MultiStep Expand p r ∧ encode r = q := by
  generalize eq : encode p = t at h
  induction h generalizing p with
  | refl => exact ⟨_,.refl _,eq⟩
  | step s _ ih =>
    subst_vars
    obtain ⟨r,k,e⟩ := reflect_expansion p s
    obtain ⟨u,l,b⟩ := ih r e
    exact ⟨u,.step k l,b⟩

-- Inserting a parallel zero is a congruence, not a replication expansion.
example : Cong true (encode (zero : Proc Empty)) (par zero zero) ∧
    ¬ ∃ r : Proc Empty, MultiStep Expand zero r ∧ encode r = par zero zero := by
  refine ⟨.symm (.unit _),?_⟩
  rintro ⟨r,h,e⟩
  cases h with
  | refl => cases e
  | step s _ => cases s

#print axioms unmap_expansion
#print axioms reflect_expansion
#print axioms reflect_expansions

end K7PL.Proofs.Metatheory.Boudol
