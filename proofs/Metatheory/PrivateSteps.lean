-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ProcessReduction
import Metatheory.InertPaths

/-!
# Private communications in Boudol's encoding

Van Glabbeek, arXiv:1802.09182v2, §4.3, Definition 5, Observation 3
and the strengthening of Lemma 3 immediately following it.
https://arxiv.org/pdf/1802.09182#page=5

The private name is absent by weakening. We use the instance where
the payload is distinct from it. The parallel neighbour can be moved
out by extrusion. The selected handshake does not quantify over
competing first steps as Lemma 8 with Observation 4 would require.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc InertPaths

variable {N : Type} {p q : Proc N}

inductive Inert : {N : Type} → Proc N → Proc N → Prop where
  | fire {N : Type} (y : N) (r : Proc (Option N)) :
      Inert (hide (par (send none (some y) zero) (recv none (rename (Option.map some) r))))
        (rename (plug y) r)
  | left {N : Type} {a b : Proc N} (r : Proc N) : Inert a b → Inert (par a r) (par b r)
  | under {N : Type} {a b : Proc (Option N)} : Inert a b → Inert (hide a) (hide b)
  | via {N : Type} {a b c d : Proc N} : Cong true a b → Inert b c → Cong true c d → Inert a d

theorem inert_step (h : Inert p q) : Step true p q := by
  induction h with
  | fire y r =>
    have e : rename (plug (some y)) (rename (Option.map some) r) = rename some (rename (plug y) r) := by
      rw [rename_comp, rename_comp, show plug (some y) ∘ Option.map some = some ∘ plug y by
        funext a; cases a <;> rfl]
    have s := Step.sync (async := true) none (some y) zero (rename (Option.map some) r) (fun _ => rfl)
    rw [e] at s
    exact .via (.refl _) (.hideCtx s) (.trans (.hideCtx (.comm _ _))
      (.trans (.extrude _ zero) (.trans (.parCtx (.refl _) .hideZero) (.unit _))))
  | left r _ ih => exact .left r ih
  | under _ ih => exact .hideCtx ih
  | via a _ b ih => exact .via a ih b

private theorem deliverPrivate (y : N) (p : Proc N) (q : Proc (Option N)) :
    Inert (hide (par (par (send none (some y) zero) (rename some p))
      (recv none (rename (Option.map some) q)))) (par p (rename (plug y) q)) :=
  .via (.trans (.hideCtx (.trans (.parCtx (.comm _ _) (.refl _)) (.symm (.assoc _ _ _))))
    (.trans (.extrude p _) (.comm _ _))) (.left _ (.fire y q)) (.comm _ _)

private theorem acknowledge (s r : Proc (Option N)) :
    Inert (hide (par (recv none (rename (Option.map some) r))
      (hide (par (send (some none) none zero) (rename (Option.map some) s)))))
      (hide (par s r)) := by
  have e : rename (plug (none : Option N)) (rename (Option.map some) r) = r := by
    rw [rename_comp, show plug (none : Option N) ∘ Option.map some = id by
      funext a; cases a <;> rfl]
    suffices ∀ {M : Type} (a : Proc M), rename id a = a from this r
    intro M a
    induction a <;> simp_all only [rename, id_eq, Option.map_id_fun]
  have h := Inert.under (deliverPrivate none s (rename (Option.map some) r))
  rw [e] at h
  refine Inert.via (.hideCtx (.symm (.extrude _ _))) ?_ (.refl _)
  apply Inert.via (.exchange _) _ (.refl _)
  apply Inert.via (.hideCtx (.hideCtx (.comm _ _))) _ (.refl _)
  have f : (swap ∘ Option.map some : Option N → Option (Option N)) = some := by
    funext a; cases a <;> rfl
  have g : (Option.map swap ∘ Option.map some ∘ Option.map some :
      Option N → Option (Option (Option N))) = Option.map some ∘ Option.map some := by
    funext a; cases a <;> rfl
  simp only [rename, rename_comp, f, swap, g]
  simpa only [rename_comp] using h

/-- Sender and receiver continuations under the first fresh name. -/
def senderWait (y : N) (p : Proc N) : Proc (Option N) :=
  recv none (rename (Option.map some) (par (send none (some y) zero) (rename some (encode p))))

def receiverReply (q : Proc (Option N)) : Proc (Option N) :=
  let s := recv none (rename (Option.map some) (encode q))
  hide (par (send (some none) none zero) (rename (Option.map some) s))

def pending (y : N) (p : Proc N) (q : Proc (Option N)) : Proc N :=
  hide (par (senderWait y p) (receiverReply q))

