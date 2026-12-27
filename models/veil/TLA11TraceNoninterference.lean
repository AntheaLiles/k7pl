-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

set_option veil.smt.trust false

/-!
One paired observation can be appended. Both low traces are empty until
completion. Then each is the singleton with its respective output bit.
High traces are separate singleton sets. There is no timing claim.
-/

veil module K7PLTraceNoninterference

immutable individual highInfluence : Bool

individual lowLeft : Bool
individual lowRight : Bool
individual highLeftSeen : Bool
individual highRightSeen : Bool
individual completed : Bool

#gen_state

after_init {
  lowLeft := false
  lowRight := false
  highLeftSeen := false
  highRightSeen := false
  completed := false
}

action RunPairedObservation {
  require ¬ completed
  lowLeft := false
  lowRight := highInfluence
  highLeftSeen := true
  highRightSeen := true
  completed := true
}

invariant [LowObservationEquality] completed → lowLeft = lowRight

action Stutter { pure () }

#gen_spec
#gen_executable

#model_check interpreted {} { highInfluence := false }

set_option veil.violationIsError false in
  #model_check interpreted {} { highInfluence := true }

end K7PLTraceNoninterference
