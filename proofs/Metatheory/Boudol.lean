-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.MultiStep

/-!
# Boudol's translation, free names and substitutions

R. J. van Glabbeek, On the Validity of Encodings of the Synchronous in
the Asynchronous π-calculus, arXiv:1802.09182v2, §§3, 4.2 and 4.5, Lemmas 1 and 10.
Key: vanGlabbeekValidity2018. https://arxiv.org/pdf/1802.09182v2

The sum-free monadic grammar of §3 uses Option under a binder:
none denotes its variable, some embeds an outer name. Thus alpha variants
are represented identically. Outputs of the translation have continuation
zero. No K7PL time channels, joins or session discipline are assumed.
-/

namespace K7PL.Proofs.Metatheory.Boudol

inductive Proc : Type → Type 1 where
  | success {N} : Proc N
  | zero {N} : Proc N
  | send {N} (x y : N) (p : Proc N) : Proc N
  | recv {N} (x : N) (p : Proc (Option N)) : Proc N
  | par {N} (p q : Proc N) : Proc N
  | hide {N} (p : Proc (Option N)) : Proc N
  | rep {N} (p : Proc N) : Proc N

open Proc

variable {N M K : Type}

def rename {N M : Type} (f : N → M) : Proc N → Proc M
  | success => success
  | zero => zero
  | send x y p => send (f x) (f y) (rename f p)
  | recv x p => recv (f x) (rename (Option.map f) p)
  | par p q => par (rename f p) (rename f q)
  | hide p => hide (rename (Option.map f) p)
  | rep p => rep (rename f p)

def Free {N : Type} (a : N) : Proc N → Prop
  | success => False
  | zero => False
  | send x y p => a = x ∨ a = y ∨ Free a p
  | recv x p => a = x ∨ Free (some a) p
  | par p q => Free a p ∨ Free a q
  | hide p => Free (some a) p
  | rep p => Free a p

def encode {N : Type} : Proc N → Proc N
  | success => success
  | zero => zero
  | send x y p =>
    hide (par (send (some x) none zero)
      (recv none (par (send none (some (some y)) zero)
        (rename (fun z => some (some z)) (encode p)))))
  | recv x p =>
    recv x (hide (par (send (some none) none zero)
      (recv none (rename (Option.map (fun z => some (some z))) (encode p)))))
  | par p q => par (encode p) (encode q)
  | hide p => hide (encode p)
  | rep p => rep (encode p)

private theorem map_inj (f : N → M) (h : Function.Injective f) :
    Function.Injective (Option.map f) := by
  rintro (_ | a) (_ | b) eq
  · rfl
  · cases eq
  · cases eq
  · exact congrArg some (h (Option.some.inj eq))

private theorem free_rename (p : Proc N) (a : N) (f : N → M) (h : Function.Injective f) :
    Free (f a) (rename f p) ↔ Free a p := by
  induction p generalizing M with
  | zero | success => exact Iff.rfl
  | send x y p ih => simp only [rename, Free, h.eq_iff, ih a f h]
  | par p q ih jh => simp only [rename, Free, ih a f h, jh a f h]
  | recv x p ih =>
    simp only [rename, Free, h.eq_iff]
    exact or_congr Iff.rfl (ih (some a) _ (map_inj f h))
  | hide p ih => exact ih (some a) _ (map_inj f h)
  | rep p ih => exact ih a f h

private theorem twice : Function.Injective (fun a : N => some (some a)) :=
  fun _ _ h => Option.some.inj (Option.some.inj h)

/-- Lemma 1, first assertion, pointwise equality of free-name sets. -/
theorem free_iff (p : Proc N) (a : N) : Free a (encode p) ↔ Free a p := by
  induction p with
  | zero | success => exact Iff.rfl
  | send x y p ih =>
    have h := free_rename (encode p) a _ twice
    simp [encode, Free, h, ih]
  | recv x p ih =>
    have h := free_rename (encode p) (some a) _ (map_inj _ twice)
    simp only [encode, Free]
    simp only [Option.some.injEq, reduceCtorEq, false_or]
    exact or_congr Iff.rfl (h.trans (ih (some a)))
  | par p q ih jh => exact or_congr (ih a) (jh a)
  | hide p ih => exact ih (some a)
  | rep p ih => exact ih a

