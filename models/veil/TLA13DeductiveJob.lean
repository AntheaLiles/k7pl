-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

set_option veil.smt.trust false

/-!
F0 is always known. Each of the two remaining facts is added once in
order. The iteration count is the number of these bits set and remaining
budget is three minus this count. RefuseOnBudget is therefore unreachable.
One status bit records each reachable status. F0 is published iff published.
-/

veil module K7PLDeductiveJob

immutable individual earlyPublish : Bool

individual ready : Bool
individual running : Bool
individual saturated : Bool
individual cancelled : Bool
individual failed : Bool
individual f1 : Bool
individual f2 : Bool
individual delta1 : Bool
individual delta2 : Bool
individual published : Bool
individual pub1 : Bool
individual pub2 : Bool

#gen_state

after_init {
  ready := true
  running := false
  saturated := false
  cancelled := false
  failed := false
  f1 := false
  f2 := false
  delta1 := false
  delta2 := false
  published := false
  pub1 := false
  pub2 := false
}

action StartJob {
  require ready
  ready := false
  running := true
  delta1 := true
}

action Iterate {
  require running ∧ (delta1 ∨ delta2)
  f1 := f1 || delta1
  f2 := f2 || delta2
  delta2 := delta1
  delta1 := false
}

action MarkSaturated {
  require running ∧ ¬ delta1 ∧ ¬ delta2
  running := false
  saturated := true
}

action CancelJob {
  require ready ∨ running
  ready := false
  running := false
  cancelled := true
}

action FailJob {
  require ready ∨ running
  ready := false
  running := false
  failed := true
}

action PublishResult {
  require ¬ published ∧ (saturated ∨ (earlyPublish ∧ running))
  published := true
  pub1 := f1
  pub2 := f2
}

invariant [PublishedImpliesSaturated] published → saturated

invariant [PublishedResultIsKnown]
  ¬ earlyPublish → published → ((pub1 → f1) ∧ (pub2 → f2))

invariant [SaturatedMeansClosed] ¬ earlyPublish → saturated → f1 ∧ f2
invariant [CancelledNotPublished] ¬ earlyPublish → cancelled → ¬ published
invariant [FailedNotPublished] ¬ earlyPublish → failed → ¬ published

action Stutter { pure () }

#gen_spec
#gen_executable

#model_check interpreted {} { earlyPublish := false }

set_option veil.violationIsError false in
  #model_check interpreted {} { earlyPublish := true }

end K7PLDeductiveJob
