-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.WilkeComposition

/-!
# Unfolding one recursive automaton

Thomas Wilke, wilkeAlternatingTreeAutomata, §2.3.3, equations (54)–(62),
https://doi.org/10.36045/bbms/1102714178. Fold the disjoint copy of the
body onto its original states. The priority of each copied state is
preserved. The extra initial jump changes only a finite prefix.

A fixed point alone does not distinguish the least from the greatest.
-/

namespace K7PL.Proofs.Metatheory.Wilke.Unfold

open Composition
variable {W Q : Type} {n m : Nat} {K : Model W Q}
variable {A : Automaton Q n} {B : Automaton Q m}

def At (K : Model W Q) (A : Automaton Q n) (w : W) (s : Fin n) :=
  ∃ g : Graph K A, ∃ v, g.label v = (w,s)

private theorem transport (w : W) (C : W × Fin m → Prop)
    (d : Condition Q (Fin n)) (f : Fin n → Fin m) :
    runStep K w C (rename f d) ↔ runStep K w (fun z => C (z.1,f z.2)) d := by
  cases d <;> rfl

theorem reindex (f : Fin n → Fin m)
    (pri : ∀ s, B.priority (f s) = A.priority s)
    (delta : ∀ s, B.delta (f s) = rename f (A.delta s)) (w : W) (s : Fin n) :
    At K A w s ↔ At K B w (f s) := by
  constructor
  · rintro ⟨g,v,root⟩
    let lab (u : g.V) := ((g.label u).1, f (g.label u).2)
    refine ⟨⟨g.V,lab,g.edge,?_,?_⟩,v,?_⟩
    · intro u
      change runStep K (g.label u).1 _ (B.delta (f (g.label u).2))
      rw [delta, transport]
      apply run_mono (g.step u)
      rintro y ⟨x,e,l⟩
      exact ⟨x,e,by simp [lab,l]⟩
    · intro p path
      simpa only [lab,pri] using g.win p path
    · simp [lab,root]
  · rintro ⟨g,v,root⟩
    let r := restrictGraph g K A f pri (by
      intro u j e
      have h := g.step u
      rw [e,delta,transport] at h
      exact h)
    have hw := congrArg Prod.fst root
    exact ⟨r,⟨(v,s),congrArg Prod.snd root⟩,Prod.ext hw rfl⟩

private def extra (g : Graph K A) (v : g.V) (w : W) (s : Fin n)
    (jump : A.delta s = .jump (g.label v).2) (root : (g.label v).1 = w) :
    Graph K A where
  V := Option g.V
  label x := x.elim (w,s) g.label
  edge x y := ∃ u, y = some u ∧ x.elim (u = v) (fun t => g.edge t u)
  step x := by
    cases x with
    | none =>
      change runStep K w _ (A.delta s)
      rw [jump]
      exact ⟨some v,⟨v,rfl,rfl⟩, Prod.ext root rfl⟩
    | some x =>
      apply run_mono (g.step x)
      rintro _ ⟨y,e,l⟩
      exact ⟨some y,⟨y,rfl,e⟩,l⟩
  win p path := by
    obtain ⟨q,hq⟩ := Classical.axiomOfChoice path
    have e (i : Nat) := (hq i).1
    have legal (i : Nat) : g.edge (q i) (q (i+1)) := by
      have l := (hq (i+1)).2
      rw [e] at l
      exact l
    apply (Priority.suffix _ _ 1 ?_).mpr (g.win q legal)
    intro i
    rw [Nat.add_comm,e]
    rfl

theorem jump_iff (s t : Fin n) (jump : A.delta s = .jump t) (w : W) :
    At K A w s ↔ At K A w t := by
  constructor
  · rintro ⟨g,v,root⟩
    have h := g.step v
    rw [root] at h
    change runStep K w _ (A.delta s) at h
    rw [jump] at h
    obtain ⟨u,_,l⟩ := h
    exact ⟨g,u,l⟩
  · rintro ⟨g,v,root⟩
    exact ⟨extra g v w s (by rw [root]; exact jump) (congrArg Prod.fst root), none,rfl⟩

variable (H : Automaton (Option Q) n)

private def stub (Q : Type) : Automaton Q 1 := ⟨0,fun _ => .reject,fun _ => 0⟩

