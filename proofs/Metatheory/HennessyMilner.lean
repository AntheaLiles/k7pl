-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

/-!
# Finite observations of image-finite transition systems

M. Hennessy and R. Milner, Algebraic Laws for Nondeterminism and Concurrency,
JACM 32(1), 1985, §2 and Appendix A, pp. 155–156. Key: hennessyAlgebraicLaws1985.
https://doi.org/10.1145/2455.2460

Each observation is an arbitrary relation. Finiteness is per state and label.
List witnesses need no enumeration of the state space or decidable equality.
No K7PL transition system or silent-step convention is instantiated here.
-/

namespace K7PL.Proofs.Metatheory.HennessyMilner

variable {S A : Type} (step : A → S → S → Prop)

def ImageFinite : Prop :=
  ∀ a s, ∃ xs : List S, ∀ t, t ∈ xs ↔ step a s t

def Forth (R : S → S → Prop) (s t : S) : Prop :=
  ∀ a u, step a s u → ∃ v, step a t v ∧ R u v

/-- §2, the operator E. Keep the order of the pair even in the reverse match. -/
def E (R : S → S → Prop) (s t : S) : Prop :=
  Forth step R s t ∧ Forth step (fun v u => R u v) t s

def approx : Nat → S → S → Prop
  | 0 => fun _ _ => True
  | n + 1 => E step (approx n)

def Obs (s t : S) : Prop := ∀ n, approx step n s t

private theorem mono {R T : S → S → Prop} (h : ∀ s t, R s t → T s t)
    {s t : S} (e : E step R s t) : E step T s t := by
  constructor
  · intro a u hu
    obtain ⟨v, hv, hr⟩ := e.1 a u hu
    exact ⟨v, hv, h u v hr⟩
  · intro a v hv
    obtain ⟨u, hu, hr⟩ := e.2 a v hv
    exact ⟨u, hu, h u v hr⟩

private theorem down (n : Nat) (s t : S) :
    approx step (n+1) s t → approx step n s t := by
  induction n generalizing s t with
  | zero => exact fun _ => True.intro
  | succ n ih => exact mono step ih

/-- Appendix A, Thm 2.1(i). The finite pigeonhole argument in contrapositive
form: if every candidate fails, finitely many failures have a common bound. -/
private theorem persistent (P : Nat → S → Prop) (dec : ∀ n x, P (n+1) x → P n x)
    (xs : List S) (avail : ∀ n, ∃ x ∈ xs, P n x) : ∃ x ∈ xs, ∀ n, P n x := by
  have lower : ∀ {i j : Nat}, i ≤ j → ∀ x, P j x → P i x := by
    intro i j h
    induction h with
    | refl => exact fun _ p => p
    | step h ih => exact fun x p => ih x (dec _ x p)
  induction xs with
  | nil =>
    obtain ⟨x, h, _⟩ := avail 0
    exact False.elim (List.not_mem_nil h)
  | cons x xs ih =>
    by_cases bad : ∃ i, ¬ P i x
    · obtain ⟨i, hi⟩ := bad
      have tail : ∀ n, ∃ y ∈ xs, P n y := by
        intro n
        obtain ⟨y, hy, p⟩ := avail (max i n)
        rcases List.mem_cons.mp hy with rfl | m
        · exact False.elim (hi (lower (Nat.le_max_left _ _) _ p))
        · exact ⟨y, m, lower (Nat.le_max_right _ _) _ p⟩
      obtain ⟨y, m, h⟩ := ih tail
      exact ⟨y, List.mem_cons_of_mem _ m, h⟩
    · exact ⟨x, List.mem_cons_self, fun n => Classical.byContradiction fun h => bad ⟨n, h⟩⟩

/-- Theorem 2.1: the intersection of the finite approximants is the greatest
solution of R = E(R), with equality of relations stated pointwise. -/
theorem greatest (fin : ImageFinite step) :
    (∀ s t, Obs step s t ↔ E step (Obs step) s t) ∧
    ∀ R, (∀ s t, R s t ↔ E step R s t) → ∀ s t, R s t → Obs step s t := by
  have post : ∀ s t, Obs step s t → E step (Obs step) s t := by
    intro s t obs
    constructor
    · intro a u hu
      obtain ⟨xs, mem⟩ := fin a t
      obtain ⟨v, m, h⟩ := persistent (fun n v => approx step n u v)
        (fun n v => down step n u v) xs (by
          intro n
          obtain ⟨v, hv, h⟩ := (show E step (approx step n) s t from obs (n+1)).1 a u hu
          exact ⟨v, (mem v).mpr hv, h⟩)
      exact ⟨v, (mem v).mp m, h⟩
    · intro a v hv
      obtain ⟨xs, mem⟩ := fin a s
      obtain ⟨u, m, h⟩ := persistent (fun n u => approx step n u v)
        (fun n u => down step n u v) xs (by
          intro n
          obtain ⟨u, hu, h⟩ := (show E step (approx step n) s t from obs (n+1)).2 a v hv
          exact ⟨u, (mem u).mpr hu, h⟩)
      exact ⟨u, (mem u).mp m, h⟩
  constructor
  · intro s t
    refine ⟨post s t, ?_⟩
    intro e n
    cases n with
    | zero => exact True.intro
    | succ n => exact mono step (fun _ _ h => h n) e
  · intro R fix s t h n
    induction n generalizing s t with
    | zero => exact True.intro
    | succ n ih => exact mono step ih ((fix s t).mp h)

inductive Formula (A : Type) where
  | top
  | neg (p : Formula A)
  | conj (p q : Formula A)
  | dia (a : A) (p : Formula A)

