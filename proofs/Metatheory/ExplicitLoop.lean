-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.LambdaNormalization

/-!
Melliès (1995), melliesTypedExplicitSubstitutions1995, non-preservation
of strong normalisation. Reduction reconstructed from Schack-Nielsen
and Schürmann, The λσ-Calculus and Strong Normalization (2011),
Figure 1 and the counterexample with a delayed shift.
https://researcher.itu.dk/ws/files/108313418/ITU2011150pdf.pdf

Only the rules used by this infinite reduction are included. The initial
term uses index one exclusively (zero in the annotated STLC library).
The strategy never cancels the shift at the head of the new substitution.
-/

namespace K7PL.Proofs.Metatheory.ExplicitLoop

inductive SortTag where | tm | sub
open SortTag

inductive E : SortTag → Type where
  | one : E tm
  | lam : E tm → E tm
  | app : E tm → E tm → E tm
  | cl : E tm → E sub → E tm
  | unit : E sub
  | up : E sub
  | dot : E tm → E sub → E sub
  | comp : E sub → E sub → E sub

open E

inductive Step : {k : SortTag} → E k → E k → Prop where
  | beta {m n} : Step (app (lam m) n) (cl m (dot n unit))
  | dist {m n s} : Step (cl (app m n) s) (app (cl m s) (cl n s))
  | lift {m s} : Step (cl (lam m) s) (lam (cl m (dot one (comp s up))))
  | collapse {m s t} : Step (cl (cl m s) t) (cl m (comp s t))
  | map {m s t} : Step (comp (dot m s) t) (dot (cl m t) (comp s t))
  | assoc {s t u} : Step (comp (comp s t) u) (comp s (comp t u))
  | under {m n} : Step m n → Step (lam m) (lam n)
  | left {m n x} : Step m n → Step (app m x) (app n x)
  | inside {m s t} : Step s t → Step (cl m s) (cl m t)
  | head {m n s} : Step m n → Step (dot m s) (dot n s)
  | tail {m s t} : Step s t → Step (dot m s) (dot m t)
  | right {r s t} : Step s t → Step (comp r s) (comp r t)

def red (x : E tm) := app (lam one) x
def delay (x : E tm) (s : E sub) := comp up (dot (cl x s) unit)

inductive Seed : E sub → Prop where
  | start : Seed (dot (red one) unit)
  | more {s} (x : E tm) : Seed s → Seed (delay x s)

-- The next redex may be buried under any number of previous delays.
inductive Focus : {k : SortTag} → E k → Prop where
  | found {s} (x : E tm) : Seed s → Focus (cl (red x) s)
  | under {m} : Focus m → Focus (lam m)
  | inside {m s} : Focus s → Focus (cl m s)
  | head {m s} : Focus m → Focus (dot m s)
  | tail {m s} : Focus s → Focus (dot m s)
  | right {r s} : Focus s → Focus (comp r s)

variable {j k : SortTag}

def Seek (x : E k) : Prop := ∃ y, MultiStep Step x y ∧ Focus y

private theorem liftSeek {x : E k} (f : E k → E j)
    (step : ∀ {a b}, Step a b → Step (f a) (f b))
    (keep : ∀ {a}, Focus a → Focus (f a)) (h : Seek x) : Seek (f x) := by
  obtain ⟨y, trace, goal⟩ := h
  refine ⟨_, ?_, keep goal⟩
  clear goal
  induction trace with
  | refl => exact .refl _
  | step h _ ih => exact .step (step h) ih

private theorem back {x y : E k} (h : Step x y) (next : Seek y) : Seek x := by
  obtain ⟨z, path, goal⟩ := next
  exact ⟨z, .step h path, goal⟩

private theorem push {s t} (hs : Seed s) (ht : Seed t) : Seek (comp s t) := by
  induction hs with
  | start => exact back .map ⟨_, .refl _, .head (.found one ht)⟩
  | more x _ ih =>
    apply back .assoc
    apply back (.right .map)
    apply back (.right (.head .collapse))
    exact liftSeek (fun u => comp up (dot (cl x u) _))
      (fun h => .right (.head (.inside h))) (fun h => .right (.head (.inside h))) ih

private theorem progress {x : E k} (h : Focus x) : ∃ y, Step x y ∧ Seek y := by
  induction h with
  | @found s x hs =>
    refine ⟨_, .dist, ?_⟩
    apply back (.left .lift)
    apply back .beta
    apply back .collapse
    apply back (.inside .map)
    apply back (.inside (.tail .assoc))
    exact liftSeek (fun u => cl one (dot _ u))
      (fun h => .inside (.tail h)) (fun h => .inside (.tail h))
      (push hs (.more x hs))
  | under _ ih =>
    obtain ⟨_,step,n⟩ := ih
    exact ⟨_, .under step, liftSeek lam (fun h => .under h) (fun h => .under h) n⟩
  | inside _ ih =>
    obtain ⟨_,step,n⟩ := ih
    exact ⟨_, .inside step, liftSeek (cl _) (fun h => .inside h) (fun h => .inside h) n⟩
  | head _ ih =>
    obtain ⟨_,step,n⟩ := ih
    exact ⟨_, .head step, liftSeek (fun u => dot u _) (fun h => .head h) (fun h => .head h) n⟩
  | tail _ ih =>
    obtain ⟨_,step,n⟩ := ih
    exact ⟨_, .tail step, liftSeek (dot _) (fun h => .tail h) (fun h => .tail h) n⟩
  | right _ ih =>
    obtain ⟨_,step,n⟩ := ih
    exact ⟨_, .right step, liftSeek (comp _) (fun h => .right h) (fun h => .right h) n⟩

def source : STLC.Term :=
  let r := STLC.Term.app (.lam .base (.var 0)) (.var 0)
  .lam .base (.app (.lam .base (.app (.lam .base (.var 0)) r)) r)

def index : Nat → E tm
  | 0 => one
  | i+1 => cl (index i) up

def erase : STLC.Term → E tm
  | .var i => index i
  | .lam _ m => lam (erase m)
  | .app m n => app (erase m) (erase n)


theorem typed : STLC.Has STLC.empty source (.arr .base .base) := by
  exact .lam (.app (.lam (.app (.lam (.var rfl)) (.app (.lam (.var rfl)) (.var rfl))))
    (.app (.lam (.var rfl)) (.var rfl)))

theorem fails_preservation : STLC.SN source ∧
    ¬ Acc (fun y x => Step x y) (erase source) := by
  refine ⟨STLC.strong_normalization typed, ?_⟩
  have start : Seek (erase source) := by
    change Seek (lam (app (lam (red (red one))) (red one)))
    exact back (.under .beta) ⟨_, .refl _, .under (.found (red one) .start)⟩
  suffices ∀ x : E tm, Acc (fun y x => Step x y) x → Seek x → False from
    fun h => this _ h start
  intro x h
  induction h with
  | intro x _ ih =>
    rintro ⟨y,path,focus⟩
    cases path with
    | refl =>
      obtain ⟨z,s,n⟩ := progress focus
      exact ih z s n
    | step s path => exact ih _ s ⟨_,path,focus⟩

#print axioms typed
#print axioms fails_preservation
end K7PL.Proofs.Metatheory.ExplicitLoop
