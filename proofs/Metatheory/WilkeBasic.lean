-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.Wilke

/-!
# Wilke's formula automaton, fixed-point-free fragment

Thomas Wilke (2001), Alternating Tree Automata, Parity Games, and Modal μ-Calculus,
§2.3.2, equations (38)–(42), Theorem 1 and the Boolean and modal steps of its
proof. Key: wilkeAlternatingTreeAutomata. https://doi.org/10.36045/bbms/1102714178

States index subformulas. Repeated entries redirect to the first occurrence.
All priorities are zero. Equation (43), recursive variable jumps in (40),
and Lemmas 4 and 5 are outside this fragment. Arbitrary branching is allowed.
-/

namespace K7PL.Proofs.Metatheory.Wilke.Basic

inductive Formula (Q : Type) where
  | bot | top
  | pos (q : Q) | neg (q : Q)
  | either (p r : Formula Q) | both (p r : Formula Q)
  | diamond (p : Formula Q) | box (p : Formula Q)
  deriving DecidableEq

variable {Q W : Type}

def Sat (K : Model W Q) (w : W) : Formula Q → Prop
  | .bot => False
  | .top => True
  | .pos q => K.holds w q
  | .neg q => ¬ K.holds w q
  | .either p r => Sat K w p ∨ Sat K w r
  | .both p r => Sat K w p ∧ Sat K w r
  | .diamond p => ∃ v, K.edge w v ∧ Sat K v p
  | .box p => ∀ v, K.edge w v → Sat K v p

def parts : Formula Q → List (Formula Q)
  | .either p r => .either p r :: (parts p ++ parts r)
  | .both p r => .both p r :: (parts p ++ parts r)
  | .diamond p => .diamond p :: parts p
  | .box p => .box p :: parts p
  | p => [p]

private theorem self_mem (p : Formula Q) : p ∈ parts p := by
  cases p <;> simp [parts]

private theorem closed {p r : Formula Q} (h : r ∈ parts p) :
    ∀ x, x ∈ parts r → x ∈ parts p := by
  induction p <;> simp [parts] at h <;> first | subst r; exact fun _ a => a | skip
  all_goals
    rcases h with rfl | h
    · exact fun _ a => a
    · simp [parts]
      grind

variable [DecidableEq Q] (p : Formula Q)

abbrev State (p : Formula Q) := Fin (parts p).length

def address (x : Formula Q) : State p :=
  if h : x ∈ parts p then
    ⟨(parts p).idxOf x, List.idxOf_lt_length_iff.mpr h⟩
  else
    ⟨(parts p).idxOf p, List.idxOf_lt_length_iff.mpr (self_mem p)⟩

private theorem lookup {x : Formula Q} (hx : x ∈ parts p) :
    (parts p).get (address p x) = x := by
  unfold address
  split
  · exact List.getElem_idxOf _
  · contradiction

def translate : Formula Q → Condition Q (State p)
  | .bot => .reject
  | .top => .accept
  | .pos q => .pos q
  | .neg q => .neg q
  | .either x y => .either (address p x) (address p y)
  | .both x y => .both (address p x) (address p y)
  | .diamond x => .diamond (address p x)
  | .box x => .box (address p x)

def compile : Automaton Q (parts p).length where
  start := address p p
  delta i := translate p ((parts p).get i)
  priority _ := 0

variable (K : Model W Q)

-- A local equivalence for all eight forms. Only immediate subformulas
-- are queried, so the fallback address for nonmembers is never observed.
private theorem local_iff (w : W) (x : Formula Q) (hx : x ∈ parts p)
    (C : W × State p → Prop)
    (hc : ∀ v i, C (v,i) ↔ Sat K v ((parts p).get i)) :
    runStep K w C (translate p x) ↔ Sat K w x := by
  have sub (y) (h : y ∈ parts x) := lookup p (closed hx y h)
  cases x <;> simp [translate, runStep, Sat, hc] <;>
    simp [parts] at sub <;> grind [self_mem]

