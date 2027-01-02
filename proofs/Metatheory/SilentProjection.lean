-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.SilentLaws

/-!
Mendler and Lüttgen (2010), mendlerObservational2010, Table 1, T1–T3.
https://swt-bamberg.de/luettgen/publications/pdf/IandC2010a.pdf#page=8
Specialise the published laws to an observer of result and timeout.
Renaming preserves the target of an edge. No clock or journal transition
is deleted. This closed prefix and choice syntax has no recursion.
-/

namespace K7PL.Proofs.Metatheory.SilentProjection
open SilentChoice SilentLaws

inductive Event where | elabStep | tick | result | timeout

inductive Process where
  | stop
  | emit (a : Event) (p : Process)
  | offer (p q : Process)

open Process

def observe : Event → Label
  | .elabStep | .tick => .tau
  | .result => .a
  | .timeout => .b

def project : Process → Term
  | stop => .zero
  | emit a p => .pre (observe a) (project p)
  | offer p q => .plus (project p) (project q)

inductive Edge : Process → Event → Process → Prop where
  | action {a p} : Edge (emit a p) a p
  | left {a p q r} : Edge p a r → Edge (offer p q) a r
  | right {a p q r} : Edge q a r → Edge (offer p q) a r

/-- Prefix and choice retain all and only the relabelled transitions. -/
theorem edges (p : Process) (l : Label) (u : Term) :
    Step (project p) l u ↔ ∃ a q, Edge p a q ∧ observe a = l ∧ project q = u := by
  constructor
  · induction p with
    | stop => intro h; cases h
    | emit a p => intro h; cases h; exact ⟨_,_,.action,rfl,rfl⟩
    | offer p q left right =>
      intro h
      cases h with
      | left h =>
        obtain ⟨_,_,e,r,v⟩ := left h
        exact ⟨_,_,.left e,r,v⟩
      | right h =>
        obtain ⟨_,_,e,r,v⟩ := right h
        exact ⟨_,_,.right e,r,v⟩
  · rintro ⟨a,q,e,rfl,rfl⟩
    induction e with
    | action => exact .prefixStep
    | left _ ih => exact .left ih
    | right _ ih => exact .right ih

def Same (p q : Process) := Rooted (project p) (project q)

/-- Table 1 with either internal action, including under binary choice. -/
theorem laws (h a : Event) (internal : h = .elabStep ∨ h = .tick) (p q : Process) :
    Same (emit a (emit h p)) (emit a p) ∧
    Same (offer p (emit h p)) (emit h p) ∧
    Same (offer (emit a q) (emit a (offer p (emit h q)))) (emit a (offer p (emit h q))) := by
  rcases internal with rfl | rfl <;>
    exact ⟨T1 _ _, T2 _, T3 _ _ _⟩

-- A change to the continuation cannot be justified by renaming the edge.
example : ¬ Same (emit .tick (emit .timeout stop)) (emit .result stop) := by
  intro h
  obtain ⟨s,t,v,path,step,_⟩ := h.1 Step.prefixStep
  cases path with
  | refl => cases step
  | step h _ => cases h

#print axioms edges
#print axioms laws
end K7PL.Proofs.Metatheory.SilentProjection
