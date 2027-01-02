<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Genealogy of the Lisp family studied by K7PL

> **Provenance.** An AI assistant prepared this research on 31 December 2026, at the author's request
> (« il faut approfondir à tous les autres langages » ; « il est tout a fait possible de tracer la
> généalogie ne serait-ce qu'au regard de la fondation des calculi »). Every recommendation is a proposal for the author to ratify; nothing here is decided.
> Local working paths were replaced by the branch and commit they denote. The *declared-only list* is the
> 33 languages of [`genealogy-data/language.csv`](genealogy-data/language.csv) whose evidence is
> « déclaration-seule », joined with their rows in `relation_k7pl.csv` and `language_origin.csv`, in
> code-point order of names; it was extracted for this research and is not committed. Helper scripts are
> not committed either; each computed figure states what it was computed from.

Provenance: read-only research, 31 December 2026, under the shared brief of the six family reports (not committed). States read: main `4e4a401e`, #335 `31e10576`, #352 `ee7cc707`, #356 `cb8315fd`
(`theory-sources.md`), #361 `94ecb7ee` (`genealogy-data/`, earlier reports), the deposit `93468086` and the early spec
`72ed0100`, the notes archive, the four printed conversations, primary literature (OpenAlex, publishers, designers'
pages). Nothing was written anywhere except this file.

## 0. Scope and conventions

- **Family scope.** Lisp dialects, Scheme systems, Lisp-hosted languages (Coalton, April, Verilisp), Lisp-syntax
  formats (S-expressions; K7PL's R- and X-expressions as S-expression-shaped notations). Out of scope, one line each
  where they touch Lisp: Coalton's ML-style types (ML agent), TXR's pattern language (SNOBOL agent), Forsp and Erlang
  (concatenative/process agent), April and Kamilalisp as array notations (array agent).
- **Layer states.** "C1/C2/C3" as in the data. Three states of the Lisp claim are distinguished (§3.0).
- **Labels.** *Fact* (observed at the place cited), *Interpretation*, *Proposal*. Relation types: designer-attested
  influence; implementation lineage; dialect/standard membership; mechanism kinship claimed by a later analyst;
  homonymy. Zotero holdings in `93468086:archives/outillage-org/donnees/arcs.json` are **holdings, not readings**.
  A corpus fiche marked `LU: t` is a reading recorded by the drafting voice, not by the author.
- **Voices.** A = author (dated answers, `VOC-…`); F = drafting voice of the early folder; S = quoted source;
  As = assistant in the conversations.
- **Not read.** The 8,236-line corpus end to end (targeted greps only); the PDFs of the papers below beyond their
  bibliographic records, except McCarthy's history (web copy) and the Coalton 0.2 page. OpenAlex credits ran out
  after 36 checks; later items are marked "not verified here".

## 1. Calculus anchor

### 1.1 Anchor nodes and edges (for the backbone)

| Node | Primary source (verified) | Edge to the family | Relation type |
|---|---|---|---|
| λ-calculus (Church) | Church 1932, « A Set of Postulates for the Foundation of Logic », *Ann. Math.*, DOI 10.2307/1968337; Church 1936, DOI 10.2307/2371045; Church 1941, *The Calculi of Lambda-Conversion* (not found in OpenAlex: RECORD-ONLY, cited by McCarthy as « Church (1941) ») | λ → Lisp (1958–60): **notation only** | designer-attested borrowing |
| McCarthy's eval/apply, S-/M-expressions | McCarthy 1960, « Recursive functions of symbolic expressions… Part I », *CACM*, DOI 10.1145/367177.367199; McCarthy 1978, « History of LISP », DOI 10.1145/960118.808387 | root of every Lisp | foundation |
| Environment machine (SECD) | Landin 1964, DOI 10.1093/comjnl/6.4.308 | λ-calculus → applicative-order evaluation; later Scheme | mechanism kinship (analyst) |
| Definitional (metacircular) interpreters | Reynolds 1972, DOI 10.1145/800194.805852 (#356 `theory-sources.md:149`) | McCarthy's `eval` generalised | analyst reading |
| Lexically scoped λ with actors | Sussman & Steele 1975, AI Memo 349, « An Interpreter for Extended Lambda Calculus » (OpenAlex W319665209, *likely* match) | λ → Scheme | designer-attested foundation |
| Combinatory logic, CAM | Schönfinkel 1924, Curry 1930, Cousineau et al. 1987 (#352 keys) | CAR/CDR as projections (Curien) | analyst bridge Lisp ↔ categories |
| Reflection | Smith 1984, « Reflection and semantics in LISP », POPL, DOI 10.1145/800017.800513 | 3-Lisp | foundation of reflective towers |
| Fexprs / `$vau` | Pitman 1980, « Special forms in Lisp », DOI 10.1145/800087.802804; Shutt 2010, WPI thesis (OpenAlex W2936181717) | Kernel | contrast only for K7PL |
| Macros, hygiene, quasiquote | Kohlbecker, Friedman, Felleisen, Duba 1986, DOI 10.1145/319838.319859; Dybvig, Friedman, Haynes 1988, DOI 10.1007/BF01806176; Clinger 1991, « Macros that work », DOI 10.1145/99583.99607; Bawden 1999 (OpenAlex W1532750793); Clinger & Wand 2020, HOPL IV, DOI 10.1145/3386330 (key in spec) | Scheme → Racket, Gerbil, Dylan, Elixir… | foundation |
| Linear Lisp | Baker 1992, « Lively linear Lisp », DOI 10.1145/142137.142162 | Lisp ↔ linear logic (Girard) | designer-attested |

*Fact* (McCarthy 1978, web copy, section « LISP prehistory »): « it seemed natural to use the λ-notation of Church
(1941) », and « I didn't understand the rest of his book, so I wasn't tempted to try to implement his more general
mechanism for defining functions »; « There was little temptation to copy IPL »; FLPL « allows neither conditional
expressions nor recursive use of subroutines ». Section « The implementation of LISP »: « S.R. Russell noticed that
eval could serve as an interpreter for LISP, promptly hand coded it »; M-notation « was never fully defined ».
*Interpretation*: the λ → Lisp edge is a notation edge, not a semantic one; the semantic edge (lexical closures,
β-faithful evaluation) enters with Scheme 1975. Any backbone should draw two edges, not one.

### 1.2 How K7PL anchors the heritage today

- **main `4e4a401e`.** *Fact*: no Church, McCarthy or Kohlbecker in `spec/` (case-sensitive grep). The Lisp
  heritage is anchored in chapter 5 prose without a founder key: « La tradition Lisp apporte un second principe : la
  représentation arborescente commune du code et des données … » (`spec/Spec/C5.lean:77-79`); « Ce que cette grammaire
  ajoute au-dessus de la syntaxe de Lisp est minimal » (`spec/Spec/C5/UniversalSExpressions.lean:27`); quote as in Lisp
  (`:215`), « _quote_ ou … _quasiquote_ de la famille Lisp » (`:251`); analysing macros and deliberate anaphora as
  « tradition Lisp dont ce chapitre se réclame » (`C5/WhatAMacroDeclares.lean:194`, `C5/SpecialisedNotations.lean:181`);
  homoiconicity (`C5/SpecialisedNotations.lean:81`); reader macros refused with Hickey's « île » (`C5.lean:56-63`);
  namespaces « Lisp-2 (espaces séparés) » for C1 and « Contextuel, Lisp-1 » for C2
  (`C1/GerminalAxiomatics.lean:929-930`); Linear Lisp among resource systems (`C1/Postulates.lean:28`, key
  `munch-maccagnoniResourcePolymorphism2018`, not Baker); gloss « S-expression » (`Refs/GlossList.lean:459-462`).
- **#352 `ee7cc707`.** *Fact*: adds the λ founder, « L'ancrage du λ-calcul retient la définissabilité effective
  étudiée par Church en 1936 » (`spec/Spec/C1/GerminalAxiomatics.lean:851-852`); combinatory logic and the CAM, with
  « Sur les produits, Curien associe la première projection à `CDR` et la seconde à `CAR` »
  (`C6/VerificationAndTestStrategies.lean:62-68`); « L'homoiconicité du chapitre 5 permet aux macros de transformer la
  syntaxe avant le typage » (`C4/UnderlyingProcessCalculus.lean:40`). Still no McCarthy and no Kohlbecker key.
- **#356 `theory-sources.md`.** *Fact*: rows 70 (λ-calculus, `churchUnsolvableProblem1936`), 84 (combinatory logic),
  121 (« Macros, hygiene and staging », three keys, no #356 inventory row), 149 (definitional interpreters; Landin 1964
  and Reynolds 1972 « proposed »), 258 (« S-expressions, homoiconicity and quasiquotation », McCarthy 1960 and Bawden
  1999 « proposed »; only manuals `kylhekuTxrReferenceManual`, `gerbilSchemeReference` cited), 259 (Kohlbecker et al.
  1986 « proposed »), 260 (anaphoric macros, Graham 1993), 353 (Racket: Flatt 2002, 2016).
- **Calculi notes** (notes archive, untrusted). `k7pl-ancrage-calculi-par-calcul.md:9-13`: λ « Church, 1932-1936 »,
  « Aucune occurrence de Church »; `:141-147`: hygiene by scope index, « défaut de composition de l'anaphore par
  extraction cité dans la tradition Lisp »; `:191-203`: combinatory logic « Non invoquée comme calcul »; `:315`: asks to
  disambiguate join reflection and macro homoiconicity; `k7pl-ancrage-calculi-etude.md:19-21`: « le calcul de
  référence n'y [est] pas ». None of the notes names McCarthy, eval/apply or fexprs.
- **Author.** *Fact*: « lambda — Le mot de Church, et celui de la famille Lisp. Scheme, Clojure, Common Lisp
  l'emploient ; K7PL hérite de cette forme, et [l'auteur] a établi que cet héritage est un acquis » (main
  `wiki/primitives.md:89`; first at `93468086:docs/suivi/primitives.md:19`); dated preference `lambda`,
  VOC-2026-10-26-002 (main `wiki/primitives.md:100`).

*Interpretation*: K7PL anchors Lisp at the level of **representation and macro tradition** (S-expressions, quote,
hygiene, anaphora, namespaces), never at the level of the **evaluator** (eval/apply, environments) or of a founding
paper. The founder gap noted for λ by the calculi notes holds for Lisp too: McCarthy 1960 and Kohlbecker 1986 are
proposed in #356 but cited nowhere.

## 2. Family tree

Edges `language → ancestor`. Year = first public appearance as given by the source. Source "verified" = record
checked in OpenAlex or on the designer's page; "data" = already in `language_origin.csv`; "not verified" = open.

| Language | Year | → Ancestor | Relation | Source |
|---|---|---|---|---|
| Lisp (LISP I/1.5) | 1958–60 | λ-calculus | notation borrowed (designer) | McCarthy 1978, verified |
| Lisp | 1958–60 | FLPL; IPL | predecessor; contrast (designer) | McCarthy 1978, verified |
| LISP 2 | 1966 | Lisp 1.5 | descent, Algol-like surface | holdings only (`arcs.json:2999`, `:1674`) |
| Maclisp | ~1966 | Lisp 1.5 | descent | Steele & Gabriel 1993, DOI 10.1145/155360.155373, passage not read |
| Interlisp (BBN-Lisp) | ~1966–73 | Lisp 1.5 | descent | Teitelman & Masinter 1981, DOI 10.1109/c-m.1981.220410, passage not read |
| Scheme | 1975 | Lisp (Maclisp host); λ-calculus; actors | descent; foundation (designer) | Sussman & Steele 1975 (likely); Steele & Gabriel 1993 |
| Lisp Machine Lisp | late 1970s | Maclisp | descent | not verified |
| VLISP (Paris 8, Vincennes) | 1970s | Lisp | family | holdings `arcs.json:3099-3101`, `:3198`, `:3268`; not verified |
| Le Lisp (INRIA) | 1981–84 | VLISP; Maclisp family | descent (designer manuals, reported) | Chailloux, Devin, Hullot 1984, LFP, DOI 10.1145/800055.802027, verified; lineage wording not read |
| 3-Lisp | 1984 | Lisp | reflective extension | Smith 1984, verified |
| Common Lisp | 1984 | Maclisp, Lisp Machine Lisp, Interlisp… | standard unifying dialects | Steele 1984 *CLtL* (OpenAlex W2113547509); Steele & Gabriel 1993 |
| CLOS | 1988 | Common Lisp | component of the standard | Bobrow et al. 1988, DOI 10.1145/885631.885632 |
| MultiLisp | 1985 | Scheme | descent (data) | Halstead 1985, DOI 10.1145/4472.4478 |
| Emacs Lisp | 1985 | Maclisp; Mocklisp; Common Lisp | descent; replaced; later influence (data) | Monnier & Sperber 2020, DOI 10.1145/3386324 |
| Chez Scheme | 1985 | Scheme | implementation | Dybvig 2006, DOI 10.1145/1159803.1159805 |
| Gambit | 1988 | Scheme; MultiLisp | implementation; reported (data) | Feeley manual |
| PicoLisp | 1988 | Lisp | family | Burger's own documents only (weak) |
| Linear Lisp | 1992 | Lisp; linear logic | variant (designer) | Baker 1992, verified |
| Dylan | 1992 | Common Lisp, CLOS, Scheme | data | Shalit 1996 |
| Guile | 1993 | Scheme | implementation | GNU manual, not verified here |
| Racket (PLT Scheme) | 1995 | Scheme, Lisp (data); **Chez Scheme** (runtime since Racket CS) | descent; implementation on | Felleisen et al. 2018, DOI 10.1145/3127323; Flatt et al. 2019, DOI 10.1145/3341642 |
| CHICKEN | 2000 | Scheme | implementation (Cheney on the MTA) | not verified here |
| Clojure | 2007 | Lisp | family membership **without descent** | Hickey 2020, DOI 10.1145/3386321 |
| LFE | 2008 | Erlang (BEAM); Common Lisp, Maclisp, Scheme | implementation on; dialect influence (data) | Virding guides (weak) |
| TXR / TXR Lisp | 2009 (TXR); Lisp later | Lisp | family (manual self-description) | Kylheku, TXR manual (weak); start year from releases, not verified |
| Gerbil | 2016 | Gambit; Scheme; Racket macros | data | Gerbil manual |
| Carp | ~2016 | Lisp; ownership | family; mechanism | no reference under the citation rule (data: inconnu) |
| Janet | 2017–18 | Lisp-like | family | not verified (start 2017 or 2018) |
| Bone Lisp | ? | Lisp | family; regions | author repository only |
| Coalton | ? (0.2 preview 12 March 2026) | Common Lisp (host); Haskell-style currying, removed in 0.2 | implementation on; influence then reversal | Smith, « A Preview of Coalton 0.2 », verified page |

Notes.
1. *Fact* (data): `Lisp`, `Scheme`, `Common Lisp`, `Clojure`, `CLOS`, `Maclisp`, `Mocklisp` are rows of type
   `antecedent_externe` with **no origin edge of their own** (`language_origin.csv` has 39 edges pointing *to* them,
   none *from* them). The tree therefore has no internal Lisp backbone and no edge to λ-calculus.
2. *Fact*: Hickey 2020's abstract says Clojure « is a dialect of Lisp, but is not a direct descendant of any prior
   Lisp » (verified by the earlier report, `94ecb7ee:theoretical-projects/benchmark/genealogy-method-research-2026-12-31.md:213`).
   This is the case the data's relation vocabulary lacks: membership without descent.
3. *Interpretation*: Racket is the one member with two kinds of edge to another member (language descent from Scheme,
   runtime implementation on Chez Scheme since 2019). The benchmark uses this (Racket's GC is Chez's, protocol §Racket).
4. *Homonymy.* « ECL » (Embeddable Common Lisp vs HPCC ECL) is settled in
   `identities-keys-families-research-2026-12-31.md:89, 218-239`. « Shen » appears only as an author name (Schimpf
   and Shen, ECLiPSe), not the Shen language. « Arc » hits are the project's « arc G/H » (`93468086:docs/historique/2026-09-02-plan.md:181`), not Graham's
   Arc. French « chez » produces false hits for Chez Scheme. « le LISP » (`corpus.md:6423`) is the article, not Le Lisp.
   Racket's « X-expressions » (XML as S-expressions) and K7PL's X-expressions share a name; no trace links them
   (open question 5.6).

## 3. What the project studied

### 3.0 The Lisp claim across three states

1. **Org manuscript, August–September 2026** (deposited `93468086`): « La syntaxe parenthésée de la couche 2 doit plus
   précisément aux Lisps applicatifs modernes — TXR Lisp, Gerbil, LFE — qu'à la tradition générale, eux seuls ayant
   montré qu'une liste imbriquée reste praticable pour orchestrer des systèmes réels »
   (`archives/manuscrit-org/chapitres/c5-syntaxe.org:32`; same text `72ed0100:spec/Spec/C5.lean:155-157`). Namespaces
   C1 Lisp-2, C2 Lisp-1 (`c1-prolegomenes.org:387`). Drafting voice: « K7PL est un Lisp *statiquement vérifié* »
   (`93468086:docs/recherche/corpus.md:5951`) and « ce que K7PL change de Lisp n'est pas d'abord sa syntaxe » (`:5954`).
2. **Conversation Spec** (As proposes, A approves): « TXR/Gerbil/LFE (inspirations directes de la couche 2) »
   (`Spec:863`), « Lisps ayant inspiré la couche 2 » (`Spec:988`); author: « Je valide tout le reste » (`Spec:1037`).
3. **main today**: « s'inspire plus particulièrement de Lisps applicatifs modernes (TXR Lisp …, Gerbil …, LFE …), dont
   les usages illustrent la possibilité d'orchestrer des systèmes réels » (`spec/Spec/C5.lean:79-82`), keys added
   2 November 2026 (`c1c00580`, `0c679385`, per `language-study-later-history-research-2026-12-31.md:300`).
   Author, 12 November 2026 (VOC-2026-11-12-017): « Il est parfaitement possible de calculer en couche 2 qui est un
   Lisp/Scheme classique, sur le heap (sans gc ni rc, avec borrow checking et tout le reste.) … (car cdr) »
   (#335 `wiki/questions.md:7700`), and « garder le même modèle mental que dans le reste du langage "lisp-like" »
   (VOC-2026-10-28-018, #335 `wiki/questions.md:3253`).

*Interpretation*: the claim moved from exclusive debt (« eux seuls ») to illustration, while the author's own reading
widened it to « Lisp/Scheme classique » for C2, with memory discipline explicitly *not* Lisp's (no GC, borrow
checking). The early folder had already said the change K7PL brings to Lisp is static verification and memory, not
syntax.

### 3.1 The ten members the author names

**Common Lisp (with SBCL, CLOS).** Status: studied, several channels.
- *Fact*, early (Aug 2026, F): Brooks & Gabriel 1984 critique, `LU: t` (`corpus.md:294-308`), four criteria and
  « Conçu par des implémenteurs » (`:308`); grey-literature fiche « WHY LISP IS DIFFERENT », twelve points, syntax one of
  them (`:5932-5954`); « QoL addition to Common Lisp :start/:end » (`:7000-7002`); April, « APL into Common Lisp » as
  proof that a glyph set can be a macro library (`:6884`); Pitman 1980 quoted on macros vs `fexpr` (`:7637`).
- *Fact*, author decisions on main: CLOS method combination kept: « sans oublier l'héritage de CLOS avec les méthodes
  :around :before et :after » (VOC-2026-10-27-030, main `wiki/questions.md:1362`; inventory `:2029`, `:2042`); « :after
  n'est pas équivalent à observe car il agit sur le flux comme dans CLOS » (VOC-2026-11-14-003, #335
  `wiki/questions.md:8020`). Comparisons quoted from the CLHS: lowercase types (`:1273`), `function` type (`:1300`,
  `:1303`), `()` as `nil` (`:1441`), lambda form in head position (`:1469`), `defun` (`:2095`, `:2146`, not chosen).
- *Fact*, benchmark (27 Dec, committed 31 Dec `d0563c6f`): « Common Lisp sous SBCL », ensemble comparator, « raison de
  famille et de système » (`94ecb7ee:…/benchmark-protocol-2026-12-27.md:604-612`).
- Holdings (arc H): `steeleOverviewCOMMONLISP1982`, `brooksCritiqueCommonLISP1984`, `bobrowCommonLispObject1988`,
  `maclachlanCMUCommonLisp1992`, `pitmanCommonLispUntold2008` (`arcs.json:3419`, `:3078`, `:3056`, `:3298`, `:3367`).
- Taken: CLOS `:before/:after/:around` as C2 monadic connectors; lambda heritage. Contrasted: `defun`, `t/nil`
  (`:1847`), `()`=`nil`.

**Guile.** Status: benchmark comparator only. *Fact*: first and only traces are the benchmark work committed
`d0563c6f` (31 Dec): local comparator, « collecteur conservatif de Boehm » (`benchmark-protocol-2026-12-27.md:682-690`);
the notes register lists it among 8 of 14 « absents du texte de spec/ » (notes archive,
`k7pl-langages-invoques-registre.md:239`). Nothing taken for a layer.

**Gerbil.** Status: in the spec since the manuscript. *Fact*: `c5-syntaxe.org:32`; `72ed0100:spec/Spec/C5.lean:156`;
main `C5.lean:80` with key `gerbilSchemeReference`; `Spec:863, 988`; data row inspiration, 9 cells. Taken: C2
parenthesised syntax; no mechanism of its own distinguished (data `relation_k7pl.csv`, Gerbil row).

**CHICKEN.** Status: benchmark comparator only (`benchmark-protocol-2026-12-27.md:672-680`, Cheney on the MTA,
« fils verts sur continuations »). No other trace.

**Chez Scheme.** Status: benchmark comparator; one holding. *Fact*: local comparator (`:652-660`); Racket's runtime
(`:586`); holding `flattRebuildingRacketChez` (`arcs.json:3166`). No other trace (all other « Chez » hits are French).

**Janet.** Status: benchmark comparator only (`:692-700`, per-thread heaps, copied messages). No other trace.

**TXR and TXR Lisp.** Status: the most studied of the ten.
- *Fact*, early (F): T-57 « fil TXR », « simple mais pas facile » (`corpus.md:5784`); « le volume de la spécification —
  Scheme en sept pages, l'inférence de ML en une, TXR en 951 » (`:6228`); TXR as one of three derivations of notation
  admission criteria (`:6220`); its manual as a published design journal (`:7131`); question QD-7 « TXR mesure 36 → 14
  instructions selon le niveau d'optimiseur » (`93468086:docs/recherche/questions.md:867`).
- *Fact*, spec: C2 inspiration (§3.0); key `kylhekuTxrReferenceManual`.
- *Fact*, author (#335): « Rule 5 require further exploration … TXR Lisp's, Raku's and Icon's way »
  (`wiki/questions.md:300`); « le "@" je le réserve vraiment pour le pattern-matching inspiré de TXR Lisp »
  (VOC-2026-10-27-044, `:1685`); flows « comme TXR Lisp, Go » (VOC-2026-11-04-003, `:5281`, `:5285`); « Réexplorer TXR
  Lisp, AWK, Jq, Perl/Raku » (VOC-2026-11-12-016, `:7596`). Reading of the manual: TXR « comprises two languages … the
  TXR Pattern Language … and a general-purpose dialect of Lisp called TXR Lisp » (#335 `wiki/research.md:2474-2476`);
  « Not read: TXR Lisp's structural pattern matching » (`:3276`).
- *Fact*, benchmark: local comparator, « dialecte Lisp nouveau couplé à un langage de motifs de texte »
  (`benchmark-protocol-2026-12-27.md:702-710`).
- Taken: C2 syntax (spec), `@` sigil reservation for patterns (author). The pattern-language side belongs to the
  SNOBOL agent.

**Coalton.** Status: early corpus only (August 2026); absent from the data and from the spec.
- *Fact*: reference fiche « The Coalton Programming Language », URL `coalton-lang.github.io/20260312-coalton0p2/`,
  `LU: t`, « l'arité fixe en production, et les 99 % ; P-1 et question 4 » (`corpus.md:1372-1376`; bibliographic
  decision at main `wiki/bibliography-decisions.json:399`).
- *Fact*: three uses: (1) fixed arity against currying, the error locality argument and the measured « 99 % DU CODE A
  COMPILÉ » (`corpus.md:8026-8036`); (2) keyword arguments: « LE QUATRIÈME MOTIF EST CELUI QUI VISE [l'auteur] : les
  arguments NOMMÉS sont DÉBLOQUÉS par l'arité fixe … C'est la forme `:propriété valeur` » (`:8044`); (3) « Elm refuse
  l'échappement vers son hôte ; Coalton l'autorise avec une promesse et une liste de capture » (`:6147`), and « les
  trois degrés d'engagement de Coalton » (`:5902`, source of the three degrees not located in the corpus).
- *Fact*, source check: the page is « A Preview of Coalton 0.2 », Robert Smith, 12 March 2026; Coalton is « a
  statically typed functional programming language that lives inside Common Lisp »; it « replaces … Haskell-style
  curried functions »; « 99% of code compiled just fine, only the type signatures broke »; « Since we have fixed arity
  functions, we can now support keyword arguments ». The corpus quotes match.
- Taken (F's reading, for C2): fixed arity as precondition of `:property value` arguments; escape-with-promise as the
  stakes of layer crossing (question 26). *Interpretation*: Coalton is the only Lisp member studied for a typing
  decision (arity), which is why the ML agent will meet it.

**Le Lisp.** Status: **Zotero holdings only; no reading trace.** *Fact*: arc H holds `chaillouxLELISPPortableEfficient1984`
(`arcs.json:3098`) and `devinPortageSystemeLE_LISP` (`:3145`), with its VLISP ancestry (`chaillouxTechnicalNotesVLISP1978`,
`chaillouxUseLISPComputer1978`, `chaillouxVLISPKITDescription1979`, `greussayIterativeInterpretationTailrecursive1978`,
`kirbyVLISPPDP11sMemcry1977`, `:3099-3101`, `:3198`, `:3268`). No corpus fiche, no citation, no wiki, notes or
conversation mention. Searches: `git log --all -G` with `[Ll]e[ _-]?[Ll][Ii][Ss][Pp]\b` (10 commits, all « la famille
Lisp » or « le LISP »), `LeLisp|Le_Lisp|Le-Lisp|Le Lisp|LE LISP|lelisp` (0), `Chailloux|ISLISP|EuLisp|ILOG Talk` (0);
case-insensitive grep over every worktree, notes, `docx-md`, `xlsx-csv`, conversations: only the `arcs.json` keys.
Proposed status: « déclaration de l'auteur du 31 décembre 2026, avec fonds Zotero (arc H) sans lecture tracée ».
History (sourced): INRIA system by Chailloux, Devin and Hullot, « LE_LISP, a portable and efficient LISP system »,
LFP 1984, DOI 10.1145/800055.802027 (verified). Reported, not read: the 1982 and 1986 manuals (Software Preservation
archive) call it a descendant of VLISP and of the Maclisp family, written for the LLM3 virtual machine; ILOG later
sold it as « Talk ». Year: 1981 (Wikipedia) or 1982–1985 (INRIA reports), unresolved.

**PicoLisp.** Status: « déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux disponibles ».
Searches: `[Pp]ico[ _-]?[Ll]isp|PICOLISP|picolisp` over full history (0), all worktrees, notes, conversations,
`arcs.json` (0; the only « pico » hit is the PICOC method, `docs/methode/protocole.md:35`). History: Alexander Burger,
first release 1988 per his own documents; no article or standard found (OpenAlex: no match), so only an author source.

### 3.2 Other members named in the history, notes or conversations

| Member | Traces (citation, date) | Use for K7PL |
|---|---|---|
| Lisp 1.5 | holdings `mccarthyLISP15Programmers1979`, `kamenyQ32Lisp151966` (`arcs.json:3307`, `:3256`); « Les macros furent introduites dans Lisp 1.5 » (S, `corpus.md:7637`) | macros before first-class reflection: « B6 … A UN PRÉCÉDENT DE 1980 … C'EST LA COMPILABILITÉ » (F, `:7637`) |
| McCarthy 1960 | holding `arcs.json:3310`; no fiche; #356 row 258 proposes it | never cited |
| LISP 2 | holdings `abrahamsLISP2Programming1966`, `firthSyntaxLISP2` (arc G, `:1674`), LISP 2 compiler keys (arc I) | none read |
| Maclisp, Mocklisp | data only (origins of Elisp and LFE) | none |
| Interlisp (and CLISP, DWIM) | holdings `teitelmanInterlisp1973`, `teitelmanINTERLISPDocumentation1974` (arc G `:1730`), `teitelmanClispConversationalLisp1976` (`:3430`), `sheilInterlispDFurtherSteps1981` | none read |
| Lisp Machine Lisp | no name; holding `moonArchitectureSymbolics36001985` (`:3327`) | none |
| 3-Lisp | fiche `smithReflectionSemanticsLISP1984`, `LU: t`: « l'évaluation comme franchissement de niveau ; question 51 » (`corpus.md:3968-3974`) | reflection bounds (Phase 0 sandbox) |
| Scheme (RnRS) | arc G naming corpus: « APL, BQN, Uiua, Scheme, ML, Haskell, Clojure, Rust » (`arc-g-methode.md:90`), « Scheme et Lisp » 178 holdings (`:97`); Clinger & Wand 2020 read (`corpus.md:218-240`: Rabbit 1977 as precedent of a minimal core, Kohlbecker's cost, R7RS ambiguity); R6RS split (S, `:8108-8110`); wiki: R7RS head rule (main `wiki/questions.md:1469`), `()` refused (`:1454`); author C2 « Lisp/Scheme classique » | `lambda`, `force`, `let`; minimal core plus macros (T-68); hygiene obligations |
| Racket | spec phases and hygiene (main `C5/SpecialisedNotations.lean:93`); As « Terra et Racket (dual-language, phases de macro-expansion — chapitre 5) » (`Spec:862`); author « un mot comme Racket "define" générique » (VOC-2026-10-27-027, main `wiki/questions.md:1288`); here strings (`:1214`); Typed Racket types (`:1273`, `:1300`); notes: `#lang` DSLs (`k7pl-bootstrap-evaluation.md:11-21`), HtDP as usability witness (`k7pl-utilisabilite-synthese-cadrage.md:47`, `:207`); ensemble comparator | C2 macros, generic definition word (finally `def`, after Clojure) |
| Gambit | `six` alternative syntax (S, `corpus.md:8106`); data; local comparator | contrast (failed alternative syntax) |
| Bone Lisp | « seule entrée manquante de l'ordre arrêté de T-57 » (`corpus.md:8226`); local comparator, regions without GC/RC (`benchmark-protocol-2026-12-27.md:722-730`) | memory witness |
| Clojure | read, `LU: t` (`corpus.md:242-272`): reader macros make « îles », delimiters do not mark a regime, macro error messages; spec `C5.lean:61`; author « L'approche de Clojure est la plus pertinente ici » → `def` (VOC-2026-10-27-063, main `wiki/questions.md:2106-2107`); `lazy-seq` (`:1903`); author asks how Clojure writes instance arguments (#335 `wiki/questions.md:1945`); ensemble comparator | rejection of reader macros; `def` |
| LFE | spec `C5.lean:80`, acronym `Refs/AcronymList.lean:98-100`, glossary since `K7PL-glossary.org:178`; data; ensemble comparator | C2 syntax; actors via BEAM (with process agent) |
| Carp | first `c323765c` (2026-10-27): « Carp: `(Fn [Int] Int)` » (main `wiki/questions.md:1300`, `:1304`); memory-prototype witness, all cells `inconnu`; local comparator | `fn` as candidate word; memory witness |
| Emacs Lisp | the author's own toolchain (`93468086:archives/outillage-org/my-export-config.el`; elisp in `docs/historique/2026-09-07-corrections-emacs.md:17-128`); string newline « as in Emacs Lisp » adopted (main `wiki/questions.md:1020`); author « utiliser la sémantique d'emacs eg (fold '(exp) '(exp2) '(exp3)) » (VOC-2026-10-27-051, #335 `:1821`), « emacs lexical binding pour définir un périmètre général » (VOC-2026-10-28-030, `:3565`) | strings (C2 reading); scope; parallel fold |
| Dylan | Readable project's list of failed readable Lisps (`corpus.md:6220`), « une seule a survécu en changeant de langage — Dylan » (`:8106`); data | contrast |
| Linear Lisp | `c1-prolegomenes.org:61` → main `C1/Postulates.lean:28`; `EdA:3314` | comparison (resource systems) |
| April, Kamilalisp | T-66 (`corpus.md:6884`, `:6896-6898`) | glyphs as macro library (with array agent) |
| Hackett | T-66 (`corpus.md:6946`, `:6980`) | typeclass metaprogramming (not read here) |
| Readable / M-expressions / SRFI-49 / Bigloo / IACL2 | `corpus.md:6220`, `:8106` | adoption of alternative Lisp syntax: none survived |
| Kernel / fexprs | only Pitman 1980 via `corpus.md:7637` | contrast: macros compile, fexprs do not |
| MultiLisp, Logo, Verilisp, Elisp, Dylan, Gambit | data, declared-only or hors-spec (see §4) | — |
| SPKI S-expressions | fiche `rivestSimplePublicKey2025`, RFC 9804, `LU: nil` (`corpus.md:5098-5104`) | S-expressions as a data standard, unread |
| Fennel, Hy, Shen, ISLISP, EuLisp, Kawa, newLISP, femtolisp, uLisp, Arc (Graham) | no trace (Hy: Wikipedia list only, `identities-keys-families-research-2026-12-31.md:831`) | not studied |

## 4. Against the genealogy data (`94ecb7ee:theoretical-projects/benchmark/genealogy-data/`)

### 4.1 Observed

- *Fact*: rows of `language.csv` in scope: `Lisp`, `Scheme`, `Common Lisp`, `CLOS`, `Clojure`, `Maclisp`, `Mocklisp`
  (all `antécédent externe,antecedent_externe`, no fields); inspirations `Elisp`, `Gambit Scheme`, `Gerbil`, `LFE`,
  `Racket`, `MultiLisp`, `Dylan`, `Logo`, `Verilisp`; `Carp` (`temoin prototype mémoire,temoin_externe`). Matrix cells:
  Racket 42, Dylan 33, LFE 29, Gambit 28, MultiLisp 25, Elisp 17, Verilisp 15, Gerbil 9, Logo 9, Carp 8; Lisp, Scheme,
  Common Lisp, Clojure, CLOS 0.
- **Missing** (no row in any table): TXR / TXR Lisp, Coalton, Le Lisp, PicoLisp, Guile, CHICKEN, Chez Scheme, Janet,
  Bone Lisp, SBCL, Linear Lisp, 3-Lisp, Interlisp, Lisp 1.5, λ-calculus.
- **TXR Lisp is the main gap**: one of the three Lisps named by the spec for C2 (`C5.lean:80`) and the most traced
  member, yet absent, while Gerbil and LFE have `relation_k7pl` rows « un des trois Lisps modernes ».
- **Rows that look wrong or thin.**
  - `relation_k7pl.csv` Gambit Scheme: « déclaration-seule ; aucune trace » — there is a direct trace, `six`
    (`corpus.md:8106`), already flagged CORRECTED in `language-study-early-history-research-2026-12-31.md:378`.
  - `relation_k7pl.csv` Elisp: mechanism is a hypothesis (« langage d'extension vivant… ») while dated author traces
    exist on strings, scope and fold (§3.2).
  - `relation_k7pl.csv` Racket: « define générique » (VOC-2026-10-27-027) and `#lang` are not recorded.
  - No `relation_k7pl` row for Clojure (spec-prose `C5.lean:61`, author `def`), CLOS (author connectors), Common Lisp,
    Scheme or Lisp as such (author « Lisp/Scheme classique »; `lambda` « un acquis »), Linear Lisp (spec-prose).
  - `language.csv` Dylan origin list and `language_origin.csv` Dylan edges are consistent with Shalit 1996; no change.
  - `Lisp`, `Scheme`, `Common Lisp` have no origin edges (§2 note 1).

### 4.2 Proposed rows (NOT written to the data; French values; new values flagged)

`language.csv`

```csv
name,year,reference,memorymng,memorymodel,runtime,datamodel,paradigm,origins,note_identite,statut_trace,type_entite,inconnus_restants
TXR Lisp,2009 (TXR),"Kaz Kylheku, *TXR Reference Manual*, manuel d'auteur, étiqueté",GC,heap,bytecode et machine virtuelle; interprété,list; text,dialectal; fonctionnel; impératif,Lisp,"TXR réunit le langage de motifs et TXR Lisp, seul TXR Lisp relève de cette famille",spec-prose,inspiration,"Type exact du collecteur, année propre à TXR Lisp, antécédents nommés par l'auteur, référence au seuil de la règle de citation"
Coalton,à établir,"Robert Smith, « A Preview of Coalton 0.2 », billet d'auteur, 12 mars 2026, étiqueté",inconnu,inconnu,inconnu,list,fonctionnel,Common Lisp; Haskell,"langage typé hébergé dans Common Lisp, curryfication retirée en 0.2",hors-spec-seulement,inspiration,"Année de création, régime mémoire hérité de l'hôte non énoncé, compilation vers Common Lisp à confirmer en source"
Le Lisp,"début des années 1980, article en 1984","Jérôme Chailloux, Matthieu Devin et Jean-Marie Hullot, « LE_LISP, a portable and efficient LISP system », *ACM Symposium on LISP and Functional Programming*, 1984, DOI 10.1145/800055.802027",inconnu,inconnu,inconnu,list,fonctionnel; impératif,Lisp; VLISP,"système INRIA, machine virtuelle LLM3 rapportée par les manuels",déclaration-seule,inspiration,"Année exacte, collecteur, filiation VLISP et Maclisp à lire dans l'article ou les manuels, fonds Zotero sans lecture tracée"
PicoLisp,1988,"Alexander Burger, documentation d'auteur PicoLisp, étiquetée",inconnu,inconnu,interprété,list,fonctionnel; impératif,Lisp,,déclaration-seule,inspiration,"Aucun article ni norme repérés, aucune trace dans les matériaux"
λ-calcul de Church,,,,,,,,,,antécédent externe,antecedent_externe,
FLPL,,,,,,,,,,antécédent externe,antecedent_externe,
VLISP,,,,,,,,,,antécédent externe,antecedent_externe,
Linear Lisp,,,,,,,,,,antécédent externe,antecedent_externe,
Chez Scheme,1985,"R. Kent Dybvig, « The Development of Chez Scheme », ICFP 2006, DOI 10.1145/1159803.1159805",GC,heap; stack,compilé natif,list,dialectal; fonctionnel; impératif,Scheme,,témoin comparateur du protocole,temoin_externe,"Version épinglée et réglages du collecteur à arrêter à la mesure"
```

Flags: `témoin comparateur du protocole` is a **new `statut_trace` value** (the eight local and two ensemble Lisp
comparators of the protocol are neither inspirations nor memory-prototype witnesses). Guile, CHICKEN Scheme, Janet,
Bone Lisp and SBCL would follow the Chez pattern once a reference meeting the rule is chosen; none was verified here.
SBCL raises arbitrage 7 (`arbitrage.csv`, « entité versionnée, ou langage entier »): row `Common Lisp` with SBCL as
the measured implementation, or a row `SBCL`. Le Lisp uses `déclaration-seule` because no value says « holdings
without reading »; *Proposal*: a new value `fonds sans lecture` if the author wants the difference visible.

`language_origin.csv`

```csv
language,origine,type_relation,preuve,source
Lisp,λ-calcul de Church,emprunt de notation déclaré par le concepteur,"Histoire d'auteur, notation lambda de Church 1941 reprise, reste du livre non implanté","McCarthy, History of LISP, HOPL 1978, DOI 10.1145/960118.808387"
Lisp,FLPL,prédécesseur direct,"Histoire d'auteur, FLPL sans conditionnelles ni récursion, nouveau langage nécessaire","McCarthy, History of LISP, HOPL 1978, DOI 10.1145/960118.808387"
Lisp,IPL-V,contraste attesté,"Histoire d'auteur, peu de tentation de copier IPL dont la forme suit le chargeur JOHNNIAC","McCarthy, History of LISP, HOPL 1978, DOI 10.1145/960118.808387"
Scheme,λ-calcul de Church,fondement théorique,"Mémo de définition, interpréteur pour un λ-calcul étendu","Sussman et Steele, An Interpreter for Extended Lambda Calculus, MIT AI Memo 349, 1975"
Scheme,Lisp,descendance attestée,"Histoire HOPL de l'évolution de Lisp, passage à citer","Steele et Gabriel, The Evolution of Lisp, HOPL II, 1993, DOI 10.1145/155360.155373"
Common Lisp,Maclisp,descendance attestée,"Histoire HOPL et livre de référence, passage à citer","Steele et Gabriel 1993, DOI 10.1145/155360.155373 ; Steele, Common LISP: The Language, Digital Press, 1984"
CLOS,Common Lisp,composant normalisé,"Spécification CLOS publiée par le comité","Bobrow et al., Common Lisp Object System Specification, SIGPLAN Notices 23, 1988, DOI 10.1145/885631.885632"
Clojure,Lisp,filiation de famille,"Article HOPL, dialecte de Lisp sans descendance directe d'un Lisp antérieur","Hickey, A History of Clojure, PACMPL 4 HOPL, 2020, DOI 10.1145/3386321"
Racket,Chez Scheme,implémentation sur,"Rapport d'expérience, reconstruction de Racket sur Chez Scheme","Flatt et al., Rebuilding Racket on Chez Scheme, PACMPL 3 ICFP, 2019, DOI 10.1145/3341642"
Chez Scheme,Scheme,implémentation de,"Article de l'auteur sur le développement du système","Dybvig, The Development of Chez Scheme, ICFP 2006, DOI 10.1145/1159803.1159805"
Linear Lisp,Lisp,filiation de famille,"Article de définition, Lisp linéaire sans ramasse-miettes","Baker, Lively Linear Lisp, SIGPLAN Notices 27(8), 1992, DOI 10.1145/142137.142162"
Coalton,Common Lisp,implémentation sur,"Billet d'auteur, langage typé qui vit dans Common Lisp","Smith, A Preview of Coalton 0.2, 12 mars 2026, billet d'auteur étiqueté"
Coalton,Haskell,influence attestée puis retirée,"Billet d'auteur, fonctions curryfiées à la Haskell remplacées par l'arité fixe en 0.2","Smith, A Preview of Coalton 0.2, 12 mars 2026, billet d'auteur étiqueté"
TXR Lisp,Lisp,filiation de famille,"Manuel d'auteur, dialecte Lisp généraliste intégré à TXR","Kylheku, TXR Reference Manual, manuel d'auteur étiqueté"
Le Lisp,VLISP,descendance attestée,"Manuels INRIA de 1982 et 1986 rapportés, lecture à faire","Chailloux, Devin et Hullot 1984, DOI 10.1145/800055.802027, et manuels Le_Lisp archivés"
```

Flags: new `type_relation` values `emprunt de notation déclaré par le concepteur`, `composant normalisé`,
`influence attestée puis retirée`. Rows marked « passage à citer » or « lecture à faire » rest on a verified record
whose relevant passage was not read here. The Coalton → Haskell row is for the ML agent to confirm.

`relation_k7pl.csv`

```csv
language,type_relation,mecanisme,couche,preuve,origine
TXR Lisp,influence déclarée,"trace : un des trois Lisps modernes inspirant la syntaxe parenthésée de couche 2 ; hors spec, @ réservé au filtrage inspiré de TXR Lisp, relecture des motifs et des flux demandée",C2,"spec-prose ; spec/Spec/C5.lean:80 ; hors spec : #335 wiki/questions.md:1685 VOC-2026-10-27-044, :7596 VOC-2026-11-12-016",Influences déclarées vers K7PL
Clojure,influence déclarée,"trace : problème de l'île justifiant le refus des macros de lecture ; mot générique def retenu « L'approche de Clojure est la plus pertinente ici »",C2 lecture et définitions,"spec-prose ; spec/Spec/C5.lean:61 ; hors spec : wiki/questions.md:2106 VOC-2026-10-27-063",Influences déclarées vers K7PL
CLOS,influence déclarée,"trace : combinaison de méthodes :before, :after et :around reprise parmi les connecteurs monadiques ; :after agit sur le flux comme dans CLOS",C2 connecteurs,"hors-spec-seulement ; wiki/questions.md:1362 VOC-2026-10-27-030 ; #335 wiki/questions.md:8020 VOC-2026-11-14-003",Influences déclarées vers K7PL
Lisp,influence déclarée,"trace : lambda, mot de Church et de la famille Lisp, héritage établi comme acquis ; couche 2 lue comme un Lisp ou Scheme classique sur le tas, sans GC ni RC ; espaces de noms Lisp-2 en couche 1 et Lisp-1 en couche 2","C1 espaces de noms, C2","spec-prose ; spec/Spec/C1/GerminalAxiomatics.lean:929-930 ; spec/Spec/C5.lean:77 ; hors spec : wiki/primitives.md:89, :100 VOC-2026-10-26-002 ; #335 wiki/questions.md:7700 VOC-2026-11-12-017",Influences déclarées vers K7PL
Linear Lisp,comparaison déclarée,"trace : types linéaires d'un Lisp parmi les systèmes de ressources synthétisés",C1,spec-prose ; spec/Spec/C1/Postulates.lean:28,Comparaisons et rejets explicites
Coalton,comparaison déclarée,"trace : arité fixe préalable aux arguments nommés :propriété valeur, localité de l'erreur, échappement vers l'hôte avec promesse",C2,"hors-spec-seulement ; 93468086:docs/recherche/corpus.md:6147, :8026-8044",Comparaisons et rejets explicites
Elisp,influence déclarée,"trace : saut de ligne caractère de la chaîne comme en Emacs Lisp ; sémantique de fold à la emacs ; liaison lexicale d'emacs pour le périmètre","C2 lecture, portée",hors-spec-seulement ; wiki/questions.md:1020 ; #335 wiki/questions.md:1821 VOC-2026-10-27-051 ; :3565 VOC-2026-10-28-030,Influences déclarées vers K7PL
```

Flags: the Elisp row replaces the existing hypothesis row; Coalton and Linear Lisp use the existing value
`comparaison déclarée` with the existing origin `Comparaisons et rejets explicites`. Paths without commit are on main
`4e4a401e`.

## 5. Open questions and human actions for the author

1. **Le Lisp and PicoLisp.** Confirm what « étudié » covers: for Le Lisp the only trace is the arc H holdings
   (`arcs.json:3098`, `:3145`, VLISP keys); for PicoLisp nothing. Should they enter as `déclaration-seule`, and should
   the data distinguish « fonds sans lecture » (HUMAN ACTION REQUIRED)?
2. **Guile, CHICKEN, Chez, Janet, SBCL, Bone Lisp.** Every trace comes from the December benchmark comparators. Were
   they studied for K7PL's design as well, or only as measurement witnesses? This decides `inspiration` versus a new
   witness status (§4.2).
3. **The founder anchor.** main cites no McCarthy, Church or Kohlbecker; #352 adds Church 1936 only. Retain McCarthy
   1960 (and McCarthy 1978 for the notation edge) and Kohlbecker et al. 1986 as anchors of C5, as #356 rows 258–259
   propose? Spec change, requires the author's request.
4. **Lisp-1 / Lisp-2.** The C1 table uses the terms without a source. Gabriel and Pitman's 1988 paper on function
   and value cells is the usual origin; it was not found in OpenAlex and is not verified here (open).
5. **C2 reading.** Does « un Lisp/Scheme classique, sur le heap (sans gc ni rc …) » replace or complete the spec's
   « TXR Lisp, Gerbil, LFE »? The spec sentence and the author's dated reading are different objects.
6. **X-expressions.** Is K7PL's name related to Racket's X-expressions (XML as S-expressions)? No trace either way.
7. **Coalton's « trois degrés d'engagement »** (`corpus.md:5902`): source not located in the corpus.
8. **Unverified here** (OpenAlex credits exhausted or no primary source found): first years of TXR Lisp and Janet;
   Guile and CHICKEN references; Le Lisp's VLISP and Maclisp wording; Maclisp, Interlisp and Lisp Machine Lisp
   descent passages in Steele & Gabriel 1993; Brooks & Gabriel 1984 DOI `10.1145/800055.802015` (not in OpenAlex).
