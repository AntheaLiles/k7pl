-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
-- SPDX-License-Identifier: CC0-1.0

import Init

/-!
# Two distinct linear substitutions

Dominici, Ronchi Della Rocca and Tranquilli (dominiciStandardization2012),
Figure 2 and the first example after bag substitution, https://arxiv.org/pdf/1211.4097.
Only singleton linear bags are used. No abstraction or reusable resource.

Ehrhard and Regnier (ehrhardDifferentialLambda2003), introductory example
x (x y) and the application clause on p. 9, doi:10.1016/S0304-3975(03)00392-X.
D1 is left as a formal constructor. No iteration of differentiation.

Lists enumerate summands with repetitions, in traversal order. The displayed
instances need no quotient or cancellation. These are syntax calculations,
not a K7PL typing, numerical differentiability or cost result.
-/

namespace K7PL.Proofs.Metatheory.LinearSubstitution

inductive Resource where
  | x | y
  | apply : Resource → Resource → Resource

def replaceOne (n : Resource) : Resource → List Resource
  | .x => [n]
  | .y => []
  | .apply f a =>
    (replaceOne n f).map (fun g => .apply g a) ++
    (replaceOne n a).map (fun b => .apply f b)

-- Each application here supplies a singleton linear bag.
theorem two_positions (n : Resource) :
    replaceOne n (.apply (.apply .y .x) .x) =
      [.apply (.apply .y n) .x, .apply (.apply .y .x) n] := rfl

inductive Source where
  | x | y
  | app : Source → Source → Source

inductive Term where
  | x | y
  | app : Term → Term → Term
  | d1 : Term → Term → Term

def embed : Source → Term
  | .x => .x
  | .y => .y
  | .app f a => .app (embed f) (embed a)

def partialX (u : Term) : Source → List Term
  | .x => [u]
  | .y => []
  | .app f a =>
    (partialX u f).map (fun g => .app g (embed a)) ++
    (partialX u a).map (fun b => .app (.d1 (embed f) b) (embed a))

-- The second position is nonlinear. Keep both D1 and the original argument.
theorem self_composition (u : Term) :
    partialX u (.app .x (.app .x .y)) =
      [.app u (.app .x .y), .app (.d1 .x (.app u .y)) (.app .x .y)] := rfl

#print axioms two_positions
#print axioms self_composition

end K7PL.Proofs.Metatheory.LinearSubstitution
