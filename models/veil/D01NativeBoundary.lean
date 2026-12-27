-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

set_option veil.smt.trust false

/-!
The two bits nativeEvent and eventDetail encode Init (00), ConformingCall
(01), NativeWriteRejected (10) and NativeWriteBypass (11). The remaining
two bits embed the D01 value set. Both arguments of each action are explicit.
The projection to the two K cells is formalised in K7pl.Runtime.NativeBoundary.
-/

veil module D01NativeBoundary

immutable individual enforced : Bool

individual protectedValue : Bool
individual serviceValue : Bool
individual nativeEvent : Bool
individual eventDetail : Bool

#gen_state

after_init {
  protectedValue := false
  serviceValue := false
  nativeEvent := false
  eventDetail := false
}

action ConformingCall0 {
  serviceValue := false
  nativeEvent := false
  eventDetail := true
}

action ConformingCall1 {
  serviceValue := true
  nativeEvent := false
  eventDetail := true
}

action NativeWrite0 {
  protectedValue := enforced && protectedValue
  nativeEvent := true
  eventDetail := !enforced
}

action NativeWrite1 {
  protectedValue := protectedValue || (!enforced)
  nativeEvent := true
  eventDetail := !enforced
}

action Stutter { pure () }

invariant [ProtectedIntegrity] ¬ protectedValue

#gen_spec
#gen_executable

#model_check interpreted {} { enforced := true }

set_option veil.violationIsError false in
  #model_check interpreted {} { enforced := false }

end D01NativeBoundary
