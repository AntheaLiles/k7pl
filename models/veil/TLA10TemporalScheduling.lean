-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

set_option veil.smt.trust false

/-!
Deadline and initial budget equal two. Time and execution cost use threshold
bits. Remaining budget equals two minus cost minus the number of charged
waits. The accounting equality therefore holds exactly when no wait was
charged. This preserves even negative remaining budgets in the unsafe mode.
-/

veil module K7PLTemporalScheduling

immutable individual chargeWait : Bool

individual waiting : Bool
individual active : Bool
individual completed : Bool
individual timedOut : Bool
individual cancelled : Bool
individual time1 : Bool
individual time2 : Bool
individual triggered : Bool
individual activated : Bool
individual cost1 : Bool
individual cost2 : Bool
individual charged : Bool

#gen_state

after_init {
  waiting := true
  active := false
  completed := false
  timedOut := false
  cancelled := false
  time1 := false
  time2 := false
  triggered := false
  activated := false
  cost1 := false
  cost2 := false
  charged := false
}

action AdvanceWait {
  require waiting ∧ ¬ time2
  time2 := time1
  time1 := true
  charged := chargeWait
}

action DeliverTrigger {
  require waiting ∧ ¬ triggered
  triggered := true
}

action Activate {
  require waiting ∧ triggered
  waiting := false
  active := true
  activated := true
}

action ExecuteTransition {
  require active ∧ ¬ cost2
  cost2 := cost1
  cost1 := true
}

action Complete {
  require active
  active := false
  completed := true
}

action ExpireTimeout {
  require waiting ∧ time2
  waiting := false
  timedOut := true
}

action CancelWait {
  require waiting
  waiting := false
  cancelled := true
}

invariant [WhenOnlyAfterTrigger] ¬ chargeWait → activated → triggered
invariant [BudgetAccounting] ¬ charged
invariant [ExecutionCostBounded] ¬ chargeWait → cost2 → cost1

action Stutter { pure () }

#gen_spec
#gen_executable

#model_check interpreted {} { chargeWait := false }

set_option veil.violationIsError false in
  #model_check interpreted {} { chargeWait := true }

end K7PLTemporalScheduling
