-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.MultiStep

/-!
# Weak operational correspondence

K. Peters and R. J. van Glabbeek (2015), Analysing and Comparing Encodability
Criteria, Definitions 3.10, 3.12 and Lemma 3.14, pp. 52–53.
Key: petersAnalysingEncodability2015. https://doi.org/10.4204/EPTCS.190.4
Companion Isabelle theory OperationalCorrespondence, lemma
WOC_wrt_preorder_iff_reduction_correspondence_simulation.

The two sorts form a disjoint sum. Paths stay in their own summand.
The target preorder lets us write the induced relation directly, without
taking its transitive closure again. Only unlabelled reductions are used.
-/

namespace K7PL.Proofs.Metatheory.OperationalCorrespondence

variable {S T : Type}

def Preordered {A : Type} (R : A → A → Prop) : Prop :=
  (∀ a, R a a) ∧ ∀ {a b c}, R a b → R b c → R a c

/-- Peters and van Glabbeek, Definition 3.12 (weak reduction correspondence simulation).
The second match allows a further path from the derivative. This predicate is a parameter
of the published characterization, with no simulation of a K7PL translation established. -/
def CorrespondenceSimulation {A : Type} (path R : A → A → Prop) : Prop :=
  ∀ {p q}, R p q →
    (∀ {p'}, path p p' → ∃ q', path q q' ∧ R p' q') ∧
    (∀ {q'}, path q q' → ∃ p' q'', path p p' ∧ path q' q'' ∧ R p' q'')

/-- Definition 3.10, last variant. Both paths include zero reductions. -/
def Weak (src : S → S → Prop) (tgt : T → T → Prop) (enc : S → T) (R : T → T → Prop) : Prop :=
  (∀ {s s'}, MultiStep src s s' → ∃ t, MultiStep tgt (enc s) t ∧ R (enc s') t) ∧
  (∀ {s t}, MultiStep tgt (enc s) t →
    ∃ s' t', MultiStep src s s' ∧ MultiStep tgt t t' ∧ R (enc s') t')

inductive Path (src : S → S → Prop) (tgt : T → T → Prop) : S ⊕ T → S ⊕ T → Prop where
  | left {s s'} : MultiStep src s s' → Path src tgt (.inl s) (.inl s')
  | right {t t'} : MultiStep tgt t t' → Path src tgt (.inr t) (.inr t')

def induced (enc : S → T) (R : T → T → Prop) : S ⊕ T → S ⊕ T → Prop
  | .inl s, .inl s' => s = s'
  | .inl s, .inr t => R (enc s) t
  | .inr _, .inl _ => False
  | .inr t, .inr t' => R t t'

/-- Lemma 3.14, including the target preorder and correspondence simulation on the left of the equivalence. -/
theorem weak_iff (src : S → S → Prop) (tgt : T → T → Prop) (enc : S → T) (R : T → T → Prop) :
    (Weak src tgt enc R ∧ Preordered R ∧ CorrespondenceSimulation (MultiStep tgt) R) ↔
    ∃ B : S ⊕ T → S ⊕ T → Prop,
      (∀ s, B (.inl s) (.inr (enc s))) ∧
      (∀ t u, B (.inr t) (.inr u) ↔ R t u) ∧
      (∀ s t, B (.inl s) (.inr t) → R (enc s) t) ∧
      Preordered B ∧ CorrespondenceSimulation (Path src tgt) B := by
  constructor
  · rintro ⟨⟨complete, sound⟩, ⟨reflR, transR⟩, sim⟩
    refine ⟨induced enc R, fun s => reflR (enc s), fun _ _ => Iff.rfl, fun _ _ h => h, ?_, ?_⟩
    · constructor
      · rintro (s | t)
        · exact rfl
        · exact reflR t
      · rintro (a | a) (b | b) (c | c) h k <;> simp only [induced] at *
        · exact h.trans k
        · exact h.symm ▸ k
        · exact transR h k
        · exact transR h k
    · rintro (s | t) (u | v) h
      · change s = u at h
        subst u
        constructor
        · rintro _ ⟨p⟩
          exact ⟨_, .left p, rfl⟩
        · rintro _ ⟨p⟩
          exact ⟨_, _, .left p, .left (.refl _), rfl⟩
      · change R (enc s) v at h
        constructor
        · rintro _ ⟨p⟩
          obtain ⟨_, a, b⟩ := complete p
          obtain ⟨_, c, d⟩ := (sim h).1 a
          exact ⟨_, .right c, transR b d⟩
        · rintro _ (_ | p)
          obtain ⟨_, _, a, b, c⟩ := (sim h).2 p
          obtain ⟨_, _, d, e, g⟩ := sound a
          obtain ⟨_, i, j⟩ := (sim c).1 e
          have append : ∀ {x y z}, MultiStep tgt x y → MultiStep tgt y z → MultiStep tgt x z := by
            intro x y z xy yz
            induction xy with
            | refl => exact yz
            | step step _ ih => exact .step step (ih yz)
          exact ⟨_, _, .left d, .right (append b i), transR g j⟩
      · exact False.elim h
      · obtain ⟨forward, backward⟩ := sim (show R t v from h)
        constructor
        · rintro _ (_ | p)
          obtain ⟨_, a, b⟩ := forward p
          exact ⟨_, .right a, b⟩
        · rintro _ (_ | p)
          obtain ⟨_, _, a, b, c⟩ := backward p
          exact ⟨_, _, .right a, .right b, c⟩
  · rintro ⟨B, graph, restrict, compatible, ⟨reflB, transB⟩, sim⟩
    refine ⟨⟨?_, ?_⟩, ⟨fun t => (restrict t t).mp (reflB _), ?_⟩, ?_⟩
    · intro s s' p
      obtain ⟨_, (_ | a), b⟩ := (sim (graph s)).1 (.left p)
      exact ⟨_, a, compatible _ _ b⟩
    · intro s t p
      obtain ⟨_, _, ⟨a⟩, (_ | b), c⟩ := (sim (graph s)).2 (.right p)
      exact ⟨_, _, a, b, compatible _ _ c⟩
    · intro a b c h k
      exact (restrict a c).mp (transB ((restrict a b).mpr h) ((restrict b c).mpr k))
    · intro t u h
      obtain ⟨forward, backward⟩ := sim ((restrict t u).mpr h)
      constructor
      · intro t' p
        obtain ⟨_, (_ | a), b⟩ := forward (.right p)
        exact ⟨_, a, (restrict _ _).mp b⟩
      · intro u' p
        obtain ⟨_, _, (_ | a), (_ | b), c⟩ := backward (.right p)
        exact ⟨_, _, a, b, (restrict _ _).mp c⟩

end K7PL.Proofs.Metatheory.OperationalCorrespondence

#print axioms K7PL.Proofs.Metatheory.OperationalCorrespondence.weak_iff
