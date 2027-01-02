-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
# Framing with paired natural usages

Zalakain and Dardha, π with Leftovers, zalakainLeftovers2021, Definitions
6 and 8–11, Theorem 1 and the parallel commutation case of Theorem 4.
https://eprints.gla.ac.uk/248913/1/248913.pdf (author text, pp. 8–13).

Specialise all indices to the graded algebra of naturals. Input and output
multiplicities remain separate. A variable debit is the pointwise form of
VarRef. Restriction and input exhaust the new variable. Neither ordered
session types nor arbitrary partial usage algebras are assumed here.
-/

namespace K7PL.Proofs.Metatheory.Leftovers

abbrev Use := Nat × Nat
abbrev Ctx (n : Nat) := Fin n → Use

variable {n : Nat}

def plus (x y : Ctx n) : Ctx n := fun i => ((x i).1 + (y i).1, (x i).2 + (y i).2)

def debit (i : Fin n) (u : Use) : Ctx n := fun j => if j = i then u else (0,0)

def push {A : Type} (x : Fin n → A) (u : A) : Fin (n+1) → A := Fin.cases u x

private theorem assoc (a b c : Ctx n) :
    plus (plus a b) c = plus a (plus b c) := by
  funext i
  simp only [plus,Nat.add_assoc]

private theorem cancel {a b c : Ctx n} (e : plus a c = plus b c) : a = b := by
  funext i
  have eq := congrFun e i
  exact Prod.ext (Nat.add_right_cancel (congrArg Prod.fst eq))
    (Nat.add_right_cancel (congrArg Prod.snd eq))

inductive Ty where
  | unit
  | chan (t : Ty) (u : Use)

inductive Proc : Nat → Type where
  | stop : {n : Nat} → Proc n
  | hide : {n : Nat} → Proc (n+1) → Proc n
  | inp : {n : Nat} → Fin n → Proc (n+1) → Proc n
  | out : {n : Nat} → Fin n → Fin n → Proc n → Proc n
  | par : {n : Nat} → Proc n → Proc n → Proc n

/-- Definition 11. The two output debits account for the subject
and the payload separately. Parallel premises share the middle context. -/
inductive Typed : {n : Nat} → (Fin n → Ty) → Ctx n → Proc n → Ctx n → Prop where
  | stop {n : Nat} {g r} : Typed (n := n) g r .stop r
  | hide {n : Nat} {g : Fin n → Ty} {x r p} (t : Ty) (u : Use) (y : Nat) :
      Typed (push g (.chan t u)) (push x (y,y)) p (push r (0,0)) →
      Typed g x (.hide p) r
  | inp {n : Nat} {g : Fin n → Ty} {i t u x p r} : g i = .chan t u →
      Typed (push g t) (push x u) p (push r (0,0)) →
      Typed g (plus (debit i (1,0)) x) (.inp i p) r
  | out {n : Nat} {g : Fin n → Ty} {i j t u x p r} : g i = .chan t u → g j = t →
      Typed g x p r →
      Typed g (plus (debit i (0,1)) (plus (debit j u) x)) (.out i j p) r
  | par {n : Nat} {g : Fin n → Ty} {x y r p q} :
      Typed g x p y → Typed g y q r → Typed g x (.par p q) r

variable {g : Fin n → Ty} {x r : Ctx n} {p q : Proc n}

/-- Remove the bound component of a consumption vector. Replacing
outer leftovers must leave the entire binder debit unchanged. -/
private theorem unbind {d : Ctx (n+1)} {u : Use}
    (h : push x u = plus d (push r (0,0))) :
    ∃ c, x = plus c r ∧ ∀ z, push (plus c z) u = plus d (push z (0,0)) := by
  refine ⟨fun i => d i.succ,?_,?_⟩
  · funext i
    simpa [plus,push] using congrFun h i.succ
  · intro z
    funext j
    cases j using Fin.cases with
    | zero => simpa [plus,push] using congrFun h 0
    | succ i => simp [plus,push]

private theorem consumption (h : Typed g x p r) :
    ∃ d, x = plus d r ∧ ∀ z, Typed g (plus d z) p z := by
  induction h with
  | stop =>
    have e {m} (z : Ctx m) : plus (fun _ => (0,0)) z = z := by
      funext i
      simp [plus]
    exact ⟨_,(e _).symm,fun z => by rw [e]; exact .stop⟩
  | hide t u y _ ih =>
    obtain ⟨_,e,k⟩ := ih
    obtain ⟨c,eq,l⟩ := unbind e
    exact ⟨c,eq,fun z => .hide t u y (by rw [l]; exact k _)⟩
  | inp a _ ih =>
    obtain ⟨_,e,k⟩ := ih
    obtain ⟨c,eq,l⟩ := unbind e
    subst_vars
    exact ⟨_,(assoc _ c _).symm,fun z => by rw [assoc]; exact .inp a (by rw [l]; exact k _)⟩
  | @out _ _ i j _ u _ _ _ a b _ ih =>
    obtain ⟨d,rfl,k⟩ := ih
    refine ⟨plus (debit i (0,1)) (plus (debit j u) d),?_,?_⟩
    · simp only [assoc]
    · intro z
      rw [assoc,assoc]
      exact .out a b (k z)
  | par _ _ i j =>
    obtain ⟨a,rfl,f⟩ := i
    obtain ⟨b,rfl,k⟩ := j
    exact ⟨_,(assoc a b _).symm,fun z => by rw [assoc]; exact .par (f _) (k z)⟩

/-- Theorem 1, same process and demand, arbitrary replacement remainder. -/
theorem framing {d y z : Ctx n} (h : Typed g x p r)
    (left : x = plus d r) (right : y = plus d z) : Typed g y p z := by
  obtain ⟨a,e,k⟩ := consumption h
  have eq := cancel (e.symm.trans left)
  rw [right,← eq]
  exact k z

/-- The parallel swap of Theorem 4, with both outer contexts fixed. -/
theorem swap (h : Typed g x (.par p q) r) : Typed g x (.par q p) r := by
  cases h with
  | par hp hq =>
    obtain ⟨a,rfl,f⟩ := consumption hp
    obtain ⟨b,rfl,k⟩ := consumption hq
    have e : plus a b = plus b a := by
      funext i
      simp only [plus,Nat.add_comm]
    rw [← assoc,e,assoc]
    exact .par (k _) (f _)

/-- Local comparison with the request/reply test. Index 0 is the
shared channel. Index 1 is a unit with zero payload usage. Each client
sends once and receives once. The parallel rule threads both balances. -/
def types : Fin 2 → Ty := fun i => if i = 0 then .chan .unit (0,0) else .unit

def client : Proc 2 := .out 0 1 (.inp 0 .stop)

def round (r : Ctx 2) :=
  plus (debit 0 (0,1)) (plus (debit 1 (0,0)) (plus (debit 0 (1,0)) r))

theorem two_clients (r : Ctx 2) :
    Typed types (round (round r)) (.par client client) r ∧
    round (round r) 0 = (2 + (r 0).1,2 + (r 0).2) := by
  have one (z : Ctx 2) : Typed types (round z) client z :=
    .out (t := .unit) (u := (0,0)) rfl rfl (.inp (t := .unit) (u := (0,0)) rfl .stop)
  refine ⟨.par (one _) (one _),?_⟩
  simp [round,plus,debit,← Nat.add_assoc]

#print axioms framing
#print axioms swap
#print axioms two_clients

end K7PL.Proofs.Metatheory.Leftovers
