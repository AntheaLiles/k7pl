<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Genealogy of the array family studied by K7PL

> **Provenance.** An AI assistant prepared this research on 31 December 2026, at the author's request
> (« il faut approfondir à tous les autres langages » ; « il est tout a fait possible de tracer la
> généalogie ne serait-ce qu'au regard de la fondation des calculi »). Every recommendation is a proposal for the author to ratify; nothing here is decided.
> Local working paths were replaced by the branch and commit they denote. The *declared-only list* is the
> 33 languages of [`genealogy-data/language.csv`](genealogy-data/language.csv) whose evidence is
> « déclaration-seule », joined with their rows in `relation_k7pl.csv` and `language_origin.csv`, in
> code-point order of names; it was extracted for this research and is not committed. Helper scripts are
> not committed either; each computed figure states what it was computed from.

Provenance: read-only research on main `4e4a401e` (full history), #335 `31e10576`, #361 `94ecb7ee`,
#352 `ee7cc707`, #356 `cb8315fd`, the notes archive, the four printed conversations, OpenAlex and the web.
Nothing was written outside this report.

## 0. Scope and conventions

- **Family.** APL and its descendants and cousins, plus the array-oriented languages the project names. Futhark,
  Dex and the Yoneda reading belong to the ML/types report: here they are cross-referenced only (§1.4, §3).
  Forth, Factor and colorForth belong to the concatenative report. SNOBOL, Lisp and logic languages are out of scope.
- **States read.**
  - Normative text: main `4e4a401e` and #352 `ee7cc707`. #352's κ and combinatory-logic passages are not on main.
  - Questionnaire answers: #335 wiki at `31e10576`.
  - Genealogy data: #361 `94ecb7ee`. Theory inventory: #356 `theory-sources.md` and `notation-and-theory-coverage.md`.
  - Early material: the August–September deposit `93468086`: `docs/recherche/corpus.md`, `questions.md`,
    `manques.md`, `arc-g-*.md`, `docs/methode/*` and the Org manuscript.
- **Layers.** In every state read, layer 3 is `[ ]`, pure. The Org manuscript at `93468086` already says
  « `pure` … pour tout bloc de couche 3 » (`93468086:archives/manuscrit-org/chapitres/c5-syntaxe.org:72`), and its
  nesting `{ ( [ ] ) }` (`:48`) puts layer 3 innermost. The older « .67 files for tacit code » numbering of the
  author's K archive is superseded (#335 `wiki/research.md:4068`). Old texts are dated where cited.
- **Not read.**
  - The 8,236-line corpus end to end. I read only the array fiches: T-58, April, Slap, Hoekstra, Brown, Saal and
    the APL history fiches.
  - The full texts of Hui & Kromberg 2020 and Hoekstra 2022. For Hoekstra 2022 I read the abstract; the ACM PDF
    answered 403.
  - The ISO APL standards.
- **Labels.** *Fact* means observed at the place cited. *Interpretation* is my reading. *Proposal* is undecided.
  Relation kinds: designer-attested influence; implementation lineage; dialect/standard membership; mechanism kinship
  claimed by an analyst; homonymy.
- **Earlier reports.** This report extends the declared-filiations, history, conversation and identity reports on
  #361; it does not repeat them. In particular, the Kap correction already made in
  `declared-filiations-18-33-research-2026-12-31.md:51-86` is not redone.

## 1. Calculus anchor

### 1.1 Anchor nodes, with primary sources (all checked on 31 December 2026)

| # | Node | Nature | Primary source (checked) |
|---|---|---|---|
| N1 | Iverson's notation | notation, not a calculus | Iverson, *A Programming Language*, Wiley 1962. A conference paper of the same title, AFIPS SJCC 1962, has DOI 10.1145/1460833.1460872. Iverson, « Notation as a Tool of Thought », CACM 23(8), 1980, DOI 10.1145/358896.358899 |
| N2 | Iverson's operators (higher-order functions on functions) | algebra of operators | Iverson, « Operators », TOPLAS 1(2), 1979, DOI 10.1145/357073.357074 |
| N3 | More's array theory (nested rectangular arrays) | axiomatic theory | T. More, « Axioms and Theorems for a Theory of Arrays », IBM J. Res. Dev. 17(2), 1973, DOI 10.1147/rd.172.0135 |
| N4 | Brown's nested arrays | data model | J. A. Brown, *A generalization of APL*, thesis, Syracuse; OpenAlex W2474185692 gives 1972, the data gives « dès 1971 ». Brown, « A Development of APL2 Syntax », IBM J. Res. Dev. 29(1), 1985, DOI 10.1147/rd.291.0037 |
| N5 | Mullin's Mathematics of Arrays (ψ-calculus) | algebra of shapes and indexing | L. Mullin, *A Mathematics of Arrays*, PhD, Syracuse University, 1988 (OpenAlex W1482763887, no DOI). Mullin and Jenkins, « Effective data parallel computation using the Psi calculus », *Concurrency: Practice and Experience* 8(7), 1996, DOI 10.1002/(sici)1096-9128(199609)8:7<499::aid-cpe230>3.0.co;2-1 |
| N6 | Combinatory logic | calculus without bound variables | Schönfinkel, « Über die Bausteine der mathematischen Logik », Math. Ann. 92, 1924, DOI 10.1007/BF01448013. Curry, « Grundlagen der kombinatorischen Logik », Amer. J. Math. 52(3), 1930, DOI 10.2307/2370619. Curry and Feys, *Combinatory Logic* I, 1958 (OpenAlex record) |
| N7 | Backus's FP, an algebra of programs | function-level calculus | Backus, « Can programming be liberated from the von Neumann style? », CACM 21(8), 1978, DOI 10.1145/359576.359579 |
| N8 | Hook and fork (« phrasal forms ») | combinators chosen by the designers | McDonnell and Iverson, « Phrasal forms », APL89, *APL Quote Quad* 19(4), 1989, DOI 10.1145/75144.75172 |
| N9 | Function rank | operator on cells | Bernecky, « An introduction to function rank », APL88, DOI 10.1145/55626.55632. Hui, « Rank and uniformity », APL95, DOI 10.1145/206913.206968 |
| N10 | Static rank polymorphism (Remora) | typed calculus with shape indices | Slepak, Shivers and Manolios, « An Array-Oriented Language with Static Rank Polymorphism », ESOP 2014, LNCS 8410, p. 27-46, DOI 10.1007/978-3-642-54833-8_3. Same authors, « The Semantics of Rank Polymorphism », arXiv:1907.00509 (preprint) |
| N11 | κ-calculus (first-order fragment of cartesian categories) | categorical calculus | Lambek, « Functional completeness of cartesian categories », Ann. Math. Logic 6, 1974, DOI 10.1016/0003-4843(74)90003-5. Hasegawa, CTCS 1995, LNCS 953, DOI 10.1007/3-540-60164-3_28 |
| N12 | Categorical combinators / CAM | abstract machine | Cousineau, Curien and Mauny, *Sci. Comput. Program.* 8(2), 1987, DOI 10.1016/0167-6423(87)90020-7. An FPCA 1985 version exists, DOI 10.1007/3-540-15975-4_29 |
| N13 | Shape theory | categorical semantics of shape | C. B. Jay, « A semantics for shape », *Sci. Comput. Program.* 25, 1995, DOI 10.1016/0167-6423(95)00015-1 |
| N14 | Naperian, or representable, functors | category theory of arrays | Gibbons, « APLicative Programming with Naperian Functors », ESOP 2017, LNCS, p. 556-583, DOI 10.1007/978-3-662-54434-1_21 |
| N15 | BCK combinators | resource-restricted combinatory logic | Hindley, « BCK-combinators and linear λ-terms have types », TCS 64(1), 1989, p. 97-105, DOI 10.1016/0304-3975(89)90100-X (found by web search; full text not read) |

What the sources say:

- **N8, designer-attested link to combinatory logic** (*Fact*, jsoftware.com reprint of the paper, fetched 31 December
  2026). The paper states: « In combinatory logic one of the most useful primitive combinators is designated by S
  [Sch24] »; « Curry defines Sfgx in prefix notation to be fx(gx) »; and, for the fork with catenation, « we obtain the
  equivalent of Backus's construction form ». Its references cite Schönfinkel 1924, Curry–Feys–Craig 1974 and Backus
  1978. This is the edge `J → combinatory logic` (designer-attested) and `J → FP` (designer-attested).
- **N14** (*Fact*, PDF text, §3). « [17] calls a Naperian functor, also known as a representable functor; that is, a
  container of fixed shape. Functor f is Naperian if there is a type p of 'positions' such that f a ≃ p → a ». The
  paper places APL and J (« Array-oriented programming languages such as APL [21] and J [23] ») and Remora in this
  frame. It also says that « the structure of multi-dimensional data is inherently a matter of Naperian applicative
  functors ».
- **Hoekstra 2022**, ARRAY, DOI 10.1145/3520306.3534504, abstract only (*Fact*). J « embeds a significant subset of
  combinatory logic », and the paper « look[s] at the existence of combinators in … Dyalog APL, J and BQN ». This is
  an analyst's mechanism kinship, not designer attestation.
- **Bird names.** No source I could read gives the bird names, for example Starling for S or Phoenix for the fork.
  Smullyan, *To Mock a Mockingbird*, 1985, exists (OpenAlex W103731158). The bird naming is therefore an open item
  (§5).
- **BQN's tutorial.** BQN's own combinator tutorial names no logician (*Fact*, mlochbaum.github.io, « BQN Tutorial:
  Combinators », fetched). Its definition: « A combinator is a function or modifier that produces its result from its
  inputs purely by applying functions to arguments ».

### 1.2 Edges from calculus to the first languages

*Fact* unless marked.

| Edge | Kind | Source |
|---|---|---|
| APL (1962/1966) → N1 | notation-to-language: Iverson's book precedes the APL\360 implementation of 1966 | Falkoff & Iverson 1978, DOI 10.1145/960118.808372; Hui & Kromberg 2020 abstract (APL implemented in 1966, paraphrased) |
| APL operators → N2 | designer's formalisation | Iverson 1979 |
| APL2 → N3, N4 | data model (nested arrays) | Brown 1985; Brown & Crowder 1991, DOI 10.1147/sj.304.0433 (already in the data) |
| Second-generation APL → general arrays | split into APL2 « floating » arrays and SHARP APL « grounded » arrays | Hui & Kromberg 2020, abstract (verified) |
| Nial → N3 | data model, reported | Jenkins, Glasgow & McCrosky, *IEEE Software* 3(1), 1986, DOI 10.1109/ms.1986.232432. Its abstract lists a « lambda-free » style. The More basis is reported only by secondary pages (APL Wiki, Wikipedia): RECORD-ONLY at the citation rule |
| J → N6, N7 via N8 | designer-attested combinators | McDonnell & Iverson 1989 |
| J, Dyalog APL, BQN → N6 | analyst kinship | Hoekstra 2022 |
| Psi-compiler line → N5 | algebra to compiler | Mullin & Jenkins 1996. *Interpretation:* no K7PL member descends from it. It is a theory anchor only |
| Remora → N10 | calculus of rank polymorphism | Slepak et al. 2014 |
| APL, J, Remora → N14 | analyst's categorical reading | Gibbons 2017 |
| Typed first-order trains → N11 | analyst's anchor proposed for K7PL | notes archive, `k7pl-ancrage-calculi-par-calcul.md:177-189`; adopted by #352 (§1.3) |

*Interpretation, the backbone node to register.* Combinatory logic (N6) is the shared calculus node with the Lisp/λ
and concatenative families: Backus's FP ties it to the function-level line, CAM ties it to ML compilation, and Joy
ties it to the concatenative line, which is the concatenative agent's to source. Category theory enters through N11,
N12 and N14. N14 is the same object as K7PL's `eq:yoneda-tableau` (§1.3), which the ML/types report owns. Array
theory (N3) and the Mathematics of Arrays (N5) are family-specific roots with no λ-calculus ancestor.

### 1.3 How K7PL anchors to these today

*Facts.*

- **Glyphs are library macros, not syntax.**
  - main `spec/Spec/C5.lean:53-55`: « Ils ne constituent pas des primitives syntaxiques, mais des macros de la
    bibliothèque standard ».
  - main `C5.lean:71` and #352 `C5.lean:69`: « Les glyphes tacites hérités d'APL, de BQN et d'Uiua relèvent de cette
    couche de bibliothèque ».
  - main `C5.lean:75-77` and #352 `:73-74`: Iverson 1980 « motive l'exploration des glyphes tacites de la couche 3,
    sans démontrer à elle seule leur supériorité ergonomique ».
- **Train semantics.**
  - main `C5/SpecialisedNotations.lean:43-49`: « un train $`(f\;g)` de deux mots monadiques dénote
    $`\lambda x.\, f(g(x))`, un train $`(g\;h)` dont $`g` est dyadique et $`h` monadique dénote
    $`\lambda x.\, x\; g\; (h\,x)` ».
  - #352 `:43-47` rewrites this: « `[g h]` dénote $`x\mapsto g(x,h(x))` … Le second assemblage emploie deux fois la
    même entrée. Son arité seule ne donne aucun droit de copie ».
- **κ anchor (#352 only).**
  - #352 `C5/SpecialisedNotations.lean:49-78`: « Lambek étudie la complétude fonctionnelle des catégories
    cartésiennes » (`lambekFunctionalCompleteness1974`); « Hasegawa distingue le calcul contextuel κ et le calcul
    fonctionnel ζ » (`hasegawaDecomposing1995`).
  - A worked compilation of `[sub neg]` to « $`\mathrm{sub}\circ\langle\mathrm{id},\mathrm{neg}\rangle` ».
  - Two limits: « Les deux lectures de $`x` utilisent la structure cartésienne de la couche 3. Le même schéma ne peut
    recopier une capture affine de couche 2 ni une ressource linéaire de couche 1 » (`:67-68`), and « Le calcul κ seul
    ne justifie ni cet abaissement ni la terminaison » (`:78`).
  - First committed at `4727b105` (2026-12-28).
- **Combinatory-logic anchor (#352 only).**
  - #352 `C6/VerificationAndTestStrategies.lean:62-74`: « La logique combinatoire de Schönfinkel et Curry étudie
    l'élimination des variables liées » (`schoenfinkelBausteine1924`, `curryGrundlagen1930`).
  - CAM (`cousineauCategoricalAbstractMachine1987`) and Curien (`curienSemanticsSyntax2022`).
  - A `PUSH CAR SWAP CDR CONS` example, and « Former deux copies de l'entrée par `PUSH SKIP SWAP SKIP CONS` suppose la
    contraction » (`:74`).
  - Passage first committed at `d00db2f2` (2026-12-28); the keys at `a3f2b304` (same day). main has no κ, Lambek-1974, Hasegawa-1995 or Schönfinkel key.
- **Train assembly rule.**
  - main `C5/UniversalSExpressions.lean:187-205` and #352 `:186-204`: « C'est encore l'arité de chaque mot, et non la
    longueur du train, qui décide de son assemblage, comme dans FIXAPL » (`lockwoodFIXAPL`). The prefix reading
    follows: « chaque mot prend ses opérandes à sa droite » (main `:195`).
  - « il s'exécute de droite à gauche sur la pile, où toute exécution de couche 3 a lieu » (main `:189-190`).
- **Rank and cells.** main and #352 `UniversalSExpressions.lean:242`: « appliquer une fonction cellule par cellule,
  un modifieur de train (`rank`) ». No source and no language is named there. The #335 research behind it is J's
  `u"n` (`wiki/questions.md:1881-1888`).
- **Array as a function from a finite type** (ML/types report owns this).
  - main `C2/AdjunctionsAndEnrichment.lean:66-75` (#352 `:66-75`): `eq:yoneda-tableau`,
    « $`\text{Hom}(\text{Fin}(n), T) \cong \dots \cong T^n = \text{Vec}(n,T)` ».
  - « l'intuition centrale du lemme de Yoneda ».
  - Indexed containers: `altenkirchIndexedContainers2009`.
  - Reused at main `C6/WhatTheSolverReturns.lean:304` (#352 `:312`).
  - The ML/types report owns the Yoneda anchor. Gibbons 2017 (N14) states the same isomorphism for APL-style arrays
    and is not cited (§5).
- **Stack reading.** main `C4/LocalScale.lean:175-176` (#352 `:190-191`) makes the tacit writing of layer 3
  « héritée de la tradition Forth/Factor ». That edge is the concatenative report's.
- **#356 rows.**
  - `theory-sources.md:84`: « Combinatory logic and categorical machines | 4 | C5, C6 », keys `cousineau…1987`,
    `curryGrundlagen1930`, `lambekFunctionalCompleteness1974`, `schoenfinkelBausteine1924`.
  - `:85`: « κ-calculus | 1 | C5 » (`hasegawaDecomposing1995`).
  - `:92`: « Containers and indexed containers ».
  - `:194`: « Yoneda lemma … | `C2/AdjunctionsAndEnrichment.lean:63` … | used | — | Mac Lane 1971 | proposed ».
  - `:379`: « Array languages and tacit notation | 8 | C1, C5 », filed under « Cited works that are not theories ».
  - `notation-and-theory-coverage.md:87-88`: κ is a « direct neighbour », L3. Combinatory logic is a « useful
    contrast, demonstration required », L3.
- **What the calculi notes say** (notes archive).
  - `k7pl-ancrage-calculi-par-calcul.md:177-189` (κ): « voisin direct, opportunité nommée. Les fragments compilés,
    trains concaténatifs de couche 3 à arité typée, lecture préfixe, vivent dans ce voisinage »; « Nommer κ comme
    candidat exact du fragment premier ordre, ou dire en quoi les trains s'en écartent ».
  - `:191-201` (combinatory logic): « contraste utile … la question de la représentation sans variables est présente
    sans son calcul classique ».
  - A working digest of the calculi notes (not committed) records the #352 adoption at
    `C5/SpecialisedNotations.lean:51-55` and `C6/…:63-65` (`:171`), and CALC-21 (`:242`).

### 1.4 Gaps and layer mapping

**Gaps.** *Fact*: none of these appear in main, #352 or #356:
- More 1973, Mullin 1988, Bernecky 1988, Slepak et al. 2014, Gibbons 2017 or McDonnell–Iverson 1989;
- a « Psi », « rank polymorph » or « Naperian » term;
- an « array theory » or « Mathematics of Arrays » term. A `git log --all -G` over the history has zero commits for
  each.

The Zotero holdings include `schenckAUTOMAPInferringRankpolymorphic2024` (Schenck et al., PACMPL 2024,
DOI 10.1145/3689774, the Futhark group) under « B types-preuves » (`93468086:archives/outillage-org/donnees/arcs.json`).
This is a holding, not a reading: zero corpus hits.

**Layer mapping.**
- *Interpretation.* K7PL's two-word train with a dyadic head, `[g h]` ↦ x ↦ g(x, h(x)), is Curry's S as
  McDonnell–Iverson define it (« Sfgx … fx(gx) »). The monadic chain `[f g]` is plain composition. S duplicates its
  argument. #352 itself says that this needs contraction and is admissible only because layer 3 is cartesian
  (`:46`, `:67-68`; `C6/…:74`).
- *Proposal*, a mapping for the author to judge. L3 `[ ]` allows the full S/K/I fragment, or κ, which is cartesian.
  L2 `( )`, affine, allows at most BCK, where each argument is used at most once (Hindley 1989 for the BCK side).
  L1 `{ }`, strictly linear, allows at most BCI. The BCI attribution still needs a checked primary source. On this
  reading the array family's tacit combinators sit in L3 only. This is what main says by placing glyphs and trains in
  layer 3, but no source on main says it.

## 2. Family tree

Dates are first implementation or definition; « n.v. » marks a year I did not verify (the data leaves these years empty).
« Data » means the edge is already a `language_origin.csv` row on #361.

| Language (year) | → Ancestor | Relation kind | Source | Data |
|---|---|---|---|---|
| APL (1962 notation; 1966 APL\360) | Iverson's notation (N1) | notation to language | Iverson 1962; Falkoff & Iverson 1978 | yes, as « notation mathématique et algèbre matricielle » |
| APL\360 (1966) | APL | first implementation | Hui & Kromberg 2020 abstract gives 1966; the name APL\360 for it is not checked in a text I read (Falkoff & Iverson 1978 body not read) | **missing** (no row) |
| SHARP APL (n.v.) | APL\360 | implementation lineage; « grounded » arrays | Hui & Kromberg 2020 | row exists, no origin |
| APL2 (1984) | APL; Brown (N4); More (strand) | descent; data model | Brown & Crowder 1991; Brown 1985 | yes |
| APL2 | More's array theory (N3) | data-model influence | More 1973 (*Interpretation*: the « notation en brins » row may be meant for this) | partly, open (§5) |
| Dyalog APL (n.v.) | APL2-style « floating » camp | dialect membership, to verify | Hui & Kromberg 2020 body, not read | row exists, no origin |
| GNU APL (n.v.) | APL2; ISO/IEC 13751 | dialect/standard membership, to verify | RECORD-ONLY (implementation documentation, not read) | row exists, no origin |
| Nial (1979-1982; article 1986) | More's array theory (N3) | data-model foundation | Jenkins et al. 1986 for the language; More basis RECORD-ONLY | **missing** |
| A+ (n.v.) | APL | Whitney at Morgan Stanley | Hui & Kromberg 2020 (as cited by the data for K) | row exists, no origin |
| prototype d'Arthur Whitney (n.v.) | APL | implementation trigger for J | Hui & Kromberg 2020 | yes (J origin) |
| J (1990) | SHARP APL; FP (N7); FL; Whitney's prototype | descent; designer-attested influence | Hui et al. 1990, DOI 10.1145/97808.97845; Hui & Kromberg 2020 | yes |
| J | combinatory logic (N6), hook = S | designer-attested | McDonnell & Iverson 1989 | **missing** |
| K (1993) | SHARP APL branch; A+; Scheme | cousin of J; predecessor; influence | Hui & Kromberg 2020 abstract (« two new cousins … descended from the SHARP APL family tree: J … and k »); Whitney 1993 | yes, but K → APL, not → SHARP APL (§4) |
| q / kdb+ (n.v.) | K | implementation on k | RECORD-ONLY; Whitney & Shasha, SIGMOD 2001, DOI 10.1145/375663.375783, is about kdb, not q | **missing** |
| ZPL (n.v.) | — | region-based data-parallel array language; Chapel's ancestor | Snyder, HOPL III 2007, DOI 10.1145/1238844.1238852 | row exists, no origin; Chapel → ZPL yes |
| MATLAB (n.v.) | Fortran (LINPACK/EISPACK) | influence | Moler & Little, HOPL IV 2020, DOI 10.1145/3386331 (abstract not read here) | row exists, no origin |
| Julia (2012, data) | MATLAB; Fortran; Lisp; Scheme; Dylan | attested influence | Bezanson et al., *SIAM Review* 59(1), 2017 (as in the data) | yes |
| Remora (2014) | APL/J rank (N9); N10 | calculus for rank polymorphism | Slepak et al. 2014 | not a project member |
| BQN (2020) | APL; J; Dyalog APL; A+ | declared family; tacit influence | Hoekstra 2022; author's docs | yes |
| BQN | combinatory logic (N6) | analyst kinship | Hoekstra 2022 | **missing** |
| CBQN | BQN | implementation; the author names it for layer 3 | #335 `wiki/questions.md:7596` | missing; perhaps an alias |
| Kap (2020) | APL; GNU APL; BQN; Lisp | declared dialect; author's starting point | Mårtenson post (labelled weak) | yes |
| Uiua (2023) | APL; BQN; J; Forth | declared influences | Uiua docs 0.18.0 | yes |
| FIXAPL (no date) | APL; BQN; Uiua | declared influence | README: « FIXAPL is a simple programming language inspired by APL, BQN, and Uiua » (fetched 31 Dec) | **missing**; the language row has empty origins |
| FIXAPL | Kap; J | contrast on trains | README: « In Kap, all functions in a train are combined as atops, and forks are declared explicitly »; « In J, the 2-train is the hook, the 3-train is the fork » | **missing** |
| April (Common Lisp library) | APL | « compiles a subset of APL into Common Lisp » (quoted in the corpus) | `93468086:docs/recherche/corpus.md:6884-6886` (repository quote, grey literature) | **missing** |

Notes:

- **The SHARP APL / APL2 split is the family's main fork.** *Fact*: Hui & Kromberg 2020 abstract, verified. J and k
  descend from SHARP APL ("grounded" arrays); most implementations followed APL2's "floating" arrays. BQN and Uiua
  are declared descendants (the data's sources). *Interpretation*: K7PL sits nearer the grounded, flat-with-boxes
  side through BQN and J. Nothing in the spec takes a position on floating against grounded arrays. A search for
  `floating|grounded|flottant` turned up only unrelated hits.
- **More's two rows.** The data has « notation en brins de Trenchard More » (strand notation) as an influence on
  APL2. More 1973 is an axiomatic theory, not a notation. Whether the strand notation is More's is an open question
  (§5).
- **Nial** is the direct language of More's theory. Mullin's ψ-calculus (N5) was developed in More's line: Mullin
  1988 is a Syracuse thesis, and Mullin & Jenkins 1996 is co-written with Nial's designer. *Interpretation*: the
  co-authorship is a fact; a supervision link is not established.

## 3. What the project studied

Dates are the date of the material. Layers are in the state cited.

**APL.**
- Early corpus, Aug–Sep 2026 (`93468086`):
  - T-58 « SOIXANTE-DEUX ANS D'APL EN TROIS ARTICLES » (`corpus.md:7361-7493`): Iverson 1979/1980, Falkoff & Iverson
    1978 and Hui & Kromberg 2020.
  - What was taken: Hui & Kromberg's operator arithmetic (« `n + n²/2` … `n + n³/4` », `:7463`). The k heuristic
    (`:7465-7467`). The rule « aliaser l'OPÉRATEUR, pas les fonctions dérivées » (`:7488`).
- QH-4: « Les langages à jeu de glyphes — APL, J, K, BQN, Uiua — ont-ils une histoire commune » (`questions.md:1677`).
- The Org manuscript (`c5-syntaxe.org:32`): « les glyphes tacites de la couche 3, hérités à travers APL puis BQN et
  Uiua ».
- Today: main and #352 C5 (lineage, Iverson 1980); `SpecialisedNotations.lean:54-56` (#352 `:85`), the vocabulary retrospectives;
  `:154-155` (#352 `:174-175`), the Saal 1978 contrast on staticity, « la syntaxe d'une instruction après exécution peut
  différer ».
- Layer: L3, glyphs as library. **Contrasted:** APL's dynamic syntax and its ambivalence. Ambivalence was refused by
  P-1, fixed arity: « *P-1 refuse la surcharge* » (`corpus.md:7106`).

**APL2.**
- Brown 1985 was read (fiche at `corpus.md:330`). It gave « LA RÈGLE D'APL2 », added on 28 August:
  « DEVANT UN CAS QU'UNE RÈGLE NE COUVRE PAS, CHERCHER D'ABORD LA MESURE QUI RENDRAIT LA RÈGLE INUTILE »
  (`93468086:docs/methode/protocole.md:97-99`).
- Today: main and #352 `C1/GerminalAxiomatics.lean:27-28`, a precedent of method. The layer is transverse; this was
  taken for method, not for notation.

**SHARP APL, APL\360, Dyalog APL, GNU APL.**
- No text of the project studies them as such. Searches over all history (`git log --all -G`), the corpus, the #335
  wiki, the notes and the conversations:
  - « SHARP APL », « APL\360 », « GNU APL »: first trace `d0563c6f` (2026-12-31, the genealogy data).
  - « Dyalog »: one corpus line, `corpus.md:7463`, quoting Hui & Kromberg: « Dyalog l'a effectivement évité pour
    l'opérateur `⌺` ».
- Status for each without a trace: « déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux
  disponibles ». They exist only as antecedent rows.

**A+.** Data only (BQN and K origins). Same no-trace status.

**J.**
- Corpus `:7490`: « LA VOIE MOYENNE EXISTE — J, et son schéma d'orthographe ».
- #335 questionnaire, October 2026:
  - trains (`questions.md:2908`);
  - rank `u"n` (`:1881-1888`, `:3140`), now the `rank` modifier at main `UniversalSExpressions.lean:242`, unattributed;
  - Agenda `@.` beside BQN's Choose (`:3613-3624`, VOC-2026-10-28-038);
  - `0 : 0` heredoc, rejected for colliding forms (`:1215-1217`).
- The author's lineage statement of 12 November: « CBQN, Uiua, KAP, J, FIXAPL ».
- Layer: L3. J is not named in the spec.

**K (array language).**
- Corpus `:7465-7467`, the k heuristic (« si une fonction est primitive en k, consommant la ressource la plus
  précieuse de Whitney »). QH-4.
- main `wiki/research.md:2630`: « the APL/J/K/BQN/Uiua notational tradition ».
- Homonymy: the K framework. « K, checked on 2026-10-27 with K 7.1.337 » (#335 `wiki/research.md:1432`) is the K
  framework, not Whitney's K.
- Layer: L3. Taken: an admission heuristic, as research input only.

**q / kdb+.** No trace. Searches: `kdb`, `\bq\b` (not searchable), `Kx`, « Q for Mortals ». The three `kdb` commits
match « RethinkDB » (`corpus.md:6188`). Status: « déclaration de l'auteur du 31 décembre 2026, sans trace dans les
matériaux disponibles ».

**Nial.** No trace: `git log --all -G Nial` returns zero commits; the notes, conversations and #335 wiki have no hit.
Same status.

**BQN.**
- Read in T-58: Lochbaum's « Problems with BQN » and « Primitive overloading » (`corpus.md:7098-7131`, `:7165-7195`).
  Taken from them: the 4-to-8-word readability limit for trains (`:7108-7112`); that tacit code is opaque to traces,
  « UNE FONCTION TACITE N'A PAS DE POSITION SOURCE » (`:7120-7122`); and that valence overloading is a glyph-budget
  constraint (`:7102-7106`).
- The early method flags: « BQN et Uiua sont absents du fonds » (`93468086:docs/recherche/arc-g-collecte.md:15`;
  `manques.md:93-101`).
- Today:
  - Choose → layer-3 `choose` (main `C5/InPractice.lean:57`, #352 `:70`);
  - modifier placement « as BQN and FIXAPL » (#335 `questions.md:3241-3266`, VOC-2026-10-28);
  - colouring by BQN's four roles (`:3113-3125`, VOC-2026-10-28-013);
  - binding glyphs `⟜ ⊸` refused because `⊸` is Girard's implication (main `C1/GlyphTable.lean:159-165`);
  - `↕` reused as `windows`, not as BQN's Range (#335 `questions.md:1531`).
- Layer: L3, reading. Taken, contrasted and rejected in turn.

**Uiua.**
- T-58 « page de conception »: seven glyph criteria; formatter (`corpus.md:7133-7161`).
- « Why doesn't Uiua have first-class functions »: macros replace them (`:7197-7213`).
- Decision (#335 `questions.md:2575`, Q-LEX-605): « Uiua stores glyphs … K7PL stores names », the inverse decision.
- The author, conversation EdA:5585-5586: « les glyphes à la BQN/Uiua, comme la recherche en logique floue est de
  l'outillage de la stdlib ».
- Layer: L3, reading.

**Kap.**
- The author on 12 November 2026 (VOC-2026-11-12-016, #335 `wiki/questions.md:7596`, committed `817b6ad0`
  2026-12-26): « La couche 3 utilise uniquement des opérateurs sur la stack issue des travaux historiques CBQN, Uiua,
  KAP, J, FIXAPL, etc. »; also `:8284`, `research.md:3095`, `:3514`.
- **New mechanism trace**, found today through FIXAPL's README: Kap combines a train as atops by default with explicit
  forks. K7PL's rule follows FIXAPL instead: atop for a monadic word, fork for a dyadic word with a word on its left.
  *Interpretation*: Kap is a contrast on train assembly. No project text draws it.

**FIXAPL.**
- Researched at the author's request (« Explore comment FIXAPL aborde le sujet », VOC-2026-10-28-004, `questions.md:2925`).
- Chosen as the train rule (Q-SPEC-309 option B, VOC-2026-10-28-012, `:3084-3108`).
- A value may end a train (`:3282-3298`).
- Infix values refused for prefix: Q-SPEC-502 and Q-SPEC-607, VOC-2026-10-28-039 (`:3627-3645`, `:4080-4100`). The
  author wrote `[abs sub 4 neg 7]`. Main `UniversalSExpressions.lean:194-198` keeps FIXAPL for assembly and prefix
  for values.
- `lockwoodFIXAPL` first appears at `c34473ae` (2026-10-28) in the branch history, and on main through the squash
  `fefdab00` (2026-11-02).
- Layer: L3, reading. Taken, with one divergence: prefix, where FIXAPL is infix.

**« prototype d'Arthur Whitney ».** Data only (J origin). No other trace. Same status.

**ZPL.** Data only (Chapel origin; `identities-keys-families-research-2026-12-31.md:848`, the PGAS list). No project
trace. Same status.

**MATLAB.** Zotero holding `molerHistoryMATLAB` (« H histoire-retours », arcs.json), not read (zero corpus hits). Data
row as Julia's origin. Same status, with the holding noted.

**Julia** (array aspect only).
- #335 and main `wiki/research.md:1344`: « Dimensions by repetition. Julia: « The number of semicolons in the
  separator specifies the particular dimension… » », set against chapter 5's « La barre verticale sépare les rangs
  d'un littéral tableau » (main `UniversalSExpressions.lean:253`).
- The numeric (`questions.md:881`, `:919`) and specialisation (`:2007`) traces are already rows.
- Layer: L3 array literals. Contrasted: K7PL uses `|`, not repeated `;`.

**Others found.**
- **April.** The corpus: « C'EST LA PREUVE D'EXISTENCE … un jeu de glyphes complet peut être une BIBLIOTHÈQUE DE
  MACROS » (`corpus.md:6884-6886`). This precedes the author's G3 decision (EdA:5579-5586).
- **Slap.** A chimera « tacite comme APL, J, K » (`corpus.md:5827-5876`); « non citable ».
- **Hoekstra's thesis** « A combinator, n-dimensional array library in Smalltalk » (`corpus.md:2184`). Cited at main `C5/WhatAMacroDeclares.lean:33` for the « ordre d'instance »
  of specialisations (`corpus.md:2184-2196`).
- **« Japl ».** EdA:158-161, rejected as grey literature. Not identified as a language.
- **« Hui ; McDonald ».** An « À explorer » note at `93468086:archives/manuscrit-org/K7_Semantique.org:1533`. «
  McDonald » is unidentified (§5).
- **Futhark and Dex** (cross-reference, ML/types report): main `C3/ValueConstraints.lean:34-35` (#352 `:48-49`);
  Spec:860, 978-980; `corpus.md:5878-5905`.

**Conversations.**
- Spec:183 and Spec:189: the assistant's plan, « 5.2 État de l'art (Iverson/APL, BQN/Uiua …) » and « glyphes et
  trains tacites (règle de Stroustrup) ».
- Spec:118: « isomorphisme de Yoneda (tableau ≅ fonction depuis un fini) ». The author answered the plan at Spec:255:
  « J'apprécie beaucoup ce plan. »
- Spec:865 and Spec:962: the tacit mean and standard deviation `+´÷≠`.
- EdA:5579-5586 is the author's G3 decision; EdA:5639-5640 is the assistant's restatement.
- No array hits in TIA or PR.

## 4. Against the genealogy data (#361 `genealogy-data/`)

**Present, as language.csv `statut_trace` / `type_entite`.**
- APL: `spec-prose` / `inspiration`
- APL2: `spec-prose` / `inspiration`
- BQN: `spec-prose` / `inspiration`
- FIXAPL: `spec-prose` / `inspiration`, origins empty, year « non établie »
- Uiua: `spec-prose` / `inspiration`
- J: `hors-spec-seulement` / `inspiration`
- « K, langage de tableaux »: `hors-spec-seulement` / `inspiration`
- Kap: `déclaration-seule` / `inspiration`
- Julia: `hors-spec-seulement` / `inspiration`
- Iverson: `auteur_reference`
- External antecedents: A+, Dyalog APL, GNU APL, SHARP APL, MATLAB, ZPL, « prototype d'Arthur Whitney », « modèle de
  tableaux imbriqués de Brown », « notation en brins de Trenchard More »

**relation_k7pl rows.** APL, APL2, BQN, FIXAPL, Uiua, Kap, J, K, Iverson, Julia. Only the rows contested below are
quoted. Example: Kap « influence déclarée sans trace | Étude déclarée par [l'auteur], aucun
mécanisme tracé dans spec ni wiki | C3 | déclaration d'auteur du 27 décembre 2026, zéro de trace vérifié ».

**Missing.** APL\360, Nial, q, CBQN (or as an alias of BQN), April, More's array theory as a theory,
Mullin's Mathematics of Arrays, combinatory logic, κ-calculus, and FIXAPL's origins.

**Rows that look wrong or stale.**
1. relation_k7pl `Kap`: « aucun mécanisme tracé dans spec ni wiki » and « zéro de trace vérifié » are false for the
   #335 wiki (`questions.md:7596`). Already flagged by `declared-filiations-18-33` §18.
2. relation_k7pl `K, langage de tableaux`: « Mention unique » holds for main's wiki only. The early corpus has the k
   heuristic (`93468086:docs/recherche/corpus.md:7465-7467`) and QH-4 (`questions.md:1677`).
3. language_origin `K → APL, « filiation attestée, cousin de J depuis SHARP APL »`: Hui & Kromberg's abstract puts k
   under SHARP APL. The J row uses `J → SHARP APL, descendance attestée`, and K should match it. Separately,
   `K → Scheme` sits beside the notes' « influence d'A+ et de Lisp attestée par Whitney »
   (`k7pl-annexe-genealogie.md:313`). Scheme or Lisp is to be checked against Whitney 1993.
4. language.csv `FIXAPL`: `origins` is empty and `inconnus_restants` says « antécédents APL, BQN et Uiua non établis
   au seuil de la règle ». The README states them (fetched 31 Dec). It is below the citation threshold, but it is the
   author's declaration and can be labelled like Kap's post.
5. relation_k7pl `Julia`: the mechanism omits the array-literal trace (`research.md:1344`).
6. relation_k7pl `J`: « rang appliquant à chaque cellule » is now in the spec as `rank`
   (main `UniversalSExpressions.lean:242`) without J's name. The type « influence hors spec » still holds for the name.
7. `hoekstraCombinatorNdimensionalArray`: the corpus has 2022, a Ryerson master's thesis with no DOI
   (`corpus.md:2184`). The bibliography has 2024 with DOI 10.32920/25412854.v1. OpenAlex has a 2024 dissertation at
   Toronto Metropolitan University, formerly Ryerson. The BQN data row cites a different Hoekstra work (ARRAY 2022). Keep
   the two distinct.

**Proposed rows** (not written to the data; French values; new values flagged).

`language.csv`
```csv
name,year,reference,memorymng,memorymodel,runtime,datamodel,paradigm,origins,note_identite,statut_trace,type_entite,inconnus_restants
APL\360,1966,"Adin D. Falkoff et Kenneth E. Iverson, « The Evolution of APL », ACM SIGPLAN Notices 13(8), 1978, DOI 10.1145/960118.808372",,,,,,,,antécédent externe,antecedent_externe,
Nial,"1979 à 1982, article en 1986","Michael A. Jenkins, Janice Glasgow et Carl McCrosky, « Programming Styles in Nial », IEEE Software 3(1), 1986, p. 46-55, DOI 10.1109/MS.1986.232432",,,,array,,théorie des tableaux de More,,antécédent externe,antecedent_externe,"Fondement sur la théorie de More rapporté par sources secondaires seulement ; déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux disponibles"
q,2003,à établir,,,,,,"K, langage de tableaux",,antécédent externe,antecedent_externe,"Aucune référence vérifiée ; déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux disponibles"
April,non établie,"Dépôt phantomics/april cité au corpus, aucune norme ni article vérifiés",,,transpilation,array; notation,autre précisé; fonctionnel,APL; Common Lisp,,hors-spec-seulement,antecedent_externe,"Article ELS cité par le corpus non vérifié"
théorie des tableaux de More,1973,"Trenchard More, « Axioms and Theorems for a Theory of Arrays », IBM Journal of Research and Development 17(2), 1973, DOI 10.1147/rd.172.0135",,,,,,,,antécédent externe,antecedent_externe,"Lien avec la ligne « notation en brins de Trenchard More » à trancher"
mathématiques des tableaux de Mullin,1988,"Lenore M. R. Mullin, A Mathematics of Arrays, thèse, Syracuse University, 1988",,,,,,théorie des tableaux de More,,antécédent externe,antecedent_externe,"Aucun DOI ; filiation à More rapportée, non vérifiée"
logique combinatoire de Schönfinkel et Curry,1924,"M. Schönfinkel, « Über die Bausteine der mathematischen Logik », Mathematische Annalen 92, 1924, DOI 10.1007/BF01448013 ; H. B. Curry, « Grundlagen der kombinatorischen Logik », American Journal of Mathematics 52(3), 1930, DOI 10.2307/2370619",,,,,,,,antécédent externe,antecedent_externe,
κ-calcul de Hasegawa,1995,"Masahito Hasegawa, « Decomposing Typed Lambda Calculus into a Couple of Categorical Programming Languages », CTCS 1995, LNCS 953, DOI 10.1007/3-540-60164-3_28 ; J. Lambek, Annals of Mathematical Logic 6, 1974, DOI 10.1016/0003-4843(74)90003-5",,,,,,,,antécédent externe,antecedent_externe,
```

`language_origin.csv`
```csv
language,origine,type_relation,preuve,source
APL\360,APL,implémentation de,"Histoire HOPL I des concepteurs, implémentation de 1966","Falkoff et Iverson 1978, DOI 10.1145/960118.808372"
SHARP APL,APL\360,descendance attestée,"Résumé HOPL IV, branche SHARP APL et tableaux « grounded »","Hui et Kromberg 2020, DOI 10.1145/3386319"
"K, langage de tableaux",SHARP APL,descendance attestée,"Résumé HOPL IV : J et k « descended from the SHARP APL family tree », remplace la ligne K vers APL","Hui et Kromberg 2020, DOI 10.1145/3386319"
J,logique combinatoire de Schönfinkel et Curry,fondement théorique,"Article des concepteurs : le hook rapporté au combinateur S de Curry, fourche rapportée à la construction de Backus","McDonnell et Iverson, « Phrasal forms », APL89, 1989, DOI 10.1145/75144.75172"
BQN,logique combinatoire de Schönfinkel et Curry,parenté de mécanisme,"Article tiers, combinateurs de Dyalog APL, J et BQN","Hoekstra 2022, DOI 10.1145/3520306.3534504"
Nial,théorie des tableaux de More,fondement du modèle de données,"Article de référence pour le langage ; fondement More rapporté par sources secondaires, étiqueté","Jenkins, Glasgow et McCrosky 1986, DOI 10.1109/MS.1986.232432 ; More 1973, DOI 10.1147/rd.172.0135"
FIXAPL,APL,influence déclarée par l'auteur,"README d'auteur lu le 31 décembre 2026 : « inspired by APL, BQN, and Uiua », étiqueté faible","README FIXAPL, dépôt Jacob-Lockwood/fixapl, sans version"
FIXAPL,BQN,influence déclarée par l'auteur,"Idem","README FIXAPL, dépôt Jacob-Lockwood/fixapl, sans version"
FIXAPL,Uiua,influence déclarée par l'auteur,"Idem, règles « mostly ripped from Uiua »","README FIXAPL, dépôt Jacob-Lockwood/fixapl, sans version"
FIXAPL,Kap,contraste attesté,"README : trains de Kap en atop par défaut, fourches explicites, l'inverse de FIXAPL","README FIXAPL, dépôt Jacob-Lockwood/fixapl, sans version"
mathématiques des tableaux de Mullin,théorie des tableaux de More,influence rapportée,"Thèse de 1988 et article ψ-calcul co-signé avec Jenkins","Mullin 1988 ; Mullin et Jenkins 1996, DOI 10.1002/(SICI)1096-9128(199609)8:7<499::AID-CPE230>3.0.CO;2-1"
April,APL,implémentation de,"Corpus, citation du dépôt « compiles a subset of APL into Common Lisp »","93468086:docs/recherche/corpus.md:6884, source grise"
```
The existing row `K, langage de tableaux,APL,filiation attestée, cousin de J depuis SHARP APL,…` would be dropped if
the SHARP APL row is retained.

`relation_k7pl.csv`. Existing values reused: `influence déclarée`, `mention de tradition`, `contraste`,
`influence attestée`, `antécédent de méthode`; couches `C3`, `C3, lecture`; origines « Filiation APL, influences
mécanisme par mécanisme » and « Influences déclarées vers K7PL ». **New values flagged:** origine « Ancrage calculi,
lot de #352 »; couche « C3 numérique et tableaux, C2 métaprogrammation », which extends the existing « C3 numérique, C2
métaprogrammation ».
```csv
language,type_relation,mecanisme,couche,preuve,origine
Kap,influence déclarée,"Lignée nommée par l'auteur pour la couche 3, opérateurs sur la pile « issue des travaux historiques CBQN, Uiua, KAP, J, FIXAPL » ; aucun mécanisme propre ; contraste possible, trains de Kap en atop par défaut selon le README de FIXAPL","C3","#335 wiki/questions.md:7596 (VOC-2026-11-12-016), :8284 ; wiki/research.md:3095, 3514","Filiation APL, influences mécanisme par mécanisme"
"K, langage de tableaux",mention de tradition,"Heuristique d'admission des primitives tirée de Hui et Kromberg (« si une fonction est primitive en k… ») et tradition APL/J/K/BQN/Uiua ; homonyme du Framework K tenu distinct","C3","93468086:docs/recherche/corpus.md:7465-7467 ; 93468086:docs/recherche/questions.md:1677 ; main wiki/research.md:2630","Filiation APL, influences mécanisme par mécanisme"
Julia,influence déclarée,"trace : BigInt, kinds numériques et spécialisation ; séparateur de dimensions par répétition de ; comparé au | des rangs d'un littéral tableau","C3 numérique et tableaux, C2 métaprogrammation","wiki/questions.md:881, 2007 ; wiki/research.md:1344 ; main spec/Spec/C5/UniversalSExpressions.lean:253","Influences déclarées vers K7PL"
logique combinatoire de Schönfinkel et Curry,contraste,"Élimination des lieurs et machine catégorique sur les produits ; la copie d'entrée suppose la contraction, admise en couche 3 seulement","C3","#352 spec/Spec/C6/VerificationAndTestStrategies.lean:62-72 ; absent de main","Ancrage calculi, lot de #352"
κ-calcul de Hasegawa,influence attestée,"Fragment premier ordre des trains, abstraction contextuelle compilée sur la pile, structure cartésienne de la couche 3","C3","#352 spec/Spec/C5/SpecialisedNotations.lean:49-78 ; absent de main","Ancrage calculi, lot de #352"
April,antécédent de méthode,"Preuve d'existence d'un jeu de glyphes complet porté par une bibliothèque de macros sur S-expressions, précédant la décision G3","C3, lecture","93468086:docs/recherche/corpus.md:6884-6886 ; EdA:5579-5586","Filiation APL, influences mécanisme par mécanisme"
```

## 5. Open questions and human actions

Each item is HUMAN ACTION REQUIRED unless marked otherwise.

1. **Members without a trace.** SHARP APL, APL\360, Dyalog APL, GNU APL, A+, q, Nial, « prototype d'Arthur Whitney »,
   ZPL and MATLAB have no study trace. Should each keep the status « déclaration de l'auteur du 31 décembre 2026, sans
   trace dans les matériaux disponibles », or did the study happen outside these materials?
2. **Backbone node.** Should combinatory logic (Schönfinkel 1924, Curry 1930), with McDonnell–Iverson 1989 as the
   designer-attested bridge to J, be recorded as the family's calculus node? Should More 1973 and Mullin 1988 be
   recorded as family-specific roots?
3. **Layer mapping (Proposal, §1.4).** L3 = S/K/I or κ (cartesian), L2 ⊆ BCK (affine), L1 ⊆ BCI (linear). Should it
   be researched further? The BCI source is unchecked, and Hindley 1989 covers BCK only.
4. **Gibbons 2017.** Naperian = representable, f a ≃ p → a. Should the ML/types report offer it as the
   array-language source for `eq:yoneda-tableau`? That changes nothing in `spec/` without the author.
5. **The `rank` modifier.** Main `UniversalSExpressions.lean:242` has no source. Candidates: Bernecky 1988, Hui 1995,
   Slepak et al. 2014.
6. **More's rows.** Is the data's « notation en brins de Trenchard More » meant to be More's array theory (1973)? If
   not, who is the source for strand notation?
7. **Floating against grounded arrays** (SHARP APL/J against APL2). Should K7PL's layer-3 nested data take a side,
   or is this out of scope?
8. **Kap.** Accept the corrected relation row. Should the FIXAPL-reported Kap train rule (atop by default) be
   recorded as a contrast?
9. **CBQN.** Is it an alias of BQN (the `alias.csv` table) or its own entity?
10. **« Hui ; McDonald »** at `K7_Semantique.org:1533`. Is « McDonald » E. E. McDonnell?
11. **Bird names.** Do APL/J/BQN combinators map to Smullyan's birds? Not checked; Hoekstra 2022's full text is
    needed. BLOCKED: the ACM PDF returned 403.
12. **To read.** Moler & Little 2020, Hui & Kromberg 2020 (body: Dyalog, GNU APL, A+, q), Whitney 1993 (Scheme or
    Lisp), and Smullyan 1985. FUTURE.

Not checked: the full texts of Hui & Kromberg 2020, Hoekstra 2022 and Moler & Little 2020; the APL Wiki (403 in
earlier reports); the ISO APL standards; any q reference; and the date of the conversations.
