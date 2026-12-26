-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

import K7pl.Language.Syntax

namespace LanguageSyntaxTest

open K7pl.Language.Syntax

def ident : Identifier := { spelling := "x" }
def sampleGrade : Grade :=
  { usage := ident, monotonicity := .deterministic, confidentiality := ident, budget := ident }
def sampleEffect : Effect := { algebraic := ident, temporal := #[] }
def sampleValueType : ValueType := .base ident

/-- One inhabitant of each value constructor, in normative grammar order. -/
def values : Array Value :=
  #[.variable ident, .unit, .pair .unit .unit, .inject 0 .unit,
    .box sampleGrade .unit, .thunk (.ret .unit), .pack sampleValueType .unit,
    .fold .unit, .vector #[.unit], .always .unit, .now .unit, .next .unit,
    .location 0 .unit]

/-- One inhabitant of each computation constructor, including the C2 fix form. -/
def computations : Array Computation :=
  #[.ret .unit,
    .bind ident (.ret .unit) (.ret .unit),
    .lam ident (.ret .unit),
    .app (.ret .unit) .unit,
    .force .unit,
    .caseOf .unit #[(0, .ret .unit)],
    .letOne .unit (.ret .unit),
    .split .unit ident ident (.ret .unit),
    .withFamily #[.ret .unit],
    .project (.ret .unit) 0,
    .unbox .unit ident (.ret .unit),
    .openPackage .unit ident ident (.ret .unit),
    .unfold .unit,
    .typeLam ident (.ret .unit),
    .typeApp (.ret .unit) (.value .unit),
    .fixPoint .unit,
    .declassify ident .unit,
    .iterate sampleValueType .unit (.ret .unit),
    .operation sampleEffect .unit,
    .scoped ident .unit (.ret .unit),
    .delay (.ret .unit),
    .atValue .unit,
    .wait .unit,
    .when ident .unit (.ret .unit),
    .out (.ret .unit),
    .comatch #[(ident, .ret .unit)],
    .parallel (.ret .unit) (.ret .unit),
    .vmap .unit .unit,
    .atLocation 0 (.ret .unit),
    .move 0 1 .unit,
    .tryCatch (.ret .unit) (.ret .unit),
    .spawn (.ret .unit),
    .newResource ident,
    .send ident #[] .unit,
    .guard .unit #[(.message ident #[ident], .ret .unit)],
    .free .unit,
    .slice .unit ident ident (.ret .unit)]

def valueTags : Array TermConstructor := values.map Value.constructor
def computationTags : Array TermConstructor := computations.map Computation.constructor

def tests : List (String × Bool) :=
  [("AST has 13 value constructors", valueTags.size == 13),
   ("AST has 37 computation constructors", computationTags.size == 37),
   ("value constructor mapping follows the grammar inventory",
      valueTags == c3ValueConstructors),
   ("computation constructor mapping preserves C3/C2 provenance",
      computationTags[15]? == some .fix &&
      computationTags.filter (fun tag => tag != .fix) == c3ComputationConstructors &&
      (computationTags.filter (fun tag => tag == .fix)).size == 1 &&
      distinctConstructors computationTags.toList),
   ("full term constructor inventory has 50 unique tags",
      completeTermConstructors.size == 50 &&
      distinctConstructors completeTermConstructors.toList)]

#guard valueTags == c3ValueConstructors
#guard computationTags.size == 37
#guard computationTags[15]? == some .fix
#guard (computationTags.filter (fun tag => tag == .fix)).size == 1
#guard (computationTags.filter (fun tag => tag != .fix)) == c3ComputationConstructors
#guard distinctConstructors computationTags.toList
#guard completeTermConstructors.size == 50
#guard distinctConstructors completeTermConstructors.toList

end LanguageSyntaxTest
