-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

set_option veil.smt.trust false

/-!
The four registered profiles fix one slot, two generations and two capabilities.
Each write has only one possible cell per capability. The four write bits record
the full (capability, cell, owner) triples. The two owners are encoded as false
for FibreA and true for FibreB. Transfer has exactly one different recipient.
Disjoint cells make NoOverlappingWriteRights true by construction.
The unauthorized-access bit records whether the natural counter is nonzero.
The first stale access already violates the selected invariant. No claims are
made about successors of this error in the unbounded control.
-/

veil module K7PLMemoryCapabilities

immutable individual wrap : Bool
immutable individual staleAccess : Bool
immutable individual revive : Bool

individual generation : Bool
individual active : Bool
individual staleZero : Bool
individual staleOne : Bool
individual unsafeReuse : Bool
individual unauthorized : Bool
individual validA : Bool
individual revokedA : Bool
individual everA : Bool
individual genA : Bool
individual ownerA : Bool
individual wroteAsAA : Bool
individual wroteAsBA : Bool
individual validB : Bool
individual revokedB : Bool
individual everB : Bool
individual genB : Bool
individual ownerB : Bool
individual wroteAsAB : Bool
individual wroteAsBB : Bool

#gen_state

after_init {
  generation := false
  active := false
  staleZero := false
  staleOne := false
  unsafeReuse := false
  unauthorized := false
  validA := false
  revokedA := false
  everA := false
  genA := false
  ownerA := false
  wroteAsAA := false
  wroteAsBA := false
  validB := false
  revokedB := false
  everB := false
  genB := false
  ownerB := true
  wroteAsAB := false
  wroteAsBB := false
}

action Allocate {
  require ¬ active
  require unsafeReuse ∨ (generation ∧ ¬ staleOne) ∨ (¬ generation ∧ ¬ staleZero)
  active := true
  unsafeReuse := false
}

action Destroy {
  require active
  active := false
  staleZero := staleZero || (!generation)
  staleOne := staleOne || generation
  revokedA := revokedA || validA
  everA := everA || validA
  validA := false
  revokedB := revokedB || validB
  everB := everB || validB
  validB := false
}

action ReuseSlot {
  require ¬ active
  require wrap ∨ ¬ generation
  unsafeReuse := unsafeReuse || (wrap && (if generation then staleZero else staleOne))
  generation := !generation
}

action GrantCapabilityA {
  require active
  require ¬ validA ∧ ¬ revokedA ∧ ¬ everA
  validA := true
  genA := generation
}

action TransferCapabilityA {
  require validA
  ownerA := !ownerA
}

action RevokeCapabilityA {
  require validA
  validA := false
  revokedA := true
  everA := true
}

action RestoreRevokedCapabilityA {
  require revive ∧ revokedA
  revokedA := false
  validA := true
}

action WriteCellA {
  require validA ∧ active ∧ genA = generation
  wroteAsAA := wroteAsAA || (!ownerA)
  wroteAsBA := wroteAsBA || ownerA
}

action StaleAccessA {
  require staleAccess ∧ revokedA
  unauthorized := true
}

action GrantCapabilityB {
  require active
  require ¬ validB ∧ ¬ revokedB ∧ ¬ everB
  validB := true
  genB := generation
}

action TransferCapabilityB {
  require validB
  ownerB := !ownerB
}

action RevokeCapabilityB {
  require validB
  validB := false
  revokedB := true
  everB := true
}

action RestoreRevokedCapabilityB {
  require revive ∧ revokedB
  revokedB := false
  validB := true
}

action WriteCellB {
  require validB ∧ active ∧ genB = generation
  wroteAsAB := wroteAsAB || (!ownerB)
  wroteAsBB := wroteAsBB || ownerB
}

action StaleAccessB {
  require staleAccess ∧ revokedB
  unauthorized := true
}

-- The negative configurations check only their declared invariant and TypeOK.
invariant [NoStaleEntityAlias]
  (¬ staleAccess ∧ ¬ revive ∧ active) →
    ((generation → ¬ staleOne) ∧ (¬ generation → ¬ staleZero))

invariant [ValidCapabilitiesMatchGeneration]
  (¬ wrap ∧ ¬ staleAccess ∧ ¬ revive) →
    ((validA → active ∧ genA = generation) ∧ (validB → active ∧ genB = generation))

invariant [NoCapabilityRevival]
  (¬ wrap ∧ ¬ staleAccess) → (¬ (validA ∧ everA) ∧ ¬ (validB ∧ everB))

invariant [NoUnauthorizedAccess]
  (¬ wrap ∧ ¬ revive) → ¬ unauthorized

action Stutter { pure () }

#gen_spec
#gen_executable

#model_check interpreted {}
    { wrap := false, staleAccess := false, revive := false }

set_option veil.violationIsError false in
  #model_check interpreted {}
    { wrap := true, staleAccess := false, revive := false }

set_option veil.violationIsError false in
  #model_check interpreted {}
    { wrap := false, staleAccess := true, revive := false }

set_option veil.violationIsError false in
  #model_check interpreted {}
    { wrap := false, staleAccess := false, revive := true }

end K7PLMemoryCapabilities