def depth : Formula A → Nat
  | .top => 0
  | .neg p => depth p
  | .conj p q => max (depth p) (depth q)
  | .dia _ p => depth p + 1

def holds (s : S) : Formula A → Prop
  | .top => True
  | .neg p => ¬ holds s p
  | .conj p q => holds s p ∧ holds s q
  | .dia a p => ∃ t, step a s t ∧ holds t p

def Agree (n : Nat) (s t : S) : Prop :=
  ∀ p, depth p ≤ n → (holds step s p ↔ holds step t p)

private theorem sound (p : Formula A) (n : Nat) (s t : S)
    (bound : depth p ≤ n) (h : approx step n s t) : holds step s p ↔ holds step t p := by
  induction p generalizing n s t with
  | top => exact Iff.rfl
  | neg p ih => exact not_congr (ih n s t bound h)
  | conj p q ih jh =>
    exact and_congr (ih n s t (Nat.le_trans (Nat.le_max_left _ _) bound) h)
      (jh n s t (Nat.le_trans (Nat.le_max_right _ _) bound) h)
  | dia a p ih =>
    cases n with
    | zero => exact False.elim (Nat.not_succ_le_zero _ bound)
    | succ n =>
      have e : E step (approx step n) s t := h
      constructor
      · rintro ⟨u, hu, hp⟩
        obtain ⟨v, hv, pair⟩ := e.1 a u hu
        exact ⟨v, hv, (ih n u v (Nat.le_of_succ_le_succ bound) pair).mp hp⟩
      · rintro ⟨v, hv, hp⟩
        obtain ⟨u, hu, pair⟩ := e.2 a v hv
        exact ⟨u, hu, (ih n u v (Nat.le_of_succ_le_succ bound) pair).mpr hp⟩

/-- Appendix A, Thm 2.2(iii). Negate a distinguishing formula if needed
and conjoin over the finite image. For the empty image the test is truth. -/
private theorem separate (n : Nat) (u : S) (xs : List S)
    (bad : ∀ v ∈ xs, ¬ Agree step n u v) :
    ∃ p, depth p ≤ n ∧ holds step u p ∧ ∀ v ∈ xs, ¬ holds step v p := by
  induction xs with
  | nil => exact ⟨.top, Nat.zero_le _, True.intro, fun _ h => False.elim (List.not_mem_nil h)⟩
  | cons v xs ih =>
    have one : ∃ p, depth p ≤ n ∧ holds step u p ∧ ¬ holds step v p := by
      apply Classical.byContradiction
      intro contra
      apply bad v List.mem_cons_self
      intro p b
      constructor
      · exact fun hu => Classical.byContradiction fun hv => contra ⟨p, b, hu, hv⟩
      · exact fun hv => Classical.byContradiction fun hu => contra ⟨.neg p, b, hu, fun hn => hn hv⟩
    obtain ⟨p, bp, hp, miss⟩ := one
    obtain ⟨q, bq, hq, rest⟩ := ih (fun w h => bad w (List.mem_cons_of_mem _ h))
    refine ⟨.conj p q, Nat.max_le.mpr ⟨bp, bq⟩, ⟨hp, hq⟩, ?_⟩
    intro w hw both
    rcases List.mem_cons.mp hw with rfl | m
    · exact miss both.1
    · exact rest w m both.2

private theorem matching (fin : ImageFinite step) {n : Nat} {s t : S}
    (h : Agree step (n+1) s t) : Forth step (Agree step n) s t := by
  intro a u hu
  obtain ⟨xs, mem⟩ := fin a t
  apply Classical.byContradiction
  intro no
  obtain ⟨p, bp, hp, reject⟩ := separate step n u xs
    (fun v m agree => no ⟨v, (mem v).mp m, agree⟩)
  obtain ⟨v, hv, test⟩ := (h (.dia a p) (Nat.succ_le_succ bp)).mp ⟨u, hu, hp⟩
  exact reject v ((mem v).mpr hv) test

/-- Appendix A, Thm 2.2, depth-indexed intermediate equivalence. -/
theorem bounded (fin : ImageFinite step) (n : Nat) (s t : S) :
    approx step n s t ↔ Agree step n s t := by
  refine ⟨fun h p b => sound step p n s t b h, ?_⟩
  induction n generalizing s t with
  | zero => exact fun _ => True.intro
  | succ n ih =>
    intro h
    constructor
    · intro a u hu
      obtain ⟨v, hv, pair⟩ := matching step fin h a u hu
      exact ⟨v, hv, ih u v pair⟩
    · intro a v hv
      have rev : Agree step (n+1) t s := fun p b => (h p b).symm
      obtain ⟨u, hu, pair⟩ := matching step fin rev a v hv
      exact ⟨u, hu, ih u v (fun p b => (pair p b).symm)⟩

/-- Theorem 2.2: equality of modal theories, expressed by pointwise agreement. -/
theorem characterization (fin : ImageFinite step) (s t : S) :
    Obs step s t ↔ ∀ p, holds step s p ↔ holds step t p :=
  ⟨fun h p => sound step p (depth p) s t (Nat.le_refl _) (h _),
   fun h n => (bounded step fin n s t).mpr fun p _ => h p⟩

end K7PL.Proofs.Metatheory.HennessyMilner

#print axioms K7PL.Proofs.Metatheory.HennessyMilner.greatest
#print axioms K7PL.Proofs.Metatheory.HennessyMilner.bounded
#print axioms K7PL.Proofs.Metatheory.HennessyMilner.characterization
