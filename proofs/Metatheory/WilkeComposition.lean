-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.WilkeRuns

/-!
# Positive substitution of alternating tree automata

Thomas Wilke, wilkeAlternatingTreeAutomata, §2.3.3, equations (52)–(53)
and Lemma 4, pp. 375–376. https://doi.org/10.36045/bbms/1102714178

The distinguished proposition is none. Other atoms are some q.
States are disjoint by construction. The inserted machine sees
the original valuation. The host cannot test the negated hole.
No disjointness of world sets or bound on branching is assumed.
-/

namespace K7PL.Proofs.Metatheory.Wilke.Composition

variable {W Q : Type} {n m : Nat}
variable (K : Model W Q) (A : Automaton (Option Q) n) (B : Automaton Q m)

def interpret (X : W → Prop) : Model W (Option Q) where
  edge := K.edge
  holds w := fun a => a.elim (X w) (K.holds w)

def positive := ∀ i, A.delta i ≠ .neg none

def rename {S T : Type} (f : S → T) : Condition Q S → Condition Q T
  | .reject => .reject
  | .accept => .accept
  | .pos a => .pos a
  | .neg a => .neg a
  | .jump x => .jump (f x)
  | .diamond x => .diamond (f x)
  | .box x => .box (f x)
  | .either x y => .either (f x) (f y)
  | .both x y => .both (f x) (f y)

def route : Condition (Option Q) (Fin n) → Condition Q (Fin (n+m))
  | .reject => .reject
  | .accept => .accept
  | .pos none => .jump (Fin.natAdd n B.start)
  | .pos (some a) => .pos a
  | .neg none => .reject
  | .neg (some a) => .neg a
  | .jump x => .jump (Fin.castAdd m x)
  | .diamond x => .diamond (Fin.castAdd m x)
  | .box x => .box (Fin.castAdd m x)
  | .either x y => .either (Fin.castAdd m x) (Fin.castAdd m y)
  | .both x y => .both (Fin.castAdd m x) (Fin.castAdd m y)

def plug : Automaton Q (n+m) where
  start := Fin.castAdd m A.start
  delta := Fin.addCases (fun i => route B (A.delta i))
    (fun j => rename (Fin.natAdd n) (B.delta j))
  priority := Fin.addCases A.priority B.priority

private theorem right_step (w : W) (C : W × Fin (n+m) → Prop) (j : Fin m) :
    runStep K w C ((plug A B).delta (Fin.natAdd n j)) ↔
      runStep K w (fun z => C (z.1, Fin.natAdd n z.2)) (B.delta j) := by
  simp only [plug, Fin.addCases_right]
  cases B.delta j <;> rfl

private theorem left_step (pos : positive A) (w : W) (C : W × Fin (n+m) → Prop) (i : Fin n) :
    runStep K w C ((plug A B).delta (Fin.castAdd m i)) ↔
      runStep (interpret K (fun v => C (v, Fin.natAdd n B.start))) w
      (fun z => C (z.1, Fin.castAdd m z.2)) (A.delta i) := by
  simp only [plug, Fin.addCases_left]
  have h := pos i
  generalize A.delta i = d at *
  cases d <;> try rfl
  case pos a => cases a <;> rfl
  case neg a => cases a with
    | none => exact False.elim (h rfl)
    | some a => rfl

private theorem vary {X Y : W → Prop} {C : W × Fin n → Prop} {w : W} {i : Fin n}
    (pos : positive A) (xy : X w → Y w)
    (h : runStep (interpret K X) w C (A.delta i)) :
    runStep (interpret K Y) w C (A.delta i) := by
  have hn := pos i
  generalize A.delta i = d at *
  cases d <;> try exact h
  case pos a => cases a with
    | none => exact xy h
    | some a => exact h
  case neg a => cases a with
    | none => exact False.elim (hn rfl)
    | some a => exact h

variable {K A B}

