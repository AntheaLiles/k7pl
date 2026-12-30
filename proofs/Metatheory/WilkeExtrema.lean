-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.WilkeUnfold

/-!
# Extremal solutions for the flat binder construction

Wilke, wilkeAlternatingTreeAutomata, §2.3.3, Lemma 5, equations (56)–(63),
https://doi.org/10.36045/bbms/1102714178. For the least solution, read the
well-founded return argument contrapositively using Wilke's Formula 2:
a bad entry would generate infinitely many bad entries on a single branch.
For the greatest solution, represent the limit of grafted trees by its
occurrence graph. These are proofs about the reference automata.
-/

namespace K7PL.Proofs.Metatheory.Wilke.Extrema

open Unfold Composition
variable {W Q : Type} {n : Nat}
variable {K : Model W Q} {H : Automaton (Option Q) n}

private theorem prune {C : W × Fin n → Prop} {d : Condition Q (Fin n)} {w : W}
    (h : runStep K w C d) : runStep K w (fun y => C y ∧ move K w d y) d := by
  apply (step_iff _ _ _ _).mpr
  obtain ⟨l,r⟩ := (step_iff _ _ _ _).mp h
  constructor
  · intro turn
    obtain ⟨y,e,hc⟩ := l turn
    exact ⟨y,e,hc,e⟩
  · exact fun t y e => ⟨r t y e,e⟩

private theorem entry (mu : Bool) :
    (Unfold.bind H mu).delta (Unfold.bind H mu).start = .jump (Fin.castAdd 1 H.start) := by
  simp only [Unfold.bind, Priority.install, raw, Fin.addCases_right]

private theorem old (mu : Bool) (s : Fin n) :
    (Unfold.bind H mu).priority (Fin.castAdd 1 s) = H.priority s := by
  have ne : Fin.castAdd 1 s ≠ Fin.natAdd n (0 : Fin 1) := by
    intro e
    have h := congrArg Fin.val e
    simp only [Fin.val_castAdd, Fin.val_natAdd] at h
    omega
  simp only [Unfold.bind, Priority.install, raw, plug, ne, ite_false, Fin.addCases_left]

private theorem body (pos : positive H) (mu : Bool) (w : W) (s : Fin n)
    (C : W × Fin (n+1) → Prop) :
    runStep K w C ((Unfold.bind H mu).delta (Fin.castAdd 1 s)) ↔
      runStep (interpret K (fun v => C (v,(Unfold.bind H mu).start))) w
      (fun z => C (z.1,Fin.castAdd 1 z.2)) (H.delta s) := by
  simp only [Unfold.bind, Priority.install, raw, Fin.addCases_left]
  have h := pos s
  generalize H.delta s = d at *
  cases d <;> try rfl
  case pos a => cases a <;> rfl
  case neg a => cases a with
    | none => exact False.elim (h rfl)
    | some a => rfl

private theorem test {X Y : W → Prop} {C : W × Fin n → Prop} {w : W} {s : Fin n}
    (pos : positive H) (xy : X w → Y w)
    (h : runStep (interpret K X) w C (H.delta s)) :
    runStep (interpret K Y) w C (H.delta s) := by
  have hn := pos s
  generalize H.delta s = d at *
  cases d <;> try exact h
  case pos a => cases a with
    | none => exact xy h
    | some a => exact h
  case neg a => cases a with
    | none => exact False.elim (hn rfl)
    | some a => exact h

section Least

variable (g : Graph K (Unfold.bind H true)) (X : W → Prop)

private def legal (u v : g.V) :=
  g.edge u v ∧ Priority.edge (raw H) (g.label u).2 (g.label v).2

private def bad (v : g.V) := (g.label v).2 = (Unfold.bind H true).start ∧ ¬ X (g.label v).1

private def safe (u : g.V) :=
  ¬ Paths.eventually (legal g) (fun v => bad g X v ∧ (g.label v).2 = (raw H).start) u

private theorem closed {u v : g.V} (hu : safe g X u) (e : legal g u v) : safe g X v := by
  intro hv
  obtain ⟨i,hi⟩ := (Paths.eventually_iff _ _ v).mp hv
  exact hu ((Paths.eventually_iff _ _ u).mpr ⟨i+1, v, e, hi⟩)

