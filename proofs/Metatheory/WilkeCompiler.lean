-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.WilkeExtrema

/-!
# Structural compilation to finite alternating automata

Thomas Wilke, wilkeAlternatingTreeAutomata, §§2.3.2–2.3.3, Theorem 1
by Lemmas 2, 3 and 5, and §3.1, Theorem 3.
https://doi.org/10.36045/bbms/1102714178

The structural construction uses fresh copies even for repeated operands.
It proves equality of accepted languages, not minimality of the number
of states or priorities. Free references have their own valuation.
-/

namespace K7PL.Proofs.Metatheory.Wilke.Compiler

open Composition Segments Unfold
variable {Q T W : Type} {n m : Nat}

section Root

variable (K : Model W T) (A : Automaton T n)

private abbrev Live := {z : W × Fin n // At K A z.1 z.2}

private def addRoot (w : W) (s : Fin n)
    (F : Live K A → Graph K A) (root : ∀ z, (F z).V)
    (eq : ∀ z, (F z).label (root z) = z.val)
    (h : runStep K w (fun z => At K A z.1 z.2) (A.delta s)) : Graph K A where
  V := Option (Σ z, (F z).V)
  label
    | none => (w,s)
    | some ⟨z,x⟩ => (F z).label x
  edge
    | none, t => ∃ z, t = some ⟨z,root z⟩
    | some ⟨z,x⟩, t => ∃ y, (F z).edge x y ∧ t = some ⟨z,y⟩
  step t := by
    rcases t with _ | ⟨z,x⟩
    · apply run_mono h
      intro y a
      let z : Live K A := ⟨y,a⟩
      exact ⟨_,⟨z,rfl⟩,eq z⟩
    · apply run_mono ((F z).step x)
      rintro y ⟨u,e,l⟩
      exact ⟨_,⟨u,e,rfl⟩,l⟩
  win p path := by
    obtain ⟨z,x,first⟩ : ∃ z v, p 1 = some ⟨z,v⟩ := by
      have e := path 0
      cases h0 : p 0 with
      | none =>
        rw [h0] at e
        obtain ⟨z,r⟩ := e
        exact ⟨z,_,r⟩
      | some a =>
        obtain ⟨z,y⟩ := a
        rw [h0] at e
        obtain ⟨u,_,r⟩ := e
        exact ⟨z,u,r⟩
    have stays (i : Nat) : ∃ x, p (i+1) = some ⟨z,x⟩ := by
      induction i with
      | zero => exact ⟨x,first⟩
      | succ i ih =>
        obtain ⟨t,ht⟩ := ih
        have e := path (i+1)
        rw [ht] at e
        obtain ⟨u,_,hu⟩ := e
        exact ⟨u,hu⟩
    obtain ⟨q,hq⟩ := Classical.axiomOfChoice stays
    have trace (i : Nat) : (F z).edge (q i) (q (i+1)) := by
      have e := path (i+1)
      rw [hq,hq] at e
      obtain ⟨u,step,hh⟩ := e
      cases hh
      exact step
    apply (Priority.suffix _ _ 1 ?_).mpr ((F z).win q trace)
    intro i
    rw [Nat.add_comm 1 i, hq]

theorem at_step (w : W) (s : Fin n) :
    At K A w s ↔ runStep K w (fun z => At K A z.1 z.2) (A.delta s) := by
  constructor
  · rintro ⟨g,v,e⟩
    have h := g.step v
    rw [e] at h
    exact run_mono h (fun _ ⟨u,_,l⟩ => ⟨g,u,l⟩)
  · intro h
    have existsG (z : Live K A) : ∃ g : Graph K A, ∃ v, g.label v = z.val := z.property
    obtain ⟨F,hF⟩ := Classical.axiomOfChoice existsG
    obtain ⟨r,er⟩ := Classical.axiomOfChoice hF
    exact ⟨addRoot K A w s F r er h,none,rfl⟩

end Root

structure Machine (T : Type) where
  size : Nat
  a : Automaton T size

def constant (c : Condition T (Fin 1)) : Machine T :=
  ⟨1,⟨0,fun _ => c, fun _ => 0⟩⟩

def prefixNode (a : Machine T) (c : Condition T (Fin a.size)) : Machine T :=
  ⟨a.size + 1, {
    start := Fin.natAdd a.size 0
    delta := Fin.addCases (fun s => rename (Fin.castAdd 1) (a.a.delta s))
      (fun _ => rename (Fin.castAdd 1) c)
    priority := Fin.addCases a.a.priority (fun _ => 0) }⟩

def pair (a b : Machine T) : Machine T :=
  ⟨a.size + b.size, {
    start := Fin.castAdd b.size a.a.start
    delta := Fin.addCases (fun s => rename (Fin.castAdd b.size) (a.a.delta s))
      (fun s => rename (Fin.natAdd a.size) (b.a.delta s))
    priority := Fin.addCases a.a.priority b.a.priority }⟩

def combine (both : Bool) (a b : Machine T) :=
  let l := Fin.castAdd b.size a.a.start
  let r := Fin.natAdd a.size b.a.start
  prefixNode (pair a b) (if both then .both l r else .either l r)

def modal (box : Bool) (a : Machine T) :=
  prefixNode a (if box then .box a.a.start else .diamond a.a.start)

def bindNode (mu : Bool) (a : Machine (Option T)) : Machine T :=
  ⟨_, Unfold.bind a.a mu⟩

def liftRef (r : Nat → T) : Nat → Option T
  | 0 => none
  | i+1 => some (r i)

def build : Formula Q → (T : Type) → (Q → T) → (Nat → T) → Machine T
  | .bot, _, _, _ => constant .reject
  | .top, _, _, _ => constant .accept
  | .pos x, _, f, _ => constant (.pos (f x))
  | .neg x, _, f, _ => constant (.neg (f x))
  | .ref i, _, _, r => constant (.pos (r i))
  | .either p q, _, f, r => combine false (build p _ f r) (build q _ f r)
  | .both p q, _, f, r => combine true (build p _ f r) (build q _ f r)
  | .diamond p, _, f, r => modal false (build p _ f r)
  | .box p, _, f, r => modal true (build p _ f r)
  | .mu p, _, f, r => bindNode true (build p _ (some ∘ f) (liftRef r))
  | .nu p, _, f, r => bindNode false (build p _ (some ∘ f) (liftRef r))

def avoids (a : Machine T) (x : T) := ∀ i, a.a.delta i ≠ .neg x

private theorem rename_safe {x : T} (f : Fin n → Fin m) (d : Condition T (Fin n))
    (h : d ≠ .neg x) : rename f d ≠ .neg x := by
  cases d <;> simp_all [rename]

private theorem prefix_safe {x : T} {a : Machine T} (c : Condition T (Fin a.size))
    (h : avoids a x) (hc : c ≠ .neg x) : avoids (prefixNode a c) x := by
  intro i
  change Fin (a.size+1) at i
  induction i using Fin.addCases with
  | left i => simp only [prefixNode, Fin.addCases_left]; exact rename_safe _ _ (h i)
  | right i => simp only [prefixNode, Fin.addCases_right]; exact rename_safe _ _ hc

private theorem combined_safe {x : T} {a b : Machine T} (k : Bool)
    (h : avoids a x) (g : avoids b x) : avoids (combine k a b) x := by
  apply prefix_safe
  · intro i
    change Fin (a.size+b.size) at i
    induction i using Fin.addCases with
    | left i => simp only [pair, Fin.addCases_left]; exact rename_safe _ _ (h i)
    | right i => simp only [pair, Fin.addCases_right]; exact rename_safe _ _ (g i)
  · split <;> simp

private theorem binder_safe {x : T} {a : Machine (Option T)} (mu : Bool)
    (h : avoids a (some x)) : avoids (bindNode mu a) x := by
  intro i
  change Fin (a.size+1) at i
  induction i using Fin.addCases with
  | right j => simp [bindNode,Unfold.bind,Priority.install,raw]
  | left j =>
    simp only [bindNode,Unfold.bind,Priority.install,raw,Fin.addCases_left]
    have hn := h j
    generalize a.a.delta j = d at *
    cases d <;> try simp [route]
    case pos y => cases y <;> simp
    case neg y => cases y <;> simp_all

theorem negative_origin (p : Formula Q) (f : Q → T) (r : Nat → T)
    (x : T) (apart : ∀ a, f a ≠ x) : avoids (build p T f r) x := by
  induction p generalizing T with
  | bot | top | pos | ref => simp [build,constant,avoids]
  | neg a => simp [build,constant,avoids,apart a]
  | either p q ih jh | both p q ih jh =>
    rw [build]
    exact combined_safe _ (ih _ _ _ apart) (jh _ _ _ apart)
  | diamond p ih | box p ih =>
    rw [build,modal]
    exact prefix_safe _ (ih _ _ _ apart) (by simp)
  | mu p ih | nu p ih =>
    rw [build]
    exact binder_safe _ (ih _ _ _ (by simpa using apart))

variable (K : Model W T)

private theorem prefix_at (a : Machine T) (c : Condition T (Fin a.size)) (w : W) (s : Fin a.size) :
    At K (prefixNode a c).a w (Fin.castAdd 1 s) ↔ At K a.a w s :=
  (reindex (Fin.castAdd 1) (fun _ => by simp [prefixNode]) (fun _ => by simp [prefixNode]) w s).symm

private theorem modal_at (k : Bool) (a : Machine T) (w : W) :
    Accepts K (modal k a).a w ↔
    if k then (∀ v, K.edge w v → Accepts K a.a v) else (∃ v, K.edge w v ∧ Accepts K a.a v) := by
  rw [graph_iff]
  apply Iff.trans (at_step K _ _ _)
  cases k <;> simp only [modal, prefixNode, Fin.addCases_right, rename, runStep,
    Bool.false_eq_true, ite_false, ite_true]
  · exact exists_congr fun v => and_congr_right fun _ =>
      (prefix_at K a (.diamond a.a.start) v _).trans graph_iff.symm
  · exact forall_congr' fun v => forall_congr' fun _ =>
      (prefix_at K a (.box a.a.start) v _).trans graph_iff.symm

private theorem combined_at (k : Bool) (a b : Machine T) (w : W) :
    Accepts K (combine k a b).a w ↔
      if k then Accepts K a.a w ∧ Accepts K b.a w else Accepts K a.a w ∨ Accepts K b.a w := by
  have l (c : Condition T (Fin (a.size+b.size))) :=
    (prefix_at K (pair a b) c w (Fin.castAdd b.size a.a.start)).trans
      ((reindex (A := a.a) (B := (pair a b).a) (Fin.castAdd b.size) (fun _ => by simp [pair])
        (fun _ => by simp [pair]) w _).symm.trans graph_iff.symm)
  have r (c : Condition T (Fin (a.size+b.size))) :=
    (prefix_at K (pair a b) c w (Fin.natAdd a.size b.a.start)).trans
      ((reindex (A := b.a) (B := (pair a b).a) (Fin.natAdd a.size) (fun _ => by simp [pair])
        (fun _ => by simp [pair]) w _).symm.trans graph_iff.symm)
  rw [graph_iff]
  apply Iff.trans (at_step K _ _ _)
  cases k <;> simp only [combine, prefixNode, Fin.addCases_right, rename, runStep,
    Bool.false_eq_true, ite_false, ite_true]
  · exact or_congr (l (.either _ _)) (r (.either _ _))
  · exact and_congr (l (.both _ _)) (r (.both _ _))

def model (f : Q → T) : Model W Q where
  edge := K.edge
  holds w q := K.holds w (f q)

def env (r : Nat → T) : Env W := fun i w => K.holds w (r i)

private theorem inner (X : Region W) (r : Nat → T) :
    env (interpret K X) (liftRef r) = push (env K r) X := by
  funext i
  cases i <;> rfl

theorem correct (p : Formula Q) (f : Q → T) (r : Nat → T) (w : W) :
    Accepts K (build p T f r).a w ↔ Sat (model K f) p (env K r) w := by
  induction p generalizing T w with
  | bot | top | pos | neg | ref =>
    rw [graph_iff]
    apply Iff.trans (at_step K _ _ _)
    rw [build, Sat, Segments.read]
    rfl
  | either p q l j | both p q l j =>
    rw [build, combined_at, Sat, Segments.read]
    first
    | exact or_congr (l K f r w) (j K f r w)
    | exact and_congr (l K f r w) (j K f r w)
  | diamond p ih =>
    rw [build, modal_at, Sat, Segments.read]
    exact exists_congr fun v => and_congr_right fun _ => ih K f r v
  | box p ih =>
    rw [build, modal_at, Sat, Segments.read]
    exact forall_congr' fun v => forall_congr' fun _ => ih K f r v
  | mu p ih | nu p ih =>
    have pos : Composition.positive (build p _ (some ∘ f) (liftRef r)).a :=
      negative_origin p _ _ none (fun _ => by simp)
    have bodyEq : operator (build p _ (some ∘ f) (liftRef r)).a K =
        (fun X => Sat (model K f) p (push (env K r) X)) := by
      funext X v
      apply propext
      have s := ih (interpret K X) (some ∘ f) (liftRef r) v
      rw [inner] at s
      exact s
    rw [build, bindNode, Sat, Segments.read]
    first
    | rw [Extrema.least_iff pos,bodyEq]
    | rw [Extrema.greatest_iff pos,bodyEq]

/-- At the outer boundary, separate free references from atomic labels.
Each descent under a new binder lifts both and maps reference zero to none. -/
def compile (p : Formula Q) := build p (Q ⊕ Nat) Sum.inl Sum.inr

def valuation (ρ : Env W) : Model W (T ⊕ Nat) where
  edge := K.edge
  holds w := Sum.elim (K.holds w) (fun i => ρ i w)

theorem accepts_iff_sat (p : Formula T) (ρ : Env W) (w : W) :
    Accepts (valuation K ρ) (compile p).a w ↔ Sat K p ρ w :=
  correct (valuation K ρ) p Sum.inl Sum.inr w

theorem accepts_iff_segments (p : Formula T) (ρ : Env W) (w : W) :
    Accepts (valuation K ρ) (compile p).a w ↔ Runs K p ρ w :=
  (accepts_iff_sat K p ρ w).trans (runs_iff K p ρ w).symm

theorem wins_iff_sat (p : Formula T) (ρ : Env W) (w : W) :
    let M := valuation K ρ
    let A := (compile p).a
    Wins (w, A.start) (fun x => zero M x.1 (A.delta x.2))
      (fun x => move M x.1 (A.delta x.2)) (fun x => A.priority x.2) ↔ Sat K p ρ w :=
  (accepts_iff _ _ _).symm.trans (accepts_iff_sat K p ρ w)

/-- Wilke Example 1, Formula 2. Under the inner μ, index one refers
to the outer ν. Visits at arbitrarily late positions share one path. -/
def recurrence (q : T) : Formula T :=
  .nu (.diamond (.mu (.either (.both (.ref 1) (.pos q)) (.diamond (.ref 0)))))

theorem recurrence_iff (q : T) (ρ : Env W) (w : W) :
    Accepts (valuation K ρ) (compile (recurrence q)).a w ↔
      ∃ p, Paths.infinite K.edge w p ∧ ∀ i, ∃ j, i ≤ j ∧ K.holds (p j) q :=
  (accepts_iff_sat K (recurrence q) ρ w).trans
    (Paths.recurring_iff K.edge (fun v => K.holds v q) w)

theorem identity_boundary (ρ : Env W) (w : W) :
    ¬ Accepts (valuation K ρ) (compile (.mu (.ref 0))).a w ∧
      Accepts (valuation K ρ) (compile (.nu (.ref 0))).a w := by
  rw [accepts_iff_sat, accepts_iff_sat]
  exact ⟨fun h => h (fun _ => False) (fun _ x => x), ⟨fun _ => True,trivial,fun _ x => x⟩⟩

#print axioms recurrence_iff
#print axioms identity_boundary
#print axioms at_step
#print axioms negative_origin
#print axioms correct
#print axioms accepts_iff_sat
#print axioms accepts_iff_segments
#print axioms wins_iff_sat

end K7PL.Proofs.Metatheory.Wilke.Compiler