theorem rename_comp (p : Proc N) (f : N → M) (g : M → K) :
    rename g (rename f p) = rename (g ∘ f) p := by
  induction p generalizing M K with
  | zero | success => rfl
  | send x y p ih => simp only [rename, ih, Function.comp_apply]
  | par p q ih jh => simp only [rename, ih, jh]
  | recv x p ih => simp only [rename, ih, Option.map_comp_map, Function.comp_apply]
  | hide p ih => simp only [rename, ih, Option.map_comp_map]
  | rep p ih => exact congrArg rep (ih f g)

/-- Lemma 1 and its renaming consequence, including identification of names. -/
theorem encode_rename (p : Proc N) (f : N → M) :
    encode (rename f p) = rename f (encode p) := by
  induction p generalizing M with
  | zero | success => rfl
  | send x y p ih =>
    simp only [rename, encode, Option.map, ih, rename_comp]
    rfl
  | recv x p ih =>
    simp only [rename, encode, ih, rename_comp, Option.map_comp_map]
    rfl
  | par p q ih jh => simp only [rename, encode, ih, jh]
  | hide p ih => exact congrArg hide (ih _)
  | rep p ih => exact congrArg rep (ih f)

def Immediate {N : Type} : Proc N → Prop
  | success => True
  | par p q => Immediate p ∨ Immediate q
  | hide p => Immediate p
  | rep p => Immediate p
  | _ => False

/-- Lemma 10. No reduction is taken before inspecting the success marker. -/
theorem immediate_iff (p : Proc N) : Immediate (encode p) ↔ Immediate p := by
  induction p with
  | zero | success | recv => exact Iff.rfl
  | send => exact or_self_iff
  | par _ _ ih jh => exact or_congr ih jh
  | hide _ ih | rep _ ih => exact ih

def May (step : Proc N → Proc N → Prop) (p : Proc N) :=
  ∃ q, MultiStep step p q ∧ Immediate q

/-- Theorem 3, final implication under its operational premises. The premises
are parameters, not a proof of Lemmas 3, 11 or Theorem 1 for the concrete rules. -/
theorem may_iff_of_operational (src tgt : Proc N → Proc N → Prop)
    (complete : ∀ {p q}, src p q → MultiStep tgt (encode p) (encode q))
    (sound : ∀ {p q}, MultiStep tgt (encode p) q → ∃ r, MultiStep src p r ∧ MultiStep tgt q (encode r))
    (persist : ∀ {p q}, tgt p q → Immediate p → Immediate q)
    (p : Proc N) : May tgt (encode p) ↔ May src p := by
  constructor
  · rintro ⟨q, path, ok⟩
    obtain ⟨r, left, right⟩ := sound path
    exact ⟨r, left, (immediate_iff r).mp (preservesInvariant Immediate persist right ok)⟩
  · rintro ⟨q, path, ok⟩
    refine ⟨encode q, ?_, (immediate_iff q).mpr ok⟩
    clear ok
    induction path with
    | refl => exact .refl _
    | step step _ ih =>
      have append : ∀ {a b c}, MultiStep tgt a b → MultiStep tgt b c → MultiStep tgt a c := by
        intro a b c ab bc
        induction ab with
        | refl => exact bc
        | step h _ rest => exact .step h (rest bc)
      exact append (complete step) ih

end K7PL.Proofs.Metatheory.Boudol

#print axioms K7PL.Proofs.Metatheory.Boudol.free_iff
#print axioms K7PL.Proofs.Metatheory.Boudol.rename_comp
#print axioms K7PL.Proofs.Metatheory.Boudol.encode_rename
#print axioms K7PL.Proofs.Metatheory.Boudol.immediate_iff
#print axioms K7PL.Proofs.Metatheory.Boudol.may_iff_of_operational