def raw : Automaton Q (n+1) :=
  { plug H (stub Q) with
    start := Fin.natAdd n 0
    delta := Fin.addCases (fun s => route (stub Q) (H.delta s))
      (fun _ => .jump (Fin.castAdd 1 H.start)) }

def bind (mu : Bool) := Priority.install (raw H) mu

def foldState : Fin (n+(n+1)) → Fin (n+1) :=
  Fin.addCases (Fin.castAdd 1) id

private theorem fold_priority (mu : Bool) (x : Fin (n+(n+1))) :
    (bind H mu).priority (foldState x) = (plug H (bind H mu)).priority x := by
  induction x using Fin.addCases with
  | left s =>
    have ne : Fin.castAdd 1 s ≠ Fin.natAdd n (0 : Fin 1) := by
      intro e
      have h := congrArg Fin.val e
      simp only [Fin.val_castAdd, Fin.val_natAdd] at h
      omega
    simp only [foldState, Fin.addCases_left, plug, bind, Priority.install]
    change (if Fin.castAdd 1 s = Fin.natAdd n (0 : Fin 1) then _ else
      (plug H (stub Q)).priority (Fin.castAdd 1 s)) = _
    simp [ne,plug]
  | right s => simp only [foldState, plug, Fin.addCases_right, id_eq]

private theorem fold_delta (mu : Bool) (x : Fin (n+(n+1))) :
    (bind H mu).delta (foldState x) = rename foldState ((plug H (bind H mu)).delta x) := by
  induction x using Fin.addCases with
  | left s =>
    simp only [foldState, plug, Fin.addCases_left]
    change Fin.addCases (motive := fun _ => Condition Q (Fin (n+1))) (fun t => route (stub Q) (H.delta t))
      (fun _ : Fin 1 => .jump (Fin.castAdd 1 H.start)) (Fin.castAdd 1 s) = _
    rw [Fin.addCases_left]
    cases H.delta s <;> try simp only [route, rename, foldState, Fin.addCases_left]
    case pos a => cases a <;> simp only [Fin.addCases_right, id_eq] <;> rfl
    case neg a => cases a <;> rfl
  | right s =>
    simp only [foldState, plug, Fin.addCases_right, id_eq]
    cases (bind H mu).delta s <;> simp only [rename, foldState, Fin.addCases_right, id_eq]

theorem unfold_iff (mu : Bool) (w : W) :
    Accepts K (bind H mu) w ↔ Accepts K (plug H (bind H mu)) w := by
  rw [graph_iff, graph_iff]
  have jump : (bind H mu).delta (bind H mu).start = .jump (Fin.castAdd 1 H.start) := by
    change Fin.addCases (motive := fun _ => Condition Q (Fin (n+1))) (fun t => route (stub Q) (H.delta t))
      (fun _ : Fin 1 => .jump (Fin.castAdd 1 H.start)) (Fin.natAdd n 0) = _
    rw [Fin.addCases_right]
  have e := reindex (K := K) _ (fold_priority H mu) (fold_delta H mu) w (plug H (bind H mu)).start
  have enf : foldState (plug H (bind H mu)).start = Fin.castAdd 1 H.start := by
    simp only [foldState, plug, Fin.addCases_left]
  rw [enf] at e
  exact (jump_iff _ _ jump w).trans e.symm

def operator (M : Model W Q) (X : W → Prop) : W → Prop := Accepts (interpret M X) H

theorem fixed (pos : positive H) (mu : Bool) (w : W) :
    Accepts K (bind H mu) w ↔ operator H K (Accepts K (bind H mu)) w :=
  (unfold_iff H mu w).trans (substitution pos w)

theorem sandwich (pos : positive H) (mu : Bool) (w : W) :
    (Paths.least (operator H K) w → Accepts K (bind H mu) w) ∧
    (Accepts K (bind H mu) w → Paths.greatest (operator H K) w) :=
  ⟨fun l => l _ (fun x => (fixed H pos mu x).mpr),
    fun a => ⟨_, a, fun x => (fixed H pos mu x).mp⟩⟩

#print axioms reindex
#print axioms jump_iff
#print axioms unfold_iff
#print axioms fixed
#print axioms sandwich

end K7PL.Proofs.Metatheory.Wilke.Unfold
