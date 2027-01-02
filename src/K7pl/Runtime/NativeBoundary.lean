-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

/-!
# K7OS native boundary

The three rewrites in lexicon/models/native-boundary.k use arbitrary integer
values. D01NativeBoundary.tla restricts inputs to zero and one and fixes the
enforcement flag for the entire behaviour. The map below forgets lastEvent,
which the K configuration does not store. No hardware assumption follows.
-/

namespace K7pl.Runtime.NativeBoundary

/-- The protected and service cells, in the order returned by boundaryResult. -/
structure Cells where
  /-- Integer stored in the protected cell. -/
  protectedValue : Int
  /-- Integer stored in the service cell. -/
  serviceValue : Int
  deriving DecidableEq, Repr

/-- The two input productions of the K operational model. -/
inductive Operation where
  | conformingCall (value : Int)
  | nativeWrite (enforced : Bool) (value : Int)
  deriving DecidableEq, Repr

/-- Initial contents of the K configuration. -/
def initial : Cells := ⟨0, 0⟩

/-- Return both cells after one rewrite. -/
def execute (s : Cells) : Operation → Cells
  | .conformingCall i => ⟨s.protectedValue, i⟩
  | .nativeWrite true _ => s
  | .nativeWrite false i => ⟨i, s.serviceValue⟩

/-- The history field of the finite D01 state. -/
inductive Event where
  | init
  | conformingCall
  | nativeWriteRejected
  | nativeWriteBypass
  deriving DecidableEq, Repr

/-- The two Boolean fields encode exactly the D01 value domain. -/
structure State where
  /-- D01 protected bit before the encoding into K integers. -/
  protectedValue : Bool
  /-- D01 service bit before the encoding into K integers. -/
  serviceValue : Bool
  /-- Latest observable event, erased by the cell projection. -/
  lastEvent : Event
  deriving DecidableEq, Repr

/-- The two actions plus the stuttering admitted by the TLA specification. -/
inductive Action where
  | call (value : Bool)
  | write (value : Bool)
  | stutter

/-- Initial state of D01. -/
def start : State := ⟨false, false, .init⟩

/-- One step at a fixed boundary setting. -/
def step (enforced : Bool) (s : State) : Action → State
  | .call b => ⟨s.protectedValue, b, .conformingCall⟩
  | .write b =>
      if enforced then ⟨s.protectedValue, s.serviceValue, .nativeWriteRejected⟩
      else ⟨b, s.serviceValue, .nativeWriteBypass⟩
  | .stutter => s

private def value (b : Bool) : Int := if b then 1 else 0

/-- Forget the observation label and embed both bits as integers. -/
def project (s : State) : Cells := ⟨value s.protectedValue, value s.serviceValue⟩

/-- A D01 stutter maps to zero rewrites. Every other action maps to one. -/
def operations (enforced : Bool) : Action → List Operation
  | .call b => [.conformingCall (value b)]
  | .write b => [.nativeWrite enforced (value b)]
  | .stutter => []

/-- The initial cells agree. -/
theorem project_start : project start = initial := rfl

/-- All four D01 observations agree with the K cell update after projection. -/
theorem project_step (enforced : Bool) (s : State) (a : Action) :
    project (step enforced s a) = (operations enforced a).foldl execute (project s) := by
  cases a <;> cases enforced <;> rfl

/-- Forward simulation for any finite D01 trace, including internal stutters. -/
theorem project_trace (enforced : Bool) (s : State) (actions : List Action) :
    project (actions.foldl (step enforced) s) =
      (actions.flatMap (operations enforced)).foldl execute (project s) := by
  induction actions generalizing s with
  | nil => rfl
  | cons a rest ih =>
      rw [List.foldl_cons, ih, List.flatMap_cons, List.foldl_append, project_step]

/-- Every finite prefix of an enforced execution preserves the protected cell. -/
theorem protected_integrity (s : State) (actions : List Action) :
    (actions.foldl (step true) s).protectedValue = s.protectedValue := by
  induction actions generalizing s with
  | nil => rfl
  | cons a rest ih =>
      rw [List.foldl_cons, ih]
      cases a <;> rfl

/-- Shared negative vector D01-CE-NATIVE-WRITE-UNCONFINED-01. -/
theorem bypass_witness :
    step false start (.write true) = ⟨true, false, .nativeWriteBypass⟩ ∧
    execute initial (.nativeWrite false 1) = ⟨1, 0⟩ :=
  ⟨rfl, rfl⟩

end K7pl.Runtime.NativeBoundary
