-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ScopeMatching
import Metatheory.AsyncPaths

/-!
# Commuting private moves in the asynchronous reference calculus

Van Glabbeek, Lemma 9 and Corollaries 1–3, pp. 5–7,
https://trustworthy.systems/publications/full_text/vanGlabbeek_18.pdf#page=6.
The inert rule here is the scoped private pair of PrivateSteps.
The corollaries use the unchanged target relation on classes.
They assert existence of paths, without a fairness or scheduling claim.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open InertPaths

variable {N : Type} {p q t : Proc N} {a b c : Classes true N}

theorem private_square (ok : Async p) (i : Inert p q) (j : Step true p t) (different : ¬ Cong true t q) :
    ∃ v, Step true q v ∧ Inert t v :=
  (outcome_of_matching (scope_matching N) ok i j).resolve_left (fun h => different (.symm h))

theorem private_commutes (N : Type) : Commutes (move true) (privateMove (N := N)) :=
  commute_async (scope_matching N)

theorem one_private {n : Nat} (i : privateMove a b) (path : Within (move true) n a c) :
    Within (move true) n b c ∨ ∃ d, Within (move true) n b d ∧ privateMove c d :=
  one (private_commutes N) i path

theorem many_private {n : Nat} (chain : MultiStep privateMove a b) (path : Within (move true) n a c) :
    ∃ d, Within (move true) n b d ∧ MultiStep privateMove c d :=
  many (private_commutes N) chain path

theorem infinite_private (i : privateMove a b) (run : Infinite (move true) a) : Infinite (move true) b :=
  infinite_after (private_commutes N) i run

/-- The infinite-path result also holds from the specified representative. -/
theorem infinite_private_step (ok : Async p) (i : Inert p q) (run : Infinite (Step true) p) :
    Infinite (Step true) q :=
  class_infinite_iff.mp (infinite_private (a := cls true p) ⟨ok,hidden_iff.mpr i⟩ (class_infinite_iff.mpr run))

/-- Theorems 1–3 still need the source reconstruction of Lemma 7. -/
theorem consequences_of_recognition (origin : Recognition N) (s : Proc N) :
    (∀ v, MultiStep (Step true) (encode s) v →
      ∃ r, MultiStep (Step false) s r ∧
        (Cong true v (encode r) ∨ MultiStep (Step true) v (encode r))) ∧
    (Infinite (Step true) (encode s) → Infinite (Step false) s) ∧
    (May (Step true) (encode s) ↔ May (Step false) s) :=
  ⟨fun _ h => sound_of_matching origin (scope_matching N) h,
    divergence_of_matching origin (scope_matching N),success_of_matching origin (scope_matching N) s⟩

#print axioms private_square
#print axioms private_commutes
#print axioms one_private
#print axioms many_private
#print axioms infinite_private
#print axioms infinite_private_step
#print axioms consequences_of_recognition

end K7PL.Proofs.Metatheory.Boudol
