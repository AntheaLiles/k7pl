-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

set_option veil.smt.trust false

/-!
Both profiles start with all messages enqueued, so Enqueue is disabled.
Two matching pairs have ranks 8 and 14. The last selected pair is the
highest-ranked joined pair, or NoPair if neither has been joined.
PartialConsumeLeft uses the lowest remaining left message, matching the
observed TLC choice. Other CHOOSE implementations could select L2 first.
-/

veil module K7PLJoinPatterns

immutable individual allowPartial : Bool

individual l1 : Bool
individual l2 : Bool
individual r1 : Bool
individual r2 : Bool
individual cl1 : Bool
individual cl2 : Bool
individual cr1 : Bool
individual cr2 : Bool
individual pair1 : Bool
individual pair2 : Bool

#gen_state

after_init {
  l1 := true
  l2 := true
  r1 := true
  r2 := true
  cl1 := false
  cl2 := false
  cr1 := false
  cr2 := false
  pair1 := false
  pair2 := false
}

action Join1 {
  require l1 ∧ r1
  l1 := false
  r1 := false
  cl1 := true
  cr1 := true
  pair1 := true
}

action Join2 {
  require ¬ (l1 ∧ r1) ∧ l2 ∧ r2
  l2 := false
  r2 := false
  cl2 := true
  cr2 := true
  pair2 := true
}

action PartialConsumeLeft {
  require allowPartial ∧ (l1 ∨ l2)
  cl1 := cl1 || l1
  cl2 := cl2 || (!l1)
  l2 := l1 && l2
  l1 := false
}

invariant [Conservation]
  ¬ allowPartial → ((l1 ∨ cl1) ∧ (l2 ∨ cl2) ∧ (r1 ∨ cr1) ∧ (r2 ∨ cr2))

invariant [NoReconsumption]
  ¬ allowPartial → ¬ ((l1 ∧ cl1) ∨ (l2 ∧ cl2) ∨ (r1 ∧ cr1) ∨ (r2 ∧ cr2))

invariant [BalancedConsumption]
  ((cl1 ∨ cl2) ↔ (cr1 ∨ cr2)) ∧ ((cl1 ∧ cl2) ↔ (cr1 ∧ cr2))

invariant [JoinedPairsConsumed]
  ¬ allowPartial → ((pair1 → cl1 ∧ cr1) ∧ (pair2 → cl2 ∧ cr2))

action Stutter { pure () }

#gen_spec
#gen_executable

#model_check interpreted {} { allowPartial := false }

set_option veil.violationIsError false in
  #model_check interpreted {} { allowPartial := true }

end K7PLJoinPatterns
