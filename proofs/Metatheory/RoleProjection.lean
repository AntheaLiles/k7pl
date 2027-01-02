-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
Honda, Yoshida and Carbone, hondaMultiparty2008, Definition 4.1 and the
coherence examples after Theorem 4.3, p. 278.
https://www.doc.ic.ac.uk/~yoshida/multiparty/multiparty.pdf#page=6
Finite linear inputs, binary labels (left/right) and base payloads only.
Linearity is a domain condition, not checked by the partial projection.
No merging of different uninvolved branches, recursion or delegation.
-/

namespace K7PL.Proofs.Metatheory.RoleProjection

inductive Payload where
  | bool | nat | credentials | token | status
  deriving DecidableEq

inductive Global where
  | stop
  | msg (src dst chan : Nat) (ty : Payload) (rest : Global)
  | choice (src dst chan : Nat) (yes no : Global)

inductive Local where
  | stop
  | send (chan : Nat) (ty : Payload) (rest : Local)
  | recv (chan : Nat) (ty : Payload) (rest : Local)
  | select (chan : Nat) (yes no : Local)
  | offer (chan : Nat) (yes no : Local)
  deriving DecidableEq

def project (role : Nat) : Global → Option Local
  | .stop => some .stop
  | .msg s d k ty g => do
    if s = d then none else
    let t ← project role g
    if role = s then some (.send k ty t)
    else if role = d then some (.recv k ty t)
    else some t
  | .choice s d k g h => do
    if s = d then none else
    let l ← project role g
    let r ← project role h
    if role = s then some (.select k l r)
    else if role = d then some (.offer k l r)
    else if l = r then some l else none

/-- A, B, C, D are 0, 1, 2, 3. Channels k and k' are 0 and 1. -/
def exampleType (second : Payload) : Global :=
  .choice 0 1 0 (.msg 2 3 1 .bool .stop) (.msg 2 3 1 second .stop)

theorem conflicting_branches :
    project 2 (exampleType .nat) = none ∧ project 3 (exampleType .nat) = none :=
  ⟨rfl, rfl⟩

theorem equal_branches :
    project 0 (exampleType .bool) = some (.select 0 .stop .stop) ∧
    project 1 (exampleType .bool) = some (.offer 0 .stop .stop) ∧
    project 2 (exampleType .bool) = some (.send 1 .bool .stop) ∧
    project 3 (exampleType .bool) = some (.recv 1 .bool .stop) :=
  ⟨rfl, rfl, rfl, rfl⟩

#print axioms conflicting_branches
#print axioms equal_branches

-- C3 comparison only. The client, server and journal use roles 0, 1 and 2.
private def flow (notifyDenial : Bool) : Global :=
  let notify := Global.msg 1 2 3 .status .stop
  .msg 0 1 0 .credentials (.choice 1 0 1 (.msg 1 0 2 .token notify)
    (if notifyDenial then notify else .stop))

#guard project 0 (flow true) = some (.send 0 .credentials (.offer 1 (.recv 2 .token .stop) .stop))
#guard project 1 (flow true) = some (.recv 0 .credentials (.select 1
  (.send 2 .token (.send 3 .status .stop)) (.send 3 .status .stop)))
#guard project 2 (flow true) = some (.recv 3 .status .stop)
#guard project 2 (flow false) = none

end K7PL.Proofs.Metatheory.RoleProjection
