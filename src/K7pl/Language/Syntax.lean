-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

/-!
# Canonical syntactic domains for K7PL

This module transcribes the syntactic categories of the normative type and term
grammars into Lean inductives. It is an AST schema, not a parser, elaborator,
type checker, or operational semantics.

The complete term grammar has 50 concrete productions: 13 values and 37
computations. The C3 typing-rule inventory governs 49 of them; the fixed-point
computation is governed separately by C2 equation eq:regle-fix. The C2/C3
provenance is retained in the constructor inventory below.
-/

namespace K7pl.Language.Syntax

/-- A lexical identifier after source parsing. -/
structure Identifier where
  /-- Source spelling of the identifier. -/
  spelling : String
  deriving Repr, DecidableEq, BEq, Inhabited

/-- The order component of a resource grade (d <= m). -/
inductive Monotonicity where
  | deterministic
  | monotone
  deriving Repr, DecidableEq, BEq

/-- The four syntactic components of a grade. -/
structure Grade where
  /-- Identifier for the resource-usage component. -/
  usage : Identifier
  /-- Whether the order component is deterministic or monotone. -/
  monotonicity : Monotonicity
  /-- Identifier for the confidentiality component. -/
  confidentiality : Identifier
  /-- Identifier for the budget component. -/
  budget : Identifier
  deriving Repr, DecidableEq, BEq

/-- The extended natural numbers used by temporal effect coordinates. -/
inductive ExtendedNat where
  | finite (value : Nat)
  | infinity
  deriving Repr, DecidableEq, BEq

/-- One level-indexed pair in the temporal component of an effect. -/
structure TemporalEffect where
  /-- Identifier of the temporal-effect level. -/
  level : Identifier
  /-- First extended-natural coordinate at this level. -/
  first : ExtendedNat
  /-- Second extended-natural coordinate at this level. -/
  second : ExtendedNat
  deriving Repr, DecidableEq, BEq

/--
An effect is represented by its algebraic component and a finite source
representation of the level-indexed temporal coordinates. The semantic
well-formedness of the level map is checked by later elaboration.
-/
structure Effect where
  /-- Identifier for the algebraic effect component. -/
  algebraic : Identifier
  /-- Finite source representation of level-indexed temporal coordinates. -/
  temporal : Array TemporalEffect
  deriving Repr, DecidableEq, BEq

mutual

/-- Value types in the normative three-stratum type grammar. -/
inductive ValueType where
  | base (name : Identifier)
  | located (location : Nat) (valueType : ValueType)
  | unit
  | tensor (left right : ValueType)
  | sum (alternatives : Array ValueType)
  | vector (length : Nat) (element : ValueType)
  | arena (valueType : ValueType)
  | capability (region : Identifier)
  | graded (grade : Grade) (valueType : ValueType)
  | unrestricted (effect : Effect) (computationType : ComputationType)
  | existsType (binder : Identifier) (body : ValueType)
  | mu (binder : Identifier) (body : ValueType)
  | always (valueType : ValueType)
  | eventually (valueType : ValueType)
  | next (valueType : ValueType)
 

/-- Computation types in the normative three-stratum type grammar. -/
inductive ComputationType where
  | effectful (effect : Effect) (valueType : ValueType)
  | linearArrow (domain : ValueType) (codomain : ComputationType)
  | withFamily (alternatives : Array ComputationType)
  | universal (binder : Identifier) (body : ComputationType)
  | nu (binder : Identifier) (body : ComputationType)
  | next (computationType : ComputationType)
 

end

-- These mutually recursive domains expose structural Boolean equality; Lean's
-- DecidableEq deriving handler does not support this nested mutual encoding.
deriving instance Repr, BEq for ValueType, ComputationType

