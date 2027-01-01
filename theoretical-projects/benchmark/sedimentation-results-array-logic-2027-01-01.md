<!--
SPDX-FileCopyrightText: 2027 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Array and logic families, and the genealogy method: questions settled by sedimentation (research record, 1 January 2027)

On 1 January 2027 the author asked that the questions choosing between theories, provenances, references and
mechanisms be researched and compared instead of being put to them:

> « Il y a de nombreuses questions me demandant de faire des choix entre des théories, des provenances, des
> références et des mécanismes => toutes ces questions doivent faire l'objet d'un travail de recherche et de
> comparaison et suivre la méthodologie de sédimentation. »

This record applies the [working protocol of #356](https://github.com/AntheaLiles/k7pl/blob/4dc3f279/theoretical-projects/sedimentation-protocol.md) to F-X2, F-A5, F-A6, F-G1, F-G3, A-G8 and A-G18. An assistant did the research on 1 January 2027, reading only; its report is
kept below as written, with local paths replaced by the commits they name.

The outcomes are positions reached by the protocol, not decisions. Each stays a dated position until the global lot
ratifies it (VOC-2026-10-26-002), and the author can reopen it with a note. A narrowed question goes back to the author
in its narrower form. Under F-X4 no correction of the genealogy data is applied before every family is answered: the
corrections below are proposals. Nothing in `spec/` changes. The family reports it builds on are [language-family-array-research-2026-12-31.md](language-family-array-research-2026-12-31.md) and [language-family-logic-query-research-2026-12-31.md](language-family-logic-query-research-2026-12-31.md).

Commits read: main `4e4a401e`; #352 `ee7cc707`; #356 `4dc3f279`; #361 `be9d1b43`
(`theoretical-projects/benchmark/`, cited below as `bench/`); #335 `67aaf413`; early corpus `93468086`.

Conventions. *Fact*: observed in a file or a source. *Interpretation*: my reading. *Hypothesis*: not established.
"Verified" means the work was found in OpenAlex by DOI or by an exact title match, on 1 January 2027; the text read
is stated each time (abstract, full text, or existence only). Outcomes are positions reached by the protocol, not
decisions.

Working hypothesis for provenances (protocol; `bench/README.md:678`, `:679`, `:690`): an edge holds when a designer
attests it (F-X1) and K7PL borrows the element (F-L4); its layer is the layer of the borrowed mechanism; the genealogy
shows how languages inspired K7PL (F-X3).

---

### F-X2 — How genealogy nodes are named: by calculus and founder, or by calculus alone

- **Kind**: reference (identity of an antecedent node). Split: the identity criterion is taken here; the spelling of
  each label, where the author wants another one, stays the author's.
- **Property (step 1)**: one node per theory across the six family reports; the label picks out one theory without
  ambiguity; the label agrees with the authors of the primary source written in the node's `reference` column.
- **Candidates (step 2)**:
  - C1, by calculus and founder (« λ-calcul de Church »). *Fact*: the data already names 17 antecedent nodes this
    way, among them `CBPV de Levy` (`bench/genealogy-data/language.csv:12`), the two Saraswat rows (`:102`, `:109`),
    `modèle de tableaux imbriqués de Brown` (`:103`), `notation en brins de Trenchard More` (`:105`). The Lisp
    report writes « λ-calcul de Church » (`bench/language-family-lisp-research-2026-12-31.md:331`, `:349`); the array
    report writes « logique combinatoire de Schönfinkel et Curry » (`bench/language-family-array-research-2026-12-31.md:451`, `:461`).
  - C2, by calculus alone (« λ-calcul »). *Fact*: the concatenative report writes « logique combinatoire » for the same
    theory (`bench/language-family-concatenative-process-research-2026-12-31.md:386`, `:412`), which already collides
    with the array report's name.
- **Hypotheses (step 3)**: C2 assumes that the calculus name alone is unique in the project's field. C1 assumes a
  primary source with named authors for each node, which F-X1 already requires (a node enters only through an edge
  its designers attest, `bench/README.md:678`).
- **Reading (working hypothesis for references)**: C2's hypothesis fails on homonyms that the project's own records
  name. *Fact*: « l'homonymie avec la satisfaction de contraintes, centrale dans K7PL, doit être désambiguïsée par
  écrit » (CSP; `4dc3f279:theoretical-projects/calculi-foundations/anchoring-by-calculus-2026-12-25.md:397`);
  « ρ-calcul, quatre homonymes » … « hors périmètre, homonymie à désarmer » (`:431`, `:435`). Two of the four ρ works
  were verified (Niehren and Müller 1995, DOI 10.1007/3-540-60688-2_43; Cirstea, Kirchner and Liquori 2001,
  DOI 10.1007/3-540-45315-6_11; existence only). « narrowing » has at least four readings (F-G1 below).
- **Prevalence (step 6)**: no postulate or axiom is involved. Unmatched hypothesis: C2's uniqueness. Parameterise,
  not add: C1 is the convention the data already uses; C2 would need a new disambiguation device for CSP, ρ and
  narrowing. The founder is the author or authors of the work in `reference` (two when the source has two, as
  Schönfinkel and Curry); a short form goes to `alias.csv`, whose rows already mean « pas une entité distincte »
  (`bench/genealogy-data/alias.csv:2`).
- **Evidence status (step 7)**: repository facts checked at `be9d1b43` and `4dc3f279`; two ρ sources verified
  (existence). The κ homonymy (Hasegawa 1995 against Danos and Laneve 2004) was not used: OpenAlex has no abstract
  for Danos and Laneve 2004, so I could not check that it names a « κ-calculus ».
- **Outcome (step 8)**: **Settled**, option "by calculus and founder", at step 6 (unmatched hypothesis of C2;
  parameterise). Consequence: « logique combinatoire » becomes « logique combinatoire de Schönfinkel et Curry » in the
  concatenative rows.
- **Against #352**: not applicable (data, not `spec/`).

### F-A5 — Trenchard More's strand notation: is it his array theory of 1973?

- **Kind**: reference (identity of the node `notation en brins de Trenchard More`, `bench/genealogy-data/language.csv:105`)
  and provenance (the edge `APL2 → notation en brins de Trenchard More`, « influence de notation »,
  `bench/genealogy-data/language_origin.csv:233`).
- **Property (step 1)**: the node is one entity that a designer of APL2 attests as the source of strand notation.
- **Candidates (step 2)**:
  - More's 1973 array theory. Primary source read: Brown, « A development of APL2 syntax », *IBM J. Res. Develop.*
    29(1), 1985, DOI 10.1147/rd.291.0037 (verified in OpenAlex by DOI; full text read from the Computer History
    Museum's Software Preservation copy, page images checked). Brown is APL2's designer. Quotations:
    - p. 37: « APL2 is based on this writer's Ph.D. thesis [1], the array theory of Trenchard More [2], and most of
      all on APL1. »
    - p. 43: « This is called *vector notation* in APL2 and *strand notation* by others [2]. »
    - p. 46 (Acknowledgments): « Trenchard More, whose work prompted the use of vector notation in APL2 ».
    - p. 47, reference [2]: « T. More. "Notes on the Development of a Theory of Arrays," IBM Philadelphia Scientific
      Center Report 320-3016. May 1973. »
    - p. 48 lists separately, as a general reference, « Trenchard More, Jr., "Axioms and Theorems for a Theory of
      Arrays," IBM J. Res. Develop. 17, No. 2, 135-175 (1973). » (DOI 10.1147/rd.172.0135, verified, existence only).
  - Another source. Only a tertiary page (APL Wiki, seen through a search-engine snippet; the page itself refused
    access) credits More with extending strand notation to arbitrary arrays. It does not meet the citation rule and
    is not used.
- **Hypotheses (step 3)**: F-X1 asks for a designer's attestation. Brown meets it. K7PL itself cites Brown 1985 at
  `4e4a401e:spec/Spec/C1/GerminalAxiomatics.lean:26-28`, for the method of deriving a syntax from a few principles.
- **Reading (working hypothesis)**: the designer of APL2 attests that the notation comes from More's 1973 work on
  the theory of arrays. The source he cites is the May 1973 report 320-3016, not the *IBM J. Res. Develop.* article.
  *Fact*: the data cites Brown & Crowder 1991 (DOI 10.1147/sj.304.0433, verified, existence only) and Brown, Pakin
  and Polivka 1988 for this edge (`language_origin.csv:233`); I did not check that either states it.
- **Prevalence (step 6)**: no postulate is involved. Parameterise, not add: F-A1 already makes « More 1973 » a root
  of the family (`bench/README.md:711`). The strand-notation row is then that node, « théorie des tableaux de More »
  under F-X2, and the edge keeps its type « influence de notation » with Brown 1985, pp. 37, 43 and 46 as its source.
- **Evidence status (step 7)**: Brown 1985, full text read. The 1973 report is not in OpenAlex (no match) and was not
  read. The 1973 article was not read; whether it contains the notation itself is unchecked.
- **Outcome (step 8)**: **Settled**, option "yes", with this source: More's 1973 array theory, in the report 320-3016
  that Brown 1985 cites at p. 43, note [2]. Deciding step: the working hypothesis (a designer's attestation), then
  step 6 (merge into the existing More 1973 node).
- **Against #352**: #352 cites Brown 1985 at `C1/GerminalAxiomatics.lean:28` as main does; no conflict.

### F-A6 — Floating against grounded arrays: does the nested data of layer 3 take a side?

- **Kind**: theory.
- **Card defect**: the card pairs « floating, as SHARP APL and J » and « grounded, as APL2 ». The primary source says
  the reverse: « The majority of implementations followed IBM's APL2 path with APL2 "floating" arrays; others aligned
  themselves with SHARP APL and "grounded" arrays » (Hui and Kromberg, « APL since 1978 », *PACMPL* 4 (HOPL), 2020,
  DOI 10.1145/3386319, abstract, verified in OpenAlex). The array report agrees with the source
  (`bench/language-family-array-research-2026-12-31.md:102`, `:245-246`). Below, APL2 is floating and SHARP APL and J
  are grounded.
- **Property (step 1)**: does layer 3 identify a simple scalar with its enclosure (floating), or keep every enclosure
  distinct from its content (grounded)?
- **Candidates (step 2)**:
  - Floating (APL2; More's theory). More 1979, « The nested rectangular array as a model of data », *APL Quote Quad*
    9(4), DOI 10.1145/390009.804440 (verified; abstract read): « A one-sorted theory of arrays, in which type is
    preserved for empty arrays ». IBM, *APL2 Language Summary* SX26-3851-02 (read): « A simple scalar has a depth of
    0 » (p. 25); « Enclose: A scalar array whose only item is R. » (p. 63).
  - Grounded (SHARP APL, J): Hui and Kromberg 2020, abstract (above).
  - Typed nesting (the candidate the spec already uses): Gibbons 2017, « APLicative Programming with Naperian
    Functors », ESOP, DOI 10.1007/978-3-662-54434-1_21 (verified, existence), already proposed at `eq:yoneda-tableau`
    (`4dc3f279:theoretical-projects/theory-sources.md:348`, F-A3); Slepak, Shivers and Manolios 2014, Remora,
    DOI 10.1007/978-3-642-54833-8_3 (verified, existence; `theory-sources.md:351`).
- **Hypotheses (step 3)**:
  - Floating: one sort of value, the array; an `enclose` primitive; and an identification that holds for simple
    scalars only, so `enclose` must test whether its argument is a simple scalar.
  - Grounded: an `enclose` primitive that is a free, injective constructor at every argument.
  - Typed nesting: arrays indexed by a type, `Vec n T` read as `Hom(Fin n, T)`; nesting is a type `Vec n (Vec m T)`.
- **Deposit and ascent (steps 4 and 5)**: *Fact*: layer 3's values are typed, `V ::= b | … | Vec n V | … | ∃α.V |
  μα.V | …` (`4e4a401e:spec/Spec/C3/TypeGrammar.lean:40`; same line on #352). `eq:yoneda-tableau` states
  `Hom(Fin(n),T) ≅ Hom(I,T)^n ≅ T^n = Vec(n,T)` and « Vec n T n'est pas un type primitif supplémentaire, c'est une
  notation pour Hom(Fin(n), T) » (`4e4a401e:spec/Spec/C2/AdjunctionsAndEnrichment.lean:66-77`). The array literal
  is rectangular: « `[1 2 | 3 4]` dénote une matrice deux par deux, dont les rangs doivent avoir la même longueur »
  (`4e4a401e:spec/Spec/C5/UniversalSExpressions.lean:253-255`). The logical relation is « point par point, à
  longueur égale » on `Vec` (`4e4a401e:spec/Spec/C4/OperationalSemantics.lean:787`). No enclose, box or disclose
  exists: a search of `spec/Spec` for `floating|grounded|flottant|enclose|APL2|imbriqu` finds only floating-point
  arithmetic, mailboxes and the APL2 method citation. Typed nesting deposits in layer 3 as it stands. Floating cannot
  deposit: its one-sorted hypothesis has no counterpart in a typed grammar, and its identification depends on the
  kind of the item, where the spec's identification `Hom(I,T) ≅ T` is an isomorphism stated for every `T`. Grounded
  would deposit as a free constructor if a box were added (the `∃α.V` and `⊕` formers already give tagged,
  distinct wrappers). Ascent: not applicable; the card concerns layer 3.
- **Prevalence (step 6)**: no postulate or axiom conflicts. Unmatched hypotheses: floating's one sort and enclose;
  grounded's enclose. What the spec transcribes (typed `Vec`, rectangular literal) already answers how layer 3 nests.
  Adding a box is an addition to `spec/`, hence the author's.
- **Evidence status (step 7)**: Hui and Kromberg 2020: abstract only (the full text refused access). The floating
  rule « a simple scalar is its own enclosure » was not read in a primary source: the *APL2 Language Summary* does
  not state it in the pages read, and More's 1979 text was not read beyond the abstract.
- **Outcome (step 8)**: **Settled**, option "out of scope", at step 4 (no object in layer 3: no enclose, typed
  nesting), confirmed at step 6 (floating's hypotheses unmatched). Watch trigger: if a box, enclose or ragged nesting
  is proposed for layer 3, its typed form is grounded; that addition is the author's.
- **Against #352**: #352 has the same grammar, iso and literal (`ee7cc707:spec/Spec/C3/TypeGrammar.lean:40`;
  `C2/AdjunctionsAndEnrichment.lean:66`; `C5/UniversalSExpressions.lean:253`); it takes no side either. Agrees.

### F-G1 — Which reading of « narrowing »

- **Kind**: theory, split. The mechanism behind each use is taken here. The word the specification keeps, and where,
  is left to the author (a `spec/` wording; under F-X5, sources go to `theory-sources.md` on #356 and `spec/` stays
  unchanged, `bench/README.md:681`).
- **Property (step 1)**: for each place the word appears, which mechanism, with which hypotheses, answers to the text.
  *Fact*, the places on main (the same text on #352 at the lines in brackets):
  - P1, gloss: « Procédure de résolution qui restreint pas à pas l'ensemble des valeurs qu'une variable peut prendre,
    jusqu'à décider si une contrainte est satisfiable. » (`4e4a401e:spec/Spec/Refs/GlossList.lean:354-357`; #352 `:353`)
  - P2: « reste au narrowing ce dont le coût de vérification est prévisible sans recherche, part au solveur ce qui
    exige une exploration dont la durée ne se borne pas syntaxiquement » (`C3/ValueConstraints.lean:24-30`; #352 same)
  - P3: « le compilateur y répond par narrowing en proposant les termes qui le raffinent jusqu'à devenir acceptables.
    Cette réponse n'est pas une lecture supplémentaire du système de types : c'est une synthèse dirigée par les types
    et les grades, donc une recherche de preuve, avec espace de recherche et possibilité d'échec »
    {`hughesProgramSynthesisGraded2024`}; « K7PL retient le schéma soustractif … de la programmation logique
    linéaire » {`hughesResourcefulProgramSynthesis2021`} (`C3/OpenStructuresEffectsAndMetatheory.lean:166-176`; #352 `:172-182`)
  - P4, hole completion in the case study (`C7/CaseStudyIIInteractiveDevelopmentAndLibrary.lean:36`; #352 same)
  - P5, the typed hole and « la complétion par narrowing » (`C6/WhatTheSolverReturns.lean:252`, `:287`; #352 `:260`, `:295`)
  - P6: « Le narrowing déjà mobilisé en Phase 3 raffine au passage le type de chaque branche d'un `match` »
    (`C6/CompilationProcess.lean:120`; #352 `:139`). Phase 3 is type and modality inference (`:78`).
  - P7: `logic`, « aucune — il guide le _narrowing_ » / « la résolution de contraintes, sans pouvoir ajouté », in a
    table of keywords of which « aucun d'eux n'ajoute de pouvoir au vérificateur »
    (`C5/UniversalSExpressions.lean:301-305`, `:328-330`; #352 `:329`)
  - P8, hypothesis D_det: « l'_ordre de recherche_ du narrowing et de la synthèse dirigée par les grades, qui est une
    recherche de preuve » (`C4/OperationalSemantics.lean:662`; #352 `:838`)
  - Early author manuscript: « la complétion n'est que la recherche, dans ce même treillis, des raffinements qui
    satisfont la contrainte » (`93468086:archives/manuscrit-org/K7_LSP_REPL.org:7`). No citation key ever stood at
    the word before P3's.
- **Candidates (step 2)** (all verified in OpenAlex; text read stated):
  - A, functional-logic narrowing: Antoy, Echahed and Hanus, « A needed narrowing strategy », POPL 1994,
    DOI 10.1145/174675.177899 (abstract: « Narrowing is the operational principle of languages that integrate
    functional and logic programming »); roots Slagle 1974, DOI 10.1145/321850.321859, and Hullot 1980,
    DOI 10.1007/3-540-10009-1_25 (existence). Proposed « (likely) » at `4dc3f279:theoretical-projects/theory-sources.md:184`.
  - B, domain narrowing in constraint solving: Benhamou and Older, « Applying interval arithmetic to real, integer,
    and boolean constraints », *J. Logic Programming* 32(1), 1997, DOI 10.1016/s0743-1066(96)00142-2 (existence;
    no abstract in OpenAlex); Apt, « The essence of constraint propagation », *TCS* 221, 1999,
    DOI 10.1016/s0304-3975(99)00032-8 (full text read, arXiv cs/9811024): constraint propagation algorithms are
    « (also called (local) consistency, consistency enforcing, Waltz, filtering or narrowing algorithms) » (§1, p. 2);
    reduction functions are « (also called relaxation rules or narrowing functions) » (p. 2); Theorem 11: every
    terminating run of the generic algorithm computes a least fixed point, and « If all (D_i, ⊑_i) … satisfy the
    finite chain property, then every execution of the CI algorithm terminates » (p. 10); Apt attributes to
    Benhamou and Older the proof that their interval function is a monotonic, idempotent domain reduction function
    (p. 21).
  - C, refinement of a type per branch: Tobin-Hochstadt and Felleisen, « The design and implementation of Typed
    Scheme », POPL 2008, DOI 10.1145/1328438.1328486 (abstract: « the novel notion of occurrence typing »).
  - D, type- and grade-directed synthesis: Hughes and Orchard, ESOP 2024, DOI 10.1007/978-3-031-57262-3_4 (abstract:
    grades « constrain the search space of programs »); Hughes and Orchard, LOPSTR 2020, pub. 2021,
    DOI 10.1007/978-3-030-68446-4_8 (abstract: « adapting Hodas and Miller's input-output model of linear context
    management to a graded modal linear type theory »).
  - E, added from the literature: the narrowing operator of abstract interpretation, Cousot and Cousot, POPL 1977,
    DOI 10.1145/512950.512973 (existence only; content not read).
- **Hypotheses (step 3)**:
  - A: a program given as a rewrite system, free logic variables instantiated by unification, a non-deterministic
    search that may not terminate; it is an evaluation principle.
  - B: a lattice of domains, monotone reduction functions, chaotic iteration; terminates on finite chains; no search
    unless splitting is added.
  - C: a type lattice; a branch condition refines the type by a meet; decidable, search-free, inside type checking.
  - D: a graded type system; proof search with a search space and failure; resource management by Hodas and Miller's
    input-output model; a bound on the search.
  - E: a post-fixpoint reached by widening, refined downward by a narrowing operator; it does not decide a constraint.
- **Deposit and ascent (steps 4 and 5)**: B and C deposit in layer 3: a terminating monotone iteration on a lattice
  of finite height is exactly the condition the spec states for its own fixed points (« le plus petit élément, la
  décidabilité de l'égalité … et la hauteur finie du type pour garantir la terminaison »,
  `4e4a401e:spec/Spec/C2/AdjunctionsAndEnrichment.lean:339-342`). They ascend unchanged: they act on types and
  domains at compile time, not on linear values (axis: structural rules on values). D deposits in layer 1: the
  input-output model exists because linear hypotheses can be neither copied nor dropped; its budget grade bounds it
  (P3). A does not deposit: it is an evaluation principle with logic variables, while every K7PL place is a
  compile-time procedure (Phase 3, the hole, the solver split) that adds no power to the verifier (P7).
- **Prevalence (step 6)**: no postulate excludes a candidate on cost. *Fact*: P3 « ne gouverne donc pas le coût de la
  compilation elle-même » (`4e4a401e:spec/Spec/C1/Postulates.lean:231-237`; same on #352). Unmatched hypotheses
  decide: A needs a rewrite-rule program with logic variables, which no place has; E does not decide satisfiability
  (P1). By place: P1, P2, P7 match B; P6 matches C (*Interpretation*: C is B on the type lattice); P3, P4, P5 match
  D, which P3 cites; P8 names « le narrowing » and « la synthèse » as two searches and matches D. No single candidate
  matches all places: P2 says « sans recherche », P3 and P8 say « recherche de preuve ».
- **Evidence status (step 7)**: abstracts read for A, C, D; Apt 1999 read in full for B; Benhamou and Older 1997
  existence only; E existence only. Two internal tensions for the author: P2 against P3/P8 on search; and
  `C3/ValueConstraints.lean:29` (« gouverné par P3 ») against `C1/Postulates.lean:231-237` (P3 does not govern
  compilation cost). Neither is settled here.
- **Outcome (step 8)**: **Settled** for the mechanism, option "several, each named": B at P1, P2, P7; C, as B's
  type-level case, at P6; D at P3, P4, P5, P8; A is not K7PL's narrowing (step 6, unmatched hypotheses). Proposed
  sources for #356 under F-X5: Benhamou and Older 1997 and Apt 1999 for B; Tobin-Hochstadt and Felleisen 2008 for C;
  D is already cited. **Residual for the author** (the word in `spec/`):
  (a) keep one word with two glossed senses, each with its source;
  (b) keep « narrowing » for B and C, and call D « synthèse dirigée par les types et les grades » at P3, P4, P5, P8;
  (c) keep « narrowing » for D, and call B « réduction de domaine » or « propagation » at P1, P2, P7.
- **Against #352**: #352 keeps the same text and the same single citation (D). This outcome agrees with #352 where it
  cites, and disagrees with `4dc3f279:theoretical-projects/theory-sources.md:184` (A, « likely »).

### F-G3 — Merge the two Saraswat entities; Datafun, CHR, Mercury, linear logic programming and the ρ comparison as rows

- **Kind**: part 1 reference (node identity); part 2 provenance (does each inspire K7PL, F-X3; not whether it was
  studied, card note).
- **Property (step 1)**: part 1, one node per theory; part 2, an edge to K7PL holds when attested and borrowed.
- **Candidates (step 2)**:
  - Part 1. *Fact*: `modèle de contraintes concurrentes de Saraswat` (`bench/genealogy-data/language.csv:102`),
    origin of Oz from Van Roy and Haridi 2004 (`language_origin.csv:139`); `programmation par contraintes concurrentes
    de Saraswat` (`language.csv:109`), origin of Janus from Saraswat, Kahn and Levy 1990 and Kahn and Saraswat 1990
    (`language_origin.csv:223`). Primary source of the theory: Saraswat and Rinard, « Concurrent constraint
    programming », POPL 1990, DOI 10.1145/96709.96733; Saraswat, *Concurrent Constraint Programming*, MIT Press
    1993, DOI 10.7551/mitpress/2086.001.0001 (both verified, existence). Van Roy and Haridi 2004 and Kahn and
    Saraswat 1990 (DOI 10.1145/97945.97955) are "likely" matches in OpenAlex.
  - Part 2:
    - Datafun, Arntzenius and Krishnaswami, ICFP 2016, DOI 10.1145/2951913.2951948 (verified, existence).
    - Linear logic programming, Hodas and Miller, *Inf. Comput.* 1994, DOI 10.1006/inco.1994.1036 (verified; it is
      in the reference list of Hughes and Orchard 2021 in OpenAlex, and their abstract names it, quoted under F-G1).
    - CHR, Frühwirth, *J. Logic Programming* 1998, DOI 10.1016/s0743-1066(98)10005-5 (verified, existence).
    - Mercury, Somogyi, Henderson and Conway, *J. Logic Programming* 1996, DOI 10.1016/s0743-1066(96)00068-4 (verified,
      existence).
    - ρ comparison: Cirstea and Kirchner 2001 (uncertain OpenAlex match, DOI 10.1093/jigpal/9.3.339); Cirstea,
      Kirchner and Liquori 2001; Niehren and Müller 1995 (verified, existence).
- **Hypotheses (step 3)**: part 1, the two labels denote Saraswat's cc framework. Part 2, the borrowed element must be
  located where K7PL borrows it (F-L4).
- **Reading (working hypothesis)**:
  - Part 1: both edges point at Saraswat's concurrent constraint programming; two labels, one theory.
  - Datafun: attested and borrowed. « Le procédé est celui de Datafun … K7PL n'en retient pas la présentation à deux
    zones …, mais l'idée que la monotonie est une propriété déclarée et vérifiée »
    (`4e4a401e:spec/Spec/C2/AdjunctionsAndEnrichment.lean:103-106`; #352 same). Layer 3 (monotone fixpoint of finite
    height, `:339-342`).
  - Linear logic programming: attested and borrowed. « K7PL retient le schéma soustractif de gestion des ressources,
    dérivé du modèle de contexte entrée-sortie de la programmation logique linéaire »
    (`4e4a401e:spec/Spec/C3/OpenStructuresEffectsAndMetatheory.lean:174-175`; #352 `:180-181`). Node « programmation
    logique linéaire de Hodas et Miller », reached through Hughes and Orchard 2021. Layer 1 (linear context
    management), used by the compile-time synthesis.
  - CHR: no place in `spec/` on main or #352 names or borrows it; it lives in #335's wiki and a withdrawn card
    (`bench/language-family-logic-query-research-2026-12-31.md:227-229`).
  - Mercury: mentions in the early records only (`bench/language-family-logic-query-research-2026-12-31.md:230-233`);
    nothing borrowed.
  - ρ: main has none. #352 compares and marks the limit: « Reconnaître un motif en couche 3 ne confère donc pas à une
    règle de réécriture le statut de valeur » (`ee7cc707:spec/Spec/C4/LocalScale.lean:29-33`); « Ce rapprochement
    éclaire les services, mais laisse à justifier les canaux linéaires » (`C4/UnderlyingProcessCalculus.lean:43-46`).
    A comparison, not an inspiration; and #352 is not the author's text.
- **Prevalence (step 6)**: no postulate involved. Part 1, parameterise: keep the label that matches the primary
  source's title, « programmation par contraintes concurrentes de Saraswat », and put the other in `alias.csv`.
- **Evidence status (step 7)**: spec places read at both commits; sources verified as stated; the content of the
  Oz and Janus sources was not re-read.
- **Outcome (step 8)**: **Settled**. Part 1: "yes", merge (step 6). Part 2: "some": Datafun (layer 3) and linear
  logic programming (Hodas and Miller, layer 1) as rows; CHR, Mercury and the ρ comparison not as rows (working
  hypothesis: nothing borrowed). Watch: CHR, if the rules dossier of #335 is answered with a borrowing. Card context,
  the Prolog edges: the three edges cite ISO/IEC 13211-1 marked « texte payant non consulté »
  (`bench/genealogy-data/language_origin.csv:31-33`). A standard dates the language but does not attest a
  filiation; the designers' account is Colmerauer and Roussel, « The birth of Prolog », HOPL II 1993,
  DOI 10.1145/154766.155362 (verified, existence; not read), with Robinson 1965, DOI 10.1145/321250.321253, and
  Kowalski 1974, IFIP (verified, no DOI) for the two foundation nodes.
- **Against #352**: #352 carries the same Datafun and linear-logic-programming sentences; its ρ comparisons are not
  rows. Agrees.

### A-G8 — How to code parentages the author does not claim

- **Kind**: mechanism outside the language (data method). Whether a given line is claimed is the author's testimony.
- **Property (step 1)**: the register keeps lines that hold under the working hypothesis apart from lines that do not
  (yet), without losing either.
- **Candidates (step 2)**: (1) coded with an explicit status; (2) only the claimed ones; (3) the research's
  recommendation: a closed claim status « claimed by the author », « not claimed, recognised by a source », « claimed,
  then set aside », with the asserting agent, every A-G1 find entering as « not claimed, recognised by … »
  (`bench/genealogy-method-research-2026-12-31.md:320-323`). Sources used there: W3C PROV-DM §5.3.5 (attribution over
  generic influence), Valverde and Solé 2015, Wikidata P737, all marked VERIFIED by that report (`:306-312`); I did not
  re-check them.
- **Hypotheses (step 3)**: (2) assumes no unclaimed line needs keeping. (1) and (3) assume a status the author can
  change line by line.
- **Reading (working hypothesis)**: an edge to K7PL holds only when the author attests it. A status is what tells a
  holding edge from a research find, so the working hypothesis itself needs it.
- **Prevalence (step 6)**: no postulate. The author's earlier answers: A-G1, « Find the missing filiations »
  (`bench/README.md:246`), needs a place for finds the author has not claimed; A-G6, chosen, puts a claimant column
  (the language's designer, a third-party source, the K7PL author) on each line (`:338`;
  `bench/genealogy-method-research-2026-12-31.md:232-233`); A-G13, settled by F-X3, « The data stays a register that
  names the claimant of each line » (`bench/README.md:741`). Option (2) contradicts A-G1. Parameterise, not add: two
  of the three status values follow from A-G6's claimant; « claimed, then set aside » is the one value A-G6 does not
  carry.
- **Evidence status (step 7)**: repository facts checked at `be9d1b43`.
- **Outcome (step 8)**: **Settled**, option "the research's recommendation" (coded, explicit claim status), at step 6.
  Applied with the rows (F-X4). Whether each line is claimed stays the author's.
- **Against #352**: not applicable.

### A-G18 — The trait by which each of the 33 names inspired K7PL

- **Kind**: provenance, split. The author's declaration of the 33 names (31 December 2026) is the designer's
  attestation of each name. The trait is the borrowed element (F-L4). Under A-G13 the annex is the author's
  narrative, trait by trait, and the data is a register naming the claimant of each line (`bench/README.md:741`).
  This card settles the register line where the evidence holds the author's words; the narrative stays the author's.
- **Property (step 1)**: for each name, the element K7PL took from it, stated by the author or located in the text
  that borrows it, with its layer.
- **Candidates (step 2)**: the research's corrected traits (`bench/declared-filiations-1-17-research-2026-12-31.md:651-669`;
  `bench/declared-filiations-18-33-research-2026-12-31.md:601-618`), whose language facts those reports verified
  against reference sources (I relied on their checks and did not re-verify each manual), against two kinds of
  author evidence:
  - the author's recorded answers in #335's wiki (`67aaf413:wiki/questions.md`);
  - the author's early syntheses. *Fact*: « Les synthèses et les analyses sont celles de l'auteur »
    (`93468086:docs/recherche/corpus.md:5`), and the author's manuscript (`93468086:archives/manuscrit-org/`).
  A third kind, a `spec/` place that cites a work on the language where the element is borrowed, exists for Scala
  only.
- **Hypotheses (step 3)**: a trait is settled when the author's words name the language with the element, or `spec/`
  cites a work on the language at the borrowing. A research feature that K7PL also has, with no such statement, stays
  a proposal: the same element can have other sources, and « assumed traits » were the assistant's hypotheses in the
  data (`bench/declared-filiations-1-17-research-2026-12-31.md:11-14`, `:24`).
- **Reading (working hypothesis), name by name**:

| Name | Research verdict | Author's words or `spec/` place | Position | Status |
|---|---|---|---|---|
| AWK | corrected | « All of them as AWK but the flow is rooted to automatas » (VOC-2026-11-12-001, `67aaf413:wiki/questions.md:6797-6800`); `awk` replaced by `stream-awk` on R-expressions (`93468086:archives/manuscrit-org/K7_Sushi.org:7`; `72ed0100:spec/Spec/AnnexeC.lean:36-40`) | every matching pattern–action runs on each record of the flow, the flow routed to automata; layer 2 (`case` « propriété exclusive de la couche 2 », `:7596`) | Settled |
| Alef | corrected | none by name | research's trait (typed channels, exhaustive `alt`) a proposal | Narrowed |
| Analytica | no counterpart | none | author's testimony only | Narrowed |
| Ballerina | corrected | none | proposal | Narrowed |
| CLAIRE | corrected (partial) | none | proposal | Narrowed |
| Chapel | corrected | none | proposal | Narrowed |
| Curry | corrected (homonym) | none | proposal; by F-G1, Curry's needed narrowing is not K7PL's narrowing | Narrowed |
| Cypher | corrected (partial) | none | proposal | Narrowed |
| Dylan | corrected | the author's synthesis: « CINQ TENTATIVES NOMMÉES, ET UNE SEULE A SURVÉCU EN CHANGEANT DE LANGAGE — Dylan. » (`corpus.md:8106`; also `:6220`) | contrast: a readable Lisp that survived only by changing language; reader level. Sealing and hygiene stay proposals | Settled (contrast) |
| ECL | corrected (new hypothesis) | none | proposal | Narrowed |
| Eiffel | corrected | none; the `contract` keyword names no language | proposal (pre- and postconditions, checked statically) | Narrowed |
| Elixir | corrected, wiki | « l'approche d'elixir est intéressante » with `^` refused (VOC-2026-11-06-001, `wiki/questions.md:6596-6599`); « un langage frère sur la même machine — Elixir sur la machine d'Erlang » (`corpus.md:288`) | a held value compared inside a pattern, without `^`; and the sibling language as the remedy for a change of syntax. Supervision and macros stay proposals | Settled |
| Forsp | confirmed | « FORSP — le minimum de formes spéciales », thunk and force (`corpus.md:6880-6882`) | minimal special forms; CBPV thunk and force on a stack; the value/computation split (`4e4a401e:spec/Spec/C3/TypeGrammar.lean:40-41`) | Settled |
| Fortran | confirmed | « l'anecdote du Fortran, où les espaces sont ignorées » (`corpus.md:6072`; `:8230`) | contrast: a notation defect with a real cost; reader level. The array and aliasing trait stays a proposal | Settled (contrast) |
| Gambit | corrected | `six` among the alternative syntaxes that did not survive (`corpus.md:8106`) | contrast: alternative syntax; native compilation and continuations stay proposals | Settled (contrast) |
| Janus (cc) | corrected | none | proposal (ask and tell rights) | Narrowed |
| Joy | confirmed | none by name; `spec/` says « tradition Forth/Factor » (`4e4a401e:spec/Spec/C4/LocalScale.lean:175-176`) | proposal (concatenation as composition) | Narrowed |
| Kap | wiki only | « La couche 3 utilise uniquement des opérateurs sur la stack issue des travaux historiques CBQN, Uiua, KAP, J, FIXAPL, etc. » (VOC-2026-11-12-016, `wiki/questions.md:7596`); F-A7 (`bench/README.md:715`) | tacit stack operators for layer 3; Kap's atop-by-default train rule as a contrast | Settled |
| Logo | no counterpart | none | author's testimony only | Narrowed |
| MultiLisp | corrected | none | proposal | Narrowed |
| Nim | confirmed | #352: « sans ramasse-miettes ni comptage de références, même local et non atomique » (`ee7cc707:spec/Spec/C4/MemoryModels.lean:158`); main admits reference counting « là où le partage est gradué » (`4e4a401e:spec/Spec/C6/WhatTheSolverReturns.lean:350-351`) | contrast is the proposal, but main contradicts it | Narrowed |
| Prolog | corrected | « la convention de casse de Prolog, adoptée par Haskell » (`corpus.md:180`); non-linear patterns « as Prolog and Erlang », option C, not chosen (`wiki/questions.md:6593`, answer `:6596-6599`) | the case convention as the remedy for overlapping namespaces; non-linear patterns as a contrast. Unification and CLP narrowing stay proposals | Settled |
| REXX | wiki only | the Winkler and Flatscher notation rules for beginners (`corpus.md:6345`, `:6607-6612`) | beginner notation rules; reader level. Template `parse` stays a proposal | Settled |
| RTL de GCC | no counterpart | none | author's testimony only | Narrowed |
| Red / Red/System | wiki only, via Rebol | Rebol only: « minuscule mais puissant, *qui n'a pas tout à fait pris* » (`corpus.md:5785`); Rebol `%` rejected and `+name` chosen in main's wiki (`4e4a401e:wiki/questions.md:1197`, `:2640-2642`), where Rebol is a cited fact, not the author's source | nothing stated for Red itself | Narrowed |
| SPARQL | corrected (partial) | none | proposal | Narrowed |
| Scala | corrected | `spec/` cites Herlihy, Shaikhha, Ailamaki and Odersky 2026 (GPCE, DOI 10.1145/3814885.3816411, verified; abstract: « a Scala 3 implementation ») and states « K7PL en retient toutefois trois fragments fixes » (`4e4a401e:spec/Spec/C5.lean:38-41`) | contrast: substructural constraints programmed per domain in Scala 3 against K7PL's three fixed fragments; layers 1 to 3 | Settled (contrast) |
| Simula | corrected (term-level) | « semicoroutines asymétriques » (`4e4a401e:spec/Spec/C4/LocalScale.lean:193`; #352 `:208`), no citation | proposal (semicoroutines, layer 2); the research itself asks the author to confirm | Narrowed |
| Soufflé | confirmed / corrected | `spec/` cites Sahebolamri 2023, not Soufflé (`4e4a401e:spec/Spec/C4/SystemScale.lean:282`) | proposal (second degree) | Narrowed |
| TRAC | corrected | none by name | proposal (contrast) | Narrowed |
| Tea | no counterpart | none | author's testimony only | Narrowed |
| Verilisp | no counterpart | none | author's testimony only | Narrowed |
| ed / sed | corrected | sed: replaced by `stream-sed` (`K7_Sushi.org:7`; `72ed0100:spec/Spec/AnnexeC.lean:36-38`); ed: none | sed: replacement by stream combinators on R-expressions, a pattern compiled to an automaton. ed stays a proposal | Settled for sed; Narrowed for ed |

- **Prevalence (step 6)**: no postulate or axiom conflicts. For Nim, main contradicts itself
  (`4e4a401e:spec/Spec/C6/WhatTheSolverReturns.lean:350-351` against `C1/Introduction.lean:23`, as the research
  records at `bench/declared-filiations-18-33-research-2026-12-31.md:627-628`); that is the author's.
- **Evidence status (step 7)**: the wiki answers, the early corpus lines and `spec/` places read at the commits named.
  The early lessons are dated August to October 2026, in a folder later deleted (`6f883465`, per
  `bench/language-study-later-history-research-2026-12-31.md:384-412`). A later word of the author supersedes them.
- **Outcome (step 8)**: **Narrowed**. Settled register lines (claimant: the K7PL author, or `spec/` for Scala) for 11
  names: AWK, Dylan, Elixir, Forsp, Fortran, Gambit, Kap, Prolog, REXX, Scala, sed. The other 22, and ed, stay with
  the author. **Residual question**, for each of the 22 names:
  (a) the research's corrected trait;
  (b) another trait, stated by the author;
  (c) a name kept with no trait, as an inspiration without a located element.
- **Against #352**: #352 agrees on Simula (same term) and differs on Nim, where only #352 states the contrast.

---

## Summary

| ID | Outcome | Option or position | Deciding step | Residual question |
|---|---|---|---|---|
| F-X2 | Settled | by calculus and founder; founder = authors of the `reference` source; short forms in `alias.csv` | 6 (uniqueness unmatched; parameterise) | — |
| F-A5 | Settled | yes: More's 1973 array theory, report 320-3016 as cited by Brown 1985, pp. 37, 43, 46; merge into the More 1973 node | working hypothesis (designer's attestation), then 6 | — |
| F-A6 | Settled | out of scope: layer 3 nests by type (`Vec n V`), has no enclose; a future box would be grounded. The card's labels are inverted | 4, confirmed at 6 | Watch: a box or ragged nesting proposed for layer 3 |
| F-G1 | Settled (mechanism) | several, each named: B (domain narrowing) at P1, P2, P7; C at P6; D at P3, P4, P5, P8; A is not K7PL's narrowing | 6 (unmatched hypotheses) | the word in `spec/`: (a) one word, two glossed senses; (b) « narrowing » for B and C, « synthèse » for D; (c) « narrowing » for D, « réduction de domaine » for B |
| F-G3 | Settled | merge: yes (« programmation par contraintes concurrentes de Saraswat »); rows: Datafun (L3) and linear logic programming (Hodas and Miller, L1); not CHR, Mercury, ρ | 6 (part 1); working hypothesis (part 2) | Watch: CHR, if a borrowing is answered |
| A-G8 | Settled | the research's recommendation: coded claim status | 6 (option 2 contradicts A-G1) | whether each line is claimed stays the author's |
| A-G18 | Narrowed | 11 register lines settled (AWK, Dylan, Elixir, Forsp, Fortran, Gambit, Kap, Prolog, REXX, Scala, sed) | working hypothesis | for 22 names and ed: (a) research's trait; (b) another trait; (c) no located trait |

## Sources not checked

- Full texts refused or unavailable: Hui and Kromberg 2020 (abstract only); More 1973, IBM report 320-3016 (not in
  OpenAlex, not read); More 1973, *IBM J. Res. Develop.* (existence only); More 1979 (abstract only).
- Existence only, content not read: Brown and Crowder 1991; Benhamou and Older 1997; Cousot and Cousot 1977;
  Colmerauer and Roussel 1993; Frühwirth 1998; Somogyi et al. 1996; Datafun 2016; Gibbons 2017; Slepak et al. 2014.
- Uncertain or likely OpenAlex matches: Cirstea and Kirchner 2001 (uncertain); Van Roy and Haridi 2004, Kahn and
  Saraswat 1990 (likely). Not found: Cleary 1987. Not checked: Brown, Pakin and Polivka 1988.
- Danos and Laneve 2004 exists, but its use of « κ-calculus » was not checked, so it was not used.
- The language manuals behind the A-G18 traits were verified by the two declared-filiation reports, not again here.
