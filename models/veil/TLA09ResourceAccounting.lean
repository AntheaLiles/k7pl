-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

set_option veil.smt.trust false

/-!
Threshold n means a count of at least n. All configurations permit at most
four uses (budget four, or grade caps 1+1+2 for the overdraw control).
Only FibreA can consume Lin or Aff. Track usage of Unr separately by fibre.
Remaining budget decodes as initial budget (two for overdraw and four
otherwise) minus paid. Cost is a separate tally of unit charges.
-/

veil module TLA09ResourceAccounting

immutable individual overuse : Bool
immutable individual overdraw : Bool

individual lin1 : Bool
individual lin2 : Bool
individual lin3 : Bool
individual lin4 : Bool
individual aff1 : Bool
individual aff2 : Bool
individual aff3 : Bool
individual aff4 : Bool
individual unrA1 : Bool
individual unrA2 : Bool
individual unrA3 : Bool
individual unrA4 : Bool
individual unrB1 : Bool
individual unrB2 : Bool
individual unrB3 : Bool
individual unrB4 : Bool
individual unr1 : Bool
individual unr2 : Bool
individual unr3 : Bool
individual unr4 : Bool
individual cost1 : Bool
individual cost2 : Bool
individual cost3 : Bool
individual cost4 : Bool
individual paid1 : Bool
individual paid2 : Bool
individual paid3 : Bool
individual paid4 : Bool
individual finished : Bool

#gen_state

after_init {
  lin1 := false
  lin2 := false
  lin3 := false
  lin4 := false
  aff1 := false
  aff2 := false
  aff3 := false
  aff4 := false
  unrA1 := false
  unrA2 := false
  unrA3 := false
  unrA4 := false
  unrB1 := false
  unrB2 := false
  unrB3 := false
  unrB4 := false
  unr1 := false
  unr2 := false
  unr3 := false
  unr4 := false
  cost1 := false
  cost2 := false
  cost3 := false
  cost4 := false
  paid1 := false
  paid2 := false
  paid3 := false
  paid4 := false
  finished := false
}

action UseLin {
  require ¬ finished ∧ (overdraw ∨ ¬ paid4) ∧ (overuse ∨ ¬ lin1)
  lin4 := lin3
  lin3 := lin2
  lin2 := lin1
  lin1 := true
  paid4 := paid3
  paid3 := paid2
  paid2 := paid1
  paid1 := true
  cost4 := cost3
  cost3 := cost2
  cost2 := cost1
  cost1 := true
}

action UseAff {
  require ¬ finished ∧ (overdraw ∨ ¬ paid4) ∧ (overuse ∨ ¬ aff1)
  aff4 := aff3
  aff3 := aff2
  aff2 := aff1
  aff1 := true
  paid4 := paid3
  paid3 := paid2
  paid2 := paid1
  paid1 := true
  cost4 := cost3
  cost3 := cost2
  cost2 := cost1
  cost1 := true
}

action UseUnrA {
  require ¬ finished ∧ (overdraw ∨ ¬ paid4) ∧ (overuse ∨ ¬ unr2)
  unrA4 := unrA3
  unrA3 := unrA2
  unrA2 := unrA1
  unrA1 := true
  unr4 := unr3
  unr3 := unr2
  unr2 := unr1
  unr1 := true
  paid4 := paid3
  paid3 := paid2
  paid2 := paid1
  paid1 := true
  cost4 := cost3
  cost3 := cost2
  cost2 := cost1
  cost1 := true
}

action UseUnrB {
  require ¬ finished ∧ (overdraw ∨ ¬ paid4) ∧ (overuse ∨ ¬ unr2)
  unrB4 := unrB3
  unrB3 := unrB2
  unrB2 := unrB1
  unrB1 := true
  unr4 := unr3
  unr3 := unr2
  unr2 := unr1
  unr1 := true
  paid4 := paid3
  paid3 := paid2
  paid2 := paid1
  paid1 := true
  cost4 := cost3
  cost3 := cost2
  cost2 := cost1
  cost1 := true
}

action Finish {
  require ¬ finished ∧ lin1
  finished := true
}

invariant [UsageWithinGrade] ¬ lin2 ∧ ¬ aff2 ∧ ¬ unr3
invariant [BudgetNonNegative] overdraw → ¬ paid3
invariant [BudgetAccounting] (paid1 ↔ cost1) ∧ (paid2 ↔ cost2) ∧ (paid3 ↔ cost3) ∧ (paid4 ↔ cost4)
invariant [LinearBindingsConsumedAtFinish] finished → lin1

action Stutter { pure () }

#gen_spec
#gen_executable

#model_check interpreted {} { overuse := false, overdraw := false }

set_option veil.violationIsError false in
  #model_check interpreted {} { overuse := true, overdraw := false }

set_option veil.violationIsError false in
  #model_check interpreted {} { overuse := false, overdraw := true }

end TLA09ResourceAccounting
