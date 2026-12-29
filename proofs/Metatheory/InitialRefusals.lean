-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
Brookes, Hoare and Roscoe, brookesTheory1984, Examples 2–4, Figure 2, pp. 565–567.
https://www.cs.ox.ac.uk/people/bill.roscoe/publications/4.pdf#page=8
Transcribe the ten initial observations on A = {a,b}. Only one-event
offers followed by STOP and unions of their failures are represented.
No divergence, recursive process or K7PL transition occurs in this table.
-/

namespace K7PL.Proofs.Metatheory.InitialRefusals

abbrev Events := Bool × Bool
def empty : Events := (false, false)
def a : Events := (true, false)
def b : Events := (false, true)
def both : Events := (true, true)

inductive Proc where
  | offer (enabled : Events)
  | union (left right : Proc)

def initials : Proc → Events
  | .offer e => e
  | .union p q => ((initials p).1 || (initials q).1, (initials p).2 || (initials q).2)

def refuses (x : Events) : Proc → Bool
  | .offer e => !(x.1 && e.1 || x.2 && e.2)
  | .union p q => refuses x p || refuses x q

def stop := Proc.offer empty
def pa := Proc.offer a
def pb := Proc.offer b
def pab := Proc.offer both
def qa := Proc.union pa pab
def qb := Proc.union pb pab
def qab := Proc.union pa pb
def ra := Proc.union pa stop
def rb := Proc.union pb stop
def q := Proc.union qab stop

def row (p : Proc) : Events × List Events :=
  (initials p, [empty, a, b, both].filter fun x => refuses x p)

theorem figure_two :
    [q, ra, rb, qab, qa, qb, pab, pa, pb, stop].map row =
    [(both, [empty, a, b, both]), (a, [empty, a, b, both]),
     (b, [empty, a, b, both]), (both, [empty, a, b]), (both, [empty, b]),
     (both, [empty, a]), (both, [empty]), (a, [empty, b]), (b, [empty, a]),
     (empty, [empty, a, b, both])] := rfl

#print axioms figure_two

end K7PL.Proofs.Metatheory.InitialRefusals