private theorem fromRun (w : W) (h : Accepts K (compile p) w) : Sat K w p := by
  obtain ⟨I, L, E, root, step, _⟩ := h
  have read (x : Formula Q) (hx : x ∈ parts p) (v : W) (path : List I)
      (node : Node E path) (label : L path = (v, address p x)) : Sat K v x := by
    induction x generalizing v path
    all_goals
      have s := step path node
      rw [label] at s
      simp only [compile, lookup p hx, translate, runStep, children] at s
      try exact s
    case either x y ix iy =>
      rcases s with ⟨i,e,h⟩ | ⟨i,e,h⟩
      · exact Or.inl (ix (closed hx x (by simp [parts, self_mem])) v _ (.child node e) h)
      · exact Or.inr (iy (closed hx y (by simp [parts, self_mem])) v _ (.child node e) h)
    case both x y ix iy =>
      obtain ⟨⟨i,e,h⟩,⟨j,f,k⟩⟩ := s
      exact ⟨ix (closed hx x (by simp [parts, self_mem])) v _ (.child node e) h,
        iy (closed hx y (by simp [parts, self_mem])) v _ (.child node f) k⟩
    case diamond x ix =>
      obtain ⟨u,edge,i,e,h⟩ := s
      exact ⟨u,edge,ix (closed hx x (by simp [parts, self_mem])) u _ (.child node e) h⟩
    case box x ix =>
      intro u edge
      obtain ⟨i,e,h⟩ := s u edge
      exact ix (closed hx x (by simp [parts, self_mem])) u _ (.child node e) h
  exact read p (self_mem p) w [] .root root

-- Section 2.2.3 permits additional children. Use all true pairs. Every
-- branch sees only zero priorities. Theorem 3 prunes illegal game moves.
private theorem toRun (w : W) (sat : Sat K w p) : Accepts K (compile p) w := by
  let L : List (W × State p) → W × State p := fun h => h.headD (w, address p p)
  let E : Edges (W × State p) := fun _ y => Sat K y.1 ((parts p).get y.2)
  have holds (h) (r : Node E h) : Sat K (L h).1 ((parts p).get (L h).2) := by
    cases r with
    | root =>
      change Sat K w ((parts p).get (address p p))
      rw [lookup p (self_mem p)]
      exact sat
    | child _ e => exact e
  refine ⟨_, L, E, rfl, ?_, ?_⟩
  · intro h r
    apply (local_iff p K (L h).1 _ (List.get_mem _ (L h).2) (children L E h) ?_).mpr (holds h r)
    intro v i
    constructor
    · rintro ⟨y,e,hy⟩
      change y = (v,i) at hy
      subst y
      exact e
    · exact fun a => ⟨(v,i),a,rfl⟩
  · intro b _
    refine ⟨0,fun j => ⟨j,Nat.le_refl j,rfl⟩,rfl,?_⟩
    intro j h
    obtain ⟨_,_,e⟩ := h 0
    exact Nat.le_of_eq e.symm

/-- Theorem 1 for formulas without fixed points. -/
theorem accepts_iff_sat (w : W) : Accepts K (compile p) w ↔ Sat K w p :=
  ⟨fromRun p K w, toRun p K w⟩

/-- Wilke's Theorems 1 (restricted above) and 3 composed at the same root. -/
theorem wins_iff_sat (w : W) :
    Wins (w, (compile p).start)
      (fun x => zero K x.1 ((compile p).delta x.2))
      (fun x => move K x.1 ((compile p).delta x.2))
      (fun x => (compile p).priority x.2) ↔ Sat K w p :=
  (accepts_iff K (compile p) w).symm.trans (accepts_iff_sat p K w)

#print axioms K7PL.Proofs.Metatheory.Wilke.Basic.accepts_iff_sat
#print axioms K7PL.Proofs.Metatheory.Wilke.Basic.wins_iff_sat

end K7PL.Proofs.Metatheory.Wilke.Basic
