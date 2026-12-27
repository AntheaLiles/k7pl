-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

set_option veil.smt.trust false

/-!
Each slot carries three mutually exclusive membership bits. All false means
EmptySlot. Each message can be published once. Thus at most one overwrite
can occur with three messages and two slots. Atomic visibility is assumed.
-/

veil module K7PLSPSCQueue

immutable individual allowOverwrite : Bool

individual producer : Bool
individual consumer : Bool
individual overwritten : Bool
individual slot0M1 : Bool
individual slot1M1 : Bool
individual issued1 : Bool
individual taken1 : Bool
individual slot0M2 : Bool
individual slot1M2 : Bool
individual issued2 : Bool
individual taken2 : Bool
individual slot0M3 : Bool
individual slot1M3 : Bool
individual issued3 : Bool
individual taken3 : Bool

#gen_state

after_init {
  producer := false
  consumer := false
  overwritten := false
  slot0M1 := false
  slot1M1 := false
  issued1 := false
  taken1 := false
  slot0M2 := false
  slot1M2 := false
  issued2 := false
  taken2 := false
  slot0M3 := false
  slot1M3 := false
  issued3 := false
  taken3 := false
}

action Publish1At0 {
  require ¬ producer ∧ ¬ issued1
  require allowOverwrite ∨ ¬ (slot0M1 ∨ slot0M2 ∨ slot0M3)
  overwritten := overwritten || slot0M1 || slot0M2 || slot0M3
  slot0M1 := true
  slot0M2 := false
  slot0M3 := false
  issued1 := true
  producer := true
}

action Publish2At0 {
  require ¬ producer ∧ ¬ issued2
  require allowOverwrite ∨ ¬ (slot0M1 ∨ slot0M2 ∨ slot0M3)
  overwritten := overwritten || slot0M1 || slot0M2 || slot0M3
  slot0M1 := false
  slot0M2 := true
  slot0M3 := false
  issued2 := true
  producer := true
}

action Publish3At0 {
  require ¬ producer ∧ ¬ issued3
  require allowOverwrite ∨ ¬ (slot0M1 ∨ slot0M2 ∨ slot0M3)
  overwritten := overwritten || slot0M1 || slot0M2 || slot0M3
  slot0M1 := false
  slot0M2 := false
  slot0M3 := true
  issued3 := true
  producer := true
}

action Publish1At1 {
  require producer ∧ ¬ issued1
  require allowOverwrite ∨ ¬ (slot1M1 ∨ slot1M2 ∨ slot1M3)
  overwritten := overwritten || slot1M1 || slot1M2 || slot1M3
  slot1M1 := true
  slot1M2 := false
  slot1M3 := false
  issued1 := true
  producer := false
}

action Publish2At1 {
  require producer ∧ ¬ issued2
  require allowOverwrite ∨ ¬ (slot1M1 ∨ slot1M2 ∨ slot1M3)
  overwritten := overwritten || slot1M1 || slot1M2 || slot1M3
  slot1M1 := false
  slot1M2 := true
  slot1M3 := false
  issued2 := true
  producer := false
}

action Publish3At1 {
  require producer ∧ ¬ issued3
  require allowOverwrite ∨ ¬ (slot1M1 ∨ slot1M2 ∨ slot1M3)
  overwritten := overwritten || slot1M1 || slot1M2 || slot1M3
  slot1M1 := false
  slot1M2 := false
  slot1M3 := true
  issued3 := true
  producer := false
}

action ConsumeAt0 {
  require ¬ consumer
  require slot0M1 ∨ slot0M2 ∨ slot0M3
  taken1 := taken1 || slot0M1
  slot0M1 := false
  taken2 := taken2 || slot0M2
  slot0M2 := false
  taken3 := taken3 || slot0M3
  slot0M3 := false
  consumer := true
}

action ConsumeAt1 {
  require consumer
  require slot1M1 ∨ slot1M2 ∨ slot1M3
  taken1 := taken1 || slot1M1
  slot1M1 := false
  taken2 := taken2 || slot1M2
  slot1M2 := false
  taken3 := taken3 || slot1M3
  slot1M3 := false
  consumer := false
}

invariant [MessageConservation]
  (issued1 ↔ (taken1 ∨ slot0M1 ∨ slot1M1)) ∧
  ¬ (taken1 ∧ (slot0M1 ∨ slot1M1)) ∧
  (issued2 ↔ (taken2 ∨ slot0M2 ∨ slot1M2)) ∧
  ¬ (taken2 ∧ (slot0M2 ∨ slot1M2)) ∧
  (issued3 ↔ (taken3 ∨ slot0M3 ∨ slot1M3)) ∧
  ¬ (taken3 ∧ (slot0M3 ∨ slot1M3))

invariant [NoOverwriteUnread] ¬ allowOverwrite → ¬ overwritten

action Stutter { pure () }

#gen_spec
#gen_executable

#model_check interpreted {} { allowOverwrite := false }

set_option veil.violationIsError false in
  #model_check interpreted {} { allowOverwrite := true }

end K7PLSPSCQueue
