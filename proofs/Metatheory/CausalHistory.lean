-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

/-!
# An append-only history across nested forks and message dependencies

A lane records successive (fork invocation, child slot) pairs, newest first.
The local counter counts prior emissions on that lane, including retired
frames. Entries are stored newest first. Only explicit dependencies induce
order. A receive contributes send identifiers to the next emission, without
itself consuming an occurrence identifier.
-/

namespace K7PL.Proofs.Metatheory.CausalHistory

abbrev Lane := List (Nat × Nat)
abbrev Id := Lane × Nat
abbrev History := List (Id × List Id)

def child (parent : Lane) (invocation slot : Nat) : Lane :=
  (invocation, slot) :: parent

theorem child_identity (p q : Lane) (f g i j : Nat) :
    child p f i = child q g j ↔ p = q ∧ f = g ∧ i = j := by
  simp [child, and_comm, and_assoc]

def next : History → Lane → Id
  | [], p => (p, 0)
  | ((q, _), _) :: h, p => (p, (next h p).2 + if p = q then 1 else 0)

def record (h : History) (p : Lane) (deps : List Id) : History :=
  (next h p, deps) :: h

def Known (h : History) (a : Id) : Prop := a ∈ h.map Prod.fst

inductive Valid : History → Prop
  | empty : Valid []
  | step {h p deps} : Valid h → (∀ a ∈ deps, Known h a) → Valid (record h p deps)

variable {h : History} {p : Lane} {deps : List Id} {a b c : Id}

private theorem lane (h : History) (p : Lane) : (next h p).1 = p := by
  cases h <;> rfl

private theorem bound (ok : Valid h) (seen : Known h a) : a.2 < (next h a.1).2 := by
  induction ok with
  | empty => simp [Known] at seen
  | @step h p deps _ _ ih =>
    simp only [Known, record, List.map_cons, List.mem_cons] at seen
    rcases seen with rfl | old
    · simp [record, next, lane]
    · have lt := ih old
      exact Nat.lt_of_lt_of_le lt (Nat.le_add_right _ _)

/-- Even a repeated use of the same lane cannot reissue an occurrence. -/
theorem fresh (ok : Valid h) (p : Lane) : ¬ Known h (next h p) := by
  intro seen
  have lt := bound ok seen
  rw [lane] at lt
  exact Nat.lt_irrefl _ lt

theorem unique_ids (ok : Valid h) : (h.map Prod.fst).Nodup := by
  induction ok with
  | empty => exact .nil
  | step prev _ ih => exact List.nodup_cons.mpr ⟨fresh prev _, ih⟩

/-- Transitive past of an occurrence. Insertion order alone creates no edge. -/
def Past : History → Id → Id → Prop
  | [], _, _ => False
  | (id, parents) :: t, x, y =>
      Past t x y ∨ (y = id ∧ ∃ z ∈ parents, x = z ∨ Past t x z)

theorem endpoints (ok : Valid h) (edge : Past h a b) : Known h a ∧ Known h b := by
  induction ok generalizing b with
  | empty => cases edge
  | @step h p deps _ known ih =>
    simp only [Known, record, List.map_cons, List.mem_cons]
    rcases edge with old | ⟨rfl, z, hz, rfl | pre⟩
    · exact ⟨.inr (ih old).1, .inr (ih old).2⟩
    · exact ⟨.inr (known _ hz), .inl rfl⟩
    · exact ⟨.inr (ih pre).1, .inl rfl⟩

/-- No later send, receive dependency or nested branch can change an old past. -/
theorem stable (ok : Valid h) (seen : Known h b) :
    Past (record h p deps) a b ↔ Past h a b := by
  refine ⟨fun edge => ?_, Or.inl⟩
  rcases edge with old | ⟨rfl, _⟩
  · exact old
  · exact (fresh ok p seen).elim

