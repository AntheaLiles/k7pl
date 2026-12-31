-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.BranchCoding

/-!
# Alternation-free binders on the full binary tree

Carreiro et al., The Power of the Weak, Definition 3.10 and the
free-variable criterion immediately below it, doi:10.1145/3372392.
An opposite binder can occur inside the body, provided none of the
tracked variables occurs free there. Each index counts enclosing binders.
The chain argument below specialises the syntax to two successors.
In particular the common stage for a box uses a finite maximum.
-/

namespace K7PL.Proofs.Metatheory.Diagonal

open Wilke Wilke.Segments

abbrev Scope := Nat → Prop
def shift (a : Scope) (b : Prop) : Scope
  | 0 => b
  | i+1 => a i

def single := shift (fun _ => False) True

def independent : Formula Unit → Scope → Prop
  | .ref i, a => ¬ a i
  | .both p q, a | .either p q, a => independent p a ∧ independent q a
  | .box p, a | .diamond p, a => independent p a
  | .mu p, a | .nu p, a => independent p (shift a False)
  | _, _ => True

def regular (least : Bool) : Formula Unit → Scope → Prop
  | .both p q, a | .either p q, a => regular least p a ∧ regular least q a
  | .box p, a | .diamond p, a => regular least p a
  | .mu p, a => if least then regular least p (shift a True) else independent (.mu p) a
  | .nu p, a => if least then independent (.nu p) a else regular least p (shift a True)
  | _, _ => True

def AF : Formula Unit → Prop
  | .both p q | .either p q => AF p ∧ AF q
  | .box p | .diamond p => AF p
  | .mu p => AF p ∧ regular true p single
  | .nu p => AF p ∧ regular false p single
  | _ => True

abbrev E := Env Vertex
abbrev V := Vertex → Prop

variable {ρ σ : E} {a : Scope} {x : Seq}

def agree (a : Scope) (ρ σ : E) := ∀ i, ¬ a i → ρ i = σ i

private theorem under (h : agree a ρ σ) (X : V) :
    agree (shift a False) (push ρ X) (push σ X) := by
  intro i
  cases i with
  | zero => exact fun _ => rfl
  | succ i => exact h i

theorem ignore (p : Formula Unit) (d : independent p a) (h : agree a ρ σ) :
    Sat (model x) p ρ = Sat (model x) p σ := by
  unfold Sat
  induction p generalizing a ρ σ <;> funext w <;> simp only [Segments.read]
  case ref i => rw [h i d]
  case either p q l r => rw [l d.1 h,r d.2 h]
  case both p q l r => rw [l d.1 h,r d.2 h]
  case box p ih => rw [ih d h]
  case diamond p ih => rw [ih d h]
  case mu p ih =>
    exact congrArg (fun F => Paths.least F w) (funext fun X => ih d (under h X))
  case nu p ih =>
    exact congrArg (fun F => Paths.greatest F w) (funext fun X => ih d (under h X))

theorem extend {X Y : V} (h : Extends ρ σ) (xy : ∀ w, X w → Y w) :
    Extends (push ρ X) (push σ Y) := by
  intro i
  cases i with
  | zero => exact xy
  | succ i => exact h i

theorem refl (ρ : E) : Extends ρ ρ := fun _ _ h => h

theorem fold (p : Formula Unit) (w : Vertex)
    (h : Sat (model x) p (push ρ (Sat (model x) (.mu p) ρ)) w) :
    Sat (model x) (.mu p) ρ w := by
  intro X pre
  exact pre w (positive _ p (extend (refl ρ) (fun _ t => t X pre)) w h)

theorem expose (p : Formula Unit) (w : Vertex)
    (h : Sat (model x) (.nu p) ρ w) :
    Sat (model x) p (push ρ (Sat (model x) (.nu p) ρ)) w := by
  obtain ⟨X,hw,post⟩ := h
  exact positive _ p (extend (refl ρ) (fun _ t => ⟨X,t,post⟩)) w (post w hw)

structure Up (a : Scope) (r : Nat → E) (σ : E) : Prop where
  inc : ∀ i j, i ≤ j → Extends (r i) (r j)
  lim : ∀ k w, σ k w ↔ ∃ i, r i k w
  fixed : ∀ i, agree a σ (r i)

structure Down (a : Scope) (r : Nat → E) (σ : E) : Prop where
  dec : ∀ i j, i ≤ j → Extends (r j) (r i)
  lim : ∀ k w, σ k w ↔ ∀ i, r i k w
  fixed : ∀ i, agree a σ (r i)

variable {r : Nat → E}

theorem Up.lift (h : Up a r σ) (f : Nat → V)
    (mono : ∀ i j, i ≤ j → ∀ w, f i w → f j w) :
    Up (shift a True) (fun i => push (r i) (f i)) (push σ (fun v => ∃ j, f j v)) where
  inc i j e := extend (h.inc i j e) (mono i j e)
  lim k w := by cases k with
    | zero => exact Iff.rfl
    | succ k => exact h.lim k w
  fixed i k := by cases k with
    | zero => exact fun n => False.elim (n trivial)
    | succ k => exact h.fixed i k

