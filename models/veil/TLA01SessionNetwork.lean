-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

set_option veil.smt.trust false

/-!
Finite specialization of the five registered networks. In a ring all three
endpoints start in Recv, no send is enabled and only Block changes state.
The simulation control omits the static C>A edge. Otherwise the only
possible message is A>B (nominal) or External>A (delivery). Thus mailbox
ownership and endpoint duality are structural. A blocked endpoint stores its
unique source and is armed exactly in the timeout configuration. Consumption
ends the receiver, a timeout aborts it and a send ends its sender.
-/

veil module TLA01SessionNetwork

immutable individual ring : Bool
immutable individual missingEdge : Bool
immutable individual delivery : Bool
immutable individual timer : Bool

individual waitA : Bool
individual waitB : Bool
individual waitC : Bool
individual sent : Bool
individual pendingA : Bool
individual pendingB : Bool
individual consumed : Bool
individual aborted : Bool

#gen_state

after_init {
  waitA := false
  waitB := false
  waitC := false
  sent := false
  pendingA := false
  pendingB := false
  consumed := false
  aborted := false
}

action BlockA {
  require (ring ∨ delivery ∨ timer) ∧ ¬ waitA ∧ ¬ pendingA ∧ ¬ consumed ∧ ¬ aborted
  waitA := true
}

action BlockB {
  require ¬ delivery ∧ ¬ timer ∧ ¬ waitB ∧ ¬ pendingB ∧ ¬ consumed
  waitB := true
}

action BlockC {
  require ring ∧ ¬ waitC
  waitC := true
}

action Send {
  require ¬ ring ∧ ¬ delivery ∧ ¬ timer ∧ ¬ sent
  sent := true
  pendingB := true
  waitB := false
}

action ExternalDeliver {
  require delivery ∧ ¬ sent ∧ ¬ aborted
  sent := true
  pendingA := true
  waitA := false
}

action ConsumeA {
  require pendingA ∧ ¬ waitA
  pendingA := false
  consumed := true
}

action ConsumeB {
  require pendingB ∧ ¬ waitB
  pendingB := false
  consumed := true
}

action Timeout {
  require timer ∧ waitA ∧ ¬ pendingA
  waitA := false
  aborted := true
}

invariant [Simulation] missingEdge → ¬ waitC
invariant [MessageConservation] (sent ↔ pendingA ∨ pendingB ∨ consumed) ∧
  (consumed → ¬ pendingA ∧ ¬ pendingB)
invariant [MailboxOwnership] (pendingA → delivery) ∧ (pendingB → ¬ delivery ∧ ¬ ring ∧ ¬ timer)
invariant [StateConsistency] (waitA → ¬ pendingA ∧ ¬ consumed ∧ ¬ aborted) ∧
  (waitB → ¬ pendingB ∧ ¬ consumed) ∧ (waitC → ring) ∧ (aborted → timer)
invariant [NoMutualWaitDeadlock] ¬ missingEdge → ¬ (ring ∧ waitA ∧ waitB ∧ waitC)

action Stutter { pure () }

#gen_spec
#gen_executable

#model_check interpreted {} { ring := false, missingEdge := false, delivery := false, timer := false }

#model_check interpreted {} { ring := false, missingEdge := false, delivery := true, timer := false }

#model_check interpreted {} { ring := false, missingEdge := false, delivery := false, timer := true }

set_option veil.violationIsError false in
  #model_check interpreted {} { ring := true, missingEdge := false, delivery := false, timer := false }

set_option veil.violationIsError false in
  #model_check interpreted {} { ring := true, missingEdge := true, delivery := false, timer := false }

end TLA01SessionNetwork
