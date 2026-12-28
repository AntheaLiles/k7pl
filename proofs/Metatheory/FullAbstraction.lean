-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.OperationalCorrespondence

/-!
# Full abstraction with fixed source and target observations

Peters and van Glabbeek (2015), Analysing and Comparing Encodability
Criteria, Lemma 3.8, Lemmas 4.6–4.7 and Figure 2, pp. 51, 56–57.
Key: petersAnalysingEncodability2015. https://doi.org/10.4204/EPTCS.190.4

The middle variant of Definition 3.10 matches the actual derivative.
It does not grant another path from that derivative. No choice of a
contextual equivalence or of an operational semantics for K7PL is made.
-/

namespace K7PL.Proofs.Metatheory.FullAbstraction

open OperationalCorrespondence

variable {S T : Type}

def Full (enc : S → T) (rs : S → S → Prop) (rt : T → T → Prop) :=
  ∀ s u, rs s u ↔ rt (enc s) (enc u)

def Bridge (enc : S → T) (rs : S → S → Prop) (rt : T → T → Prop)
    (b : S ⊕ T → S ⊕ T → Prop) :=
  (∀ s, b (.inl s) (.inr (enc s)) ∧ b (.inr (enc s)) (.inl s)) ∧
  (∀ s u, b (.inl s) (.inl u) ↔ rs s u) ∧
  (∀ t v, b (.inr t) (.inr v) ↔ rt t v) ∧
  ∀ {p q r}, b p q → b q r → b p r

def Match {A B : Type} (pa : A → A → Prop) (pb : B → B → Prop)
    (r : A → B → Prop) (a : A) (b : B) :=
  (∀ {x}, pa a x → ∃ y, pb b y ∧ r x y) ∧
  (∀ {y}, pb b y → ∃ x, pa a x ∧ r x y)

def Bisim {A : Type} (path r : A → A → Prop) :=
  ∀ {a b}, r a b → Match path path r a b

variable (src : S → S → Prop) (tgt : T → T → Prop)
    (enc : S → T) (rs : S → S → Prop) (rt : T → T → Prop)

def Corresponds :=
  ∀ s, Match (MultiStep src) (MultiStep tgt) (fun u v => rt (enc u) v) s (enc s)

private def image : S ⊕ T → T := Sum.elim enc id

private theorem bridge_of_full (t : Preordered rt) (f : Full enc rs rt) :
    Bridge enc rs rt (fun p q => rt (image enc p) (image enc q)) :=
  ⟨fun _ => ⟨t.1 _, t.1 _⟩, fun s u => (f s u).symm, fun _ _ => Iff.rfl,
    fun h k => t.2 h k⟩

/-- Lemma 3.8. Source preorder laws are redundant in the constructive direction. -/
theorem full_iff (_s : Preordered rs) (t : Preordered rt) :
    Full enc rs rt ↔ ∃ b, Bridge enc rs rt b := by
  constructor
  · exact fun f => ⟨_, bridge_of_full enc rs rt t f⟩
  · rintro ⟨b, g, left, right, tr⟩ s u
    exact ⟨fun h => (right _ _).mp (tr (g s).2 (tr ((left _ _).mpr h) (g u).1)),
      fun h => (left _ _).mp (tr (g s).1 (tr ((right _ _).mpr h) (g u).2))⟩

private theorem match_image (t : Equivalence rt) (c : Corresponds src tgt enc rt)
    (p : S ⊕ T) :
    Match (Path src tgt) (MultiStep tgt) (fun u v => rt (image enc u) v) p (image enc p) := by
  cases p with
  | inl s =>
    constructor
    · rintro _ ⟨h⟩
      exact (c s).1 h
    · intro v h
      obtain ⟨u, a, b⟩ := (c s).2 h
      exact ⟨_, .left a, b⟩
  | inr v =>
    constructor
    · rintro _ (_ | h)
      exact ⟨_, h, t.refl _⟩
    · intro u h
      exact ⟨_, .right h, t.refl _⟩

