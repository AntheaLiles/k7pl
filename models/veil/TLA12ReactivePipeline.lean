-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

set_option veil.smt.trust false

/-!
All three profiles start with both events delivered. ReceiveEvent is disabled
forever. Rank selects Event1 before Event2, with no redelivery. The handled
sequence is the ordered prefix of that length. Each version, the frame and
the unauthorized write count are encoded by two threshold bits (≥1, ≥2).
Each event creates exactly one patch. Only the outstanding patch can be
applied. Thus appliedTargets is the prefix ending at domVersion.
No delivery fairness, deadline, or pending-patch disposal rule is added.
-/

veil module K7PLReactivePipeline

immutable individual initialWriter : Bool
immutable individual canRevoke : Bool
immutable individual unsafeWrite : Bool

individual pendingOne : Bool
individual pendingTwo : Bool
individual handledOne : Bool
individual handledTwo : Bool
individual outOfOrder : Bool
individual domOne : Bool
individual domTwo : Bool
individual patchReady : Bool
individual baseOne : Bool
individual baseTwo : Bool
individual targetOne : Bool
individual targetTwo : Bool
individual writer : Bool
individual revoked : Bool
individual appliedRevoked : Bool
individual unauthorized : Bool
individual secondUnauthorized : Bool
individual frameOne : Bool
individual frameTwo : Bool
individual overrun : Bool

#gen_state

after_init {
  pendingOne := true
  pendingTwo := true
  handledOne := false
  handledTwo := false
  outOfOrder := false
  domOne := false
  domTwo := false
  patchReady := false
  baseOne := false
  baseTwo := false
  targetOne := false
  targetTwo := false
  writer := initialWriter
  revoked := false
  appliedRevoked := false
  unauthorized := false
  secondUnauthorized := false
  frameOne := false
  frameTwo := false
  overrun := false
}

action HandleEvent1 {
  require pendingOne ∧ ¬ patchReady
  pendingOne := false
  outOfOrder := outOfOrder || handledTwo
  handledOne := true
  patchReady := true
  baseOne := domOne
  baseTwo := domTwo
  targetOne := true
  targetTwo := false
}

action HandleEvent2 {
  require pendingTwo ∧ ¬ pendingOne ∧ ¬ patchReady
  pendingTwo := false
  handledTwo := true
  patchReady := true
  baseOne := domOne
  baseTwo := domTwo
  targetOne := true
  targetTwo := true
}

action ApplyPatch {
  require patchReady
  require baseOne = domOne ∧ baseTwo = domTwo
  require writer ∨ unsafeWrite
  domOne := targetOne
  domTwo := targetTwo
  patchReady := false
  secondUnauthorized := secondUnauthorized || (unauthorized && (!writer))
  unauthorized := unauthorized || (!writer)
  appliedRevoked := appliedRevoked || revoked
}

action RevokeWriterCapability {
  require canRevoke ∧ patchReady ∧ writer
  writer := false
  revoked := true
}

action AdvanceFrame {
  require ¬ frameTwo
  frameTwo := frameOne
  frameOne := true
  overrun := overrun || patchReady
}

invariant [EventConservation]
  ¬ unsafeWrite → (pendingOne ≠ handledOne ∧ pendingTwo ≠ handledTwo)

invariant [StreamOrderPreserved] ¬ unsafeWrite → ¬ outOfOrder

invariant [DOMWriteRequiresCapability]
  (¬ unsafeWrite ∨ ¬ initialWriter) → ¬ unauthorized

invariant [NoApplyAfterRevocation] initialWriter → ¬ appliedRevoked

invariant [PatchVersionConsistent]
  ¬ unsafeWrite → ((domOne → handledOne) ∧ (domTwo → handledTwo) ∧
    (patchReady → baseOne = domOne ∧ baseTwo = domTwo))

action Stutter { pure () }

#gen_spec
#gen_executable

#model_check interpreted {}
    { initialWriter := true, canRevoke := true, unsafeWrite := false }

set_option veil.violationIsError false in
  #model_check interpreted {}
    { initialWriter := false, canRevoke := false, unsafeWrite := true }

set_option veil.violationIsError false in
  #model_check interpreted {}
    { initialWriter := true, canRevoke := true, unsafeWrite := true }

end K7PLReactivePipeline
