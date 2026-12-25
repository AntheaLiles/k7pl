-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

import K7pl.Runtime.ExperimentalSubset

namespace RuntimeSubsetTest

open K7pl.Runtime.ExperimentalSubset

/-- Runtime checks for the current executable arithmetic subset. -/
def tests : List (String × Bool) :=
  [("nested addition evaluates to six", evaluate sample == some (.integer 6)),
   ("comparison evaluates to true", evaluate (.lessThan (.integer 2) (.integer 3)) == some (.boolean true)),
   ("true selection evaluates its consequent", evaluate (.select (.boolean true) (.integer 7) (.integer 9)) == some (.integer 7)),
   ("false selection evaluates its alternative", evaluate (.select (.boolean false) (.integer 7) (.integer 9)) == some (.integer 9)),
   ("unchosen branch is not evaluated", evaluate (.select (.boolean true) (.integer 7) (.add (.boolean false) (.integer 1))) == some (.integer 7))]

#guard evaluate sample == some (.integer 6)
#guard successor? sample == some (.add (.integer 1) (.integer 5))
#guard evaluate (.select (.boolean false) (.integer 7) (.integer 9)) == some (.integer 9)
#guard HasType sample .int

end RuntimeSubsetTest
