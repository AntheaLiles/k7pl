-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.WilkeCompiler

/-!
# Two presentations of existential recurrence

Carreiro et al., The Power of the Weak, p. 15:15, strict inclusion
after Corollary 3.12 (doi:10.1145/3372392). Compare Wilke (2001),
Example 1, Formula 2. The two diamonds in the former body need not
choose the same successor. The intermediate least fixed point supplies
a region from which a new finite search can always start.
-/

namespace K7PL.Proofs.Metatheory.Carreiro

open Wilke Wilke.Segments Wilke.Paths

variable {W Q : Type} (R : W → W → Prop) (P : W → Prop)

def search (X : W → Prop) : W → Prop :=
  least (fun Y w => (P w ∨ diamond R Y w) ∧ diamond R X w)

private theorem next {X : W → Prop} {w : W} (h : search R P X w) : diamond R X w :=
  h (diamond R X) (fun _ t => t.2)

private theorem again {X : W → Prop} {w : W} (h : search R P X w) :
    eventually R (fun v => search R P X v ∧ P v) w := by
  intro Y closed
  apply (h (fun v => search R P X v ∧ Y v) ?_).2
  rintro v ⟨step,go⟩
  have found : search R P X v := by
    intro Z pre
    apply pre v
    refine ⟨?_,go⟩
    rcases step with hit | ⟨u,e,t⟩
    · exact .inl hit
    · exact .inr ⟨u,e,t.1 Z pre⟩
  refine ⟨found,closed v ?_⟩
  rcases step with hit | ⟨u,e,t⟩
  · exact .inl ⟨found,hit⟩
  · exact .inr ⟨u,e,t.2⟩

theorem same_path (w : W) : greatest (search R P) w ↔ recurring R P w := by
  constructor
  · rintro ⟨X,start,post⟩
    refine ⟨search R P X,post w start,fun v hv => ?_⟩
    obtain ⟨u,e,t⟩ := next R P hv
    exact ⟨u,e,again R P (post u t)⟩
  · rintro ⟨Z,start,post⟩
    let Y := eventually R (fun v => Z v ∧ P v)
    have enter (v : W) (h : Z v) : Y v := by
      obtain ⟨u,e,t⟩ := post v h
      exact fun B cl => cl _ (.inr ⟨u,e,t B cl⟩)
    refine ⟨Y,enter w start,fun v hv B pre => ?_⟩
    apply (hv (fun s => Y s ∧ B s) ?_).2
    rintro s (⟨z,p⟩ | ⟨u,e,t⟩)
    · exact ⟨enter s z,pre s ⟨.inl p,post s z⟩⟩
    · exact ⟨fun C cl => cl _ (.inr ⟨u,e,t.1 C cl⟩),pre s ⟨.inr ⟨u,e,t.2⟩,u,e,t.1⟩⟩

def recurrence (q : Q) : Formula Q :=
  .nu (.mu (.both (.either (.pos q) (.diamond (.ref 0))) (.diamond (.ref 1))))

theorem recurrence_iff (K : Model W Q) (q : Q) (ρ : Env W) (w : W) :
    Sat K (recurrence q) ρ w ↔ Sat K (Compiler.recurrence q) ρ w :=
  same_path K.edge (fun v => K.holds v q) w

theorem visits_iff (K : Model W Q) (q : Q) (ρ : Env W) (w : W) :
    Sat K (recurrence q) ρ w ↔
      ∃ path, Paths.infinite K.edge w path ∧ ∀ i, ∃ j, i ≤ j ∧ K.holds (path j) q :=
  (recurrence_iff K q ρ w).trans (Paths.recurring_iff K.edge (fun v => K.holds v q) w)

#print axioms recurrence_iff
#print axioms visits_iff

end K7PL.Proofs.Metatheory.Carreiro