theorem Down.lift (h : Down a r σ) (f : Nat → V)
    (mono : ∀ i j, i ≤ j → ∀ w, f j w → f i w) :
    Down (shift a True) (fun i => push (r i) (f i)) (push σ (fun v => ∀ j, f j v)) where
  dec i j e := extend (h.dec i j e) (mono i j e)
  lim k w := by cases k with
    | zero => exact Iff.rfl
    | succ k => exact h.lim k w
  fixed i k := by cases k with
    | zero => exact fun n => False.elim (n trivial)
    | succ k => exact h.fixed i k

theorem upward (p : Formula Unit) (d : regular true p a) (c : Up a r σ) (w : Vertex)
    (h : Sat (model x) p σ w) : ∃ i, Sat (model x) p (r i) w := by
  induction p generalizing a r σ w with
  | ref i => exact (c.lim i w).mp h
  | either p q l t =>
    rcases h with hp | hq
    · obtain ⟨i,u⟩ := l d.1 c w hp
      exact ⟨i,.inl u⟩
    · obtain ⟨i,u⟩ := t d.2 c w hq
      exact ⟨i,.inr u⟩
  | both p q l t =>
    obtain ⟨i,u⟩ := l d.1 c w h.1
    obtain ⟨j,v⟩ := t d.2 c w h.2
    exact ⟨max i j,positive _ p (c.inc i _ (by omega)) w u,positive _ q (c.inc j _ (by omega)) w v⟩
  | diamond p ih =>
    obtain ⟨v,e,t⟩ := h
    obtain ⟨i,u⟩ := ih d c v t
    exact ⟨i,v,e,u⟩
  | box p ih =>
    obtain ⟨i,u⟩ := ih d c (more w) (h _ (.inl rfl))
    obtain ⟨j,v⟩ := ih d c (commit w) (h _ (.inr rfl))
    refine ⟨max i j,?_⟩
    rintro _ (rfl | rfl)
    · exact positive _ p (c.inc i _ (by omega)) _ u
    · exact positive _ p (c.inc j _ (by omega)) _ v
  | mu p ih =>
    let f i := Sat (model x) (.mu p) (r i)
    apply h (fun v => ∃ i, f i v)
    intro v hv
    obtain ⟨i,u⟩ := ih d (c.lift f (fun i j e => positive _ (.mu p) (c.inc i j e))) v hv
    exact ⟨i,fold p v u⟩
  | nu p _ => exact ⟨0,ignore (x := x) (.nu p) d (c.fixed 0) ▸ h⟩
  | _ => exact ⟨0,h⟩

private theorem split_down {P Q : Nat → Prop} (d : ∀ i j, i ≤ j → P j → P i)
    (e : ∀ i j, i ≤ j → Q j → Q i) (h : ∀ i, P i ∨ Q i) :
    (∀ i, P i) ∨ ∀ j, Q j := by
  by_cases a : ∀ i, P i
  · exact .inl a
  obtain ⟨i,n⟩ := not_forall.mp a
  exact .inr fun j => e j (max i j) (by omega)
    ((h _).resolve_left (fun t => n (d i _ (by omega) t)))

theorem downward (p : Formula Unit) (d : regular false p a) (c : Down a r σ) (w : Vertex)
    (h : ∀ i, Sat (model x) p (r i) w) : Sat (model x) p σ w := by
  induction p generalizing a r σ w with
  | ref i => exact (c.lim i w).mpr h
  | both p q l t => exact ⟨l d.1 c w (fun i => (h i).1),t d.2 c w (fun i => (h i).2)⟩
  | either p q l t =>
    have cases := split_down (fun i j e => positive (model x) p (c.dec i j e) w)
      (fun i j e => positive (model x) q (c.dec i j e) w) h
    exact cases.imp (l d.1 c w) (t d.2 c w)
  | box p ih => exact fun v e => ih d c v (fun i => h i v e)
  | diamond p ih =>
    have cases := split_down (fun i j e => positive (model x) p (c.dec i j e) (more w))
      (fun i j e => positive (model x) p (c.dec i j e) (commit w)) (by
        intro i
        obtain ⟨v,e,t⟩ := h i
        rcases e with rfl | rfl
        · exact .inl t
        · exact .inr t)
    rcases cases with l | t
    · exact ⟨_,.inl rfl,ih d c _ l⟩
    · exact ⟨_,.inr rfl,ih d c _ t⟩
  | nu p ih =>
    let f i := Sat (model x) (.nu p) (r i)
    refine ⟨fun v => ∀ i, f i v,h,fun v hv => ?_⟩
    exact ih d (c.lift f (fun i j e => positive _ (.nu p) (c.dec i j e))) v
      (fun i => expose p v (hv i))
  | mu p _ => rw [ignore (x := x) (.mu p) d (c.fixed 0)]; exact h 0
  | _ => exact h 0

#print axioms upward
#print axioms downward

end K7PL.Proofs.Metatheory.Diagonal