private def subgraph : Graph K (Unfold.bind H true) where
  V := {v : g.V // safe g X v}
  label v := g.label v.val
  edge u v := legal g u.val v.val
  step u := by
    apply run_mono (prune (g.step u.val))
    rintro y ⟨⟨v,e,rfl⟩,m⟩
    have l : legal g u.val v := ⟨e,Priority.legal_edge (raw H) K _ _ _ m⟩
    exact ⟨⟨v,closed g X u.property l⟩,l,rfl⟩
  win p path := g.win (fun i => (p i).val) (fun i => (path i).1)

private theorem extract (pos : positive H) (v : g.V) (w : W)
    (lab : g.label v = (w,Fin.castAdd 1 H.start)) (hv : safe g X v) :
    operator H K X w := by
  let a := subgraph g X
  let r := restrictGraph a (interpret K X) H (Fin.castAdd 1) (old true) (by
    intro u s hs
    have p := a.step u
    rw [hs] at p
    apply test pos _ ((body pos true _ s _).mp p)
    rintro ⟨t,_,e⟩
    apply Classical.byContradiction
    intro hx
    apply t.property
    apply (Paths.eventually_iff _ _ _).mpr
    have ht : g.label t.val = _ := e
    refine ⟨0, ?_⟩
    change bad g X t.val ∧ _
    simp [bad, ht, hx, Unfold.bind, Priority.install])
  have hw := congrArg Prod.fst lab
  exact r.unroll ⟨(⟨v,hv⟩,H.start),congrArg Prod.snd lab⟩ (Prod.ext hw rfl)

private theorem excludes (pos : positive H) (pre : ∀ w, operator H K X w → X w)
    (u : g.V) (start : bad g X u) : False := by
  have recurs : Paths.recurring (legal g) (fun v => (g.label v).2 = (raw H).start) u := by
    refine ⟨bad g X, start, ?_⟩
    intro t ht
    have step := g.step t
    rw [ht.1, entry] at step
    obtain ⟨v,e,lab⟩ := step
    have l : legal g t v := by
      refine ⟨e, ?_⟩
      change _ ∈ Priority.targets ((Unfold.bind H true).delta (g.label t).2)
      rw [ht.1, entry, lab]
      simp [Priority.targets]
    exact ⟨v,l,Classical.byContradiction (fun hv => ht.2 (pre _ (extract g X pos v _ lab hv)))⟩
  obtain ⟨p,⟨_,path⟩,visits⟩ := (Paths.recurring_iff _ _ _).mp recurs
  have lose := (Priority.recurrent (raw H) true (fun i => (g.label (p i)).2)
    (fun i => (path i).2) visits).mp (g.win p (fun i => (path i).1))
  contradiction

end Least

theorem least_iff (pos : positive H) (w : W) :
    Accepts K (Unfold.bind H true) w ↔ Paths.least (operator H K) w := by
  refine ⟨?_, (sandwich H pos true w).1⟩
  intro h X pre
  obtain ⟨g,u,e⟩ := graph_iff.mp h
  exact Classical.byContradiction fun hx => excludes g X pos pre u (by simp [bad,e,hx])

section Greatest

variable (X : W → Prop) (F : Subtype X → Graph (interpret K X) H)
    (root : ∀ z, (F z).V)

private abbrev Vertex := Σ z : Subtype X, Option (F z).V

private def lab : Vertex X F → W × Fin (n+1)
  | ⟨z,none⟩ => (z.val,(Unfold.bind H false).start)
  | ⟨z,some v⟩ => (((F z).label v).1,Fin.castAdd 1 ((F z).label v).2)

private def link : Vertex X F → Vertex X F → Prop
  | ⟨z,none⟩, t => t = ⟨z, some (root z)⟩
  | ⟨z,some v⟩, t =>
    (∃ u, (F z).edge v u ∧ t = ⟨z,some u⟩) ∨
    (∃ y, y.val = ((F z).label v).1 ∧ t = ⟨y,none⟩)

private theorem localStep (pos : positive H)
    (eq : ∀ z, (F z).label (root z) = (z.val,H.start)) (x : Vertex X F) :
    runStep K (lab X F x).1
      (fun y => ∃ t, link X F root x t ∧ lab X F t = y)
      ((Unfold.bind H false).delta (lab X F x).2) := by
  rcases x with ⟨z,_ | v⟩
  · simp only [lab,entry,runStep]
    exact ⟨⟨z,some (root z)⟩, rfl, by simp [eq]⟩
  · simp only [lab]
    rw [body pos]
    apply test pos _ (run_mono ((F z).step v) ?_)
    · intro h
      exact ⟨⟨⟨_,h⟩,none⟩, .inr ⟨_,rfl,rfl⟩, rfl⟩
    · rintro y ⟨u,e,l⟩
      exact ⟨⟨z,some u⟩,.inl ⟨u,e,rfl⟩,by simp [l]⟩

private theorem tail (p : Nat → Vertex X F) (path : ∀ i, link X F root (p i) (p (i+1)))
    (j : Nat) (avoid : ∀ i, (lab X F (p (j+i))).2 ≠ (raw H).start) :
    Parity (fun i => (Unfold.bind H false).priority (lab X F (p i)).2) := by
  obtain ⟨z,x,hx⟩ : ∃ z v, p j = ⟨z,some v⟩ := by
    have start := avoid 0
    cases e : p j with
    | mk z val =>
      cases val with
      | none => change (lab X F (p j)).2 ≠ (raw H).start at start; rw [e] at start; exact False.elim (start rfl)
      | some v => exact ⟨z,v,rfl⟩
  have locked (i : Nat) : ∃ v, p (j+i) = ⟨z,some v⟩ := by
    induction i with
    | zero => exact ⟨x,hx⟩
    | succ i ih =>
      obtain ⟨v,e⟩ := ih
      have l := path (j+i)
      rw [e] at l
      rcases l with ⟨u,_,h⟩ | ⟨y,_,h⟩
      · exact ⟨u,h⟩
      · apply False.elim
        apply avoid (i+1)
        rw [← Nat.add_assoc,h]
        rfl
  obtain ⟨q,hq⟩ := Classical.axiomOfChoice locked
  have legalPath (i : Nat) : (F z).edge (q i) (q (i+1)) := by
    have l := path (j+i)
    rw [hq,Nat.add_assoc,hq] at l
    rcases l with ⟨u,e,h⟩ | ⟨y,_,h⟩
    · cases h; exact e
    · cases h
  apply (Priority.suffix _ _ j ?_).mpr ((F z).win q legalPath)
  intro i
  rw [hq]
  exact old false _

private def limit (pos : positive H)
    (eq : ∀ z, (F z).label (root z) = (z.val,H.start)) : Graph K (Unfold.bind H false) where
  V := Vertex X F
  label := lab X F
  edge x y := link X F root x y ∧
    Priority.edge (raw H) (lab X F x).2 (lab X F y).2
  step x := by
    apply run_mono (prune (localStep X F root pos eq x))
    rintro y ⟨⟨v,e,rfl⟩,m⟩
    exact ⟨v,⟨e,Priority.legal_edge (raw H) K _ _ _ m⟩,rfl⟩
  win p path := by
    classical
    let b := fun i => (lab X F (p i)).2
    by_cases h : Priority.returns (raw H) b
    · exact (Priority.recurrent (raw H) false b (fun i => (path i).2) h).mpr rfl
    · obtain ⟨j,avoid,_⟩ := Priority.finite_returns (raw H) false b h
      exact tail X F root p (fun i => (path i).1) j avoid

end Greatest

theorem greatest_iff (pos : positive H) (w : W) :
    Accepts K (Unfold.bind H false) w ↔ Paths.greatest (operator H K) w := by
  refine ⟨(sandwich H pos false w).2, ?_⟩
  rintro ⟨X,hw,post⟩
  have family (z : Subtype X) : ∃ g : Graph (interpret K X) H, ∃ v, g.label v = (z.val,H.start) :=
    graph_iff.mp (post z.val z.property)
  obtain ⟨F,hF⟩ := Classical.axiomOfChoice family
  obtain ⟨root,eq⟩ := Classical.axiomOfChoice hF
  exact (limit X F root pos eq).unroll ⟨⟨w,hw⟩,none⟩ rfl

#print axioms least_iff
#print axioms greatest_iff

end K7PL.Proofs.Metatheory.Wilke.Extrema
