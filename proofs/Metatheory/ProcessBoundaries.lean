-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

/-!
# Two limits of the C4 process interpretation

The first example uses the two compatibility rows of tab:capacites.
The second distinguishes partitioning candidates from choosing occurrences.
-/

namespace K7PL.Proofs.Metatheory.ProcessBoundaries

inductive Kind where
  | prog
  | operation (name : Nat)
  | time
  | link
  deriving DecidableEq

abbrev ChannelSort (L : Type) := Kind × L

variable {L : Type} (le : L → L → Prop)

def Receive (s t : ChannelSort L) : Prop := t.1 = .prog ∧ le t.2 s.2

def Send (s t : ChannelSort L) : Prop :=
  Receive le s t ∨ ((s.1 = .time ∨ s.1 = .link) ∧ t.1 = .link ∧ t.2 = s.2)

/-- Match all channel and payload roles in both directions. This implies
mutual usability in both derived usage preorders. -/
def SameRoles (s t : ChannelSort L) : Prop :=
  ∀ u, (Send le s u ↔ Send le t u) ∧ (Receive le s u ↔ Receive le t u) ∧
    (Send le u s ↔ Send le u t) ∧ (Receive le u s ↔ Receive le u t)

/-- Two distinct operation names at one level are indistinguishable by
the communication predicates, but equality-based substitution rejects them. -/
theorem role_collision (level : L) (a b : Nat) (ne : a ≠ b) :
    let s : ChannelSort L := (.operation a, level)
    let t : ChannelSort L := (.operation b, level)
    SameRoles le s t ∧ s ≠ t := by
  constructor
  · intro u
    simp [Send, Receive]
  · simp [ne]

/-- Equality suffices for the compatibility checks of a simultaneous guard.
This is about the input sorts only, without names, binders or reduction. -/
theorem guard_sorts {I : Type} (channel binder channel' binder' : I → ChannelSort L)
    (hc : ∀ i, channel' i = channel i) (hb : ∀ i, binder' i = binder i) :
    (∀ i, Receive le (channel i) (binder i)) ↔
      (∀ i, Receive le (channel' i) (binder' i)) := by
  simp only [hc, hb]

/-- A tuple contains one result and one tick occurrence. A Boolean payload
partitions candidate tuples into two clauses. -/
structure Candidate where
  resultId : Nat
  tickId : Nat
  success : Bool
  deriving DecidableEq

def accepts (clause : Bool) (pair : Candidate) : Prop := clause = pair.success

theorem partitioned (pair : Candidate) :
    ∃ c, accepts c pair ∧ ∀ d, accepts d pair → d = c :=
  ⟨pair.success, rfl, fun _ h => h⟩

/-- Two distinct result occurrences with the same payload compete for one
tick. Both satisfy the same unique clause, leaving different residuals. -/
theorem competing :
    let a : Candidate := ⟨0, 2, true⟩
    let b : Candidate := ⟨1, 2, true⟩
    a.resultId ≠ b.resultId ∧ a.tickId = b.tickId ∧ accepts true a ∧ accepts true b ∧
      ([0, 1, 2].erase a.resultId).erase a.tickId ≠
        ([0, 1, 2].erase b.resultId).erase b.tickId := by
  unfold accepts
  decide

#print axioms K7PL.Proofs.Metatheory.ProcessBoundaries.role_collision
#print axioms K7PL.Proofs.Metatheory.ProcessBoundaries.guard_sorts
#print axioms K7PL.Proofs.Metatheory.ProcessBoundaries.partitioned
#print axioms K7PL.Proofs.Metatheory.ProcessBoundaries.competing

end K7PL.Proofs.Metatheory.ProcessBoundaries
