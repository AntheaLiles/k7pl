-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

set_option veil.smt.trust false

/-!
The service is idle before acceptance. Its other phases are recorded by
exclusive flags. Commit is guarded by the committed bit, so a separate
one-bit count suffices. Retry and timeout are independent observations.
-/

veil module K7PLCancellation

immutable individual postAck : Bool

individual sent : Bool
individual accepted : Bool
individual requested : Bool
individual acknowledged : Bool
individual committed : Bool
individual timeout : Bool
individual handling : Bool
individual cancelled : Bool
individual completed : Bool
individual failed : Bool
individual countOne : Bool
individual retry : Bool

#gen_state

after_init {
  sent := false
  accepted := false
  requested := false
  acknowledged := false
  committed := false
  timeout := false
  handling := false
  cancelled := false
  completed := false
  failed := false
  countOne := false
  retry := false
}

action SendRequest {
  require ¬ sent
  sent := true
}

action AcceptRequest {
  require sent ∧ ¬ accepted
  accepted := true
  handling := true
}

action RequestCancellation {
  require accepted ∧ handling ∧ ¬ requested
  requested := true
}

action AcknowledgeCancellation {
  require requested ∧ handling ∧ ¬ acknowledged ∧ ¬ committed
  acknowledged := true
  handling := false
  cancelled := true
}

action CommitEffect {
  require accepted ∧ ¬ committed
  require (handling ∧ ¬ acknowledged) ∨ (postAck ∧ cancelled ∧ acknowledged)
  committed := true
  countOne := true
  handling := false
  cancelled := false
  completed := true
}

action FailService {
  require accepted ∧ handling
  handling := false
  failed := true
}

action RetryRequest {
  require sent ∧ ¬ retry
  retry := true
}

action TimeoutRequest {
  require sent ∧ ¬ timeout
  timeout := true
}

invariant [EffectAtMostOnce] ¬ postAck → committed = countOne
invariant [AcknowledgedCancellationMeansNoCommit] acknowledged → ¬ committed
invariant [CommittedNotCancelled] ¬ postAck → committed → completed
invariant [TimeoutIsNotAcknowledgement] ¬ postAck → timeout ∧ ¬ acknowledged → ¬ cancelled

action Stutter { pure () }

#gen_spec
#gen_executable

#model_check interpreted {} { postAck := false }

set_option veil.violationIsError false in
  #model_check interpreted {} { postAck := true }

end K7PLCancellation
