-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
# Linear and graded substitution in the exact-count core

Orchard, Liepelt and Eades, Quantitative Program Reasoning with Graded Modal
Types (orchardQuantitativeProgramReasoning2019), §3, Defs 3.1–2 and the
GrMini instances of Lemmas 7.1–2. https://doi.org/10.1145/3341714

Fix a type and a linear/graded tag per name. Contexts count uses at
these names, omitting zero entries. Thus WEAK at zero is implicit,
and VAR on a graded name includes DER. Names are chosen apart before
substitution. Neither alpha conversion nor a fresh-name supply is proved.
There is no approximation, pattern extension or K7PL time transport.
-/

namespace K7PL.Proofs.Metatheory.GrMini

inductive Ty where
  | atom
  | arrow (a b : Ty)
  | box (r : Nat) (a : Ty)

inductive Term where
  | var (i : Nat)
  | lam (i : Nat) (b : Term)
  | app (f x : Term)
  | box (r : Nat) (b : Term)
  | unpack (i : Nat) (p b : Term)

abbrev Uses := Nat → Nat
abbrev Linear := Nat → Prop
def unit (i : Nat) : Uses := fun j => if j = i then 1 else 0
def add (p q : Uses) : Uses := fun j => p j + q j
def scale (r : Nat) (p : Uses) : Uses := fun j => r * p j
def erase (i : Nat) (p : Uses) : Uses := fun j => if j = i then 0 else p j
def Safe (l : Linear) (p : Uses) := ∀ j, l j → p j ≤ 1
def Graded (l : Linear) (p : Uses) := ∀ j, l j → p j = 0

inductive Has (l : Linear) (T : Nat → Ty) : Uses → Term → Ty → Prop where
  | var (i : Nat) : Has l T (unit i) (.var i) (T i)
  | lam {i : Nat} {b : Term} {B : Ty} {p : Uses} :
      l i → p i = 1 → Has l T p b B →
      Has l T (erase i p) (.lam i b) (.arrow (T i) B)
  | app {p q : Uses} {f x : Term} {A B : Ty} :
      Has l T p f (.arrow A B) → Has l T q x A → Safe l (add p q) →
      Has l T (add p q) (.app f x) B
  | box {p : Uses} {b : Term} {A : Ty} (r : Nat) :
      Has l T p b A → Graded l p → Has l T (scale r p) (.box r b) (.box r A)
  | unpack {i : Nat} {p q : Uses} {v b : Term} {B : Ty} :
      ¬ l i → Has l T p v (.box (q i) (T i)) → Has l T q b B →
      Safe l (add p (erase i q)) → Has l T (add p (erase i q)) (.unpack i v b) B

def Free (i : Nat) : Term → Prop
  | .var j => i = j
  | .lam j t => i ≠ j ∧ Free i t
  | .app f x => Free i f ∨ Free i x
  | .box _ t => Free i t
  | .unpack j v b => Free i v ∨ (i ≠ j ∧ Free i b)

-- The syntactic condition matters even under promotion by zero.
def Apart (x : Nat) (w : Term) (d : Uses) : Term → Prop
  | .var _ => True
  | .lam j t => j ≠ x ∧ ¬ Free j w ∧ d j = 0 ∧ Apart x w d t
  | .app f a => Apart x w d f ∧ Apart x w d a
  | .box _ t => Apart x w d t
  | .unpack j v b => j ≠ x ∧ ¬ Free j w ∧ d j = 0 ∧ Apart x w d v ∧ Apart x w d b

def sub (x : Nat) (w : Term) : Term → Term
  | .var j => if j = x then w else .var j
  | .lam j t => .lam j (sub x w t)
  | .app f a => .app (sub x w f) (sub x w a)
  | .box r t => .box r (sub x w t)
  | .unpack j v b => .unpack j (sub x w v) (sub x w b)

def replace (x : Nat) (d p : Uses) := add (erase x p) (scale (p x) d)

variable {l : Linear} {T : Nat → Ty} {x i : Nat} {w t : Term} {p q d : Uses} {B : Ty}

private theorem splitUse (x : Nat) (d p q : Uses) :
    replace x d (add p q) = add (replace x d p) (replace x d q) := by
  funext j
  simp only [replace, add, erase, scale, Nat.add_mul]
  split <;> omega

private theorem scaleUse (x r : Nat) (d p : Uses) :
    replace x d (scale r p) = scale r (replace x d p) := by
  funext j
  simp only [replace, add, erase, scale, Nat.mul_add, Nat.mul_assoc]
  split <;> simp