/-- Lemma 4.6. A transitive bisimulation with *both* restrictions fixed. -/
theorem combined_iff (s : Equivalence rs) (t : Equivalence rt) :
    (Full enc rs rt ∧ Corresponds src tgt enc rt ∧ Bisim (MultiStep tgt) rt) ↔
    ∃ b, Bridge enc rs rt b ∧ Bisim (Path src tgt) b := by
  have preS : Preordered rs := ⟨s.refl, s.trans⟩
  have preT : Preordered rt := ⟨t.refl, t.trans⟩
  constructor
  · rintro ⟨full, c, bis⟩
    refine ⟨_, bridge_of_full enc rs rt preT full, ?_⟩
    have liftPath := match_image src tgt enc rt t c
    intro p q rel
    constructor
    · intro x step
      obtain ⟨u, a, b⟩ := (liftPath p).1 step
      obtain ⟨v, d, e⟩ := (bis rel).1 a
      obtain ⟨y, k, l⟩ := (liftPath q).2 d
      exact ⟨_, k, t.trans b (t.trans e (t.symm l))⟩
    · intro y step
      obtain ⟨v, a, b⟩ := (liftPath q).1 step
      obtain ⟨u, d, e⟩ := (bis rel).2 a
      obtain ⟨x, k, l⟩ := (liftPath p).2 d
      exact ⟨_, k, t.trans l (t.trans e (t.symm b))⟩
  · rintro ⟨b, bridge, bis⟩
    refine ⟨(full_iff enc rs rt preS preT).mpr ⟨b, bridge⟩, ?_, ?_⟩
    · obtain ⟨g, _, right, tr⟩ := bridge
      intro a
      constructor
      · intro u step
        obtain ⟨_, (_ | h), k⟩ := (bis (g a).1).1 (.left step)
        exact ⟨_, h, (right _ _).mp (tr (g u).2 k)⟩
      · intro v step
        obtain ⟨_, ⟨h⟩, k⟩ := (bis (g a).1).2 (.right step)
        exact ⟨_, h, (right _ _).mp (tr (g _).2 k)⟩
    · have right := bridge.2.2.1
      intro a d rel
      have m := bis ((right a d).mpr rel)
      constructor
      · intro u step
        obtain ⟨_, (_ | h), k⟩ := m.1 (.right step)
        exact ⟨_, h, (right _ _).mp k⟩
      · intro v step
        obtain ⟨_, (_ | h), k⟩ := m.2 (.right step)
        exact ⟨_, h, (right _ _).mp k⟩

/-- Lemma 4.7. Restrict the witness to source terms. -/
theorem source_bisim (s : Equivalence rs) (t : Equivalence rt)
    (f : Full enc rs rt) (c : Corresponds src tgt enc rt) (b : Bisim (MultiStep tgt) rt) :
    Bisim (MultiStep src) rs := by
  obtain ⟨_, bridge, bis⟩ := (combined_iff src tgt enc rs rt s t).mp ⟨f, c, b⟩
  have left := bridge.2.1
  intro a d rel
  have m := bis ((left a d).mpr rel)
  constructor
  · intro u step
    obtain ⟨_, ⟨h⟩, k⟩ := m.1 (.left step)
    exact ⟨_, h, (left _ _).mp k⟩
  · intro v step
    obtain ⟨_, ⟨h⟩, k⟩ := m.2 (.left step)
    exact ⟨_, h, (left _ _).mp k⟩

namespace FigureTwo

-- Use disjoint copies of the same three-element type via Path.
inductive Node where | first | second | third
open Node

def stop (_ _ : Node) := False
inductive Arrow : Node → Node → Prop where | go : Arrow second third

def sameClass (x y : Node) := (x = third ↔ y = third)

private theorem stationary {a b} (path : MultiStep stop a b) : a = b := by
  cases path with
  | refl => rfl
  | step h _ => exact False.elim h

/-- Figure 2. Same partition on both sides, but only the target has a step. -/
theorem separates :
    Equivalence sameClass ∧ Full id sameClass sameClass ∧
    Bisim (MultiStep stop) sameClass ∧ ¬ Bisim (MultiStep Arrow) sameClass ∧
    ¬ Corresponds stop Arrow id sameClass := by
  refine ⟨⟨fun _ => Iff.rfl, fun h => Iff.symm h, fun h k => Iff.trans h k⟩,
    fun _ _ => Iff.rfl, ?_, ?_, ?_⟩
  · intro p q rel
    constructor
    · intro u h
      cases stationary h
      exact ⟨_, .refl _, rel⟩
    · intro v h
      cases stationary h
      exact ⟨_, .refl _, rel⟩
  · intro bis
    have pair : sameClass first second := by constructor <;> intro h <;> cases h
    obtain ⟨u, path, rel⟩ := (bis pair).2 (.step .go (.refl _))
    cases path with
    | refl => cases rel.mpr rfl
    | step h _ => cases h
  · intro corr
    obtain ⟨u, h, rel⟩ := (corr second).2 (.step .go (.refl _))
    cases stationary h
    cases rel.mpr rfl

end FigureTwo

end K7PL.Proofs.Metatheory.FullAbstraction
#print axioms K7PL.Proofs.Metatheory.FullAbstraction.full_iff
#print axioms K7PL.Proofs.Metatheory.FullAbstraction.combined_iff
#print axioms K7PL.Proofs.Metatheory.FullAbstraction.source_bisim
#print axioms K7PL.Proofs.Metatheory.FullAbstraction.FigureTwo.separates
