-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.SourceRecognition
import Metatheory.PrivateCommutation

/-!
# Operational results for the scoped Boudol reference translation

Van Glabbeek, Lemma 8, Observation 4 and Theorems 1–3, pp. 5–7,
https://trustworthy.systems/publications/full_text/vanGlabbeek_18.pdf#page=6.
Theorem 1 is stated here modulo final structural congruence, with literal
completion for the two private steps of the initial reaction. See
LiteralCompletion for the obstruction at arbitrary representatives.
No K7PL time channel, join rule, session or scheduler occurs here.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open InertPaths

variable {N : Type} {p q : Proc N}

/-- Lemma 8 and Observation 4, for every derivative of the first target step. -/
theorem first_reaction (h : Step true (encode p) q) :
    ∃ r t, Step false p r ∧ Inert q t ∧ Inert t (encode r) :=
  recover_first (preparation N) (recognition N) h

/-- Finite iteration of Lemma 3. -/
theorem complete_paths (h : MultiStep (Step false) p q) :
    MultiStep (Step true) (encode p) (encode q) := by
  induction h with
  | refl => exact .refl _
  | step k _ i =>
    obtain ⟨_,_,a,b,c⟩ := three_steps k
    exact .step a (.step b (.step c i))

/-- Theorem 1 on classes. The continuation ends at the translated class. -/
theorem sound_classes (s : Classes false N) : ClassCompletion s :=
  (paths_of_matching (recognition N) (scope_matching N) s).1

/-- On representatives either final congruence suffices, or a further path
can end at the actual translation. The first alternative cannot be dropped. -/
theorem finish_or_congruent (h : MultiStep (Step true) (encode p) q) :
    ∃ r, MultiStep (Step false) p r ∧
      (Cong true q (encode r) ∨ MultiStep (Step true) q (encode r)) :=
  lift_completion (sound_classes (cls false p)) h

theorem sound_modulo (h : MultiStep (Step true) (encode p) q) :
    ∃ r t, MultiStep (Step false) p r ∧ MultiStep (Step true) q t ∧ Cong true (encode r) t := by
  obtain ⟨r,src,finish⟩ := finish_or_congruent h
  rcases finish with eq | path
  · exact ⟨r,q,src,.refl _,.symm eq⟩
  · exact ⟨r,encode r,src,path,.refl _⟩

/-- Theorem 2. Infinite paths count actual reductions, not structural changes. -/
theorem reflect_divergence (h : Infinite (Step true) (encode p)) :
    Infinite (Step false) p :=
  divergence_of_matching (recognition N) (scope_matching N) h

/-- Theorem 3 uses existential reachability, including zero steps. -/
theorem reachable_success (p : Proc N) :
    May (Step false) p ↔ May (Step true) (encode p) :=
  (lift_success p (sound_classes (cls false p))).symm

#print axioms first_reaction
#print axioms complete_paths
#print axioms sound_classes
#print axioms finish_or_congruent
#print axioms sound_modulo
#print axioms reflect_divergence
#print axioms reachable_success

end K7PL.Proofs.Metatheory.Boudol
