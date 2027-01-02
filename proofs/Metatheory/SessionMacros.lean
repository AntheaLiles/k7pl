-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0


import Metatheory.SessionDuality

/-!
# Typing the channel macros in the linear target of Jacobs

Jacobs (jacobsSelfDualDistillationSession2022), DOI 10.4230/LIPIcs.ECOOP.2022.23,
§3 Fig. 1 and fork rule, §4 pp. 23:9–10 local definitions and typing argument.
The unit introduction rule is conventional (omitted in Fig. 1). These are typing
derivations in the target fragment, not configuration transitions or K7PL rules.
-/

namespace K7PL.Proofs.Metatheory.SessionDuality.Macros

inductive Exp where
  | var (i : Nat)
  | unit
  | lam (i : Nat) (body : Exp)
  | app (f x : Exp)
  | pair (x y : Exp)
  | left (x : Exp)
  | right (x : Exp)
  | fork (f : Exp)

abbrev Ctx := List (Nat × Ty)
def Unique (g : Ctx) : Prop := (g.map Prod.fst).Nodup

inductive Has : Ctx → Exp → Ty → Prop where
  | var (i : Nat) (a : Ty) : Has [(i,a)] (.var i) a
  | unit : Has [] .unit .one
  | exchange {g h e a} : Has g e a → List.Perm g h → Has h e a
  | lam {g : Ctx} {e i a b} : Has (g ++ [(i,a)]) e b → Has g (.lam i e) (.arrow a b)
  | app {g h : Ctx} {f x a b} :
      Has g f (.arrow a b) → Has h x a → Unique (g ++ h) → Has (g ++ h) (.app f x) b
  | pair {g h : Ctx} {x y a b} :
      Has g x a → Has h y b → Unique (g ++ h) → Has (g ++ h) (.pair x y) (.prod a b)
  | left {g x a b} : Has g x a → Has g (.left x) (.sum a b)
  | right {g x a b} : Has g x b → Has g (.right x) (.sum a b)
  | fork {g f a b} : Has g f (.arrow (.arrow b a) .one) → Has g (.fork f) (.arrow a b)

private theorem arrowView (s : Session) : ∃ a b, encode s = .arrow a b := by
  cases s <;> exact ⟨_, _, rfl⟩

theorem fork_typed (s : Session) {g f} (body : Has g f (.arrow (encode s) .one)) :
    Has g (.fork f) (encode (dual s)) := by
  obtain ⟨a, b, eq⟩ := arrowView s
  rw [(encode_dual_iff s a b).mp eq]
  rw [eq] at body
  exact .fork body

private theorem messenger (s : Session) {g f} (body : Has g f (.arrow (encode (dual s)) .one)) :
    Has g (.fork f) (encode s) := by
  obtain ⟨a, b, eq⟩ := arrowView s
  rw [(encode_dual_iff s a b).mp eq] at body
  rw [eq]
  exact .fork body

private theorem other (s : Session) : (views s).2 = encode (dual s) := by
  unfold encode
  rw [views_dual]
  rfl

-- 0 is the channel, 1 the payload, 2 the messenger's fresh continuation.
def send := Exp.fork (.lam 2 (.app (.var 0) (.pair (.var 2) (.var 1))))
def tellL := Exp.lam 0 (.fork (.lam 2 (.app (.var 0) (.left (.var 2)))))
def tellR := Exp.lam 0 (.fork (.lam 2 (.app (.var 0) (.right (.var 2)))))
def applyUnit := Exp.lam 0 (.app (.var 0) .unit)

theorem send_typed (t : Ty) (s : Session) :
    Has [(0,encode (.send t s)),(1,t)] send (encode s) := by
  simp only [encode, views, other]
  let c := Ty.arrow (.prod (encode (dual s)) t) .one
  have pair := Has.pair (.var 2 (encode (dual s))) (.var 1 t) (by simp [Unique])
  have call := Has.app (.var 0 c) pair (by simp [Unique])
  exact messenger s (.lam (.exchange call (.cons _ (.swap _ _ []))))

theorem tellL_typed (s t : Session) :
    Has [] tellL (.arrow (encode (.select s t)) (encode s)) := by
  simp only [encode, views, other]
  let c := Ty.arrow (.sum (encode (dual s)) (encode (dual t))) .one
  have call := Has.app (.var 0 c) (.left (.var 2 (encode (dual s)))) (by simp [Unique])
  exact .lam (messenger s (.lam call))

theorem tellR_typed (s t : Session) :
    Has [] tellR (.arrow (encode (.select s t)) (encode t)) := by
  simp only [encode, views, other]
  let c := Ty.arrow (.sum (encode (dual s)) (encode (dual t))) .one
  have call := Has.app (.var 0 c) (.right (.var 2 (encode (dual t)))) (by simp [Unique])
  exact .lam (messenger t (.lam call))

private theorem applyUnit_typed (a : Ty) :
    Has [] applyUnit (.arrow (.arrow .one a) a) := by
  have call := Has.app (.var 0 (.arrow .one a)) .unit (by simp [Unique])
  exact .lam call

theorem receive_typed (t : Ty) (s : Session) :
    Has [] applyUnit (.arrow (encode (.recv t s)) (.prod (encode s) t)) :=
  applyUnit_typed _

theorem ask_typed (s t : Session) :
    Has [] applyUnit (.arrow (encode (.offer s t)) (.sum (encode s) (encode t))) :=
  applyUnit_typed _

theorem close_typed : Has [] applyUnit (.arrow (encode .closed) .one) :=
  applyUnit_typed _

#print axioms fork_typed
#print axioms send_typed
#print axioms tellL_typed
#print axioms tellR_typed
#print axioms receive_typed
#print axioms ask_typed
#print axioms close_typed

end K7PL.Proofs.Metatheory.SessionDuality.Macros