/-- Pull a run graph back along a state map. Separate copies of one
vertex can have different preimages. The local rule is required at each. -/
def restrictGraph {D : Type} {k l : Nat} {C : Automaton Q k}
    (g : Graph K C) (M : Model W D) (F : Automaton D l) (f : Fin l → Fin k)
    (pri : ∀ s, C.priority (f s) = F.priority s)
    (ok : ∀ v s, (g.label v).2 = f s →
      runStep M (g.label v).1 (fun z => ∃ u, g.edge v u ∧ g.label u = (z.1, f z.2)) (F.delta s)) :
    Graph M F where
  V := { t : g.V × Fin l // (g.label t.1).2 = f t.2 }
  label t := ((g.label t.val.1).1,t.val.2)
  edge x y := g.edge x.val.1 y.val.1
  step t := by
    apply run_mono (ok t.val.1 t.val.2 t.property)
    rintro ⟨w,s⟩ ⟨u,e,h⟩
    exact ⟨⟨(u,s), congrArg Prod.snd h⟩,e, Prod.ext (by have he := congrArg Prod.fst h; exact he) rfl⟩
  win p path := by
    have e (i : Nat) := (p i).property
    simpa only [e,pri] using g.win (fun i => (p i).val.1) path

private theorem below (g : Graph K (plug A B)) (v : g.V) (w : W)
    (h : g.label v = (w, Fin.natAdd n B.start)) : Accepts K B w := by
  let r := restrictGraph g K B (Fin.natAdd n) (fun _ => by simp [plug]) (by
    intro u s hs
    have p := g.step u
    rw [hs] at p
    exact (right_step K A B _ _ s).mp p)
  exact r.unroll ⟨(v,B.start),congrArg Prod.snd h⟩ (Prod.ext (by have he := congrArg Prod.fst h; exact he) rfl)

theorem cut (pos : positive A) (w : W) (h : Accepts K (plug A B) w) :
    Accepts (interpret K (Accepts K B)) A w := by
  obtain ⟨g,v,root⟩ := graph_iff.mp h
  let r := restrictGraph g (interpret K (Accepts K B)) A (Fin.castAdd m)
    (fun _ => by simp [plug]) (by
      intro u s hs
      have p := g.step u
      rw [hs] at p
      apply vary K A pos _ ((left_step K A B pos _ _ s).mp p)
      rintro ⟨t,_,e⟩
      exact below g t _ e)
  exact r.unroll ⟨(v,A.start),congrArg Prod.snd root⟩ (Prod.ext (by have he := congrArg Prod.fst root; exact he) rfl)

section Graft

variable {Z : Type} (g : Graph (interpret K (Accepts K B)) A) (F : Z → Graph K B)

private abbrev V := g.V ⊕ (Σ z, (F z).V)

private def lab : V g F → W × Fin (n+m)
  | .inl x => ((g.label x).1, Fin.castAdd m (g.label x).2)
  | .inr ⟨z,x⟩ => (((F z).label x).1, Fin.natAdd n ((F z).label x).2)

private def link : V g F → V g F → Prop
  | .inl x, .inl y => g.edge x y
  | .inl x, .inr ⟨z,y⟩ => (F z).label y = ((g.label x).1,B.start)
  | .inr ⟨z,x⟩, t => ∃ y, (F z).edge x y ∧ t = .inr ⟨z,y⟩

private theorem stays (p : Nat → V g F) (path : ∀ i, link g F (p i) (p (i+1)))
    (j : Nat) (z : Z) (x : (F z).V) (enter : p j = .inr ⟨z,x⟩) :
    Parity (fun i => (plug A B).priority (lab g F (p i)).2) := by
  have locked (i : Nat) : ∃ t : (F z).V, p (j+i) = .inr ⟨z,t⟩ := by
    induction i with
    | zero => exact ⟨x,enter⟩
    | succ i ih =>
      obtain ⟨t,ht⟩ := ih
      have e := path (j+i)
      rw [ht] at e
      obtain ⟨u,_,hu⟩ := e
      exact ⟨u,hu⟩
  obtain ⟨b,hb⟩ := Classical.axiomOfChoice locked
  have run (i : Nat) : (F z).edge (b i) (b (i+1)) := by
    have e := path (j+i)
    rw [hb, Nat.add_assoc, hb] at e
    obtain ⟨y,step,h⟩ := e
    cases h
    exact step
  apply (Priority.suffix _ _ j ?_).mpr ((F z).win b run)
  intro i
  simp [hb,lab,plug]

private theorem branches (p : Nat → V g F) (path : ∀ i, link g F (p i) (p (i+1))) :
    Parity (fun i => (plug A B).priority (lab g F (p i)).2) := by
  classical
  by_cases enters : ∃ i z x, p i = .inr ⟨z,x⟩
  · obtain ⟨i,z,x,h⟩ := enters
    exact stays g F p path i z x h
  have left (i : Nat) : ∃ x, p i = .inl x := by
    cases e : p i with
    | inl x => exact ⟨x,rfl⟩
    | inr t => exact False.elim (enters ⟨i,t.1,t.2,e⟩)
  obtain ⟨b,hb⟩ := Classical.axiomOfChoice left
  have run (i : Nat) : g.edge (b i) (b (i+1)) := by
    have e := path i
    rw [hb,hb] at e
    exact e
  simpa only [hb, lab, plug, Fin.addCases_left] using g.win b run

private def splice (pos : positive A)
    (roots : ∀ w, Accepts K B w → ∃ z x, (F z).label x = (w,B.start)) :
    Graph K (plug A B) where
  V := V g F
  label := lab g F
  edge := link g F
  win := branches g F
  step t := by
    let C : W × Fin (n+m) → Prop := fun y => ∃ u, link g F t u ∧ lab g F u = y
    change runStep K (lab g F t).1 C _
    cases t with
    | inl x =>
      apply (left_step K A B pos (g.label x).1 C (g.label x).2).mpr
      apply vary K A pos _ (run_mono (g.step x) ?_)
      · intro h
        obtain ⟨z,u,e⟩ := roots _ h
        exact ⟨.inr ⟨z,u⟩,e,by simp [lab,e]⟩
      · rintro y ⟨u,hu,eu⟩
        exact ⟨.inl u,hu,by simp [lab,eu]⟩
    | inr t =>
      obtain ⟨z,x⟩ := t
      apply (right_step K A B ((F z).label x).1 C ((F z).label x).2).mpr
      apply run_mono ((F z).step x)
      rintro y ⟨u,hu,eu⟩
      exact ⟨.inr ⟨z,u⟩,⟨u,hu,rfl⟩,by simp [lab,eu]⟩

end Graft

theorem graft (pos : positive A) (w : W) (h : Accepts (interpret K (Accepts K B)) A w) :
    Accepts K (plug A B) w := by
  obtain ⟨g,v,root⟩ := graph_iff.mp h
  let Z := { u : W // Accepts K B u }
  have choices (z : Z) : ∃ r : Graph K B, ∃ t, r.label t = (z.val,B.start) :=
    graph_iff.mp z.property
  obtain ⟨F,hF⟩ := Classical.axiomOfChoice choices
  have roots (u : W) (hu : Accepts K B u) : ∃ z x, (F z).label x = (u,B.start) :=
    ⟨⟨u,hu⟩, hF ⟨u,hu⟩⟩
  apply (splice g F pos roots).unroll (.inl v)
  change ((g.label v).1, Fin.castAdd m (g.label v).2) = _
  rw [root]
  rfl

theorem substitution (pos : positive A) (w : W) :
    Accepts K (plug A B) w ↔ Accepts (interpret K (Accepts K B)) A w :=
  ⟨cut pos w, graft pos w⟩

-- Local boundary check on the total implementation. It rejects the
-- unsupported negative occurrence. A rejecting guest makes its negation
-- true in the semantic valuation, so the unrestricted law would fail.
private def negative : Automaton (Option Unit) 1 := ⟨0,fun _ => .neg none,fun _ => 0⟩
private def reject : Automaton Unit 1 := ⟨0,fun _ => .reject,fun _ => 0⟩

theorem negative_boundary (M : Model W Unit) (w : W) :
    Accepts (interpret M (Accepts M reject)) negative w ∧
    ¬ Accepts M (plug negative reject) w := by
  have no : ¬ Accepts M reject w := by
    rintro ⟨_,_,_,_,step,_⟩
    exact step [] .root
  constructor
  · refine ⟨Empty, fun _ => (w,0), fun _ _ => False, rfl, fun _ _ => no, ?_⟩
    exact fun b _ => (b 0).elim
  · rintro ⟨_,L,_,root,step,_⟩
    have h := step [] .root
    rw [root] at h
    simp only [plug, Fin.addCases_left] at h
    exact h

#print axioms negative_boundary
#print axioms cut
#print axioms graft
#print axioms substitution

end K7PL.Proofs.Metatheory.Wilke.Composition
