<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Genealogy of the ML family, anchored in type theory and category theory

> **Provenance.** An AI assistant prepared this research on 31 December 2026, at the author's request
> (« il faut approfondir à tous les autres langages » ; « il est tout a fait possible de tracer la
> généalogie ne serait-ce qu'au regard de la fondation des calculi »). Every recommendation is a proposal for the author to ratify; nothing here is decided.
> Local working paths were replaced by the branch and commit they denote. The *declared-only list* is the
> 33 languages of [`genealogy-data/language.csv`](genealogy-data/language.csv) whose evidence is
> « déclaration-seule », joined with their rows in `relation_k7pl.csv` and `language_origin.csv`, in
> code-point order of names; it was extracted for this research and is not committed. Helper scripts are
> not committed either; each computed figure states what it was computed from.

Provenance: read-only research, 31 December 2026, under the shared brief of the family reports (not committed). States
read: main `4e4a401e`, #335 `31e10576`, #352 `ee7cc707`, #356 `cb8315fd` (`theory-sources.md`, calculi notes), #361
`94ecb7ee` (`genealogy-data/`, earlier reports; data unchanged at `e0d74737`), the deposit `93468086` and the early
Verso spec `72ed0100`, the notes archive, the four printed conversations, primary literature (OpenAlex, publishers,
designers' pages, four PDFs read in part). Nothing was written in any worktree or on GitHub; downloaded papers were kept
in separate scratch folders, outside the report.

## 0. Scope and conventions

- **Family scope.** ML dialects (LCF/ML, Cardelli ML, Standard ML, Caml, Caml Light, OCaml, F#), lazy typed languages
  (HOPE, Miranda, Haskell, Clean), dependently typed languages and provers (ALF, Agda, Epigram, Idris, Coq/Rocq, Lean),
  graded and effect-typed languages (Granule, Linear Haskell, Koka, Eff, Effekt), Rust and Swift only as typed
  descendants the data already holds, and the typed array/data-parallel languages « de même nature » (Futhark, Dex,
  Halide, Accelerate, SaC, Lift, Remora, NESL, JAX). Out of scope: Coalton (Lisp agent), APL/J/K/BQN (array agent),
  Curry and Oz (logic agent).
- **Abbreviations** (all are repository citations): `main:` = `4e4a401e:spec/Spec/`; `352:` = `ee7cc707:spec/Spec/`;
  `ts:` = `cb8315fd:theoretical-projects/theory-sources.md`; `cf:` = `cb8315fd:theoretical-projects/calculi-foundations/anchoring-by-calculus-2026-12-25.md`;
  `gd:` = `94ecb7ee:theoretical-projects/benchmark/genealogy-data/`; `dep:` = `93468086:`; `w335:` = `31e10576:wiki/`.
- **Layers.** Data state: C1 `{ }` strict linear, C2 `( )` affine with effects, C3 `[ ]` pure and total. Spec at main
  (`main:C1/GerminalAxiomatics.lean:733-734`): « Le λ-calcul linéaire correspond aux fragments cartésien et affine :
  couche 3 pour la pureté, couche 2 pour la productivité ». Spec at #352 (`352:C1/GerminalAxiomatics.lean:738-739`):
  « La couche 3 cartésienne exige la pureté et la terminaison. La couche 2 affine accueille les effets… ». Both states
  agree with the data numbering.
- **Labels.** *Fact* (observed at the place cited), *Interpretation*, *Proposal*. Relation kinds: designer-attested
  influence; implementation lineage; dialect/standard membership; mechanism kinship (later analyst, often me);
  homonymy. Zotero holdings in `dep:archives/outillage-org/donnees/arcs.json` are holdings, not readings. A corpus
  fiche marked `LU: t` records a reading by the drafting voice, not by the author.
- **Voices.** A = author; As = assistant in the conversations; F = drafting voice of the deposit.
- **Not read.** The HOPL papers on Standard ML, Haskell and F# in full (Standard ML history: publisher refused; I used
  MacQueen's 2015 ML Family Workshop slides); Girard 1972, Howard 1980 and Lambek 1980 (no DOI; Howard's page range
  only from a secondary listing); the Caml and Caml Light primary sources; Futhark's runtime memory management; the
  8,236-line corpus end to end (targeted greps only). Items not verified are marked so.

## 1. Calculus anchor

### 1.1 Anchor nodes and first edges

| Node | Primary source (checked) | Edge to the first languages of the family | Kind |
|---|---|---|---|
| λ-calculus (shared with Lisp) | Church 1936, key `churchUnsolvableProblem1936` (`352:C1/GerminalAxiomatics.lean:851-852`) | root of every row below | foundation |
| Simply typed λ (STLC) | Church 1940, *JSL* 5, DOI 10.2307/2266170 | typed core of LCF/ML; K7PL's C3 point of comparison (§1.2) | foundation; analyst |
| ISWIM, SECD | Landin 1966, *CACM*, DOI 10.1145/365230.365257; Landin 1964 (DOI 10.1093/comjnl/6.4.308, `ts:149`) | LCF/ML « Based on Landin’s ISWIM » (MacQueen 2015 slides, « Main Features of LCF/ML »); PAL « an implementation of ISWIM at MIT » (same slides) | designer-community attested |
| Polymorphic type inference | Hindley 1969, DOI 10.1090/s0002-9947-1969-0253905-6; Milner 1978, DOI 10.1016/0022-0000(78)90014-4; Damas–Milner 1982, DOI 10.1145/582153.582176 | LCF/ML: « Type inference -- Milner's let-polymorphism, principal types » (MacQueen 2015); then every ML, Miranda, Haskell | designer-attested (Milner designs both) |
| System F, parametricity | Girard 1972 (thesis, not verified); Reynolds 1974, DOI 10.1007/3-540-06859-7_148; Reynolds 1983 (`reynoldsTypesAbstraction1983`) | second-order core of the typed functional languages; no language edge traced here | foundation |
| Martin-Löf type theory | Martin-Löf 1984, Bibliopolis (OpenAlex W569543113, `ts:172`) | ALF → Agda (existing row `gd:language_origin.csv:45`); Epigram, Idris | designer-attested (Bove–Dybjer–Norell 2009) |
| Calculus of constructions | Coquand–Huet 1988, DOI 10.1016/0890-5401(88)90005-3 | Coq/Rocq; Lean (de Moura–Ullrich 2021, DOI 10.1007/978-3-030-79876-5_37); lineage not checked in the text | implementation lineage (not verified) |
| Curry–Howard | Howard 1980, *To H. B. Curry*, p. 479-490 (circulated 1969; secondary listing only) | provers above; no K7PL key | foundation |
| Cartesian closed categories, κ | Lambek 1974 (`lambekFunctionalCompleteness1974`, `352:C5/SpecialisedNotations.lean:49-50`); Lambek–Scott 1986 (`ts:193`, proposed); Hasegawa 1995 (`352:C5/SpecialisedNotations.lean:51`) | CAM, Cousineau–Curien–Mauny 1985 (DOI 10.1007/3-540-15975-4_29) / 1987 (DOI 10.1016/0167-6423(87)90020-7, `352:C6/VerificationAndTestStrategies.lean:64-65`) → Caml (lineage widely reported, not verified here) | foundation; implementation lineage |
| Monads as notions of computation | Moggi 1989, LICS, DOI 10.1109/lics.1989.39155; Moggi 1991, DOI 10.1016/0890-5401(91)90052-4 | Haskell's monadic effects, Koka, Eff (edges not checked in the texts) | foundation |
| Call-by-push-value | Levy 1999, DOI 10.1007/3-540-48959-2_17 | no language of this family; K7PL's evaluation regime (§1.2); Forsp (other agent) | foundation |
| Linear logic | Girard 1987, DOI 10.1016/0304-3975(87)90045-4 | uniqueness types (Clean, Barendsen–Smetsers 1993, DOI 10.1007/3-540-57529-4_42, uncertain match); Linear Haskell (DOI 10.1145/3158093) | foundation; analyst |
| Bounded, graded, quantitative | Girard–Scedrov–Scott 1992, DOI 10.1016/0304-3975(92)90386-t; Petricek–Orchard–Mycroft 2014, DOI 10.1145/2628136.2628160; Atkey 2018, DOI 10.1145/3209108.3209189; Orchard–Liepelt–Eades 2019, DOI 10.1145/3341714 | Granule (2019); Idris 2 (Brady 2021, « Idris 2: Quantitative Type Theory in Practice », DOI 10.4230/lipics.ecoop.2021.9, likely match) | designer-attested (titles) |
| Containers, Yoneda | Abbott–Altenkirch–Ghani 2005, DOI 10.1016/j.tcs.2005.06.002; Mac Lane 1971, DOI 10.1007/978-1-4612-9839-7 (`ts:194`) | K7PL `eq:yoneda-tableau`; Dex's arrays as memoized functions (§3.4) | analyst |
| Pragmatic dependent and refinement types | Xi–Pfenning 1999, DOI 10.1145/292540.292560; Rondon–Kawaguchi–Jhala 2008, DOI 10.1145/1375581.1375602 | Dependent ML; Liquid Haskell; K7PL C3 (§1.2) | foundation |
| Work–depth vector model | Blelloch 1996 NESL, *CACM*, DOI 10.1145/227234.227246 | NESL → Futhark (contrast, designer-attested, §2) | designer-attested |

### 1.2 How K7PL anchors to these calculi

*Fact*, main `4e4a401e`:
- Fundamental equation: « K7PL se résume ainsi à l'équation fondamentale $`K7PL = (\lambda\text{-linéaire}) \subset
  (\pi\text{-calcul} + \text{Join Patterns})` » (`main:C1/GerminalAxiomatics.lean:702`).
- CBPV retained, without Levy's name: « K7PL retient l'appel par poussée de valeur » (`main:C1/GerminalAxiomatics.lean:557`);
  « La couche 3, récursive, favoriserait donc l'appel par nom, et la couche 2, corécursive, l'appel par valeur »
  (`:569-570`). No key `levy…` exists on main (grep).
- Grades from Granule: « Traiter la modalité comme un _grade_ … vient de Granule » (`main:C3/GradedSystem.lean:24`);
  `orchardQuantitativeProgramReasoning2019` at `main:C1/GerminalAxiomatics.lean:185`; QTT key
  `atkeySyntaxSemanticsQuantitative2018` in 3 files.
- Damas–Milner renounced: « complète à la Damas-Milner, à laquelle le §… renonce » (`main:C3/GradedSystem.lean:372`);
  DFuzz as an attested architecture (`main:C6/CompilationProcess.lean:96`).
- Yoneda: `eq:yoneda-tableau`, « \text{Hom}(\text{Fin}(n), T) \;\cong\; \text{Hom}(I,T)^n \;\cong\; T^n \;=\;
  \text{Vec}(n,T) » (`main:C2/AdjunctionsAndEnrichment.lean:66-71`); « C'est cette lecture (un conteneur fini est
  déterminé par la façon dont il s'observe depuis un objet représentable, l'intuition centrale du lemme de Yoneda) que
  la théorie des types du chapitre 3 exploite pour encoder les contraintes de taille sans recourir à des types
  dépendants complets » (`:74-76`); reused for rewrites, « L'adjonction curry/uncurry et l'isomorphisme de Yoneda du
  chapitre 2 » (`main:C6/WhatTheSolverReturns.lean:304`).
- Lambek's lemma named without key (`main:C2/AlgebrasCoalgebrasAndFixedPoints.lean:32`).
- Pragmatic dependency: « Les types dépendants pragmatiques de Xi et Pfenning montrent qu'une fraction utile de la
  dépendance (tailles, indices) se vérifie sans les coûts d'annotation de la dépendance générale. C'est cette fraction,
  et non le calcul des constructions, que ce chapitre adopte » (`main:C3/ValueConstraints.lean:32-34`), no key.
- No key for Church, STLC, System F, Moggi, Girard, Reynolds 1983, Lambek or Levy on main (grep of `spec/Spec`).

*Fact*, #352 `ee7cc707`: target equation `\mathrm{K7PL}\overset{\mathrm{cible}}{=}\mathrm{Sed}_{3,2,1}(\lambda_{\mathrm{lin,grad}}^{\mathrm{CBPV}})
\ \overset{\mathrm{cible}}{\hookrightarrow}\ \pi_{\mathrm{sessions}}+\mathrm{Join}` (`352:C1/GerminalAxiomatics.lean:725-726`);
Levy keyed (`:733`); STLC as comparison point: « Dans le fragment monomorphe réduit aux variables, à l'unité, aux
paires, au retour, à l'abstraction et à l'application, le calcul simplement typé à produits fournit un point de
comparaison après effacement des usages » (`:757-758`); Moggi (`352:C1/GerminalAxiomatics.lean:539`,
`352:C3/TypingRules.lean:305`); Girard's linear logic opens the graded chapter (`352:C3/GradedSystem.lean:24-25`);
System F and relational parametricity in the typing rules (`352:C3/TypingRules.lean:1043-1059`, keys
`girardProofsTypes1989`, `reynoldsTypesAbstraction1983`); Lambek and Hasegawa (`352:C5/SpecialisedNotations.lean:49-51`);
CAM (`352:C6/VerificationAndTestStrategies.lean:64-65`); Xi–Pfenning keyed (`352:C3/ValueConstraints.lean:32`);
Yoneda unchanged (`352:C2/AdjunctionsAndEnrichment.lean:66, 75`; `352:C6/WhatTheSolverReturns.lean:312`).

*Fact*, #356 rows: λ-calculus `ts:70`; System F and parametricity `ts:71` (« Simply typed λ and System F »); dependent
types `ts:72`; linear logic `ts:73`; graded types, coeffects and modes `ts:75`; CBPV `ts:76`; monads/effects `ts:77`;
combinatory logic and categorical machines `ts:84`; containers `ts:92`; definitional interpreters `ts:149`;
Hindley–Milner `ts:163` (« excluded; compared », Hindley 1969, Milner 1978, Damas–Milner 1982 proposed); formal
definition of SML `ts:166`; universes and Martin-Löf `ts:172`; HoTT excluded `ts:173`; uniqueness types `ts:178`
(« C3 names Clean at line 432 »); categorical semantics `ts:193`; Yoneda `ts:194` (« used », Mac Lane 1971 proposed);
initial algebras and Lambek's lemma `ts:201`; monads as notions of computation `ts:225`. *Fact*: no row names Futhark,
Dex, Halide or Curry–Howard (grep of `ts:`).

*Fact*, calculi notes (`cf:`, French record): « λ simplement typé de Church, 1940 ; système F de Girard, 1972, et
Reynolds, 1974 » (`cf:53`), « Pertinence : voisin direct » (`cf:55`), « Le système F comme tel, et le λ simplement
typé comme calcul de référence du … » not named on main (`cf:57`); « À faire. Nommer la comparaison dans le paragraphe
d'ancrage λ : fragment pur contre simplement typé et F » (`cf:61`); « Dépendance pragmatique revendiquée, … Futhark et
Dex en confirmations » (`cf:223`). The arbitration CALC-14 (which classical calculus is the reference for the pure
fragment) is answered at #352 by the monomorphic STLC comparison only (`352:C1/GerminalAxiomatics.lean:757-759`).

### 1.3 Notes on the anchor

1. *Interpretation*: K7PL descends from this family by **calculus**, not by **language**. Its three anchors here are
   STLC/System F (C3, comparison only), Girard's linear logic with its graded descendants (C1-C3), and CBPV (the
   regime). None of the ML-family languages is an ancestor of K7PL; they are witnesses, sources of mechanisms
   (Granule, Clean, OCaml modes) or counter-examples (SML, Haskell).
2. *Interpretation*, for the formal reviewer only: `eq:yoneda-tableau` is derived in the text from `Hom(-, T)` sending
   coproducts to products and from global elements (`main:C2/AdjunctionsAndEnrichment.lean:63-64`); the text
   presents it as « l'intuition centrale du lemme de Yoneda », not as the lemma itself, which is consistent. No change
   proposed.
3. *Fact*: the Yoneda reading is the author's from the start of the Spec conversation: « isomorphisme de Yoneda
   (tableau ≅ fonction depuis un fini) » (Spec:118); « dépendance pragmatique (Fin n via Yoneda, dimensions SI) »
   (Spec:135); Org manuscript `dep:archives/manuscrit-org/chapitres/c2-fondements.org:414-419`.

## 2. Family tree

| Language | → Ancestor or calculus | Date | Relation | Source (status) |
|---|---|---|---|---|
| LCF/ML | ISWIM | 1978-79 | designer-community attested | MacQueen 2015 slides (seen); HOPL 2020 DOI 10.1145/3386336 (not read) |
| LCF/ML | Milner's polymorphism | 1978 | designer-attested | Milner 1978; slides (seen) |
| LCF/ML | LCF | 1979 | host system | Gordon, Milner, Wadsworth, *Edinburgh LCF*, LNCS 78, DOI 10.1007/3-540-09724-4 |
| HOPE | (contemporary of LCF/ML) | 1980 | — | Burstall–MacQueen–Sannella 1980, DOI 10.1145/800087.802799 |
| Cardelli ML | LCF/ML | 1984 | implementation lineage | Cardelli 1984, DOI 10.1145/800055.802037 (title only) |
| Standard ML | LCF/ML, HOPE, Cardelli ML | 1983-90 | precursors (existing rows) | Definition 1997; slides (seen) |
| Caml | ML; CAM | 1985-87 | implementation lineage | not verified here |
| Caml Light | Caml | ~1990 | implementation lineage | not verified here |
| OCaml | Caml Light; SML modules | 1996 | descent; influence | existing rows; source weak (§4.3) |
| F# | OCaml | 2002-05 | descent (existing row) | Syme 2020, DOI 10.1145/3386325 |
| Miranda | Hindley–Milner; SASL/KRC | 1985 | designer lineage | Turner 1985, DOI 10.1007/3-540-15975-4_26 (title only) |
| Haskell | Miranda | 1987-90 | designer-attested (committee) | Hudak et al. 2007, DOI 10.1145/1238844.1238856 (not read; secondary summary) |
| Clean | linear logic (uniqueness) | 1987; 1993 | foundation | Plasmeijer–van Eekelen 1993 (W1520096901); Barendsen–Smetsers 1993 |
| ALF → Agda | Martin-Löf TT | 1999, 2007 | descent (existing rows) | Bove–Dybjer–Norell 2009; Norell 2007 thesis (W1575675278) |
| Epigram | Martin-Löf TT | 2004 | foundation | McBride–McKinna 2004, DOI 10.1017/s0956796803004829 (title only) |
| Idris | Epigram, Agda, Haskell | 2007-13 | existing rows | Brady 2013, DOI 10.1017/s095679681300018x |
| Idris 2 | QTT | 2021 | designer-attested (title) | Brady 2021 (likely match) |
| Coq/Rocq | CoC | 1984-89 | implementation lineage | Coquand–Huet 1988 (title only) |
| Lean 4 | dependent type theory | 2021 | — | de Moura–Ullrich 2021 (title only) |
| Granule | linear, bounded, graded types | 2019 | designer-attested | Orchard–Liepelt–Eades 2019 |
| Linear Haskell | linear logic; Haskell | 2017 | designer-attested (title) | Bernardy et al., DOI 10.1145/3158093 |
| Koka | effect types | 2014 | designer-attested (title) | Leijen 2014, DOI 10.4204/eptcs.153.8 |
| Accelerate | Haskell (host DSL) | 2011 | implementation lineage | Chakravarty et al., DOI 10.1145/1926354.1926358; Futhark 2017 calls it « an established Haskell DSL for GPU computation » |
| NESL | work–depth model | 1996 | foundation | Blelloch 1996 |
| SaC | — | 2003-06 | — | Scholz 2003, DOI 10.1017/s0956796802004458; Grelck–Scholz 2006, DOI 10.1007/s10766-006-0018-x |
| Halide | — | 2013 | — | Ragan-Kelley et al., PLDI 2013, DOI 10.1145/2491956.2462176 |
| Remora | APL rank polymorphism | 2014 | foundation | Slepak–Shivers–Manolios 2014, DOI 10.1007/978-3-642-54833-8_3 (title only) |
| Lift | — | 2015 | — | Steuwer et al. 2015, DOI 10.1145/2784731.2784754 |
| Futhark | Clean (uniqueness) | 2017 | designer-attested | Henriksen et al., PLDI 2017, DOI 10.1145/3062341.3062354, §3.1 (seen) |
| Futhark | NESL | 2017 | designer-attested contrast | same, §1 (seen) |
| Futhark | Haskell, Standard ML | — | designer-stated similarity | Futhark book, « Language » chapter (documentation, not a reference article) |
| Dex | APL array model; Haskell | 2021 | designer-stated (context; borrowing) | Paszke et al. 2021, DOI 10.1145/3473593 (arXiv 2104.05372, seen) |
| Dex | Futhark, Accelerate, Lift | 2021 | designer-attested contrast | same, §2.4.1 (seen) |
| Yon | topos theory, Yoneda, HoTT | 2026 | self-description only | yon-lang.org; LLVM Discourse post of 5 June 2026 (seen) |

Notes.
1. *Fact* (MacQueen 2015 slides, « Main Features of LCF/ML »): « Based on Landin’s ISWIM », « Type inference --
   Milner's let-polymorphism, principal types », « Abstract types (abstype declarations) ». The slides list « Rod
   Burstall and Dave MacQueen are working on HOPE in 1978 » and « Luca Cardelli arrives in Edinburgh as a grad
   student, Fall 1978 ». *Interpretation*: this closes the gap calculus → first ML language: λ-calculus → ISWIM
   (Landin 1966) → LCF/ML, with Milner 1978 as the typing edge.
2. *Fact* (Futhark 2017, §3.1): « In-place updates are supported in Futhark through a type-system feature called
   uniqueness types, which is similar to, but simpler than the one of Clean [4, 5], where the primary motivation is
   modeling IO. Our use is reminiscent of the ownership types of Rust [33]. » §1: « A notable exception to the latter is
   NESL [7, 11], which flattens all nested parallelism under asymptotic work-depth guarantees. However, such an
   aggressive flattening approach is often inefficient in practice… ». References [4, 5] are Barendsen and Smetsers.
   *Interpretation*: Clean → Futhark is the one designer-attested edge linking this family's uniqueness lineage to the
   data-parallel languages, and it is the very mechanism K7PL cites Futhark for.
3. *Fact* (Dex 2021, abstract): « We treat arrays as eagerly-memoized functions on typed index sets, allowing abstract
   function manipulations, such as currying, to work on arrays. » §1: « The model was introduced in APL [Iverson
   1962] ». §2.4.1: « Most of the other functional languages for array computing (e.g. Futhark [Henriksen et al.
   2017], Accelerate [Chakravarty et al. 2011], LIFT [Steuwer et al. 2017], XLA) take a somewhat different approach
   than Dex. » Footnote 3: « The type system becomes value-dependent to accommodate index sets ».
4. *Interpretation*: two type-theoretic routes meet in the array languages: uniqueness (linear logic → Clean →
   Futhark) and index types (Martin-Löf/Fin n → Dependent ML → Dex). K7PL's C3 takes both: Lin as uniqueness « empruntée
   à Clean » (`main:C3/GradedSystem.lean:378-379`) and `Vec n T` as `Hom(Fin(n), T)`.

## 3. What the project studied

Counts of commits touching each name (`git log --all -G` over 2,830 commits of all refs; no file of the #350 worktree was opened or cited): Lean 4 146,
Levy/CBPV 52, Agda 48, Haskell 38, OCaml 36, Granule 34, SML 24, Coq 22, F* 20, Koka 19, Idris 18, Datafun 17, F# 16,
Cardelli 15, Elm 15, Moggi 13, Clean 12, Rocq 12, Eff 12, Hindley 11, Lambek 10, Futhark 9, Dex 7, Yoneda 8, Effekt 5,
LCF 4, Curry–Howard 4, Halide 3, Japl 3, Miranda 2, JAX 1, Landin 1, Caml 1, Caml Light 1, HOPE 1, Epigram 1, ISWIM 0,
Accelerate 0, Remora 0, NESL 0, Sisal 0. Counts include data and report files of 31 December.

### 3.1 The ML line

- **ML as a family.** *Fact*: glossary « ML :: Meta Language » (`dep:archives/manuscrit-org/K7PL-glossary.org:181`);
  acronym list « ML : Meta Language » (`main:Refs/AcronymList.lean:110`); « l'expérience de la famille ML
  l'établit » on traversal order and error locality (`main:C4/OperationalSemantics.lean:653-654`); « Le mot de ML, de
  Haskell et de Scheme. Usuel dans les trois familles dont K7PL hérite. » (`dep:docs/suivi/primitives.md:147`); method
  doctrine « en nomme huit : APL, BQN, Uiua, Scheme, ML, Haskell, Clojure, Rust »
  (`dep:docs/recherche/arc-g-methode.md:90`). Layer: transversal (vocabulary, tooling).
- **LCF/ML, Cardelli ML, HOPE, Caml, Caml Light.** *Fact*: rows in the data only (antécédents externes,
  `gd:language.csv:17-19, 35, 43`); LCF appears first on 31 December (data). HOL Light's « noyau LCF » is named in the
  systems matrix (notes archive, `k7pl-matrice-systemes.md:139`). No other trace.
- **Standard ML.** *Fact*: C6 contrast, « Standard ML a des signatures riches et pas d'effets dans son interface »
  (`main:C6/WhatTheSolverReturns.lean:97-98`, `macqueenHistoryStandardML2020`); grammar lesson, « c'est la faute que
  la Définition de Standard ML s'impute : ne pas spécifier la syntaxe complète parce que le reste est dérivé »
  (`main:C3/TermGrammar.lean:51-52`); Appel's critique (`main:C5/UniversalSExpressions.lean:170`); `fn` shared with
  Clojure (`w335:primitives.md:92`); conversations EdA:1207-1209, 1389-1391 (Ritter–Pitts). Took: the discipline of a
  complete syntax with an automatic check; contrasted: modules without effects.
- **OCaml.** *Fact*: modes « affinité, unicité et localité », « entièrement inférés » (`main:C3/GradedSystem.lean:161-164`,
  `lorenzenOxidizingOCamlModal2024`); cost « réductible mais non nul » (`main:C1/Postulates.lean:30`); notes matrix
  « Modes OCaml et OxCaml … précédent partiel trouvé » (`k7pl-matrice-systemes.md:219`); `perform` with Eff
  (`dep:docs/suivi/primitives.md:236`); #335 wiki: 51 lines in questions. Took: modes as precedent (C1-C3); rejected:
  inference of modes (« Ils ne sont pas inférés mais _déclarés_, par un délimiteur », `main:C3/GradedSystem.lean:170-171`).
- **F#.** *Fact*: « F# a introduit `async { … }` comme une réinterprétation _localisée_ des constructions de contrôle »
  (`main:C5/SpecialisedNotations.lean:198`), « chez F# un régime d'évaluation, ici un _grade_ » (`:201`); Org source
  `dep:archives/manuscrit-org/chapitres/c5-syntaxe.org:143`. Took the delimiter figure, inverted its content.

### 3.2 The lazy line

- **Miranda.** *Fact*: no trace except a Zotero holding, `lambertUsingMirandaFirst1993`
  (`dep:archives/outillage-org/donnees/arcs.json:3278`); the two commits are the deposit, which adds it, and
  `6f883465` (2026-10-25), which deletes the moved copy of `arcs.json`. Status: « déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux disponibles »,
  if the author counts it among the studied languages (searches: `Miranda` over history, notes, conversations).
- **Haskell.** *Fact*: laziness kept pure, « paresse mais qu'elle les a gardés _purs_ » (`main:C1/GerminalAxiomatics.lean:38`,
  `hudakHistoryHaskellBeing2007`); accretion of annotations (`:43`); foreign interface cost (`:58-60`); C6 symmetric
  failure, « Haskell a les effets dans ses types et pas de système de modules de cette » (`main:C6/WhatTheSolverReturns.lean:98`);
  grades entered Haskell (`main:C3/GradedSystem.lean:165`); Linear Haskell as « Précédent d'implantation L1 » and
  Liquid Haskell « Étalon V2, ta filiation revendiquée » (notes archive, `k7pl-matrice-systemes.md:217, 237`);
  `>>=`/`bind` arbitrations (`w335:decisions.md:1619, 1667`); `par` in Q-LEM-121 (`w335:questions.md:6342-6363`);
  Haskell's type classes against Coq canonical structures (EdA:2621-2625); arc H fiche (corpus fiches, per the
  early-history report). Took: purity of the pure layer (C3), do/bind vocabulary; contrasted: effects without modules.
- **Clean.** *Fact*: « Cette unicité, empruntée à Clean, rend la mutation physique en place fonctionnellement pure »
  (`main:C3/GradedSystem.lean:378-379`; Org `dep:archives/manuscrit-org/chapitres/c3-types.org:124`); Clean among
  linear-type precedents (`main:C1/Postulates.lean:28`); Spec:287-288 (As added « Zig/Nim, Clean et Idris/Agda » to
  §1.2); holding `achtenInsOutsClean1995` (arcs.json). Took: uniqueness for Lin (C1, C3 grade Lin).

### 3.3 Dependent types and provers

- **Agda.** *Fact*: sized types, « dont se tire une preuve du type vide » (`main:C2/AlgebrasCoalgebrasAndFixedPoints.lean:110`);
  typed holes with Idris and Hazel (`dep:archives/manuscrit-org/K7_LSP_REPL.org:40`); Cubical Agda as HoTT route
  rejected (HoTT study, below); notes matrix « laboratoire de fondations » (`k7pl-matrice-systemes.md:117`). Existing
  relation row covers it (`gd:relation_k7pl.csv:15`).
- **Epigram.** *Fact*: data row only (`gd:language.csv:29`). No trace in spec, notes or conversations.
- **Idris / Idris 2.** *Fact*: polarity keywords, « Idris a longtemps porté deux mots-clés pour les données inductives
  et coinductives, puis en a retiré un » (`main:C4/LocalScale.lean:214-215`); grades (`main:C3/GradedSystem.lean:165`);
  « Coq/Idris » in the plan of §1.2 (Spec:88) and « Idris/Agda » in §3.2 (Spec:128); transport, « Le bon transport
  n'est donc pas Go, c'est Idris » (`dep:docs/historique/2026-09-02-arbitrages.md:282`); Idris 2 « référence d'implantation pour L1 et pour l'effacement des grades » (`k7pl-matrice-systemes.md:119`).
- **Coq/Rocq, Lean 4.** *Fact*: proof assistants studied as mechanisation hosts (EdA:4002; TIA:278-279, the author:
  « semaine prochaine en LEAN4 »); systems matrix of 26 December 2026 (`k7pl-matrice-systemes.md:19, 115`); Lean 4 is
  the implementation language (repository). HoTT study, « Établie le 2026-09-15 »: « Sur le tout : fausse bonne
  idée »; « HoTT nulle part, graduation partout »; Lean's definitional proof irrelevance excludes univalence
  (`dep:docs/relectures/pr-02/etudes/etude-opportunite-hott.md:15, 83, 89`). *Interpretation*: these are tool
  relations, not language influences; the data has no value for them (§4).

### 3.4 Graded and effect-typed languages

- **Granule.** *Fact*: origin of the grade (`main:C3/GradedSystem.lean:24`); resource grades « au sens de _Granule_ »
  (`main:C1/GerminalAxiomatics.lean:185`, `main:C1/Postulates.lean:136`); an attested checking
  architecture (`main:C6/CompilationProcess.lean:98`); Spec:128 (« Granule » in §3.2 plan); the author's decision « le
  niveau de sécurité est modalité graduée sur une structure ordonnée » (EdA:8605-8606); « référence directe de G »
  (`k7pl-matrice-systemes.md:215`). Layer: C1-C3 grades. *Interpretation*: Granule is the strongest designer-side
  influence of this family on K7PL, yet the data holds it only as a memory-prototype witness (§4).
- **Koka, Eff, Effekt.** *Fact*: #352 only: « Eff donne aux gestionnaires le statut de valeurs », « Koka décrit les
  effets par des rangées polymorphes à étiquettes répétées » (`352:C2/AlgebrasCoalgebrasAndFixedPoints.lean:557-558`);
  « Dans Effekt, les fonctions de seconde classe limitent l'échappement des capacités » (`352:C1/GerminalAxiomatics.lean:634`);
  `with` from Eff and Koka (`dep:docs/suivi/primitives.md:229`); Koka « Étalon d'implantation E »
  (`k7pl-matrice-systemes.md:223`). Layer: C2 effects.
- **DFuzz, Datafun, Cogent, Alms, Elm.** *Fact*: named in main spec (`main:C6/CompilationProcess.lean:96`,
  `main:C2/AdjunctionsAndEnrichment.lean:104`, `main:C6.lean:65`, `main:C1/Postulates.lean:28`,
  `main:C7/CaseStudyINativeReactiveArchitecture.lean:25`). Not developed here; listed for the main session.
- **Japl.** *Fact*: excluded twice, « préprint de mars 2026, collectif non institutionnel, résultats revendiqués
  invérifiables » (EdA:158-160; EdA:1818, 2115); corpus record « Mutation Is Local and Explicit: Controlled Effects
  and Linear Ownership in the Japl Programming Language », LU nil (`dep:docs/recherche/corpus.md:5460`).

### 3.5 Futhark, Dex and the languages « de même nature »

- **Futhark.** *Fact*, chronologically:
  1. Org manuscript (deposit of 1 October 2026): the C3 sentence, identical to the spec
     (`dep:archives/manuscrit-org/chapitres/c3-types.org:186-188`).
  2. Corpus fiche `GRIS-Futhark` (`dep:docs/recherche/corpus.md:5878-5904`), « FUTHARK — le datum le plus proche de
     notre architecture à trois couches », `LU: t`, « A-CITER-SUR: non citable — sert l'instruction, pas la
     démonstration » (`:5880`). Source quote: « les restrictions du langage sont composées de l'UNION des restrictions
     de toutes les cibles supportées » (`:5886`). F's reading: « Futhark décrit exactement ce qui arrive quand on
     refuse ce dispositif : les restrictions s'additionnent au lieu de se localiser » and « Deux architectures, deux
     prix, tous deux énoncés : l'union des restrictions d'un côté, la complication du système de types de l'autre »,
     ending « À écrire au corps. » (`:5890`). Mutual recursion blocked by a missing syntax for a « groupe de liaison »
     (`:5896`), counted against an arc falsification (`:5898`, `:8230`). Maxims « ne faire que des promesses que nous
     pouvons tenir » and « je préfère nettement des règles légèrement rigides à des règles subtiles » (`:5902-5903`).
  3. Corpus T-64: « FUTHARK, « HOW SHOULD FUTHARK EXPOSE IRREGULAR ARRAYS » », size types with existential size
     `?[m].([n]i64, [m]b, [n]c)`, flatmap 231 986 μs against 12 079 μs (`dep:docs/recherche/corpus.md:6912-6914`).
  4. Spec: early Verso `72ed0100:spec/Spec/C3/LesContraintesDeValeur.lean:37`; main « Deux langages récents confirment
     que l'économie n'est pas propre à K7PL : Futhark obtient la mise à jour en place d'un tableau immuable par une
     simple analyse d'unicité, Dex élimine les vérifications de bornes par des indices typés sans recourir à la
     dépendance complète. » (`main:C3/ValueConstraints.lean:34-36`); #352 moved it to `352:C3/ValueConstraints.lean:48-50`
     by `8158bf08` (2026-12-28). No citation key in any state.
  5. Conversations: As proposed « Futhark (mise à jour de tableaux en place par analyse d'unicité — chapitre 3/4) »
     (Spec:860), the A validated « Je valide tout le reste » (Spec:1036-1037), As reported « Futhark et Dex au chapitre
     3, Halide au chapitre 6 » (Spec:1066).
  6. Registers: « confirmation » (`94ecb7ee:theoretical-projects/benchmark/spec-invoked-languages-register-2026-12-27.md:116`;
     notes archive `k7pl-langages-invoques-registre.md:98`); calculi notes `cf:223`.
  Took: confirmation of pragmatic dependency and uniqueness-based in-place update (C3, Lin). *Interpretation*: the
  corpus argument for layer delimiters (union of restrictions vs localised restrictions) is the strongest use of
  Futhark and never reached the spec or wiki (grep of « union des restrictions » at main and #335: none).
- **Dex.** *Fact*: same spec sentence; « Dex (élimination statique des bounds checks — chapitre 3) » (Spec:861), « Dex
  (indices typés, élimination de bounds checks) → ch.3 » (Spec:980); Org `c3-types.org:186-188`; holding
  `paszkeGettingPointIndex2021`, arc L (`dep:archives/outillage-org/donnees/arcs.json:2798`); register
  `spec-invoked-languages-register-2026-12-27.md:92`. *Interpretation* (analyst kinship): Dex's « arrays as
  eagerly-memoized functions on typed index sets » is the same idea as `eq:yoneda-tableau` (array = element of
  `Hom(Fin(n), T)`); the spec cites Dex only for bounds checks, not for this.
- **Halide.** *Fact*: « Halide (séparation algorithme/ordonnancement — chapitre 6) » (Spec:861; Spec:982; Spec:1066);
  « Halide, Elm et React étaient nommés sans référence » (EdA:3833-3834); holding `newcombVerifyingImprovingHalides2020`
  (arcs.json:637). No occurrence in any spec state in the repository (grep of main, #352, deposit Org, `72ed0100`).
  *Interpretation*: the « chapitre 6 » integration reported at Spec:1066 lives in a pre-repository version only.
- **JAX.** *Fact*: « JAX: « Vectorizing map. Creates a function which maps fun over argument axes » » and « Ecological
  grid (provisional): Haskell, JAX » for `vmap` (`w335:questions.md:6356, 6363`; first commit `817b6ad0`, 2026-12-26);
  rule {sc}[Vmap] at `352:C3/ValueConstraints.lean:46`.
- **Accelerate, SaC, Lift, Remora, NESL, Sisal.** *Fact*: no trace in history (0 commits each, SaC only as French
  « sac »), notes or conversations. They are candidates for « d'autres langages de même nature », not studied
  languages; status « déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux disponibles » only if
  the author confirms they were studied.

### 3.6 « yon »: candidates, no choice

Searches: `git log --all -E -G '\byon\b'` (0 commits); `yon[^de]` (9 commits, all inside other words: « embryonnaires »,
« rayon d », « ayons », « croyons », « essayons », « soyons », « Lyons », « Yongming »); `yorick`, `dyon`, `yona`,
`yeti` (0); files of all worktrees and the notes, conversations, early folder, other reports (`\byon\b`, `yon-lang`):
only the brief quoting the author. *Fact*: the word occurs in the author's request only: « réancrer nos études de
futhark, yon, et d'autres langages de même nature » (brief, line 13).

| Candidate | Evidence for | Evidence against |
|---|---|---|
| **Yon**, a language (yon-lang.org) | Exists; web-fetched on 31 December: « A topos-oriented programming language »; first LLVM Discourse post 5 June 2026: « Its type system is grounded in topos theory (intuitionistic core, elements of HoTT, algebraic effects)… »; OCaml front end, MLIR dialect, LLVM; no garbage collector; content-addressed heap whose addresses are Leech-lattice points. Mechanism kinship with K7PL (*Interpretation*): MLIR lowering (`main:C3/OpenStructuresEffectsAndMetatheory.lean:259`), canonical objects purged « plutôt que par un ramasse-miettes » and an optional Leech projection (`main:C4/ActorScale.lean:130-133`), and KonSept v0.0.1's Leech primary equality, judged « Idées visiblement abandonnées, à raison » (Spec:833-839) | Zero trace anywhere; no reference article (rule « jamais dépôt ou site seul »); its HoTT foundation is what the K7PL HoTT study rejects; not an array language, so « de même nature » as Futhark is weak |
| **Yoneda** (lemma, `eq:yoneda-tableau`) | Spec:118, 135; `main:C2/AdjunctionsAndEnrichment.lean:66-76`; `ts:194`; Niu–Spivak write « The symbol y stands for Yoneda » (arXiv 2312.00990v2, line read in the PDF text); Dex's arrays-as-functions is the Yoneda reading | « nos études de … » lists languages; the pronunciation « yon » for `y` is not verified |
| **Yona** (yona-lang.org) | name one letter away; ML-like syntax | dynamically typed; no trace |
| Yorick, Dyon, a slip for another name | Yorick is an array language | no trace for any |

*Proposal*: the author says which one is meant; until then no row is proposed for « yon » except a commented Yon row
(§4.2) to be kept or dropped.

## 4. Against the genealogy data

### 4.1 Existing rows (quoted), missing rows, doubtful rows

*Fact*, present in `gd:language.csv`: antécédents externes `ALF`, `CBPV de Levy`, `Caml`, `Caml Light`, `Cardelli ML`,
`Epigram`, `HOPE`, `LCF/ML`, `ML`, `théorie des types de Martin-Löf` (lines 4, 12, 17-19, 29, 35, 43, 48, 116);
inspirations `Agda` (:123, « hors-spec-seulement »), `F#` (:139), `Idris` (:149), `OCaml` (:162), `Scala` (:179,
« déclaration-seule »), `Standard ML` (:182, « 1983 (standardisation), 1990 (définition) »), Rust, Swift; and
`Granule,,,inconnu,inconnu,,,,,,temoin prototype mémoire,temoin_externe,` (:194), `Haskell,,,inconnu,inconnu,,,,,,temoin
prototype mémoire,temoin_externe,` (:195). *Fact*, `relation_k7pl.csv`: rows for Agda (:15), Rust (:31), Idris
(:53), F# (:57), OCaml (:58), Standard ML (:59), Scala (:61), Swift (:62), « annotation pervasive face aux grades »
(:78), « Standard ML et Haskell, modules et effets » (:81, contraste).

*Fact*, missing: Futhark, Dex, Clean, Koka, Miranda, Coq/Rocq, Lean 4, Halide, Linear Haskell, Liquid Haskell, Eff,
Effekt, DFuzz, Datafun, Elm, ISWIM, the STLC and System F nodes; relation rows for Granule, Haskell (as influence),
Clean, Futhark, Dex, Koka.

Doubtful rows:
1. `relation_k7pl.csv:53` (Idris) cites `spec/Spec/C3/GradedSystem.lean:168`: at main and at `e0d74737` line 168 is
   blank; the grades sentence is at `:165` (at #352 `:215`). *Proposal*: `:165`.
2. `language_origin.csv:187-190` (OCaml → ML, Caml, Caml Light, Standard ML) cite the parallelism papers (DOI
   10.1145/3408995, 10.1145/3192366.3192421), which are not genealogy sources; same for Rust → OCaml/SML
   (`:100-101`, RustBelt). *Proposal*: author arbitration on a historical source (none verified here for OCaml).
3. `language.csv:194-195`: Granule and Haskell are typed only as memory-prototype witnesses, while the spec takes the
   grade from Granule and the purity argument from Haskell. *Proposal*: arbitration (§5, Q4).
4. `language.csv:182` gives 1983 as « standardisation »: MacQueen's slides speak of a proposal for "Standard" ML in
   1983 (search summary, not seen in the slide text I grepped). *Proposal*: « 1983 (proposition) » if confirmed.
5. Earlier report `94ecb7ee:theoretical-projects/benchmark/language-study-early-history-research-2026-12-31.md`: the
   row « Futhark, Idris; liquid types | c3-types.org:186-188 » should read « Futhark, Dex » (the Org lines name Futhark
   and Dex, not Idris).
6. Corpus `SEG-oHearnObjectsInterferenceYoneda1995` gives DOI 10.1016/S1571-0661(04)00013-6
   (`dep:docs/recherche/corpus.md:5634-5636`); OpenAlex matches the title to 10.1016/s1571-0661(04)00027-1
   (« likely »). *Proposal*: check before any citation.

### 4.2 Proposed rows (NOT written to the data; French values; new values flagged)

`language.csv`

```csv
name,year,reference,memorymng,memorymodel,runtime,datamodel,paradigm,origins,note_identite,statut_trace,type_entite,inconnus_restants
Futhark,"2017 (article de référence)","Troels Henriksen, Niels G. W. Serup, Martin Elsman, Fritz Henglein et Cosmin E. Oancea, « Futhark: Purely Functional GPU-Programming with Nested Parallelism and In-Place Array Updates », PLDI 2017, DOI 10.1145/3062341.3062354",unicité,inconnu,transpilation,array,fonctionnel,Clean; Haskell; NESL; Standard ML,"compilateur optimisant qui produit du code OpenCL pour GPU, selon l'article",spec-prose,inspiration,"Année de création, gestion mémoire à l'exécution non vérifiée, unicité seule attestée par l'article"
Dex,2021,"Adam Paszke, Daniel D. Johnson, David Duvenaud, Dimitrios Vytiniotis, Alexey Radul, Matthew J. Johnson, Jonathan Ragan-Kelley et Dougal Maclaurin, « Getting to the Point: Index Sets and Parallelism-Preserving Autodiff for Pointful Array Programming », *Proceedings of the ACM on Programming Languages* 5, ICFP, 2021, DOI 10.1145/3473593",inconnu,inconnu,inconnu,array,fonctionnel,APL; Futhark; Haskell,"tableaux comme fonctions mémoïsées sur des ensembles d'indices typés",spec-prose,inspiration,"Régime mémoire, mode d'exécution et filiation d'implantation non vérifiés"
Clean,"1987 (langage), 1993 (types d'unicité)","Rinus Plasmeijer et Marko van Eekelen, *Functional Programming and Parallel Graph Rewriting*, Addison-Wesley, 1993",GC; unicité,heap,compilé natif,autre précisé,fonctionnel,logique linéaire de Girard,,spec-prose,inspiration,"Article de référence sur l'unicité à confirmer, Barendsen et Smetsers 1993 correspondance incertaine"
Koka,2014,"Daan Leijen, « Koka: Programming with Row Polymorphic Effect Types », MSFP 2014, EPTCS 153, DOI 10.4204/EPTCS.153.8",inconnu,inconnu,inconnu,autre précisé,fonctionnel,monades de Moggi,,spec-prose,inspiration,"Présent à #352 seulement, absent de main ; régime mémoire non vérifié"
Halide,2013,"Jonathan Ragan-Kelley et autres, « Halide: A Language and Compiler for Optimizing Parallelism, Locality, and Recomputation in Image Processing Pipelines », PLDI 2013, DOI 10.1145/2491956.2462176",inconnu,inconnu,inconnu,array,autre précisé,,"langage embarqué, séparation algorithme et ordonnancement",hors-spec-seulement,inspiration,"Trace limitée aux conversations et à un fonds Zotero, aucun état de la spec ne le nomme"
Miranda,1985,"David Turner, « Miranda: A non-strict functional language with polymorphic types », FPCA 1985, LNCS 201, DOI 10.1007/3-540-15975-4_26",,,,,,,,antécédent externe,antecedent_externe,
ISWIM,,,,,,,,,,antécédent externe,antecedent_externe,
λ-calcul simplement typé de Church,,,,,,,,,,antécédent externe,antecedent_externe,
système F,,,,,,,,,,antécédent externe,antecedent_externe,
logique linéaire de Girard,,,,,,,,,,antécédent externe,antecedent_externe,
monades de Moggi,,,,,,,,,,antécédent externe,antecedent_externe,
théorie des types quantitative d'Atkey,,,,,,,,,,antécédent externe,antecedent_externe,
NESL,,,,,,,,,,antécédent externe,antecedent_externe,
APL,,,,,,,,,,antécédent externe,antecedent_externe,
```

Flags: no new controlled value. `APL` is listed only if the array agent has not already proposed it. Lean 4 and
Coq/Rocq are **not** proposed: they are tools of the project (implementation, mechanisation), and `type_entite` has no
value for a tool; *Proposal*: a new value `outil_de_mecanisation` if the author wants them in the data. Yon is not
proposed (identity open, no reference article); if the author confirms it: `Yon,2026,à établir,…,déclaration-seule,…`.
Granule and Haskell corrections depend on Q4.

`language_origin.csv`

```csv
language,origine,type_relation,preuve,source
LCF/ML,ISWIM,influence attestée,"Diapositives historiques : « Based on Landin's ISWIM », article historique non lu","MacQueen, Harper et Reppy, The History of Standard ML, HOPL IV, 2020, DOI 10.1145/3386336"
LCF/ML,λ-calcul simplement typé de Church,fondement théorique,"Polymorphisme de let et types principaux de Milner, sur le noyau simplement typé","Milner, A Theory of Type Polymorphism in Programming, JCSS 17, 1978, DOI 10.1016/0022-0000(78)90014-4"
ISWIM,λ-calcul de Church,fondement théorique,"Langage défini comme λ-calcul sucré, article fondateur","Landin, The Next 700 Programming Languages, CACM 9(3), 1966, DOI 10.1145/365230.365257"
Haskell,Miranda,influence attestée,"Comité de 1987, Miranda langage le plus diffusé de la classe, article historique non lu en entier","Hudak, Hughes, Peyton Jones et Wadler, A History of Haskell: Being Lazy with Class, HOPL III, 2007, DOI 10.1145/1238844.1238856"
Futhark,Clean,influence attestée,"« similar to, but simpler than the one of Clean », §3.1","Henriksen et autres, PLDI 2017, DOI 10.1145/3062341.3062354"
Futhark,NESL,contraste déclaré par les concepteurs,"Aplatissement total de NESL jugé souvent inefficace, §1","Henriksen et autres, PLDI 2017, DOI 10.1145/3062341.3062354"
Dex,APL,origine du concept,"Modèle de programmation par tableaux « introduced in APL », §1","Paszke et autres, ICFP 2021, DOI 10.1145/3473593"
Dex,Haskell,influence attestée,"Astuce de polymorphisme de la monade ST et classes de types « in the style of Haskell »","Paszke et autres, ICFP 2021, DOI 10.1145/3473593"
Dex,Futhark,contraste déclaré par les concepteurs,"Langages à combinateurs de tableaux opposés à l'indexation explicite, §2.4.1, Futhark pris comme référence de mesure","Paszke et autres, ICFP 2021, DOI 10.1145/3473593"
Clean,logique linéaire de Girard,parenté de mécanisme,"Types d'unicité rattachés à la logique linéaire par l'analyste, non vérifié dans la source","Barendsen et Smetsers, Conventional and Uniqueness Typing in Graph Rewrite Systems, FSTTCS 1993, DOI 10.1007/3-540-57529-4_42"
Koka,monades de Moggi,fondement théorique,"Types d'effets à rangées, titre seulement","Leijen, MSFP 2014, DOI 10.4204/EPTCS.153.8"
Idris,théorie des types quantitative d'Atkey,fondement théorique,"Idris 2, titre de l'article, correspondance probable","Brady, Idris 2: Quantitative Type Theory in Practice, ECOOP 2021, DOI 10.4230/LIPIcs.ECOOP.2021.9"
Granule,logique linéaire de Girard,fondement théorique,"Grades comme généralisation de la linéarité","Orchard, Liepelt et Eades, Quantitative Program Reasoning with Graded Modal Types, ICFP 2019, DOI 10.1145/3341714"
```

Flags: new `type_relation` value `contraste déclaré par les concepteurs` (the data has « influence attestée »,
« parenté de mécanisme », « fondement théorique », « origine du concept », but none for a designer-stated contrast).
The Granule row presupposes Q4. Caml → ML/CAM, Caml Light → Caml and OCaml's sources are left to the author: no
source was verified.

`relation_k7pl.csv`

```csv
language,type_relation,mecanisme,couche,preuve,origine
Granule,influence attestée,"trace : la modalité traitée comme un grade vient de Granule ; grades de ressource au sens de Granule","C1 à C3, grades","spec-prose ; spec/Spec/C3/GradedSystem.lean:24 origine du grade ; spec/Spec/C1/GerminalAxiomatics.lean:185 grades de ressource ; hors spec : EdA:8605-8606 décision de l'auteur",Influences déclarées vers K7PL
Clean,influence attestée,"trace : unicité de Lin « empruntée à Clean », mutation en place fonctionnellement pure","C1 et C3, unicité","spec-prose ; spec/Spec/C3/GradedSystem.lean:379 unicité empruntée ; spec/Spec/C1/Postulates.lean:28 types linéaires",Influences déclarées vers K7PL
Haskell,influence attestée,"trace : paresse gardée pure, accrétion d'annotations, prix de l'interface étrangère","C3, pureté","spec-prose ; spec/Spec/C1/GerminalAxiomatics.lean:38 paresse pure ; même fichier:43 accrétion ; même fichier:58-60 interface étrangère",Influences déclarées vers K7PL
Futhark,comparaison déclarée,"trace : confirmation de la dépendance pragmatique, mise à jour en place par analyse d'unicité ; hors spec, union des restrictions des cibles contre restrictions localisées par couche","C3, contraintes de valeur","spec-prose ; spec/Spec/C3/ValueConstraints.lean:34-36 confirmation sans clé ; hors spec : docs/recherche/corpus.md:5878-5904 au dépôt 93468086, Spec:860 et Spec:1066",Influences déclarées vers K7PL
Dex,comparaison déclarée,"trace : élimination des vérifications de bornes par indices typés sans dépendance complète","C3, contraintes de valeur","spec-prose ; spec/Spec/C3/ValueConstraints.lean:35-36 confirmation sans clé ; hors spec : Spec:861 et Spec:980",Influences déclarées vers K7PL
Koka,mention de tradition,"trace : effets décrits par rangées polymorphes, étalon d'implantation des effets","C2, effets","spec-prose à #352 seulement ; spec/Spec/C2/AlgebrasCoalgebrasAndFixedPoints.lean:558 à ee7cc707",Influences déclarées vers K7PL
Halide,influence hors spec,"trace : séparation algorithme et ordonnancement annoncée au chapitre 6, absente des états du dépôt","C6, compilation","hors-spec-seulement ; Spec:861, Spec:982, Spec:1066 ; EdA:3833-3834",Influences déclarées vers K7PL
```

Flags: all `type_relation` values exist. Line references are at main (`4e4a401e`) except where marked. The Futhark
and Dex rows say « comparaison déclarée » because the spec's own word is « confirment »; the register's value
« confirmation » is not a controlled value. If Q4 keeps Haskell as a witness, the Haskell row still holds (the data
allows several roles in `relation_k7pl.csv`).

## 5. Open questions and human actions

1. **Q1 « yon »** (*HUMAN ACTION REQUIRED*). Which is meant: the Yon language, Yoneda, Yona, or another name (§3.6)?
   If Yon: where was it studied (no trace in the materials), and should a site-only source be admitted?
2. **Q2 Futhark and Dex keys** (*HUMAN ACTION REQUIRED*, spec change): the C3 sentence has no key in any state since
   `72ed0100`. Candidate keys: Henriksen et al. 2017 (DOI 10.1145/3062341.3062354) and Paszke et al. 2021 (DOI
   10.1145/3473593), both verified; add rows to `theory-sources.md`? At #352 the sentence now follows the Vmap rule
   (`352:C3/ValueConstraints.lean:46-50`), sixteen lines after Xi–Pfenning (`:32`), so « l'économie » has lost its
   antecedent (*Interpretation*, editorial).
3. **Q3 the corpus delimiter argument** (*Proposal*, author decision): the drafting voice wrote « À écrire au corps »
   for Futhark's « union des restrictions » argument (`dep:docs/recherche/corpus.md:5890`); it never reached the spec.
   Keep it as research, or bring it to C1/C5 with the 2017 paper as source (the fiche itself is « non citable »)?
4. **Q4 Granule and Haskell** (*HUMAN ACTION REQUIRED*): retype them as `inspiration`/`spec-prose`, keep them as
   memory-prototype witnesses, or both (one `language.csv` row cannot carry two `type_entite` values)?
5. **Q5 calculus nodes**: admit STLC, System F, linear logic, Moggi monads and QTT as `antécédent externe` rows, as
   « CBPV de Levy » and « théorie des types de Martin-Löf » already are? Coordinate names with the other family
   reports (« λ-calcul de Church » is used by the Lisp report).
6. **Q6 CALC-14**: the reference calculus of the pure fragment; #352 names only the monomorphic STLC after erasure; the
   calculi notes ask also for System F (`cf:61`).
7. **Q7 tools**: should Lean 4, Coq/Rocq and Agda-as-tool enter the data (new `type_entite` value), or stay out?
8. **Q8 Halide**: the conversation reports an integration into chapter 6 (Spec:1066) that no repository state
   carries. Was it dropped deliberately?
9. **Q9 other array languages**: Accelerate, SaC, Lift, Remora, NESL have no trace; were they studied (the request says
   « d'autres langages de même nature »)?

Remaining unchecked: the HOPL histories of Standard ML, Haskell and F# in full; Caml and Caml Light sources; Futhark's
runtime memory management and creation year; Dex's implementation lineage; Girard 1972, Howard 1980, Lambek 1980; the
pronunciation « yon » for Spivak's `y`; Yon's authorship and history beyond its June 2026 post.
