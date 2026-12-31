-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.MultiStep

/-!
# Inert moves and target paths

R. J. van Glabbeek, On the Validity of Encodings of the Synchronous in
the Asynchronous π-calculus, §§4.3–4.4, arXiv:1802.09182v2,
key vanGlabbeekValidity2018. Corollaries 1–3 and Theorems 1–2.

Transcription of the relational arguments on structural-congruence classes.
Equality here is equality of classes. Neither the quotient construction nor
the process-specific premises (Observations 3–4 with Lemmas 8–9) are supplied.
In particular, this is not an instance on raw Boudol.Proc or a K7PL encoding.
-/

namespace K7PL.Proofs.Metatheory.InertPaths

universe u v
variable {S : Type u} {T : Type v}
variable {src : S → S → Prop} {step inert : T → T → Prop} {enc : S → T}

/-- Lemma 9 on classes. The competing move can consume the inert move itself. -/
def Commutes (step inert : T → T → Prop) : Prop :=
  ∀ {p q r}, inert p q → step p r → r ≠ q → ∃ t, step q t ∧ inert r t

/-- Lemma 8 with Observation 4, for a single step out of an encoding. -/
def First (src : S → S → Prop) (step inert : T → T → Prop) (enc : S → T) : Prop :=
  ∀ {s t}, step (enc s) t → ∃ r, src s r ∧ MultiStep inert t (enc r)

/-- At most n actual reductions. Unused budget allows cancellation. -/
inductive Within (step : T → T → Prop) : Nat → T → T → Prop where
  | stop {n p} : Within step n p p
  | more {n p q r} : step p q → Within step n q r → Within step (n+1) p r

private theorem widen {n p q} (h : Within step n p q) : Within step (n+1) p q := by
  induction h with
  | stop => exact .stop
  | more move _ ih => exact .more move ih

/-- Corollary 1. Commuting one move past a finite path never lengthens it. -/
theorem one (diamond : Commutes step inert) {n p q r}
    (i : inert p q) (path : Within step n p r) :
    Within step n q r ∨ ∃ t, Within step n q t ∧ inert r t := by
  induction path generalizing q with
  | stop => exact .inr ⟨_, .stop, i⟩
  | @more n a b c move rest ih =>
    by_cases same : b = q
    · subst q
      exact .inl (widen rest)
    obtain ⟨d, left, right⟩ := diamond i move same
    rcases ih right with path | ⟨t, path, last⟩
    · exact .inl (.more left path)
    · exact .inr ⟨t, .more left path, last⟩

/-- Corollary 2. The same bound works across any finite inert chain. -/
theorem many (diamond : Commutes step inert) {n p q r}
    (chain : MultiStep inert p q) (path : Within step n p r) :
    ∃ t, Within step n q t ∧ MultiStep inert r t := by
  induction chain generalizing r with
  | refl => exact ⟨_, path, .refl _⟩
  | step move _ ih =>
    rcases one diamond move path with path | ⟨t, path, last⟩
    · exact ih path
    · obtain ⟨z, next, rest⟩ := ih path
      exact ⟨z, next, .step last rest⟩

private theorem prepend {a b c} (sub : ∀ {x y}, inert x y → step x y)
    (chain : MultiStep inert a b) (tail : MultiStep step b c) : MultiStep step a c := by
  induction chain with
  | refl => exact tail
  | step move _ ih => exact .step (sub move) (ih tail)

private theorem bounded
    (diamond : Commutes step inert) (first : First src step inert enc)
    {n s t} (path : Within step n (enc s) t) :
    ∃ r, MultiStep src s r ∧ MultiStep inert t (enc r) := by
  induction n generalizing s t with
  | zero =>
    cases path
    exact ⟨s, .refl _, .refl _⟩
  | succ n ih =>
    cases path with
    | stop => exact ⟨s, .refl _, .refl _⟩
    | more move rest =>
      obtain ⟨a, source, chain⟩ := first move
      obtain ⟨b, shorter, residual⟩ := many diamond chain rest
      obtain ⟨r, p, q⟩ := ih shorter
      exact ⟨r, .step source p, prepend (fun h => h) residual q⟩

