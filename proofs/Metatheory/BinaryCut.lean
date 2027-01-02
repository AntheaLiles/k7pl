-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
Caires and Pfenning, cairesSessionTypesIntuitionistic2010, §§2–3 and §5.
https://www.cs.cmu.edu/~fp/papers/concur10.pdf#page=12
Theorems 5.6 and 5.8 restricted to one closed cut at a fixed name x,
unit and positive binary sums. The client offers z:1. Names and the
two empty outer contexts are implicit. Only the principal reductions
RL and RR occur, so the cut case of Lemma 5.7 is direct.
No K7PL mailbox, asynchronous simulation or scheduler is formalized here.
-/

namespace K7PL.Proofs.Metatheory.BinaryCut

inductive Ty where
  | one
  | plus (a b : Ty)

inductive Provider where
  | stop
  | left (p : Provider)
  | right (p : Provider)

inductive Client where
  | stop
  | offer (l r : Client)

inductive Provides : Provider → Ty → Prop where
  | one : Provides .stop .one
  | left {p a b} : Provides p a → Provides (.left p) (.plus a b)
  | right {p a b} : Provides p b → Provides (.right p) (.plus a b)

inductive Uses : Client → Ty → Prop where
  | one : Uses .stop .one
  | plus {l r a b} : Uses l a → Uses r b → Uses (.offer l r) (.plus a b)

abbrev Cut := Provider × Client

def Closed (c : Cut) : Prop := ∃ a, Provides c.1 a ∧ Uses c.2 a

def Live (c : Cut) : Prop := c ≠ (.stop, .stop)

inductive Step : Cut → Cut → Prop where
  | rl {p l r} : Step (.left p, .offer l r) (p, l)
  | rr {p l r} : Step (.right p, .offer l r) (p, r)

theorem preservation {c d : Cut} (typed : Closed c) (step : Step c d) : Closed d := by
  cases step with
  | rl =>
    obtain ⟨_, hp, hq⟩ := typed
    cases hp with
    | left h => cases hq with
      | plus l _ => exact ⟨_, h, l⟩
  | rr =>
    obtain ⟨_, hp, hq⟩ := typed
    cases hp with
    | right h => cases hq with
      | plus _ r => exact ⟨_, h, r⟩

theorem progress {c : Cut} (typed : Closed c) (live : Live c) : ∃ d, Step c d := by
  obtain ⟨p, q⟩ := c
  obtain ⟨a, hp, hq⟩ := typed
  change Provides p a at hp
  change Uses q a at hq
  cases hp with
  | one => cases hq; exact False.elim (live rfl)
  | left _ => cases hq; exact ⟨_, .rl⟩
  | right _ => cases hq; exact ⟨_, .rr⟩

#print axioms preservation
#print axioms progress

end K7PL.Proofs.Metatheory.BinaryCut
