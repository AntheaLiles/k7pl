-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ReferencePaths
import Metatheory.OperationalCorrespondence

/-!
# Weak reduction correspondence for the reference encoding

Peters and van Glabbeek, Definitions 3.10, 3.12, Lemmas 3.14 and 4.3,
weak variant following Lemma 4.4, pp. 52–56, https://doi.org/10.4204/EPTCS.190.4.
Instantiate the transcribed characterisation with the scoped Boudol
encoding and structural congruence on target representatives. The
quotient version uses equality. Neither result supplies a K7PL
simulation, a labelled equivalence or full abstraction.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open OperationalCorrespondence

variable {N : Type} {p q r : Proc N}

theorem weak_representatives (N : Type) :
    Weak (Step false) (Step true) (encode (N := N)) (Cong true) :=
  ⟨fun h => ⟨_,complete_paths h,.refl _⟩,fun h => sound_modulo h⟩

theorem weak_classes (N : Type) :
    Weak (move false) (move true) (translation (N := N)) Eq := by
  constructor
  · intro s u h
    obtain ⟨a,rfl⟩ := Quotient.exists_rep s
    obtain ⟨b,rfl⟩ := Quotient.exists_rep u
    refine ⟨_,?_,rfl⟩
    rcases class_path_iff.mp h with k | path
    · exact class_path_iff.mpr (.inl (encode_congr k))
    · exact project_steps (complete_paths path)
  · intro s t h
    obtain ⟨u,i,j⟩ := sound_classes s t h
    exact ⟨u,_,i,j,rfl⟩

private theorem replay_congr (k : Cong true p q) (h : MultiStep (Step true) p r) :
    ∃ t, MultiStep (Step true) q t ∧ Cong true r t := by
  cases h with
  | refl => exact ⟨q,.refl _,k⟩
  | step a b => exact ⟨_,.step (.via (.symm k) a (.refl _)) b,.refl _⟩

theorem target_correspondence (N : Type) :
    CorrespondenceSimulation (MultiStep (Step true)) (Cong (N := N) true) := by
  intro p q k
  constructor
  · exact fun path => replay_congr k path
  · intro r path
    obtain ⟨v,h,l⟩ := replay_congr (.symm k) path
    exact ⟨v,r,h,.refl _,.symm l⟩

private theorem transfer_success (k : Cong true p q) (ok : May (Step true) p) : May (Step true) q := by
  obtain ⟨r,h,s⟩ := ok
  obtain ⟨v,l,c⟩ := replay_congr k h
  exact ⟨v,l,(immediate_congr c).mp s⟩

theorem target_observations (N : Type) :
    Observed (Cong (N := N) true) (OperationalCorrespondence.May (Step true) Immediate)
      (Diverges (Step true)) := by
  intro p q k
  refine ⟨⟨transfer_success k,transfer_success (.symm k)⟩,?_⟩
  intro run
  have eq : cls true p = cls true q := Quotient.sound k
  apply class_infinite_iff.mp
  rw [eq]
  exact class_infinite_iff.mpr run

theorem reference_witness (N : Type) :
    ∃ B, Witness (Step false) (Step true) (encode (N := N)) (Cong true) B ∧
      Observed B (Sum.elim (May (Step false)) (May (Step true)))
        (Sum.elim (Diverges (Step false)) (Diverges (Step true))) := by
  apply (success_divergence_iff _ _ _ _ Immediate Immediate).mp
  exact ⟨⟨weak_representatives N,⟨Cong.refl,fun a b => .trans a b⟩,target_correspondence N⟩,
    fun p => ⟨reachable_success p,reflect_divergence⟩,target_observations N⟩

#print axioms weak_representatives
#print axioms weak_classes
#print axioms target_correspondence
#print axioms target_observations
#print axioms reference_witness

end K7PL.Proofs.Metatheory.Boudol
