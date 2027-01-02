-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ExplicitLoop

/-!
# The delayed shift remains in scope

Local refinement of the counterexample in melliesTypedExplicitSubstitutions1995.
Use exactly the subrelation from ExplicitLoop (Schack-Nielsen and Schürmann,
2011, Figure 1 and the delayed-shift example). Restrict every intermediate
term to a fixed scope. This tests the index explanation in C5 without
identifying the macro language with λσ.
-/

namespace K7PL.Proofs.Metatheory.ExplicitLoop

open SortTag E

/-- A term in n variables has second index zero. A substitution at n,m
supplies n images in m variables. Thus shift weakens from n to n+1. -/
inductive Scoped : {k : SortTag} → E k → Nat → Nat → Prop where
  | one {n} : Scoped one (n+1) 0
  | app {a b n} : Scoped a n 0 → Scoped b n 0 → Scoped (app a b) n 0
  | lam {a n} : Scoped a (n+1) 0 → Scoped (lam a) n 0
  | cl {a s n m} : Scoped a n 0 → Scoped s n m → Scoped (cl a s) m 0
  | unit {n} : Scoped unit n n
  | up {n} : Scoped up n (n+1)
  | dot {a s n m} : Scoped a m 0 → Scoped s n m → Scoped (dot a s) (n+1) m
  | comp {s t n m l} : Scoped s n m → Scoped t m l → Scoped (comp s t) n l

theorem step_scoped {k : SortTag} {a b : E k} {n m : Nat}
    (h : Step a b) (hs : Scoped a n m) : Scoped b n m := by
  induction h generalizing n m with
  | beta =>
    cases hs with
    | app f x => cases f with
      | lam body => exact .cl body (.dot x .unit)
  | dist =>
    cases hs with
    | cl f s => cases f with
      | app a b => exact .app (.cl a s) (.cl b s)
  | lift =>
    cases hs with
    | cl f s => cases f with
      | lam a => exact .lam (.cl a (.dot .one (.comp s .up)))
  | collapse =>
    cases hs with
    | cl f t => cases f with
      | cl a s => exact .cl a (.comp s t)
  | map =>
    cases hs with
    | comp u t => cases u with
      | dot a s => exact .dot (.cl a t) (.comp s t)
  | assoc =>
    cases hs with
    | comp v u => cases v with
      | comp s t => exact .comp s (.comp t u)
  | under _ i => cases hs with
    | lam a => exact .lam (i a)
  | left _ i => cases hs with
    | app a b => exact .app (i a) b
  | inside _ i => cases hs with
    | cl a s => exact .cl a (i s)
  | head _ i => cases hs with
    | dot a s => exact .dot (i a) s
  | tail _ i => cases hs with
    | dot a s => exact .dot a (i s)
  | right _ i => cases hs with
    | comp s t => exact .comp s (i t)

theorem source_closed : Scoped (erase source) 0 0 :=
  .lam (.app (.lam (.app (.lam .one) (.app (.lam .one) .one))) (.app (.lam .one) .one))

abbrev Closed := {a : E tm // Scoped a 0 0}

/-- Reverse the arrows for Acc, as in ExplicitLoop.fails_preservation. -/
def predecessor (b a : Closed) := Step a.val b.val

private theorem forget {a : Closed} (h : Acc predecessor a) :
    Acc (fun y x => Step x y) a.val := by
  induction h with
  | intro a _ i =>
    exact .intro _ fun b step => i ⟨b,step_scoped step a.property⟩ step

/-- Even rechecking closedness after every step leaves the infinite
reduction available. The original source is strongly normalising for β. -/
theorem closed_failure : STLC.SN source ∧ ¬ Acc predecessor ⟨erase source,source_closed⟩ :=
  ⟨fails_preservation.1,fun h => fails_preservation.2 (forget h)⟩

#print axioms step_scoped
#print axioms source_closed
#print axioms closed_failure

end K7PL.Proofs.Metatheory.ExplicitLoop
