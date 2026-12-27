-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

set_option veil.smt.trust false

/-!
The R9 profiles have one request, two actors and no reset. Each event
can occur at most once. Traces are recovered in order from sent, accepted,
requested, acknowledged and committed. Accept cannot follow RequestCancellation.
Consumed budgets are sent + requested for A and accepted + acknowledged +
committed for B. Acknowledgement and commitment are mutually exclusive.
The naive claim is checked only in the negative profile.
-/

veil module R9ActorCancellation

immutable individual naiveClaim : Bool

individual sent : Bool
individual accepted : Bool
individual requested : Bool
individual acknowledged : Bool
individual committed : Bool

#gen_state

after_init {
  sent := false
  accepted := false
  requested := false
  acknowledged := false
  committed := false
}

action Send {
  require ¬ sent
  sent := true
}

action Accept {
  require sent ∧ ¬ accepted ∧ ¬ requested
  accepted := true
}

action RequestCancellation {
  require sent ∧ ¬ requested ∧ ¬ committed
  requested := true
}

action CancelPending {
  require requested ∧ ¬ accepted ∧ ¬ acknowledged
  acknowledged := true
}

action InterruptAccepted {
  require requested ∧ accepted ∧ ¬ acknowledged ∧ ¬ committed
  acknowledged := true
}

action Commit {
  require accepted ∧ ¬ acknowledged ∧ ¬ committed
  committed := true
}

action Stutter { pure () }

invariant [BudgetInRange] ¬ (accepted ∧ acknowledged ∧ committed)
invariant [CancelAckSound] acknowledged → requested ∧ ¬ committed
invariant [CommitStateConsistent] committed → accepted ∧ sent ∧ ¬ acknowledged
invariant [NoCommitAfterCancelRequest] naiveClaim → requested → ¬ committed

#gen_spec
#gen_executable

#model_check interpreted {} { naiveClaim := false }

set_option veil.violationIsError false in
  #model_check interpreted {} { naiveClaim := true }

end R9ActorCancellation
