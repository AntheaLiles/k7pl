-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
# Where the grade occurs in a fork signature

Marshall and Orchard, Replicate, Reuse, Repeat (marshallReplicate2022),
§§5.1–5.3, https://arxiv.org/pdf/2203.12875#page=6.
Finite protocol signatures only. We specialize the grade of forkNonLinear
to naturals. We record the input and result types, not process inhabitants,
linearity of Lean functions, promotion, progress or type safety (see §6).
-/

namespace K7PL.Proofs.Metatheory.GradedFork

inductive Payload where
  | int
  | bool
  | modal (n : Nat) (a : Payload)

inductive Protocol where
  | done
  | send (a : Payload) (p : Protocol)
  | recv (a : Payload) (p : Protocol)
  | select (l r : Protocol)
  | offer (l r : Protocol)

open Protocol Payload

def dual : Protocol → Protocol
  | done => done
  | send a p => recv a (dual p)
  | recv a p => send a (dual p)
  | select p q => offer (dual p) (dual q)
  | offer p q => select (dual p) (dual q)

def single : Protocol → Bool
  | done | send _ done | recv _ done | select done done | offer done done => true
  | _ => false

def receivePrefix : Protocol → Bool
  | recv .. | offer .. => true
  | _ => false

def sends : Protocol → Bool
  | done => true
  | send _ p => sends p
  | select p q => sends p && sends q
  | _ => false

def graded (n : Nat) : Protocol → Protocol
  | done => done
  | send a p => send (modal n a) (graded n p)
  | recv a p => recv (modal n a) (graded n p)
  | select p q => select (graded n p) (graded n q)
  | offer p q => offer (graded n p) (graded n q)

inductive Ty where
  | channel (p : Protocol)
  | process (t : Ty)
  | exactUses (n : Nat) (t : Ty)
  | atMost (n : Nat) (t : Ty)
  | vec (n : Nat) (t : Ty)

open Ty

inductive Signature : Ty → Ty → Prop where
  | share (n : Nat) (p : Protocol) : single p →
      Signature (process (exactUses n (channel p))) (exactUses n (channel (dual p)))
  | replicate (n : Nat) (p : Protocol) : receivePrefix p →
      Signature (atMost n (process (channel p))) (vec n (atMost 1 (channel (dual p))))
  | mandatory (n : Nat) (p : Protocol) : receivePrefix p →
      Signature (exactUses n (process (channel p))) (vec n (channel (dual p)))
  | broadcast (n : Nat) (p : Protocol) : sends p →
      Signature (process (channel (graded n p))) (vec n (channel (dual p)))

theorem sendVec (n : Nat) (a : Payload) :
    Signature (process (exactUses n (channel (send a done))))
      (exactUses n (channel (recv a done))) :=
  .share n (send a done) rfl

def server := offer (recv int (recv int (send int done))) (recv int (send bool done))
def client := select (send int (send int (recv int done))) (send int (recv bool done))

theorem addServer :
    Signature (atMost 2 (process (channel server))) (vec 2 (atMost 1 (channel client))) ∧
    Signature (exactUses 2 (process (channel server))) (vec 2 (channel client)) ∧
    single server = false ∧ sends server = false :=
  ⟨.replicate 2 server rfl, .mandatory 2 server rfl, rfl, rfl⟩

theorem broadcaster :
    Signature (process (channel (send (modal 3 int) done))) (vec 3 (channel (recv int done))) :=
  .broadcast 3 (send int done) rfl

-- The aggregate in §5.3 assumes all three deliveries.
theorem aggregateRecv : (List.replicate 3 (42 : Int)).sum = 126 := by rfl

#print axioms sendVec
#print axioms addServer
#print axioms broadcaster
#print axioms aggregateRecv

end K7PL.Proofs.Metatheory.GradedFork
