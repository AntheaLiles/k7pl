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

universe u
variable {S T : Type u}

def Preordered {A : Type u} (R : A → A → Prop) : Prop :=
  (∀ a, R a a) ∧ ∀ {a b c}, R a b → R b c → R a c

/-- Peters and van Glabbeek, Definition 3.12 (weak reduction correspondence simulation).
The second match allows a further path from the derivative. This predicate is a parameter
of the published characterization, with no simulation of a K7PL translation established. -/
def CorrespondenceSimulation {A : Type u} (path R : A → A → Prop) : Prop :=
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

private theorem induced_correct (src : S → S → Prop) (tgt : T → T → Prop)
    (enc : S → T) (R : T → T → Prop) (w : Weak src tgt enc R)
    (pre : Preordered R) (sim : CorrespondenceSimulation (MultiStep tgt) R) :
    Preordered (induced enc R) ∧ CorrespondenceSimulation (Path src tgt) (induced enc R) := by
  obtain ⟨complete, sound⟩ := w
  obtain ⟨reflR, transR⟩ := pre
  constructor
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

/-- Lemma 3.14, including the target preorder and correspondence simulation on the left of the equivalence. -/
theorem weak_iff (src : S → S → Prop) (tgt : T → T → Prop) (enc : S → T) (R : T → T → Prop) :
    (Weak src tgt enc R ∧ Preordered R ∧ CorrespondenceSimulation (MultiStep tgt) R) ↔
    ∃ B : S ⊕ T → S ⊕ T → Prop,
      (∀ s, B (.inl s) (.inr (enc s))) ∧
      (∀ t u, B (.inr t) (.inr u) ↔ R t u) ∧
      (∀ s t, B (.inl s) (.inr t) → R (enc s) t) ∧
      Preordered B ∧ CorrespondenceSimulation (Path src tgt) B := by
  constructor
  · rintro ⟨w, pre, sim⟩
    exact ⟨induced enc R, fun s => pre.1 (enc s), fun _ _ => Iff.rfl, fun _ _ h => h,
      induced_correct src tgt enc R w pre sim⟩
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

/-- Definition 3.5. Success can be reached in zero or more reductions. -/
def May {A : Type u} (step : A → A → Prop) (ok : A → Prop) (a : A) :=
  ∃ b, MultiStep step a b ∧ ok b

/-- An infinite execution must make a real step at every index. -/
def Diverges {A : Type u} (step : A → A → Prop) (a : A) :=
  ∃ f : Nat → A, f 0 = a ∧ ∀ n, step (f n) (f (n + 1))

/-- The extra observation conditions on the witness in §4.2.
Each summand uses its own paths, including for divergence. -/
def Observed {A : Type u} (R : A → A → Prop) (success diverges : A → Prop) :=
  ∀ {p q}, R p q → (success p ↔ success q) ∧ (diverges q → diverges p)

def Witness (src : S → S → Prop) (tgt : T → T → Prop) (enc : S → T) (R : T → T → Prop)
    (B : S ⊕ T → S ⊕ T → Prop) :=
  (∀ s, B (.inl s) (.inr (enc s))) ∧
  (∀ t u, B (.inr t) (.inr u) ↔ R t u) ∧
  (∀ s t, B (.inl s) (.inr t) → R (enc s) t) ∧
  Preordered B ∧ CorrespondenceSimulation (Path src tgt) B

variable (src : S → S → Prop) (tgt : T → T → Prop) (enc : S → T) (R : T → T → Prop)

private theorem with_observations (p d : S → Prop) (q e : T → Prop) :
    ((Weak src tgt enc R ∧ Preordered R ∧ CorrespondenceSimulation (MultiStep tgt) R) ∧
      (∀ s, (p s ↔ q (enc s)) ∧ (e (enc s) → d s)) ∧ Observed R q e) ↔
    ∃ B, Witness src tgt enc R B ∧ Observed B (Sum.elim p q) (Sum.elim d e) := by
  constructor
  · rintro ⟨⟨w, pre, sim⟩, graph, obs⟩
    refine ⟨induced enc R, ⟨fun s => pre.1 _, fun _ _ => Iff.rfl, fun _ _ h => h,
      induced_correct src tgt enc R w pre sim⟩, ?_⟩
    rintro (s | t) (u | v) h
    · change s = u at h
      subst u
      exact ⟨Iff.rfl, id⟩
    · obtain ⟨hq, hd⟩ := obs (show R (enc s) v from h)
      exact ⟨(graph s).1.trans hq, fun dv => (graph s).2 (hd dv)⟩
    · exact False.elim h
    · exact obs (show R t v from h)
  · rintro ⟨B, wit, obs⟩
    exact ⟨(weak_iff src tgt enc R).mpr ⟨B, wit⟩, fun s => obs (wit.1 s),
      fun {t u} h => obs ((wit.2.1 t u).mpr h)⟩

/-- Peters and van Glabbeek, Lemma 4.3. No divergence hypothesis. -/
theorem success_iff (okS : S → Prop) (okT : T → Prop) :
    ((Weak src tgt enc R ∧ Preordered R ∧ CorrespondenceSimulation (MultiStep tgt) R) ∧
      (∀ s, May src okS s ↔ May tgt okT (enc s)) ∧
      (∀ {t u}, R t u → (May tgt okT t ↔ May tgt okT u))) ↔
    ∃ B, Witness src tgt enc R B ∧
      ∀ {p q}, B p q → (Sum.elim (May src okS) (May tgt okT) p ↔
        Sum.elim (May src okS) (May tgt okT) q) := by
  have lemma43 := with_observations src tgt enc R (May src okS) (fun _ => False)
    (May tgt okT) (fun _ => False)
  constructor
  · rintro ⟨w, front, target⟩
    obtain ⟨B, wit, obs⟩ := lemma43.mp ⟨w, fun s => ⟨front s, id⟩, fun h => ⟨target h, id⟩⟩
    exact ⟨B, wit, fun h => (obs h).1⟩
  · rintro ⟨B, wit, obs⟩
    exact ⟨(weak_iff src tgt enc R).mpr ⟨B, wit⟩, fun s => obs (wit.1 s),
      fun {t u} h => obs ((wit.2.1 t u).mpr h)⟩

/-- Weak variant explicitly stated after Lemma 4.4, p. 56.
The target preorder itself must also reflect divergence. -/
theorem success_divergence_iff (okS : S → Prop) (okT : T → Prop) :
    ((Weak src tgt enc R ∧ Preordered R ∧ CorrespondenceSimulation (MultiStep tgt) R) ∧
      (∀ s, (May src okS s ↔ May tgt okT (enc s)) ∧ (Diverges tgt (enc s) → Diverges src s)) ∧
      Observed R (May tgt okT) (Diverges tgt)) ↔
    ∃ B, Witness src tgt enc R B ∧
      Observed B (Sum.elim (May src okS) (May tgt okT)) (Sum.elim (Diverges src) (Diverges tgt)) :=
  with_observations src tgt enc R _ _ _ _

end K7PL.Proofs.Metatheory.OperationalCorrespondence

#print axioms K7PL.Proofs.Metatheory.OperationalCorrespondence.weak_iff
#print axioms K7PL.Proofs.Metatheory.OperationalCorrespondence.success_iff
#print axioms K7PL.Proofs.Metatheory.OperationalCorrespondence.success_divergence_iff