/-- Retain the inert chain in the induction of Theorem 1 before
using Observation 3. This intermediate formulation is local. -/
theorem private_tail
    (diamond : Commutes step inert) (first : First src step inert enc)
    {s t} (path : MultiStep step (enc s) t) :
    ∃ r, MultiStep src s r ∧ MultiStep inert t (enc r) := by
  have length : ∀ {x y}, MultiStep step x y → ∃ n, Within step n x y := by
    intro x y h
    induction h with
    | refl => exact ⟨0, .stop⟩
    | step move _ ih =>
      obtain ⟨n, rest⟩ := ih
      exact ⟨n+1, .more move rest⟩
  obtain ⟨_, short⟩ := length path
  exact bounded diamond first short

/-- Theorem 1, relational part, conditional on Observation 3, First and Commutes. -/
theorem soundness (sub : ∀ {x y}, inert x y → step x y)
    (diamond : Commutes step inert) (first : First src step inert enc)
    {s t} (path : MultiStep step (enc s) t) :
    ∃ r, MultiStep src s r ∧ MultiStep step t (enc r) := by
  obtain ⟨r,h,k⟩ := private_tail diamond first path
  exact ⟨r,h,prepend sub k (.refl _)⟩

def Infinite (step : T → T → Prop) (x : T) : Prop :=
  ∃ path : Nat → T, path 0 = x ∧ ∀ n, step (path n) (path (n+1))

private theorem tail {x} (h : Infinite step x) : ∃ y, step x y ∧ Infinite step y := by
  obtain ⟨f, rfl, next⟩ := h
  exact ⟨_, next 0, fun n => f (n+1), rfl, fun n => next (n+1)⟩

private theorem unfoldPath {P : T → Prop} {x} (start : P x)
    (next : ∀ a, P a → ∃ b, step a b ∧ P b) : Infinite step x := by
  let advance (a : Subtype P) : Subtype P :=
    ⟨(next a.val a.property).choose, (next a.val a.property).choose_spec.2⟩
  let f : Nat → Subtype P := Nat.rec ⟨x, start⟩ (fun _ a => advance a)
  refine ⟨fun n => (f n).val, rfl, ?_⟩
  intro n
  exact (next (f n).val (f n).property).choose_spec.1

/-- Corollary 3. An infinite path survives a single inert move. -/
theorem infinite_after (diamond : Commutes step inert) {p q}
    (i : inert p q) (run : Infinite step p) : Infinite step q := by
  let P := fun t => Infinite step t ∨ ∃ a, Infinite step a ∧ inert a t
  apply unfoldPath (P := P) (x := q) (.inr ⟨p, run, i⟩)
  intro x hx
  rcases hx with direct | ⟨a, live, pending⟩
  · obtain ⟨b, move, rest⟩ := tail direct
    exact ⟨b, move, .inl rest⟩
  obtain ⟨b, move, rest⟩ := tail live
  by_cases same : b = x
  · subst b
    obtain ⟨c, next, more⟩ := tail rest
    exact ⟨c, next, .inl more⟩
  obtain ⟨c, next, last⟩ := diamond pending move same
  exact ⟨c, next, .inr ⟨b, rest, last⟩⟩

/-- Theorem 2, relational part. No finite branching or fairness premise. -/
theorem reflects (diamond : Commutes step inert) (first : First src step inert enc)
    {s} (run : Infinite step (enc s)) : Infinite src s := by
  apply unfoldPath (P := fun x => Infinite step (enc x)) run
  intro a live
  obtain ⟨b, move, rest⟩ := tail live
  obtain ⟨c, source, chain⟩ := first move
  exact ⟨c, source, preservesInvariant (Infinite step) (infinite_after diamond) chain rest⟩

#print axioms one
#print axioms many
#print axioms soundness
#print axioms infinite_after
#print axioms reflects

end K7PL.Proofs.Metatheory.InertPaths
