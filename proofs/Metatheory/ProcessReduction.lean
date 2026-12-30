-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.Boudol

/-!
# Structural laws and persistence of success

Van Glabbeek, arXiv:1802.09182v2 (vanGlabbeekValidity2018),
Definitions 3 and 4, Lemmas 2 and 3, §4.5, observation before Lemma 10 and Lemma 11.
https://arxiv.org/pdf/1802.09182v2

The same spelling of a bound variable is immaterial (laws 8 and 9).
Extrusion uses a weakening, so the moved component cannot mention
the binder. The reduction induction below tracks the untouched
parallel component directly, instead of first using the decomposition
lemma. It works in the ambient synchronous syntax. The asynchronous
instance restricts both the structural laws and communication.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N M : Type}

/-- Asynchronous subgrammar of §3. Only an inert continuation follows output. -/
def Async {N : Type} : Proc N → Prop
  | zero | success => True
  | send _ _ p => p = zero
  | recv _ p | hide p | rep p => Async p
  | par p q => Async p ∧ Async q

private theorem async_rename (p : Proc N) (f : N → M) : Async p → Async (rename f p) := by
  induction p generalizing M with
  | zero | success => exact id
  | send x y p =>
    intro h
    change p = zero at h
    cases h
    rfl
  | par _ _ i j => exact fun h => ⟨i f h.1, j f h.2⟩
  | recv _ _ i | hide _ i => exact i (Option.map f)
  | rep _ i => exact i f

theorem encode_async (p : Proc N) : Async (encode p) := by
  induction p with
  | zero | success => exact True.intro
  | send x y p ih => exact ⟨rfl, rfl, async_rename (encode p) (fun z => some (some z)) ih⟩
  | recv x p ih => exact ⟨rfl, async_rename (encode p) (Option.map (fun z => some (some z))) ih⟩
  | par _ _ i j => exact ⟨i, j⟩
  | hide _ i | rep _ i => exact i

def swap : Option (Option N) → Option (Option N)
  | none => some none
  | some none => none
  | some (some a) => some (some a)

def plug (a : N) : Option N → N
  | none => a
  | some b => b

-- With async = true only bare outputs can communicate, and the
-- output continuation is not a context of the target grammar.
inductive Cong (async : Bool) : {N : Type} → Proc N → Proc N → Prop where
  | refl {N : Type} (p : Proc N) : Cong async p p
  | symm {N : Type} {p q : Proc N} : Cong async p q → Cong async q p
  | trans {N : Type} {p q r : Proc N} : Cong async p q → Cong async q r → Cong async p r
  | sendCtx {N : Type} (x y : N) {p q : Proc N} : async = false → Cong async p q →
      Cong async (send x y p) (send x y q)
  | recvCtx {N : Type} (x : N) {p q : Proc (Option N)} : Cong async p q → Cong async (recv x p) (recv x q)
  | parCtx {N : Type} {p q r s : Proc N} : Cong async p q → Cong async r s →
      Cong async (par p r) (par q s)
  | hideCtx {N : Type} {p q : Proc (Option N)} : Cong async p q → Cong async (hide p) (hide q)
  | repCtx {N : Type} {p q : Proc N} : Cong async p q → Cong async (rep p) (rep q)
  | assoc {N : Type} (p q r : Proc N) : Cong async (par p (par q r)) (par (par p q) r)
  | comm {N : Type} (p q : Proc N) : Cong async (par p q) (par q p)
  | unit {N : Type} (p : Proc N) : Cong async (par p zero) p
  | unfoldRep {N : Type} (p : Proc N) : Cong async (rep p) (par p (rep p))
  | hideZero {N : Type} : Cong async (N := N) (hide zero) zero
  | exchange {N : Type} (p : Proc (Option (Option N))) :
      Cong async (hide (hide p)) (hide (hide (rename swap p)))
  | extrude {N : Type} (p : Proc N) (q : Proc (Option N)) :
      Cong async (hide (par (rename some p) q)) (par p (hide q))

inductive Step (async : Bool) : {N : Type} → Proc N → Proc N → Prop where
  | sync {N : Type} (x y : N) (p : Proc N) (q : Proc (Option N)) :
      (async = true → p = zero) →
      Step async (par (send x y p) (recv x q)) (par p (rename (plug y) q))
  | left {N : Type} {p q : Proc N} (r : Proc N) : Step async p q → Step async (par p r) (par q r)
  | hideCtx {N : Type} {p q : Proc (Option N)} : Step async p q → Step async (hide p) (hide q)
  | via {N : Type} {p q r s : Proc N} :
      Cong async p q → Step async q r → Cong async r s → Step async p s

variable {p q : Proc N} {mode : Bool}

