-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

set_option veil.smt.trust false

/-!
The six phase bits are exclusive. Capability ownership is tracked separately
from alias presence because revocation need not destroy a stale alias.
-/

veil module K7PLForeignBoundary

immutable individual retainAlias : Bool
immutable individual allowStale : Bool

individual idle : Bool
individual inCall : Bool
individual returned : Bool
individual failed : Bool
individual revoked : Bool
individual acked : Bool
individual callerOwned : Bool
individual foreignOwned : Bool
individual capRevoked : Bool
individual callerAlias : Bool
individual foreignAlias : Bool
individual accessed : Bool
individual written : Bool
individual stale : Bool

#gen_state

after_init {
  idle := true
  inCall := false
  returned := false
  failed := false
  revoked := false
  acked := false
  callerOwned := true
  foreignOwned := false
  capRevoked := false
  callerAlias := true
  foreignAlias := false
  accessed := false
  written := false
  stale := false
}

action TransferCapability {
  require idle ∧ callerOwned
  idle := false
  inCall := true
  callerOwned := false
  foreignOwned := true
  callerAlias := retainAlias
  foreignAlias := true
}

action CallerUse {
  require inCall ∧ callerAlias ∧ ¬ accessed
  accessed := true
}

action ForeignUse {
  require (inCall ∨ returned) ∧ foreignOwned ∧ foreignAlias ∧ ¬ written
  written := true
}

action ReturnFromForeign {
  require inCall
  inCall := false
  returned := true
}

action FailForeignCall {
  require inCall
  inCall := false
  failed := true
}

action RevokeCapability {
  require (returned ∨ failed) ∧ foreignOwned
  returned := false
  failed := false
  revoked := true
  foreignOwned := false
  capRevoked := true
}

action AcknowledgeRevocation {
  require revoked ∧ capRevoked
  revoked := false
  acked := true
}

action StaleForeignUse {
  require acked ∧ capRevoked ∧ foreignAlias ∧ allowStale ∧ ¬ stale
  stale := true
}

invariant [NoCallerUseDuringExclusiveCall] ¬ allowStale → ¬ accessed
invariant [NoForeignUseAfterAcknowledgement] ¬ retainAlias → ¬ stale
invariant [RevokedCapabilityNotOwned]
  ¬ retainAlias ∧ ¬ allowStale ∧ capRevoked → revoked ∨ acked

action Stutter { pure () }

#gen_spec
#gen_executable

#model_check interpreted {} { retainAlias := false, allowStale := false }

set_option veil.violationIsError false in
  #model_check interpreted {} { retainAlias := true, allowStale := false }

set_option veil.violationIsError false in
  #model_check interpreted {} { retainAlias := false, allowStale := true }

end K7PLForeignBoundary