theorem private_pair_at (x y : N) (p : Proc N) (q : Proc (Option N)) :
    Step true (encode (par (send x y p) (recv x q))) (pending y p q) ∧
    ∃ b, Inert (pending y p q) b ∧ Inert b (encode (par p (rename (plug y) q))) := by
  let s := recv none (rename (Option.map some) (encode q))
  let r := par (send none (some y) zero) (rename some (encode p))
  have a := acknowledge s r
  have b := deliverPrivate y (encode p) (encode q)
  have i := sendFresh x (recv none (rename (Option.map some) r))
    (hide (par (send (some none) none zero) (rename (Option.map some) s)))
  simp only [encode, encode_rename]
  refine ⟨?_, _, a, .via (.hideCtx (.comm _ _)) b (.refl _)⟩
  simpa only [pending, senderWait, receiverReply, s, r, rename, rename_comp, Function.comp_def, Option.map_map] using! i

theorem private_completion (h : Step false p q) :
    ∃ a b, Step true (encode p) a ∧ Inert a b ∧ Inert b (encode q) := by
  induction h with
  | sync x y p q _ =>
    obtain ⟨step,b,i,j⟩ := private_pair_at x y p q
    exact ⟨_,b,step,i,j⟩
  | left r _ ih =>
    obtain ⟨a, b, i, j, k⟩ := ih
    exact ⟨_, _, .left (encode r) i, .left _ j, .left _ k⟩
  | hideCtx _ ih =>
    obtain ⟨a, b, i, j, k⟩ := ih
    exact ⟨_, _, .hideCtx i, .under j, .under k⟩
  | via l _ r ih =>
    obtain ⟨a, b, i, j, k⟩ := ih
    exact ⟨_, _, .via (encode_congr l) i (.refl _), j, .via (.refl _) k (encode_congr r)⟩

/-- Structural classes of the ambient syntax. Target steps enforce the
asynchronous communication rule. Classes are not subtyped by Async. -/
def laws (mode : Bool) (N : Type) : Setoid (Proc N) where
  r := Cong mode
  iseqv := ⟨Cong.refl, Cong.symm, Cong.trans⟩

abbrev Classes (mode : Bool) (N : Type) := Quotient (laws mode N)

def cls (mode : Bool) (p : Proc N) : Classes mode N := Quotient.mk _ p

def move (mode : Bool) (u v : Classes mode N) :=
  ∃ a b, cls mode a = u ∧ cls mode b = v ∧ Step mode a b

def hiddenMove (u v : Classes true N) :=
  ∃ a b, cls true a = u ∧ cls true b = v ∧ Inert a b

def translation : Classes false N → Classes true N :=
  Quotient.lift (fun p => cls true (encode p))
    (fun _ _ h => Quotient.sound (encode_congr h))

theorem move_iff (m : Bool) : move m (cls m p) (cls m q) ↔ Step m p q := by
  constructor
  · rintro ⟨a, b, e, f, h⟩
    exact .via (Quotient.exact e.symm) h (Quotient.exact f)
  · exact fun h => ⟨p, q, rfl, rfl, h⟩

theorem hidden_iff : hiddenMove (cls true p) (cls true q) ↔ Inert p q := by
  constructor
  · rintro ⟨a, b, e, f, h⟩
    exact .via (Quotient.exact e.symm) h (Quotient.exact f)
  · exact fun h => ⟨p, q, rfl, rfl, h⟩

theorem class_completion {a b : Classes false N} (h : move false a b) :
    ∃ c d, move true (translation a) c ∧ hiddenMove c d ∧ hiddenMove d (translation b) := by
  obtain ⟨p, q, rfl, rfl, s⟩ := h
  obtain ⟨c, d, i, j, k⟩ := private_completion s
  exact ⟨_, _, (move_iff true).mpr i, hidden_iff.mpr j, hidden_iff.mpr k⟩

/-- Lemma 8 with Observation 4, and Lemma 9, still required on classes.
In particular class_completion has the opposite starting direction. -/
theorem conditional_paths
    (first : First (move false) (move true) hiddenMove (translation (N := N)))
    (diamond : Commutes (move true) (hiddenMove (N := N))) (s : Classes false N) :
    (∀ t, MultiStep (move true) (translation s) t →
      ∃ r, MultiStep (move false) s r ∧ MultiStep (move true) t (translation r)) ∧
    (InertPaths.Infinite (move true) (translation s) → InertPaths.Infinite (move false) s) := by
  have sub : ∀ {a b : Classes true N}, hiddenMove a b → move true a b := by
    rintro a b ⟨p, q, e, f, h⟩
    exact ⟨p, q, e, f, inert_step h⟩
  exact ⟨fun _ h => soundness sub diamond first h, reflects diamond first⟩

#print axioms sendFresh
#print axioms move_iff
#print axioms hidden_iff
#print axioms class_completion
#print axioms conditional_paths
#print axioms inert_step
#print axioms private_completion

end K7PL.Proofs.Metatheory.Boudol
