-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

set_option veil.smt.trust false

/-!
Each event is processed once. doneA and doneB plus firstB recover the
journal and its length. Unit deltas make logicalState equal to this length.
The durable cursor (also the snapshot value) is either zero or one.
Replay cursor and replay state coincide and are stored as two threshold bits.
-/

veil module K7PLActorLifecycle

immutable individual earlyPublish : Bool

individual running : Bool
individual frozen : Bool
individual failed : Bool
individual restoring : Bool
individual mailA : Bool
individual mailB : Bool
individual doneA : Bool
individual doneB : Bool
individual firstB : Bool
individual durable : Bool
individual published : Bool
individual snapshotOne : Bool
individual replayOne : Bool
individual replayTwo : Bool

#gen_state

after_init {
  running := true
  frozen := false
  failed := false
  restoring := false
  mailA := true
  mailB := true
  doneA := false
  doneB := false
  firstB := false
  durable := false
  published := false
  snapshotOne := false
  replayOne := false
  replayTwo := false
}

action ProcessA {
  require running ∧ mailA
  mailA := false
  doneA := true
}

action ProcessB {
  require running ∧ mailB
  firstB := !doneA
  mailB := false
  doneB := true
}

action Freeze {
  require running
  running := false
  frozen := true
}

action PersistSnapshot {
  require frozen ∧ (doneA ∨ doneB) ∧ ¬ durable
  snapshotOne := doneA && doneB
  durable := true
}

action PublishSnapshot {
  require frozen ∧ (durable ∨ earlyPublish) ∧ ¬ published
  published := true
}

action ReleaseVolatileState {
  require frozen ∧ published
  frozen := false
  failed := true
}

action Crash {
  require running ∨ frozen
  running := false
  frozen := false
  failed := true
}

action BeginRestore {
  require failed ∧ published ∧ durable
  failed := false
  restoring := true
  replayOne := snapshotOne
  replayTwo := false
}

action ReplayOne {
  require restoring
  require (¬ replayOne ∧ (doneA ∨ doneB)) ∨ (¬ replayTwo ∧ doneA ∧ doneB)
  replayTwo := replayOne
  replayOne := true
}

action FinishRestore {
  require restoring
  require (replayOne ↔ (doneA ∨ doneB)) ∧ (replayTwo ↔ (doneA ∧ doneB))
  restoring := false
  running := true
}

invariant [NoMessageLoss] ¬ earlyPublish → mailA ≠ doneA ∧ mailB ≠ doneB
invariant [PublishedSnapshotDurable] published → durable
invariant [ReplayCursorBounded]
  ¬ earlyPublish → ((replayOne → doneA ∨ doneB) ∧ (replayTwo → doneA ∧ doneB))

action Stutter { pure () }

#gen_spec
#gen_executable

#model_check interpreted {} { earlyPublish := false }

set_option veil.violationIsError false in
  #model_check interpreted {} { earlyPublish := true }

end K7PLActorLifecycle
