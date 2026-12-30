-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.Wilke
import Metatheory.WilkePaths

/-!
Thomas Wilke (2001), wilkeAlternatingTreeAutomata, §§2.3.2–2.3.3,
https://doi.org/10.36045/bbms/1102714178, Lemmas 4–5, (54)–(63), Theorem 1.
Run segments stop at returns to the current binder. Their free exits are
sets of worlds. Membership authorises a return, without requiring that
every authorised exit is visited. An odd root has a well-founded tree
of segments (unbounded branching allowed). An even root has a graph of
segments with a distinguished entry. Unfolding can revisit a node.
This presentation checks the recursive argument on decomposed runs.
It does not identify those certificates with the flat Fin-indexed machine.
-/

namespace K7PL.Proofs.Metatheory.Wilke.Segments

variable {W Q : Type}

abbrev Region (W : Type) := W → Prop
abbrev Body (W : Type) := Region W → Region W

/-- At each recursive call all authorised exits have smaller subtrees. -/
inductive Odd (B : Body W) : W → Prop where
  | grow (w : W) (exits : Region W) (segment : B exits w)
      (next : ∀ v, exits v → Odd B v) : Odd B w

/-- Graph vertices retain occurrences, so two visits need not use the same segment. -/
def Even (B : Body W) (w : W) : Prop :=
  ∃ (I : Type) (label : I → W) (edge : I → I → Prop) (root : I),
    label root = w ∧ ∀ i, B (fun v => ∃ j, edge i j ∧ label j = v) (label i)

def Refines (B F : Body W) : Prop :=
  ∀ (X Y : Region W), (∀ v, X v → Y v) → ∀ w, B X w → F Y w

/-- Wilke, Lemma 5, odd re-entry. Tree induction replaces ordinal indexing. -/
theorem odd_iff (B F : Body W) (bf : Refines B F) (fb : Refines F B) (w : W) :
    Odd B w ↔ Paths.least F w := by
  constructor
  · intro tree X closed
    induction tree with
    | grow v exits step _ ih => exact closed v (bf exits X ih v step)
  · intro h
    apply h (Odd B)
    intro v hv
    exact .grow v (Odd B) (fb _ _ (fun _ x => x) v hv) (fun _ x => x)

/-- Wilke, Lemma 5, even re-entry. Use the family of body runs indexed by a postfixed set. -/
theorem even_iff (B F : Body W) (bf : Refines B F) (fb : Refines F B) (w : W) :
    Even B w ↔ Paths.greatest F w := by
  constructor
  · rintro ⟨I, label, edge, i, rfl, step⟩
    refine ⟨fun v => ∃ j, label j = v, ⟨i, rfl⟩, ?_⟩
    rintro _ ⟨j, rfl⟩
    exact bf _ _ (fun _ ⟨k, _, l⟩ => ⟨k, l⟩) _ (step j)
  · rintro ⟨X, hw, post⟩
    refine ⟨Subtype X, Subtype.val, fun _ _ => True, ⟨w, hw⟩, rfl, ?_⟩
    intro i
    exact fb X _ (fun v hv => ⟨⟨v, hv⟩, trivial, rfl⟩) _ (post i.val i.property)

/-- Last branch case of Lemma 5. Only recurrent priorities matter. -/
theorem return_parity (p : Nat → Nat) (k : Nat) (inf : Repeats p k)
    (top : ∀ j, Repeats p j → j ≤ k) : Parity p ↔ k % 2 = 0 := by
  constructor
  · rintro ⟨j, hj, he, largest⟩
    exact Nat.le_antisymm (top j hj) (largest k inf) ▸ he
  · exact fun he => ⟨k, inf, he, top⟩

/-- Positive binder references use de Bruijn indices. Negative tests are atoms only. -/
inductive Formula (Q : Type) where
  | bot | top | pos (a : Q) | neg (a : Q) | ref (i : Nat)
  | either (p q : Formula Q) | both (p q : Formula Q)
  | diamond (p : Formula Q) | box (p : Formula Q)
  | mu (p : Formula Q) | nu (p : Formula Q)

abbrev Env (W : Type) := Nat → Region W

def push (ρ : Env W) (X : Region W) : Env W
  | 0 => X
  | n+1 => ρ n

def read (K : Model W Q) (odd even : Body W → Region W) :
    Formula Q → Env W → Region W
  | .bot, _, _ => False
  | .top, _, _ => True
  | .pos a, _, w => K.holds w a
  | .neg a, _, w => ¬ K.holds w a
  | .ref i, ρ, w => ρ i w
  | .either p q, ρ, w => read K odd even p ρ w ∨ read K odd even q ρ w
  | .both p q, ρ, w => read K odd even p ρ w ∧ read K odd even q ρ w
  | .diamond p, ρ, w => ∃ v, K.edge w v ∧ read K odd even p ρ v
  | .box p, ρ, w => ∀ v, K.edge w v → read K odd even p ρ v
  | .mu p, ρ, w => odd (fun X => read K odd even p (push ρ X)) w
  | .nu p, ρ, w => even (fun X => read K odd even p (push ρ X)) w

variable (K : Model W Q)

abbrev Sat := read K Paths.least Paths.greatest
abbrev Runs := read K Odd Even

def Extends (ρ σ : Env W) := ∀ i w, ρ i w → σ i w

private theorem extend {ρ σ : Env W} (h : Extends ρ σ) {X Y : Region W}
    (xy : ∀ w, X w → Y w) : Extends (push ρ X) (push σ Y) := by
  intro i
  cases i with
  | zero => exact xy
  | succ i => exact h i

theorem positive (p : Formula Q) {ρ σ : Env W} (h : Extends ρ σ) :
    ∀ w, Sat K p ρ w → Sat K p σ w := by
  induction p generalizing ρ σ <;> intro w s <;> simp only [Sat, read] at s ⊢
  case ref i => exact h i w s
  case either _ _ l r => exact s.imp (l h w) (r h w)
  case both _ _ l r => exact ⟨l h w s.1, r h w s.2⟩
  case diamond _ ih => obtain ⟨v,e,t⟩ := s; exact ⟨v,e,ih h v t⟩
  case box _ ih => exact fun v e => ih h v (s v e)
  case mu _ ih =>
    exact fun X step => s X fun v hv => step v (ih (extend h (fun _ x => x)) v hv)
  case nu _ ih =>
    obtain ⟨X,hw,step⟩ := s
    exact ⟨X, hw, fun v hv => ih (extend h (fun _ x => x)) v (step v hv)⟩
  all_goals exact s

/-- Theorem 1 in the return-segment presentation, including nested mixed binders. -/
theorem runs_iff (p : Formula Q) (ρ : Env W) (w : W) :
    Runs K p ρ w ↔ Sat K p ρ w := by
  induction p generalizing ρ w <;> simp only [Runs, Sat, read] at *
  case mu p ih =>
    apply odd_iff
    · exact fun X Y xy v hv => positive K p (extend (fun _ _ x => x) xy) v ((ih _ _).mp hv)
    · exact fun X Y xy v hv => (ih _ _).mpr (positive K p (extend (fun _ _ x => x) xy) v hv)
  case nu p ih =>
    apply even_iff
    · exact fun X Y xy v hv => positive K p (extend (fun _ _ x => x) xy) v ((ih _ _).mp hv)
    · exact fun X Y xy v hv => (ih _ _).mpr (positive K p (extend (fun _ _ x => x) xy) v hv)
  all_goals simp_all only

#print axioms odd_iff
#print axioms even_iff
#print axioms return_parity
#print axioms positive
#print axioms runs_iff

end K7PL.Proofs.Metatheory.Wilke.Segments
