-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

set_option veil.smt.trust false

/-!
The two bits per branch encode the prefix of emitted events and its length.
The two result bits record branch membership. No total event order is added.
-/

veil module K7PLParallelExecution

immutable individual earlyJoin : Bool

individual left1 : Bool
individual left2 : Bool
individual right1 : Bool
individual right2 : Bool
individual joined : Bool
individual resultL : Bool
individual resultR : Bool
individual published : Bool

#gen_state

after_init {
  left1 := false
  left2 := false
  right1 := false
  right2 := false
  joined := false
  resultL := false
  resultR := false
  published := false
}

action StepLeft {
  require ¬ joined ∧ ¬ left2
  left2 := left1
  left1 := true
}

action StepRight {
  require ¬ joined ∧ ¬ right2
  right2 := right1
  right1 := true
}

action JoinBranches {
  require ¬ joined ∧ (earlyJoin ∨ (left2 ∧ right2))
  joined := true
  resultL := true
  resultR := true
}

action PublishResults {
  require joined ∧ ¬ published
  published := true
}

invariant [CausalPredecessorsEmitted]
  ¬ earlyJoin → ((left2 → left1) ∧ (right2 → right1))

invariant [JoinRequiresAllBranches] joined → left2 ∧ right2

invariant [PublishedResultsComplete]
  ¬ earlyJoin → published → joined ∧ resultL ∧ resultR

action Stutter { pure () }

#gen_spec
#gen_executable

#model_check interpreted {} { earlyJoin := false }

set_option veil.violationIsError false in
  #model_check interpreted {} { earlyJoin := true }

end K7PLParallelExecution