/-- Exact dependency set, including the transitive history of each parent. -/
theorem incoming (ok : Valid h) :
    Past (record h p deps) a (next h p) ↔ ∃ z ∈ deps, a = z ∨ Past h a z := by
  refine ⟨fun edge => ?_, fun pre => .inr ⟨rfl, pre⟩⟩
  rcases edge with old | ⟨_, pre⟩
  · exact (fresh ok p (endpoints ok old).2).elim
  · exact pre

theorem acyclic (ok : Valid h) : ¬ Past h a a := by
  induction ok with
  | empty => exact id
  | @step h p deps prev known ih =>
    intro edge
    rcases edge with old | ⟨rfl, z, hz, eq | pre⟩
    · exact ih old
    · exact fresh prev p (eq.symm ▸ known z hz)
    · exact fresh prev p (endpoints prev pre).1

theorem transitive (ok : Valid h) (ab : Past h a b) (bc : Past h b c) :
    Past h a c := by
  induction ok generalizing c with
  | empty => cases ab
  | @step h p deps prev known ih =>
    have seen : Known h b := by
      rcases bc with old | ⟨_, z, hz, rfl | pre⟩
      · exact (endpoints prev old).1
      · exact known _ hz
      · exact (endpoints prev pre).1
    have old := (stable prev seen).mp ab
    rcases bc with earlier | ⟨eq, z, hz, rfl | pre⟩
    · exact .inl (ih old earlier)
    · exact .inr ⟨eq, _, hz, .inr old⟩
    · exact .inr ⟨eq, z, hz, .inr (ih old pre)⟩

/-- A conjunctive guard adds the consumed sends to the local predecessors.
This operation does not check the mailbox or select a matching guard. -/
theorem receive (ok : Valid h) (localIds sends : List Id)
    (localKnown : ∀ x ∈ localIds, Known h x) (sent : ∀ x ∈ sends, Known h x) :
    Valid (record h p (localIds ++ sends)) ∧
    ∀ x ∈ sends, Past (record h p (localIds ++ sends)) x (next h p) := by
  constructor
  · apply Valid.step ok
    intro x hx
    exact (List.mem_append.mp hx).elim (localKnown x) (sent x)
  · intro x hx
    exact (incoming ok).mpr ⟨x, List.mem_append.mpr (.inr hx), .inl rfl⟩

/-- One nested sender, one sibling and a parent continuation. Compare the
same three emissions with and without a send dependency across the fork. -/
theorem nested_witness :
    let sender := child (child [] 0 0) 0 0
    let sibling := child [] 0 1
    let send := next [] sender
    let first := record [] sender []
    let reply := next first sibling
    let independent := record first sibling []
    let linked := record first sibling [send]
    let resumed := record linked [] [reply]
    Valid independent ∧ Valid resumed ∧
      ¬ Past independent send reply ∧ ¬ Past independent reply send ∧
      Past linked send reply ∧ Past resumed send (next linked []) := by
  dsimp only
  constructor
  · exact .step (.step .empty (by simp)) (by simp)
  refine ⟨.step (.step (.step .empty (by simp)) ?_) ?_, ?_⟩
  · simp [Known, record]
  · simp [Known, record]
  · simp [Past, record, next, child]

#print axioms K7PL.Proofs.Metatheory.CausalHistory.child_identity
#print axioms K7PL.Proofs.Metatheory.CausalHistory.fresh
#print axioms K7PL.Proofs.Metatheory.CausalHistory.unique_ids
#print axioms K7PL.Proofs.Metatheory.CausalHistory.endpoints
#print axioms K7PL.Proofs.Metatheory.CausalHistory.stable
#print axioms K7PL.Proofs.Metatheory.CausalHistory.incoming
#print axioms K7PL.Proofs.Metatheory.CausalHistory.acyclic
#print axioms K7PL.Proofs.Metatheory.CausalHistory.transitive
#print axioms K7PL.Proofs.Metatheory.CausalHistory.receive
#print axioms K7PL.Proofs.Metatheory.CausalHistory.nested_witness

end K7PL.Proofs.Metatheory.CausalHistory
