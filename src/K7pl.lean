-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

import K7pl.Arith
import K7pl.Language.Syntax
import K7pl.GradeBudget
import K7pl.UsageScale
import K7pl.BudgetTransport
import K7pl.StructuralModes
import K7pl.MemoryRange
import K7pl.MemoryCapability
import K7pl.WhenBoundary
import K7pl.Semantics
import K7pl.Frontend.LayeredText
import K7pl.Frontend.Surface
import K7pl.Runtime.ExperimentalSubset
import K7pl.Runtime.NativeBoundary

/-!
# k7pl

Root module of the implementation: imports every maintained K7pl module.
The layered reader and experimental semantic subset are intentionally scoped
to their documented language fragments.
-/
