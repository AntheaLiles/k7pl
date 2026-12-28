-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

/-!
# Duality of the finite binary GV session encoding

Jules Jacobs, A Self-Dual Distillation of Session Types (Pearl), ECOOP 2022.
Key: jacobsSelfDualDistillationSession2022, pp. 23:8–23:10, the unnumbered
equivalence used to type fork in §4. https://doi.org/10.4230/LIPIcs.ECOOP.2022.23

The translation computes the positive and negative views simultaneously by
structural recursion. No term typing, time modalities or progress are assumed.
-/

namespace K7PL.Proofs.Metatheory.SessionDuality

inductive Ty where
  | zero
  | one
  | prod (a b : Ty)
  | sum (a b : Ty)
  | arrow (a b : Ty)

inductive Session where
  | closed
  | send (payload : Ty) (next : Session)
  | recv (payload : Ty) (next : Session)
  | select (a b : Session)
  | offer (a b : Session)

def dual : Session → Session
  | .closed => .closed
  | .send t s => .recv t (dual s)
  | .recv t s => .send t (dual s)
  | .select s t => .offer (dual s) (dual t)
  | .offer s t => .select (dual s) (dual t)

/-- §4, p. 23:9. The second projection computes the translation under duality. -/
def views : Session → Ty × Ty
  | .closed => (.arrow .one .one, .arrow .one .one)
  | .send t s => (.arrow (.prod (views s).2 t) .one, .arrow .one (.prod (views s).2 t))
  | .recv t s => (.arrow .one (.prod (views s).1 t), .arrow (.prod (views s).1 t) .one)
  | .select s t =>
    (.arrow (.sum (views s).2 (views t).2) .one, .arrow .one (.sum (views s).2 (views t).2))
  | .offer s t =>
    (.arrow .one (.sum (views s).1 (views t).1), .arrow (.sum (views s).1 (views t).1) .one)

def encode (s : Session) : Ty := (views s).1

theorem views_dual (s : Session) : views (dual s) = (views s).swap := by
  induction s <;> simp only [dual, views, *, Prod.swap]

/-- §4, p. 23:10. Reversing the arrow is equivalent to translating the dual protocol. -/
theorem encode_dual_iff (s : Session) (a b : Ty) :
    encode s = .arrow a b ↔ encode (dual s) = .arrow b a := by
  unfold encode
  rw [views_dual]
  cases s <;> simp only [views, Prod.swap, Ty.arrow.injEq, and_comm]

end K7PL.Proofs.Metatheory.SessionDuality

#print axioms K7PL.Proofs.Metatheory.SessionDuality.views_dual
#print axioms K7PL.Proofs.Metatheory.SessionDuality.encode_dual_iff
