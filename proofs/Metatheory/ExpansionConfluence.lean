-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Metatheory.ReplicationReflection

/-!
# Joining finite sequences of replication expansions

Van Glabbeek, Lemma 5, rule (4), https://arxiv.org/pdf/1802.09182#page=4.
For the proof method see Oliveira and Ayala-Rincón, Formalizing the
Confluence of Orthogonal Rewriting Systems, parallel reduction,
https://cgi.cse.unsw.edu.au/~eptcs/paper.cgi?LSFA2012.14.pdf=.
Here a parallel round contracts disjoint copies only. A copy at the
root duplicates any competing inner expansion. No communication,
folding, or structural rearrangement occurs in these paths.
-/

namespace K7PL.Proofs.Metatheory.Boudol

open Proc

abbrev Expands {N : Type} := MultiStep (Expand (N := N))

variable {N M : Type} {p q r s : Proc N}

theorem Expands.chain (l : Expands p q) (k : Expands q r) : Expands p r := by
  induction l with
  | refl => exact k
  | step h _ i => exact .step h (i k)

theorem Expands.lift (l : Expands p q) (f : Proc N → Proc M)
    (g : ∀ {a b}, Expand a b → Expand (f a) (f b)) : Expands (f p) (f q) := by
  induction l with
  | refl => exact .refl _
  | step e _ i => exact .step (g e) i

theorem Expands.parallel (l : Expands p q) (k : Expands r s) : Expands (par p r) (par q s) :=
  Expands.chain (Expands.lift l (fun a => par a r) (Expand.left _))
    (Expands.lift k (par q) (Expand.right _))

private inductive Round : {N : Type} → Proc N → Proc N → Prop where
  | zero {N : Type} : Round (N := N) zero zero
  | success {N : Type} : Round (N := N) success success
  | sendBody {N : Type} (x y : N) {p q : Proc N} : Round p q → Round (send x y p) (send x y q)
  | recvBody {N : Type} (x : N) {p q : Proc (Option N)} : Round p q → Round (recv x p) (recv x q)
  | parallel {N : Type} {p q u v : Proc N} : Round p q → Round u v → Round (par p u) (par q v)
  | under {N : Type} {p q : Proc (Option N)} : Round p q → Round (hide p) (hide q)
  | body {N : Type} {p q : Proc N} : Round p q → Round (rep p) (rep q)
  | copy {N : Type} (p : Proc N) : Round (rep p) (par p (rep p))

private theorem idle (t : Proc N) : Round t t := by
  induction t <;> constructor <;> assumption

private theorem round_of_expand (h : Expand p q) : Round p q := by
  induction h with
  | copy => exact .copy _
  | sendBody _ _ _ i => exact .sendBody _ _ i
  | recvBody _ _ i => exact .recvBody _ i
  | under _ i => exact .under i
  | body _ i => exact .body i
  | left _ _ i => exact .parallel i (idle _)
  | right _ _ i => exact .parallel (idle _) i

private theorem sequential (h : Round p q) : Expands p q := by
  induction h with
  | zero | success => exact .refl _
  | copy => exact .step (.copy _) (.refl _)
  | sendBody _ _ _ i => exact Expands.lift i (send _ _) (Expand.sendBody _ _)
  | recvBody _ _ i => exact Expands.lift i (recv _) (Expand.recvBody _)
  | under _ i => exact Expands.lift i hide Expand.under
  | body _ i => exact Expands.lift i rep Expand.body
  | parallel _ _ i j => exact Expands.parallel i j

private theorem square (h : Round p q) (k : Round p r) : ∃ t, Round q t ∧ Round r t := by
  induction h with
  | zero | success => cases k; exact ⟨_,idle _,idle _⟩
  | sendBody _ _ _ i =>
    cases k with
    | sendBody _ _ l =>
      obtain ⟨_,a,b⟩ := i l
      exact ⟨_,.sendBody _ _ a,.sendBody _ _ b⟩
  | recvBody _ _ i =>
    cases k with
    | recvBody _ l =>
      obtain ⟨_,a,b⟩ := i l
      exact ⟨_,.recvBody _ a,.recvBody _ b⟩
  | parallel _ _ i j =>
    cases k with
    | parallel l m =>
      obtain ⟨_,a,b⟩ := i l
      obtain ⟨_,c,d⟩ := j m
      exact ⟨_,.parallel a c,.parallel b d⟩
  | under _ i =>
    cases k with
    | under l =>
      obtain ⟨_,a,b⟩ := i l
      exact ⟨_,.under a,.under b⟩
  | body e i =>
    cases k with
    | copy => exact ⟨_,.copy _,.parallel e (.body e)⟩
    | body l =>
      obtain ⟨_,a,b⟩ := i l
      exact ⟨_,.body a,.body b⟩
  | copy =>
    cases k with
    | copy => exact ⟨_,idle _,idle _⟩
    | body l => exact ⟨_,.parallel l (.body l),.copy _⟩

private theorem strip (h : Expands p q) (k : Round p r) : ∃ t, Round q t ∧ Expands r t := by
  induction h generalizing r with
  | refl => exact ⟨_,k,.refl _⟩
  | step e _ i =>
    obtain ⟨_,a,b⟩ := square (round_of_expand e) k
    obtain ⟨_,c,d⟩ := i a
    exact ⟨_,c,Expands.chain (sequential b) d⟩

theorem expansion_join (h : Expands p q) (k : Expands p r) : ∃ t, Expands q t ∧ Expands r t := by
  induction h generalizing r with
  | refl => exact ⟨_,k,.refl _⟩
  | step e _ i =>
    obtain ⟨_,a,b⟩ := strip k (round_of_expand e)
    obtain ⟨_,c,d⟩ := i b
    exact ⟨_,c,Expands.chain (sequential a) d⟩

#print axioms expansion_join

end K7PL.Proofs.Metatheory.Boudol
