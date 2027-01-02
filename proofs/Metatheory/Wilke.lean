-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

/-!
# Acceptance as a parity game

Thomas Wilke, Alternating Tree Automata, Parity Games, and Modal μ-Calculus
(2001), §§2.2, 3.1, equation (69) and Theorem 3, pp. 381–382.
Key: wilkeAlternatingTreeAutomata. https://doi.org/10.36045/bbms/1102714178

Worlds need not be finite. Fin n indexes the automaton states. Tree nodes are
reversed lists of child indices, so equal labels need not identify occurrences.
Runs may contain extra children (§2.2.3). Prune illegal moves before reading
a run as a strategy. No formula compiler or labelled process model is assumed.
-/

namespace K7PL.Proofs.Metatheory.Wilke

inductive Condition (Q S : Type) where
  | reject | accept
  | pos (q : Q) | neg (q : Q)
  | jump (s : S) | diamond (s : S) | box (s : S)
  | either (s t : S) | both (s t : S)

structure Model (W Q : Type) where
  edge : W → W → Prop
  holds : W → Q → Prop

structure Automaton (Q : Type) (n : Nat) where
  start : Fin n
  delta : Fin n → Condition Q (Fin n)
  priority : Fin n → Nat

variable {W Q S P I : Type} {n : Nat}

-- §2.2.3. C is the set of labels present among the children of one node.
def runStep (K : Model W Q) (w : W) (C : W × S → Prop) : Condition Q S → Prop
  | .reject => False
  | .accept => True
  | .pos q => K.holds w q
  | .neg q => ¬ K.holds w q
  | .jump s => C (w, s)
  | .diamond s => ∃ v, K.edge w v ∧ C (v, s)
  | .box s => ∀ v, K.edge w v → C (v, s)
  | .either s t => C (w, s) ∨ C (w, t)
  | .both s t => C (w, s) ∧ C (w, t)

-- Equation (69). Player 0 loses at a failed test, with no possible move.
def zero (K : Model W Q) (w : W) : Condition Q S → Prop
  | .reject | .diamond _ | .either .. => True
  | .pos q => ¬ K.holds w q
  | .neg q => K.holds w q
  | _ => False

def move (K : Model W Q) (w : W) (d : Condition Q S) (y : W × S) : Prop :=
  match d with
  | .jump s => y = (w, s)
  | .diamond s | .box s => ∃ v, K.edge w v ∧ y = (v, s)
  | .either s t | .both s t => y = (w, s) ∨ y = (w, t)
  | _ => False

def obligations (turn : Prop) (M C : P → Prop) : Prop :=
  (turn → ∃ y, M y ∧ C y) ∧ (¬ turn → ∀ y, M y → C y)

theorem step_iff (K : Model W Q) (w : W) (d : Condition Q S) (C : W × S → Prop) :
    runStep K w C d ↔ obligations (zero K w d) (move K w d) C := by
  classical
  cases d <;> simp [runStep, obligations, zero, move] <;> grind

def Repeats (p : Nat → Nat) (k : Nat) : Prop := ∀ i, ∃ j, i ≤ j ∧ p j = k

-- Both definitions in the paper use the greatest recurring priority.
def Parity (p : Nat → Nat) : Prop :=
  ∃ k, Repeats p k ∧ k % 2 = 0 ∧ ∀ j, Repeats p j → j ≤ k

abbrev Edges (I : Type) := List I → I → Prop

inductive Node (E : Edges I) : List I → Prop where
  | root : Node E []
  | child {h i} : Node E h → E h i → Node E (i :: h)

def children (L : List I → P) (E : Edges I) (h : List I) (y : P) : Prop :=
  ∃ i, E h i ∧ L (i :: h) = y

def history (b : Nat → I) : Nat → List I
  | 0 => []
  | j + 1 => b j :: history b j

def InfiniteWins (L : List I → P) (E : Edges I) (Ω : P → Nat) : Prop :=
  ∀ b : Nat → I, (∀ j, E (history b j) (b j)) → Parity (fun j => Ω (L (history b j)))

def Accepts (K : Model W Q) (A : Automaton Q n) (w : W) : Prop :=
  ∃ (I : Type) (L : List I → W × Fin n) (E : Edges I),
    L [] = (w, A.start) ∧
    (∀ h, Node E h → runStep K (L h).1 (children L E h) (A.delta (L h).2)) ∧
    InfiniteWins L E (fun x => A.priority x.2)

-- §3.1.2. All children are legal. Every finite maximal branch ends on Player 1's turn.
def Wins (start : P) (turn : P → Prop) (M : P → P → Prop) (Ω : P → Nat) : Prop :=
  ∃ (I : Type) (L : List I → P) (E : Edges I),
    L [] = start ∧
    (∀ h, Node E h → obligations (turn (L h)) (M (L h)) (children L E h)) ∧
    (∀ h, Node E h → ∀ i, E h i → M (L h) (L (i :: h))) ∧
    (∀ h, Node E h → (∀ i, ¬ E h i) → ¬ turn (L h)) ∧
    InfiniteWins L E Ω

/-- Wilke, Theorem 3. No assumption of totality, determinacy or positionality. -/
theorem accepts_iff (K : Model W Q) (A : Automaton Q n) (w : W) :
    Accepts K A w ↔ Wins (w, A.start)
      (fun x => zero K x.1 (A.delta x.2)) (fun x => move K x.1 (A.delta x.2))
      (fun x => A.priority x.2) := by
  constructor
  · rintro ⟨I, L, E, root, localRun, parity⟩
    let M := fun (x : W × Fin n) => move K x.1 (A.delta x.2)
    let T : Edges I := fun h i => E h i ∧ M (L h) (L (i :: h))
    have sub : ∀ h, Node T h → Node E h := by
      intro h r
      induction r with
      | root => exact .root
      | child _ e ih => exact .child ih e.1
    have keep (h : List I) (y) (m : M (L h) y) :
        children L E h y → children L T h y := by
      rintro ⟨i, e, rfl⟩
      exact ⟨i, ⟨e, m⟩, rfl⟩
    have play (h) (r : Node T h) :
        obligations (zero K (L h).1 (A.delta (L h).2)) (M (L h)) (children L T h) := by
      have o := (step_iff _ _ _ _).mp (localRun h (sub h r))
      constructor
      · intro t
        obtain ⟨y, m, c⟩ := o.1 t
        exact ⟨y, m, keep h y m c⟩
      · exact fun t y m => keep h y m (o.2 t y m)
    refine ⟨I, L, T, root, play, fun _ _ _ e => e.2, ?_, ?_⟩
    · intro h r leaf turn
      obtain ⟨_, _, i, e, _⟩ := (play h r).1 turn
      exact leaf i e
    · exact fun b path => parity b (fun j => (path j).1)
  · rintro ⟨I, L, E, root, play, _, _, parity⟩
    exact ⟨I, L, E, root, fun h r => (step_iff _ _ _ _).mpr (play h r), parity⟩

#print axioms K7PL.Proofs.Metatheory.Wilke.step_iff
#print axioms K7PL.Proofs.Metatheory.Wilke.accepts_iff

end K7PL.Proofs.Metatheory.Wilke
