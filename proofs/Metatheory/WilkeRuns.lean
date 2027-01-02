-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.WilkePriority

/-!
# Run occurrences for cutting and grafting

Wilke, wilkeAlternatingTreeAutomata, §§2.2.3 and 2.3.3, Lemma 4,
https://doi.org/10.36045/bbms/1102714178. This is a representation
lemma for the transcription. Occurrences can have equal labels.
They carry their own children and every infinite path must win,
including paths starting below the root. Unrolling a graph may copy
vertices. We assert no regularity or memoryless strategy.
-/

namespace K7PL.Proofs.Metatheory.Wilke

variable {W Q : Type} {n : Nat}

structure Graph (K : Model W Q) (A : Automaton Q n) where
  V : Type
  label : V → W × Fin n
  edge : V → V → Prop
  step : ∀ v, runStep K (label v).1 (fun y => ∃ u, edge v u ∧ label u = y)
    (A.delta (label v).2)
  win : ∀ p : Nat → V, (∀ i, edge (p i) (p (i+1))) →
    Parity (fun i => A.priority (label (p i)).2)

variable {K : Model W Q} {A : Automaton Q n} {w : W}

theorem run_mono {S : Type} {d : Condition Q S} {C D : W × S → Prop}
    (h : runStep K w C d) (sub : ∀ y, C y → D y) : runStep K w D d := by
  cases d <;> simp only [runStep] at * <;> first | assumption | grind

theorem Graph.unroll (g : Graph K A) (v : g.V) (root : g.label v = (w,A.start)) :
    Accepts K A w := by
  let atNode (h : List g.V) := h.headD v
  let E : Edges g.V := fun h u => g.edge (atNode h) u
  refine ⟨g.V, fun h => g.label (atNode h), E, root, ?_, ?_⟩
  · intro h _
    exact run_mono (g.step (atNode h)) (fun _ ⟨u,e,l⟩ => ⟨u,e,l⟩)
  · intro b path
    exact g.win (fun i => atNode (history b i)) path

private def extendsBy {I : Type} (E : Edges I) (h t : List I) :=
  ∃ i, E h i ∧ i :: h = t

private theorem below {I : Type} {P : Type} {L : List I → P} {E : Edges I}
    {Ω : P → Nat} (win : InfiniteWins L E Ω)
    {h} (node : Node E h) (p : Nat → List I) (root : p 0 = h)
    (path : ∀ i, extendsBy E (p i) (p (i+1))) : Parity (fun i => Ω (L (p i))) := by
  induction node generalizing p with
  | root =>
    obtain ⟨b,hb⟩ := Classical.axiomOfChoice path
    have e (i : Nat) : history b i = p i := by
      induction i with
      | zero => exact root.symm
      | succ i ih => rw [history, ih]; exact (hb i).2
    simpa only [e] using win b (fun i => by rw [e]; exact (hb i).1)
  | @child h x _ hx ih =>
    let q : Nat → List I := fun i => Nat.casesOn i h p
    have qpath (i : Nat) : extendsBy E (q i) (q (i+1)) := by
      cases i with
      | zero => exact ⟨x,hx,root.symm⟩
      | succ i => exact path i
    apply (Priority.suffix (fun i => Ω (L (q i))) _ 1 ?_).mp (ih q rfl qpath)
    intro i
    rw [Nat.add_comm]

theorem graph_iff : Accepts K A w ↔ ∃ g : Graph K A, ∃ v, g.label v = (w,A.start) := by
  refine ⟨?_, fun ⟨g,v,root⟩ => g.unroll v root⟩
  rintro ⟨I,L,E,root,step,win⟩
  let V := { h : List I // Node E h }
  refine ⟨⟨V, fun h => L h.val, fun h t => extendsBy E h.val t.val, ?_, ?_⟩,
    ⟨[], .root⟩, root⟩
  · intro h
    apply run_mono (step h.val h.property)
    rintro y ⟨i,hi,e⟩
    exact ⟨⟨i :: h.val, .child h.property hi⟩, ⟨i,hi,rfl⟩, e⟩
  · intro p path
    exact below win (p 0).property (fun i => (p i).val) rfl path

#print axioms run_mono
#print axioms Graph.unroll
#print axioms graph_iff

end K7PL.Proofs.Metatheory.Wilke