private theorem congr_rename (h : Cong mode p q) (f : N → M) :
    Cong mode (rename f p) (rename f q) := by
  induction h generalizing M with
  | refl => exact .refl _
  | symm _ ih => exact .symm (ih f)
  | trans _ _ i j => exact .trans (i f) (j f)
  | sendCtx _ _ e _ ih => exact .sendCtx _ _ e (ih f)
  | recvCtx _ _ ih => exact .recvCtx _ (ih (Option.map f))
  | parCtx _ _ i j => exact .parCtx (i f) (j f)
  | hideCtx _ ih => exact .hideCtx (ih (Option.map f))
  | repCtx _ ih => exact .repCtx (ih f)
  | assoc => exact .assoc _ _ _
  | comm => exact .comm _ _
  | unit => exact .unit _
  | unfoldRep => exact .unfoldRep _
  | hideZero => exact .hideZero
  | @exchange N p =>
    have e : Option.map (Option.map f) ∘ swap = swap ∘ Option.map (Option.map f) := by
      funext a
      rcases a with _ | (_ | a) <;> rfl
    simp only [rename, rename_comp, e]
    simpa only [rename_comp] using Cong.exchange (async := mode) (rename (Option.map (Option.map f)) p)
  | extrude p q =>
    have e : Option.map f ∘ some = some ∘ f := by funext a; rfl
    simp only [rename, rename_comp, e]
    simpa only [rename_comp] using Cong.extrude (async := mode) (rename f p) (rename (Option.map f) q)

/-- Lemma 2, including both guarded contexts. -/
theorem encode_congr (h : Cong false p q) : Cong true (encode p) (encode q) := by
  induction h with
  | refl => exact .refl _
  | symm _ ih => exact .symm ih
  | trans _ _ i j => exact .trans i j
  | sendCtx _ _ _ _ ih =>
    exact .hideCtx (.parCtx (.refl _) (.recvCtx _ (.parCtx (.refl _)
      (congr_rename ih (fun z => some (some z))))))
  | recvCtx _ _ ih =>
    exact .recvCtx _ (.hideCtx (.parCtx (.refl _) (.recvCtx _
      (congr_rename ih (Option.map (fun z => some (some z)))))))
  | parCtx _ _ i j => exact .parCtx i j
  | hideCtx _ ih => exact .hideCtx ih
  | repCtx _ ih => exact .repCtx ih
  | assoc => exact .assoc _ _ _
  | comm => exact .comm _ _
  | unit => exact .unit _
  | unfoldRep => exact .unfoldRep _
  | hideZero => exact .hideZero
  | exchange p =>
    simp only [encode, encode_rename]
    exact .exchange _
  | extrude p q =>
    simp only [encode, encode_rename]
    exact .extrude _ _

private theorem rename_id (p : Proc N) : rename id p = p := by
  induction p with
  | zero | success => rfl
  | par _ _ i j => simp only [rename, i, j]
  | send _ _ _ i | rep _ i => simp only [rename, id_eq, i]
  | recv _ _ i | hide _ i => simp only [rename, Option.map_id_fun, id_eq, i]

private theorem discard (p : Proc N) : Cong true (hide (rename some p)) p :=
  .trans (.hideCtx (.symm (.unit _))) (.trans (.extrude p zero)
    (.trans (.parCtx (.refl _) .hideZero) (.unit _)))

-- Send a fresh private name. Weakening the receiver and then opening
-- its binder at the transmitted name cancels, including under prefixes.
theorem sendFresh (x : N) (r q : Proc (Option N)) :
    Step true (par (hide (par (send (some x) none zero) r)) (recv x q))
      (hide (par r q)) := by
  let s := send (some x) none zero
  let t := rename some (recv x q)
  have e : rename (plug (none : Option N)) (rename (Option.map some) q) = q := by
    rw [rename_comp, show plug (none : Option N) ∘ Option.map some = id by
      funext a; cases a <;> rfl, rename_id]
  have msg : Step true (par s t) q := by
    have h := Step.sync (async := true) (some x) none zero (rename (Option.map some) q) (fun _ => rfl)
    rw [e] at h
    exact .via (.refl _) h (.trans (.comm _ _) (.unit _))
  exact .via (.trans (.comm _ _) (.symm (.extrude (recv x q) (par s r))))
    (.hideCtx (.via (.trans (.assoc _ _ _) (.parCtx (.comm _ _) (.refl _)))
      (.left r msg) (.comm _ _))) (.refl _)

private def two (x : N) := some (some x)

private theorem deliver (y : N) (p : Proc N) (q : Proc (Option N)) :
    Step true (par (recv none (rename (Option.map two) q))
      (par (send none (two y) zero) (rename two p)))
      (rename some (rename some (par p (rename (plug y) q)))) := by
  have e : rename (plug (two y)) (rename (Option.map two) q) =
      rename two (rename (plug y) q) := by
    rw [rename_comp, rename_comp, show plug (two y) ∘ Option.map two = two ∘ plug y by
      funext a; cases a <;> rfl]
  have h := Step.sync (async := true) none (two y) zero (rename (Option.map two) q) (fun _ => rfl)
  rw [e] at h
  rw [rename_comp, show (some ∘ some : N → Option (Option N)) = two by rfl]
  exact .via (.trans (.assoc _ _ _) (.parCtx (.comm _ _) (.refl _))) (.left _ h)
    (.trans (.comm _ _) (.parCtx (.refl _) (.trans (.comm _ _) (.unit _))))

