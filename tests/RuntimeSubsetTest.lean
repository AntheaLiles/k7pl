-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

import K7pl.Runtime.ExperimentalSubset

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

end RuntimeSubsetTest
