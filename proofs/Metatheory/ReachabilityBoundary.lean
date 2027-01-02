-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ReferencePaths
import Metatheory.PrivateFreshness

/-!
# Reachability of the closed self-payload control

Van Glabbeek, proof of Theorem 1, §4.3,
https://trustworthy.systems/publications/full_text/vanGlabbeek_18.pdf#page=6.
Keep the inert tail of the induction on classes. The local negative
control concerns the entire closed derivative up to congruence.
HandshakeSorts treats subterms independently. Aliasing for K7PL remains open.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc InertPaths

variable {N : Type}

theorem complete_privately {s : Classes false N} {t : Classes true N}
    (path : MultiStep (move true) (translation s) t) :
    ∃ r, MultiStep (move false) s r ∧ MultiStep privateMove t (translation r) :=
  private_tail (private_commutes N) (first_async (recognition N)) path

private theorem stationary {p q : Classes true N} (h : MultiStep privateMove p q)
    (stop : ∀ t, ¬ privateMove p t) : p = q := by
  cases h with
  | refl => rfl
  | step k _ => exact False.elim (stop _ k)

/-- If no private move is possible at the endpoint, the private tail
is empty. Any further ordinary step must then allow private completion. -/
theorem after_stationary {s : Classes false N} {p q : Proc N}
    (path : MultiStep (move true) (translation s) (cls true p))
    (stop : ¬ ∃ t, Inert p t) (step : Step true p q) :
    ∃ t, Inert q t := by
  obtain ⟨r,_,endPath⟩ := complete_privately path
  have eq := stationary endPath (by
    intro t h
    obtain ⟨w,rfl⟩ := Quotient.exists_rep t
    exact stop ⟨w,hidden_iff.mp h.2⟩)
  obtain ⟨a,rfl⟩ := Quotient.exists_rep r
  have move' := (move_iff true).mpr step
  rw [eq] at move'
  obtain ⟨_,v,_,i,_⟩ := first_reaction (p := a) (q := q) ((move_iff true).mp move')
  exact ⟨v,i⟩

theorem self_payload_unreachable (s : Classes false N) :
    ¬ MultiStep (move true) (translation s) (cls true (selfAt N)) := by
  intro path
  obtain ⟨_,_,_,step,stop⟩ := self_payload_boundary_at N
  obtain ⟨v,i⟩ := after_stationary path stop step
  exact zero_no_inert v i

theorem no_self_endpoint (s t : Proc N) (path : MultiStep (Step true) (encode s) t) :
    ¬ Cong true t (selfAt N) := by
  intro h
  have eq : cls true t = cls true (selfAt N) := Quotient.sound h
  apply self_payload_unreachable (cls false s)
  rw [← eq]
  exact project_steps path

#print axioms InertPaths.private_tail
#print axioms self_payload_boundary_at
#print axioms zero_no_inert
#print axioms complete_privately
#print axioms after_stationary
#print axioms self_payload_unreachable
#print axioms no_self_endpoint

end K7PL.Proofs.Metatheory.Boudol