private theorem handshake (x y : N) (p : Proc N) (q : Proc (Option N)) :
    ∃ a b, Step true (encode (par (send x y p) (recv x q))) a ∧ Step true a b ∧
      Step true b (encode (par p (rename (plug y) q))) := by
  let r := par (send none (two y) zero) (rename two (encode p))
  let s := recv none (rename (Option.map two) (encode q))
  have first := sendFresh x (recv none r) (hide (par (send (some none) none zero) s))
  have second := sendFresh (none : Option N) s r
  refine ⟨_, _, first, .hideCtx (.via (.comm _ _) second (.refl _)), ?_⟩
  rw [encode, encode_rename]
  exact .via (.refl _) (.hideCtx (.hideCtx (deliver y (encode p) (encode q))))
    (.trans (.hideCtx (discard _)) (discard _))

/-- Lemma 3. Each source reduction is matched by three actual reductions.
The structural congruence rule does not itself count as a step. -/
theorem three_steps (h : Step false p q) :
    ∃ a b, Step true (encode p) a ∧ Step true a b ∧ Step true b (encode q) := by
  induction h with
  | sync x y p q _ => exact handshake x y p q
  | left r _ ih =>
    obtain ⟨a, b, i, j, k⟩ := ih
    exact ⟨_, _, .left (encode r) i, .left _ j, .left _ k⟩
  | hideCtx _ ih =>
    obtain ⟨a, b, i, j, k⟩ := ih
    exact ⟨_, _, .hideCtx i, .hideCtx j, .hideCtx k⟩
  | via l _ r ih =>
    obtain ⟨a, b, i, j, k⟩ := ih
    exact ⟨_, _, .via (encode_congr l) i (.refl _), j, .via (.refl _) k (encode_congr r)⟩

theorem operational_completeness (h : Step false p q) :
    MultiStep (Step true) (encode p) (encode q) := by
  obtain ⟨a, b, i, j, k⟩ := three_steps h
  exact .step i (.step j (.step k (.refl _)))

private theorem immediate_rename (p : Proc N) (f : N → M) :
    Immediate (rename f p) ↔ Immediate p := by
  induction p generalizing M with
  | zero | success | send | recv => exact Iff.rfl
  | par _ _ i j => exact or_congr (i f) (j f)
  | hide _ i => exact i (Option.map f)
  | rep _ i => exact i f

theorem immediate_congr (h : Cong mode p q) : Immediate p ↔ Immediate q := by
  induction h with
  | refl | sendCtx | recvCtx | hideZero => exact Iff.rfl
  | symm _ ih => exact ih.symm
  | trans _ _ i j => exact i.trans j
  | parCtx _ _ i j => exact or_congr i j
  | hideCtx _ i | repCtx _ i => exact i
  | assoc => exact or_assoc.symm
  | comm => exact or_comm
  | unit => exact ⟨fun h => Or.elim h id False.elim, Or.inl⟩
  | unfoldRep => exact or_self_iff.symm
  | exchange p => exact (immediate_rename p swap).symm
  | extrude p _ => exact or_congr (immediate_rename p some) Iff.rfl

theorem immediate_persists (h : Step mode p q) : Immediate p → Immediate q := by
  induction h with
  | sync => exact fun ok => Or.elim ok False.elim False.elim
  | left _ _ ih => exact Or.imp ih id
  | hideCtx _ ih => exact ih
  | via before _ after ih =>
    exact fun ok => (immediate_congr after).mp (ih ((immediate_congr before).mp ok))

/-- Theorem 3, forward implication. -/
theorem may_preserved (h : May (Step false) p) : May (Step true) (encode p) := by
  obtain ⟨r, path, ok⟩ := h
  refine ⟨encode r, ?_, (immediate_iff r).mpr ok⟩
  clear ok
  induction path with
  | refl => exact .refl _
  | step s _ ih =>
    obtain ⟨a, b, i, j, k⟩ := three_steps s
    exact .step i (.step j (.step k ih))

/-- Theorem 3. Only the soundness hypothesis (Theorem 1) remains. -/
theorem may_iff_of_soundness
    (sound : ∀ {p q : Proc N}, MultiStep (Step true) (encode p) q →
      ∃ r, MultiStep (Step false) p r ∧ MultiStep (Step true) q (encode r))
    (p : Proc N) : May (Step true) (encode p) ↔ May (Step false) p :=
  may_iff_of_operational (Step false) (Step true) operational_completeness sound immediate_persists p

#print axioms encode_async
#print axioms encode_congr
#print axioms immediate_congr
#print axioms immediate_persists
#print axioms three_steps
#print axioms operational_completeness
#print axioms may_preserved
#print axioms may_iff_of_soundness

end K7PL.Proofs.Metatheory.Boudol
