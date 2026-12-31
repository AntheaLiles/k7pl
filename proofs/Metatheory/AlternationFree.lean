-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ModalChains

/-!
# Existential recurrence separates the alternation-free fragment

Carreiro et al., doi:10.1145/3372392, p. 15:15 (strict inclusion).
We use Wilke's Example 1 for the path property, and the topological
separation by a non-Borel tree language rather than an index argument.
ModalChains supplies both chain laws; AnalyticDiagonal and BranchCoding
supply the obstruction. The conclusion quantifies over formulas with
one proposition and an empty valuation of free references. No assumption
about K7PL profiles, a finite-model transfer or the full hierarchy enters.
-/

namespace K7PL.Proofs.Metatheory.Diagonal

open Wilke Wilke.Segments

def stage (x : Seq) (p : Formula Unit) (ρ : E) (start : Prop) : Nat → V
  | 0 => fun _ => start
  | i+1 => Sat (model x) p (push ρ (stage x p ρ start i))

variable {x : Seq} {ρ : E}

private theorem grows (p : Formula Unit) (i j : Nat) (e : i ≤ j) :
    ∀ w, stage x p ρ False i w → stage x p ρ False j w := by
  induction i generalizing j with
  | zero => exact fun _ h => False.elim h
  | succ i ih =>
    cases j with
    | zero => omega
    | succ j => exact positive _ p (extend (refl ρ) (ih j (by omega)))

private theorem shrinks (p : Formula Unit) (i j : Nat) (e : i ≤ j) :
    ∀ w, stage x p ρ True j w → stage x p ρ True i w := by
  induction i generalizing j with
  | zero => exact fun _ _ => trivial
  | succ i ih =>
    cases j with
    | zero => omega
    | succ j => exact positive _ p (extend (refl ρ) (ih j (by omega)))

theorem least_stages (p : Formula Unit) (d : regular true p single) (w : Vertex) :
    Sat (model x) (.mu p) ρ w ↔ ∃ i, stage x p ρ False i w := by
  constructor
  · intro h
    apply h (fun v => ∃ i, stage x p ρ False i v)
    intro v hv
    have base : Up (fun _ => False) (fun _ => ρ) ρ :=
      ⟨fun _ _ _ => refl ρ,fun _ _ => ⟨fun t => ⟨0,t⟩,fun ⟨_,t⟩ => t⟩,fun _ _ _ => rfl⟩
    obtain ⟨i,u⟩ := upward p d (base.lift (stage x p ρ False) (grows p)) v hv
    exact ⟨i+1,u⟩
  · rintro ⟨i,t⟩
    induction i generalizing w with
    | zero => exact False.elim t
    | succ i ih => exact fold p w (positive _ p (extend (refl ρ) ih) w t)

theorem greatest_stages (p : Formula Unit) (d : regular false p single) (w : Vertex) :
    Sat (model x) (.nu p) ρ w ↔ ∀ i, stage x p ρ True i w := by
  constructor
  · intro h i
    induction i generalizing w with
    | zero => trivial
    | succ i ih => exact positive _ p (extend (refl ρ) ih) w (expose p w h)
  · intro h
    refine ⟨fun v => ∀ i, stage x p ρ True i v,h,fun v hv => ?_⟩
    have base : Down (fun _ => False) (fun _ => ρ) ρ :=
      ⟨fun _ _ _ => refl ρ,fun _ _ => ⟨fun t _ => t,fun t => t 0⟩,fun _ _ _ => rfl⟩
    exact downward p d (base.lift (stage x p ρ True) (shrinks p)) v (fun i => hv (i+1))

def supported (r : Seq → E) := ∀ i w, Both (fun x => r x i w)

def represented (p : Formula Unit) := ∀ r : Seq → E, supported r →
  ∀ w, Both (fun x => Sat (model x) p (r x) w)

private theorem stages {p : Formula Unit} (ih : represented p) {r : Seq → E}
    (b : supported r) (start : Prop) (i : Nat) (w : Vertex) :
    Both (fun x => stage x p (r x) start i w) := by
  induction i generalizing w with
  | zero => exact constant start
  | succ i h =>
    refine ih (fun x => push (r x) (stage x p (r x) start i)) ?_ w
    intro k v
    cases k with
    | zero => exact h v
    | succ k => exact b k v

theorem both_sat (p : Formula Unit) (d : AF p) : represented p := by
  induction p <;> intro r b w
  case bot => exact constant False
  case top => exact constant True
  case pos => exact marked_both w
  case neg => exact (marked_both w).neg
  case ref i => exact b i w
  case both p q l t => exact (l d.1 r b w).inter (t d.2 r b w)
  case either p q l t => exact (l d.1 r b w).union (t d.2 r b w)
  case box p ih =>
    apply ((ih d r b (more w)).inter (ih d r b (commit w))).congr
    intro x
    constructor
    · rintro ⟨u,v⟩ _ (rfl | rfl) <;> assumption
    · exact fun h => ⟨h _ (.inl rfl),h _ (.inr rfl)⟩
  case diamond p ih =>
    apply ((ih d r b (more w)).union (ih d r b (commit w))).congr
    intro x
    constructor
    · rintro (u | v)
      · exact ⟨_,.inl rfl,u⟩
      · exact ⟨_,.inr rfl,v⟩
    · rintro ⟨_,(rfl | rfl),h⟩
      · exact .inl h
      · exact .inr h
  case mu p ih =>
    exact (ex_both (fun i => stages (ih d.1) b False i w)).congr
      (fun _ => (least_stages p d.2 w).symm)
  case nu p ih =>
    exact (all_both (fun i => stages (ih d.1) b True i w)).congr
      (fun _ => (greatest_stages p d.2 w).symm)

theorem separation : ¬ ∃ p : Formula Unit, AF p ∧ ∀ x : Seq,
    Sat (model x) p (fun _ _ => False) ([],0) ↔
      Sat (model x) (Compiler.recurrence ()) (fun _ _ => False) ([],0) := by
  rintro ⟨p,d,e⟩
  have b := both_sat p d (fun _ _ _ => False) (fun _ _ => constant False) ([],0)
  exact diagonal (b.congr (Q := fun x => universal x x)
    (fun x => (e x).trans (recurrence_diagonal x _))).2

/-- Even fixing the state type, no uniform formula works on all relations and labellings. -/
theorem no_uniform_recurrence : ¬ ∃ p : Formula Unit, AF p ∧
    ∀ (K : Model Vertex Unit) (w : Vertex),
      Sat K p (fun _ _ => False) w ↔
        ∃ path, Paths.infinite K.edge w path ∧ ∀ i, ∃ j, i ≤ j ∧ K.holds (path j) () := by
  rintro ⟨p,d,e⟩
  apply separation
  exact ⟨p,d,fun x => (e (model x) ([],0)).trans
    (Paths.recurring_iff edge (marked x) ([],0)).symm⟩

-- An independent mixed block is admitted. Restoring the outer reference changes the test.
example : AF (.nu (.diamond (.mu (.either (.pos ()) (.diamond (.ref 0)))))) := by
  simp [AF,regular,independent,shift]

example : ¬ AF (Compiler.recurrence ()) := by
  simp [Compiler.recurrence,AF,regular,independent,single,shift]

#print axioms least_stages
#print axioms greatest_stages
#print axioms both_sat
#print axioms separation
#print axioms no_uniform_recurrence

end K7PL.Proofs.Metatheory.Diagonal
