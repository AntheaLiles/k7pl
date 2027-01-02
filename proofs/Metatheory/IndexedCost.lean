-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
Kura, Gaboardi, Sekiyama and Unno, kuraCategoryTheoreticFrameworkDependent2026,
p. 5, loop_cost. https://arxiv.org/pdf/2601.14846#page=5
Arithmetic of the stated dependent effect and impossibility of a finite
uniform bound. This does not encode their type system or K7PL evaluation.
-/

namespace K7PL.Proofs.Metatheory.IndexedCost

def ticks (n x : Int) : Nat := (n - x).toNat

theorem done (n x : Int) (h : n ≤ x) : ticks n x = 0 := by
  unfold ticks
  omega

theorem advance (n x : Int) (h : x < n) :
    ticks n x = 1 + ticks n (x + 1) := by
  unfold ticks
  omega

theorem no_uniform_bound (m : Nat) : ∃ n x : Int, m < ticks n x := by
  refine ⟨(m : Int) + 1, 0, ?_⟩
  unfold ticks
  omega

#print axioms done
#print axioms advance
#print axioms no_uniform_bound

end K7PL.Proofs.Metatheory.IndexedCost
