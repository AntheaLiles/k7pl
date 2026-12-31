-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

import K7pl.Runtime.ExperimentalSubset
import K7pl.Runtime.NativeBoundary

namespace RuntimeSubsetTest

open K7pl.Runtime.ExperimentalSubset

/-- A concrete configuration whose memory and trace are opaque to pure arithmetic. -/
def sampleConfiguration : Configuration Unit Unit :=
  { computation := sample, memory := (), trace := () }

/-- Runtime checks for the current executable arithmetic subset. -/
def tests : List (String × Bool) :=
  [("nested addition evaluates to six", evaluate sample == some (.integer 6)),
   ("comparison evaluates to true", evaluate (.lessThan (.integer 2) (.integer 3)) == some (.boolean true)),
   ("true selection evaluates its consequent", evaluate (.select (.boolean true) (.integer 7) (.integer 9)) == some (.integer 7)),
   ("false selection evaluates its alternative", evaluate (.select (.boolean false) (.integer 7) (.integer 9)) == some (.integer 9)),
   ("unchosen branch is not evaluated", evaluate (.select (.boolean true) (.integer 7) (.add (.boolean false) (.integer 1))) == some (.integer 7)),
   ("pure configuration successor preserves state and trace",
      configSuccessor? sampleConfiguration ==
        some { computation := .add (.integer 1) (.integer 5), memory := (), trace := () })]

/-- The lifted sample transition changes only its computation component. -/
theorem sample_configuration_step :
    ConfigStep sampleConfiguration
      { computation := .add (.integer 1) (.integer 5), memory := (), trace := () } :=
  .pure sample (.add (.integer 1) (.integer 5)) () () sample_first_step

#guard evaluate sample == some (.integer 6)
#guard successor? sample == some (.add (.integer 1) (.integer 5))
#guard evaluate (.select (.boolean false) (.integer 7) (.integer 9)) == some (.integer 9)
theorem sample_is_well_typed : HasType sample .int := sample_typed
#guard configSuccessor? sampleConfiguration ==
  some { computation := .add (.integer 1) (.integer 5), memory := (), trace := () }

private def bad : Expr := .add (.boolean false) (.integer 1)

#guard classify? sample == some .int
#guard classify? bad == none
#guard classify? (.select (.boolean true) (.integer 7) bad) == none
#guard classify? (.select (.boolean true) (.integer 7) (.boolean true)) == none
#guard successor? (.select (.boolean false) bad sample) == some sample
#guard successor? (.select (.boolean true) sample bad) == some sample
#guard successor? (.select (.lessThan (.integer 1) (.integer 2)) sample bad) ==
  some (.select (.boolean true) sample bad)
#guard evaluate (.select (.boolean false) bad sample) == some (.integer 6)
#guard evaluate bad == none
#guard evaluate (.add (.integer 9223372036854775807) (.integer 1)) ==
  some (.integer 9223372036854775808)
#guard evaluate (.add (.integer (-9223372036854775808)) (.integer (-1))) ==
  some (.integer (-9223372036854775809))
#guard evaluate (.lessThan (.integer (-9223372036854775809)) (.integer (-9223372036854775808))) ==
  some (.boolean true)
#guard evaluate (.lessThan sample sample) == some (.boolean false)
#guard evaluate (.select (.integer 1) sample sample) == none
#guard evaluate (.lessThan (.integer 0) (.boolean false)) == none

-- A Boolean is a KResult. The deterministic Lean strategy stops at the
-- invalid left operand, while the strict relation can still reduce the right.
#guard successor? (.add (.boolean true) sample) == none
#guard evaluate (.add (.boolean true) sample) == none
example : StrictStep (.add (.boolean true) sample)
    (.add (.boolean true) (.add (.integer 1) (.integer 5))) :=
  .addRight (.chosen sample_first_step)
example : StrictStep (.lessThan sample sample)
    (.lessThan sample (.add (.integer 1) (.integer 5))) :=
  .ltRight (.chosen sample_first_step)

/-- A right-first step under a still-reducible left operand. -/
theorem right_first_context :
    StrictStep (.add sample (.add (.integer 2) (.integer 3))) (.add sample (.integer 5)) :=
  .addRight (.chosen (.addRoot 2 3))

#guard classify? (.select (.boolean false) bad bad) == none
#guard classify? (.select (.integer 1) sample sample) == none
#guard classify? (.lessThan sample (.integer 7)) == some .bool

open K7pl.Runtime.NativeBoundary

#guard execute initial (.conformingCall 1) = ⟨0, 1⟩
#guard execute initial (.nativeWrite true 1) = ⟨0, 0⟩
#guard execute initial (.nativeWrite false 1) = ⟨1, 0⟩
#guard execute ⟨-2, 4⟩ (.nativeWrite false (-5)) = ⟨-5, 4⟩

end RuntimeSubsetTest