/-- Session types in the normative session stratum. -/
inductive SessionType where
  | endSession
  | send (valueType : ValueType) (continuation : SessionType)
  | receive (valueType : ValueType) (continuation : SessionType)
  | select (branches : Array (Identifier × SessionType))
  | offer (branches : Array (Identifier × SessionType))
  | next (sessionType : SessionType)
  | always (sessionType : SessionType)
  | eventually (sessionType : SessionType)
  deriving Repr, BEq

/-- A type argument can inhabit any of the three syntactic type strata. -/
inductive TypeArgument where
  | value (valueType : ValueType)
  | computation (computationType : ComputationType)
  | session (sessionType : SessionType)
  deriving Repr, BEq

/-- Guard patterns: message-constructor application and conjunction. -/
inductive GuardPattern where
  | message (constructor : Identifier) (binders : Array Identifier)
  | conjunction (left right : GuardPattern)
  deriving Repr, DecidableEq, BEq

/-- Stable names for all 50 concrete term productions. -/
inductive TermConstructor where
  | var | one | pair | inj | box | thunk | pack | fold | vecI | always | now | next | loc
  | ret | letBind | lam | app | force | caseOf | letOne | split | withFamily | proj
  | unbox | openPackage | unfold | gen | inst | fix | declassify | vecE | op | scoped
  | delay | atValue | wait | when | out | cop | par | vmap | atLocation | move
  | tryCatch | spawn | newResource | send | guard | free | slice
  deriving Repr, DecidableEq, BEq, Inhabited

mutual

/-- The thirteen value forms of the normative term grammar. -/
inductive Value where
  | variable (name : Identifier)
  | unit
  | pair (left right : Value)
  | inject (index : Nat) (value : Value)
  | box (grade : Grade) (value : Value)
  | thunk (computation : Computation)
  | pack (witnessType : ValueType) (value : Value)
  | fold (value : Value)
  | vector (elements : Array Value)
  | always (value : Value)
  | now (value : Value)
  | next (value : Value)
  | location (location : Nat) (value : Value)


/-- The thirty-seven computation forms; fixPoint is the C2-governed form. -/
inductive Computation where
  | ret (value : Value)
  | bind (binder : Identifier) (first body : Computation)
  | lam (binder : Identifier) (body : Computation)
  | app (function : Computation) (argument : Value)
  | force (value : Value)
  | caseOf (scrutinee : Value) (branches : Array (Nat × Computation))
  | letOne (value : Value) (body : Computation)
  | split (value : Value) (firstBinder secondBinder : Identifier) (body : Computation)
  | withFamily (branches : Array Computation)
  | project (computation : Computation) (index : Nat)
  | unbox (boxed : Value) (binder : Identifier) (body : Computation)
  | openPackage (package : Value) (typeBinder valueBinder : Identifier) (body : Computation)
  | unfold (value : Value)
  | typeLam (binder : Identifier) (body : Computation)
  | typeApp (computation : Computation) (argument : TypeArgument)
  | fixPoint (function : Value)
  | declassify (level : Identifier) (value : Value)
  | iterate (elementType : ValueType) (vector : Value) (body : Computation)
  | operation (effect : Effect) (argument : Value)
  | scoped (handler : Identifier) (argument : Value) (body : Computation)
  | delay (body : Computation)
  | atValue (value : Value)
  | wait (value : Value)
  | when (binder : Identifier) (value : Value) (body : Computation)
  | out (computation : Computation)
  | comatch (branches : Array (Identifier × Computation))
  | parallel (left right : Computation)
  | vmap (function vector : Value)
  | atLocation (location : Nat) (computation : Computation)
  | move (source destination : Nat) (value : Value)
  | tryCatch (body handler : Computation)
  | spawn (body : Computation)
  | newResource (resource : Identifier)
  | send (message : Identifier) (arguments : Array Value) (destination : Value)
  | guard (scrutinee : Value) (branches : Array (GuardPattern × Computation))
  | free (value : Value)
  | slice (value : Value) (firstBinder secondBinder : Identifier) (body : Computation)
 