private theorem eraseUse (ne : i ≠ x) (h : d i = 0) (p : Uses) :
    replace x d (erase i p) = erase i (replace x d p) := by
  funext j
  by_cases e : j = i
  · subst j; simp [replace, add, erase, scale, h, ne]
  · simp [replace, add, erase, scale, ne.symm, e]

private theorem atBinder (ne : i ≠ x) (h : d i = 0) (p : Uses) :
    replace x d p i = p i := by simp [replace, add, erase, scale, ne, h]

private theorem separate (h : Safe l (add p q)) : Safe l p ∧ Safe l q := by
  constructor <;> intro j a <;> have := h j a <;> unfold add at this <;> omega

private theorem substCore (body : Has l T p t B) (arg : Has l T d w (T x))
    (ok : l x ∨ Graded l d) (fresh : Apart x w d t) (safe : Safe l (replace x d p)) :
    Has l T (replace x d p) (sub x w t) B := by
  induction body with
  | var j =>
    by_cases h : j = x
    · subst j
      have e : replace x d (unit x) = d := by
        funext i; by_cases a : i = x <;> simp [replace, add, erase, scale, unit, a]
      rw [e, sub, ite_eq_left rfl]
      exact arg
    · have e : replace x d (unit j) = unit j := by
        funext i; by_cases a : i = x <;> simp [replace, add, erase, scale, unit, a, Ne.symm h]
      rw [e, sub, ite_eq_right h]
      exact .var _
  | @lam i b B p li one _ ih =>
    obtain ⟨ne, _, di, rest⟩ := fresh
    rw [eraseUse ne di] at safe ⊢
    have e := atBinder ne di p
    refine .lam li (e.trans one) (ih rest ?_)
    intro j lj
    by_cases eq : j = i
    · subst j; rw [e, one]; exact Nat.le_refl _
    · simpa only [erase, ite_eq_right eq] using safe j lj
  | app _ _ _ a b =>
    rw [splitUse] at safe ⊢
    exact .app (a fresh.1 (separate safe).1) (b fresh.2 (separate safe).2) safe
  | @box p _ _ r _ graded ih =>
    have g : Graded l (replace x d p) := by
      intro j lj
      cases ok with
      | inl hx => simp [replace, add, erase, scale, graded j lj, graded x hx]
      | inr hd => simp [replace, add, erase, scale, graded j lj, hd j lj]
    rw [scaleUse]
    exact .box r (ih fresh (fun j lj => by rw [g j lj]; exact Nat.zero_le _)) g
  | @unpack i p q _ _ _ li _ _ _ a b =>
    obtain ⟨ne, _, di, fa, fb⟩ := fresh
    rw [splitUse, eraseUse ne di] at safe ⊢
    have v := a fa (separate safe).1
    rw [← atBinder ne di q] at v
    refine .unpack li v (b fb ?_) safe
    intro j lj
    have neq : j ≠ i := fun e => li (e ▸ lj)
    simpa only [erase, ite_eq_right neq] using (separate safe).2 j lj

theorem linear_substitution (body : Has l T p t B) (arg : Has l T d w (T x))
    (lin : l x) (once : p x = 1) (fresh : Apart x w d t)
    (safe : Safe l (add (erase x p) d)) :
    Has l T (add (erase x p) d) (sub x w t) B := by
  have e : replace x d p = add (erase x p) d := by
    funext j; simp [replace, add, scale, once]
  rw [← e] at safe ⊢
  exact substCore body arg (.inl lin) fresh safe

private theorem linearBound (body : Has l T p t B) : Safe l p := by
  induction body with
  | var =>
    intro i _
    unfold unit
    split <;> omega
  | app _ _ h | unpack _ _ _ h => exact h
  | box r _ g =>
    intro i li
    simp [scale, g i li]
  | lam _ _ _ ih =>
    intro i li
    unfold erase
    split
    · exact Nat.zero_le _
    · exact ih i li

theorem graded_substitution (body : Has l T p t B) (arg : Has l T d w (T x))
    (slot : ¬ l x) (graded : Graded l d) (fresh : Apart x w d t) :
    Has l T (add (erase x p) (scale (p x) d)) (sub x w t) B := by
  apply substCore body arg (.inr graded) fresh
  intro j lj
  have ne : j ≠ x := fun e => slot (e ▸ lj)
  simpa [replace, add, scale, erase, ne, graded j lj] using linearBound body j lj

#print axioms linear_substitution
#print axioms graded_substitution

end K7PL.Proofs.Metatheory.GrMini
