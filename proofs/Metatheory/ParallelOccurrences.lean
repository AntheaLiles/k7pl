-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.CommunicationNames

/-!
# Comparing prefix occurrences in a common parallel presentation

Van Glabbeek, Lemma 9, cases 1 and 2, https://arxiv.org/pdf/1802.09182#page=6.
Local representation of an unguarded occurrence: leave a zero in its
position. This avoids identifying two syntactically equal occurrences.
Moving different choices past each other yields the same residual tree.
No descent through a restriction, guard or replication is allowed here.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

variable {N : Type}

inductive Pick : Proc N → Proc N → Proc N → Prop where
  | output (x y : N) : Pick (send x y zero) (send x y zero) zero
  | input (x : N) (t : Proc (Option N)) : Pick (recv x t) (recv x t) zero
  | left {a t u : Proc N} (v : Proc N) : Pick a t u → Pick a (par t v) (par u v)
  | right {a t u : Proc N} (v : Proc N) : Pick a t u → Pick a (par v t) (par v u)

variable {a b s t u v : Proc N}

theorem Pick.compare (l : Pick a t u) (r : Pick b t v) :
    (a = b ∧ u = v) ∨ ∃ w, Pick b u w ∧ Pick a v w := by
  induction l generalizing b v with
  | output | input => cases r; exact .inl ⟨rfl,rfl⟩
  | left p e ih =>
    cases r with
    | left _ k =>
      rcases ih k with ⟨rfl,rfl⟩ | ⟨w,i,j⟩
      · exact .inl ⟨rfl,rfl⟩
      · exact .inr ⟨_,.left p i,.left p j⟩
    | right _ k => exact .inr ⟨_,.right _ k,.left _ e⟩
  | right p e ih =>
    cases r with
    | left _ k => exact .inr ⟨_,.left _ k,.right _ e⟩
    | right _ k =>
      rcases ih k with ⟨rfl,rfl⟩ | ⟨w,i,j⟩
      · exact .inl ⟨rfl,rfl⟩
      · exact .inr ⟨_,.right p i,.right p j⟩

theorem Pick.expose (l : Pick a t u) : Cong true t (par a u) := by
  induction l with
  | output | input => exact .symm (.unit _)
  | left _ _ ih => exact .trans (.parCtx ih (.refl _)) (.symm (.assoc _ _ _))
  | right _ _ ih =>
    exact .trans (.comm _ _) (.trans (.parCtx ih (.refl _))
      (.trans (.symm (.assoc _ _ _)) (.parCtx (.refl _) (.comm _ _))))

theorem Pick.move (l : Pick a t u) (r : Pick b t v) (ne : a ≠ b) :
    ∃ w, Pick b u w ∧ Pick a v w :=
  (l.compare r).resolve_left (fun h => ne h.1)

def Select (x y : N) (r : Proc (Option N)) (t u : Proc N) :=
  ∃ w, Pick (send x y zero) t w ∧ Pick (recv x r) w u

variable {x y z k : N} {r h : Proc (Option N)}

theorem Select.expose (l : Select x y r t u) : Cong true t (before x y r u) := by
  obtain ⟨w,i,j⟩ := l
  exact .trans i.expose (.trans (.parCtx (.refl _) j.expose) (.assoc _ _ _))

theorem Select.step (l : Select x y r t u) : Step true t (after y r u) :=
  .via l.expose (.left _ (.sync x y zero r (fun _ => rfl))) (.refl _)

/-- Case 1. Any other occurrence on x would make x free in the private residual. -/
theorem Select.same (l : Select x y r t u) (fresh : ¬ Free x u)
    (other : Select x z h t v) : y = z ∧ r = h ∧ u = v := by
  obtain ⟨a,i,j⟩ := l
  obtain ⟨b,k,m⟩ := other
  rcases i.compare k with ⟨eq,rfl⟩ | ⟨w,o,_⟩
  · rcases j.compare m with ⟨eq',e⟩ | ⟨w,o,_⟩
    · exact ⟨(Proc.send.inj eq).2.1,(Proc.recv.inj eq').2,e⟩
    · exact False.elim (fresh ((free_congr o.expose x).mpr (.inl (.inl rfl))))
  · obtain ⟨_,d,_⟩ := j.move o (by simp)
    exact False.elim (fresh ((free_congr d.expose x).mpr (.inl (.inl rfl))))

/-- Case 2. Distinct subjects give disjoint occurrences, even with repeated syntax. -/
theorem Select.distinct (l : Select x y r t u) (other : Select k z h t v) (ne : x ≠ k) :
    ∃ w, Select k z h u w ∧ Select x y r v w := by
  obtain ⟨a,i,j⟩ := l
  obtain ⟨b,o,m⟩ := other
  obtain ⟨c,oc,ic⟩ := i.move o (by simp [ne])
  obtain ⟨d,od,jd⟩ := j.move oc (by simp)
  obtain ⟨e,me,ie⟩ := ic.move m (by simp)
  obtain ⟨w,mw,jw⟩ := jd.move me (by simp [ne])
  exact ⟨w,⟨d,od,mw⟩,⟨e,ie,jw⟩⟩

#print axioms Pick.compare
#print axioms Select.same
#print axioms Select.distinct

end K7PL.Proofs.Metatheory.Boudol