end

-- Keep the same equality boundary for the mutually recursive term AST.
deriving instance Repr, BEq for Value, Computation

/-- Map a value AST node back to its grammar-production identifier. -/
def Value.constructor : Value → TermConstructor
  | .variable _ => .var
  | .unit => .one
  | .pair _ _ => .pair
  | .inject _ _ => .inj
  | .box _ _ => .box
  | .thunk _ => .thunk
  | .pack _ _ => .pack
  | .fold _ => .fold
  | .vector _ => .vecI
  | .always _ => .always
  | .now _ => .now
  | .next _ => .next
  | .location _ _ => .loc

/-- Map a computation AST node back to its grammar-production identifier. -/
def Computation.constructor : Computation → TermConstructor
  | .ret _ => .ret
  | .bind _ _ _ => .letBind
  | .lam _ _ => .lam
  | .app _ _ => .app
  | .force _ => .force
  | .caseOf _ _ => .caseOf
  | .letOne _ _ => .letOne
  | .split _ _ _ _ => .split
  | .withFamily _ => .withFamily
  | .project _ _ => .proj
  | .unbox _ _ _ => .unbox
  | .openPackage _ _ _ _ => .openPackage
  | .unfold _ => .unfold
  | .typeLam _ _ => .gen
  | .typeApp _ _ => .inst
  | .fixPoint _ => .fix
  | .declassify _ _ => .declassify
  | .iterate _ _ _ => .vecE
  | .operation _ _ => .op
  | .scoped _ _ _ => .scoped
  | .delay _ => .delay
  | .atValue _ => .atValue
  | .wait _ => .wait
  | .when _ _ _ => .when
  | .out _ => .out
  | .comatch _ => .cop
  | .parallel _ _ => .par
  | .vmap _ _ => .vmap
  | .atLocation _ _ => .atLocation
  | .move _ _ _ => .move
  | .tryCatch _ _ => .tryCatch
  | .spawn _ => .spawn
  | .newResource _ => .newResource
  | .send _ _ _ => .send
  | .guard _ _ => .guard
  | .free _ => .free
  | .slice _ _ _ _ => .slice

/-- The C3-governed value constructors (13). -/
def c3ValueConstructors : Array TermConstructor :=
  #[.var, .one, .pair, .inj, .box, .thunk, .pack, .fold, .vecI,
    .always, .now, .next, .loc]

/-- The C3-governed computation constructors (36), excluding C2 fix. -/
def c3ComputationConstructors : Array TermConstructor :=
  #[.ret, .letBind, .lam, .app, .force, .caseOf, .letOne, .split,
    .withFamily, .proj, .unbox, .openPackage, .unfold, .gen, .inst,
    .declassify, .vecE, .op, .scoped, .delay, .atValue, .wait, .when,
    .out, .cop, .par, .vmap, .atLocation, .move, .tryCatch, .spawn,
    .newResource, .send, .guard, .free, .slice]

/-- The fixed-point computation whose typing equation is governed by C2. -/
def c2ComputationConstructors : Array TermConstructor := #[.fix]

/-- The complete constructor inventory: 49 C3 forms plus the C2 fixed point. -/
def completeTermConstructors : Array TermConstructor :=
  c3ValueConstructors ++ c3ComputationConstructors ++ c2ComputationConstructors

/-- Check that a constructor inventory contains no duplicate tags. -/
def distinctConstructors : List TermConstructor → Bool
  | [] => true
  | first :: rest => !(rest.contains first) && distinctConstructors rest

#guard c3ValueConstructors.size == 13
#guard c3ComputationConstructors.size == 36
#guard c2ComputationConstructors.size == 1
#guard c3ValueConstructors.size + c3ComputationConstructors.size == 49
#guard completeTermConstructors.size == 50
#guard distinctConstructors completeTermConstructors.toList

end K7pl.Language.Syntax
