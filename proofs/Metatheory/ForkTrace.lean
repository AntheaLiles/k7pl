-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

/-!
# Causal frontier of one finite fork

The input boundary is an antichain of p occurrences. Branch i emits d i
occurrences in sequence. There are no messages or nested forks. We retain
only the input boundary and the branch occurrences, before parent resumption.
-/

namespace K7PL.Proofs.Metatheory.ForkTrace

/-- Frame-local identities. Payloads and scheduler ticks are not identifiers. -/
inductive Event (p n : Nat) where
  | prior (id : Fin p)
  | emit (branch : Fin n) (offset : Nat)
  deriving DecidableEq

variable {p n : Nat} {d : Fin n → Nat} {a : Event p n}

def Live (d : Fin n → Nat) : Event p n → Prop
  | .prior _ => True
  | .emit i k => k < d i

/-- Strict order. Every branch inherits the whole input boundary. -/
def Before : Event p n → Event p n → Prop
  | .prior _, .emit _ _ => True
  | .emit i k, .emit j l => i = j ∧ k < l
  | _, _ => False

theorem strict_order :
    (∀ x : Event p n, ¬ Before x x) ∧
    (∀ x y z : Event p n, Before x y → Before y z → Before x z) := by
  constructor
  · intro x
    cases x <;> simp [Before]
  · intro x y z
    cases x <;> cases y <;> cases z <;> simp [Before]
    exact fun h k g l => ⟨h.trans g, Nat.lt_trans k l⟩

/-- Each silent branch returns the input frontier. With zero branches,
the parent retains that frontier directly. -/
def Raw (d : Fin n → Nat) : Event p n → Prop
  | .prior _ => n = 0 ∨ ∃ i, d i = 0
  | .emit i k => k + 1 = d i

/-- Normal form: keep inherited events only if the whole fork is silent. -/
def Frontier (d : Fin n → Nat) : Event p n → Prop
  | .prior _ => ∀ i, d i = 0
  | .emit i k => k + 1 = d i

def Maximal (S : Event p n → Prop) (x : Event p n) : Prop :=
  S x ∧ ∀ y, S y → ¬ Before x y

/-- Computing maxima on terminal contributions suffices. -/
theorem normalize : Maximal (Raw d) a ↔ Frontier d a := by
  cases a with
  | prior u =>
    constructor
    · intro h i
      cases hi : d i with
      | zero => rfl
      | succ k => exact (h.2 (.emit i k) hi.symm trivial).elim
    · intro h
      constructor
      · cases n with
        | zero => exact Or.inl rfl
        | succ m => exact Or.inr ⟨0, h 0⟩
      · intro y hy
        cases y with
        | prior _ => exact id
        | emit i k => simp [Raw, show d i = 0 from h i] at hy
  | emit i k =>
    refine ⟨fun h => h.1, fun h => ⟨h, ?_⟩⟩
    intro y hy
    cases y with
    | prior _ => exact id
    | emit j l =>
      rintro ⟨rfl, lt⟩
      simp only [Raw, Frontier] at h hy
      omega

/-- The same frontier is exactly the set of maximal live occurrences. -/
theorem frontier_iff : Frontier d a ↔ Maximal (Live d) a := by
  cases a with
  | prior u =>
    constructor
    · intro h
      refine ⟨trivial, ?_⟩
      intro y hy
      cases y with
      | prior _ => exact id
      | emit i k => simp [Live, show d i = 0 from h i] at hy
    · intro h i
      exact Nat.eq_zero_of_not_pos fun pos => h.2 (.emit i 0) pos trivial
  | emit i k =>
    simp only [Frontier, Maximal, Live]
    constructor
    · intro h
      refine ⟨by omega, ?_⟩
      intro y hy
      cases y with
      | prior _ => exact id
      | emit j l =>
        rintro ⟨rfl, lt⟩
        change l < d i at hy
        omega
    · rintro ⟨lt, last⟩
      have bound : ¬ k + 1 < d i :=
        fun h => last (.emit i (k + 1)) h ⟨rfl, Nat.lt_succ_self _⟩
      omega

/-- Connecting a subsequent parent event to the frontier retains the entire
live causal past, including inherited events omitted by normalization. -/
theorem covers_live : Live d a ↔ ∃ y, Frontier d y ∧ (a = y ∨ Before a y) := by
  constructor
  · intro h
    cases a with
    | prior u =>
      by_cases emitting : ∃ i, 0 < d i
      · obtain ⟨i, hi⟩ := emitting
        exact ⟨.emit i (d i - 1), show d i - 1 + 1 = d i by omega, .inr trivial⟩
      · exact ⟨.prior u, fun i => Nat.eq_zero_of_not_pos (fun h => emitting ⟨i, h⟩), .inl rfl⟩
    | emit i k =>
      change k < d i at h
      refine ⟨.emit i (d i - 1), show d i - 1 + 1 = d i by omega, ?_⟩
      by_cases last : k = d i - 1
      · exact .inl (by rw [last])
      · exact .inr ⟨rfl, by omega⟩
  · rintro ⟨y, hy, rfl | earlier⟩
    · exact (frontier_iff.mp hy).1
    cases a with
    | prior _ => trivial
    | emit i k =>
      cases y with
      | prior _ => cases earlier
      | emit j l =>
        obtain ⟨rfl, lt⟩ := earlier
        exact Nat.lt_trans lt (frontier_iff.mp hy).1

/-- Two slots, one silent: the raw union can retain a nonmaximal event. -/
theorem mixed_witness :
    let sizes : Fin 2 → Nat := fun i => i.val
    let x : Event 1 2 := .prior 0
    Raw sizes x ∧ ¬ Frontier sizes x ∧ Frontier sizes (Event.emit (p := 1) 1 0) := by
  exact ⟨.inr ⟨0, rfl⟩, fun h => Nat.one_ne_zero (h 1), rfl⟩

#print axioms K7PL.Proofs.Metatheory.ForkTrace.strict_order
#print axioms K7PL.Proofs.Metatheory.ForkTrace.normalize
#print axioms K7PL.Proofs.Metatheory.ForkTrace.frontier_iff
#print axioms K7PL.Proofs.Metatheory.ForkTrace.covers_live
#print axioms K7PL.Proofs.Metatheory.ForkTrace.mixed_witness

end K7PL.Proofs.Metatheory.ForkTrace
