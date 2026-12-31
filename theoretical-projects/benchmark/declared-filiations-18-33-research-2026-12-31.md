<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Filiations of the names declared without a trace, entries 18 to 33

> **Provenance.** An AI assistant prepared this research on 31 December 2026, at the author's request
> (« Il y a plein de questions pour lesquelles je n'ai pas de réponse et que tu devrais rechercher
> directement »). Every recommendation is a proposal for the author to ratify; nothing here is decided.
> Local working paths were replaced by the branch and commit they denote. The *declared-only list* is the
> 33 languages of [`genealogy-data/language.csv`](genealogy-data/language.csv) whose evidence is
> « déclaration-seule », joined with their rows in `relation_k7pl.csv` and `language_origin.csv`, in
> code-point order of names; it was extracted for this research and is not committed. Helper scripts are
> not committed either; each computed figure states what it was computed from.

Date of the research: 31 December 2026. Read-only on every repository; this file is the only output. It continues
[`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md) (entries 1 to 17) and keeps its layout and conventions; section numbers follow the entry
numbers 18 to 33.

## Scope, copies and conventions

- Entries: 18 to 33 of the declared-only list, in its order: Kap, Logo, MultiLisp, Nim, Prolog, REXX, RTL de GCC,
  Red (couche haute et Red/System), SPARQL, Scala, Simula, Soufflé, TRAC, Tea de Jorge Nunes, Verilisp, ed / sed.
- Assumed trait: the `mecanisme` hypothesis of the declared-only list. Four entries have none there (RTL de GCC, Red,
  Simula, Tea: `k7pl_relations` is empty), and Kap has only « Étude déclarée …, aucun mécanisme tracé ». For these five a
  new hypothesis is proposed and marked as such.
- Copies searched (case-insensitive, word boundaries, name variants and mechanism terms in French and English), as in
  report 1:
  - **main**: `main` at `4e4a401e` (`spec/`, `wiki/`, `lexicon/`, `theoretical-projects/`, root `*.md`);
  - **#352**: `spec/` of #352 at `ee7cc707`;
  - **#335 wiki**: `wiki/` of #335 at `31e10576`; **#335 tp**: `theoretical-projects/` of #335 at `31e10576`.
  - False positives discarded: « simulation » for Simula, « Sédimentation » for sed, « logos » for Logo, `handle.net`
    URLs for HDL, Zotero RDF export notes for SPARQL/RDF, the French word « trac », the word « tea » in prose.
- Main observation for the method: the only name-level traces in this range are **Kap** (#335 wiki, an author quote),
  **Prolog** (#335 wiki, a rejected option and a contrast), **Rebol** for Red (main and #335 wiki, second degree) and
  **Odersky** for Scala (a co-author of a paper the spec cites, second degree). The pilot annex's « Kap et Simula sans
  trace dans spec ni wiki » is therefore wrong for Kap; for Simula it holds by name, but the spec uses Simula's
  term « semicoroutine » (section 28).
- K7PL constituents: lemmas and anchors from
  [`genealogy-data/constituant.csv`](genealogy-data/constituant.csv) (anchors set at `915c6d6c`
  of #352). Where I cite a line, it is the line I read in main or #352, which can differ from the CSV anchor.
- Source statuses: **VERIFIED** (text read; « abstract only » says how much), **RECORD-ONLY** (bibliographic record
  checked in OpenAlex or a catalogue, content not read), **NOT VERIFIED**. A website or repository is used only to
  locate or read an official manual or specification, or as a locator; it is never the reference by itself.
- Labels used in the text: *Fact* (observed in a source or file), *Interpretation* (my reading), *Proposal* (a trait or
  verdict offered to the author for arbitration). No verdict below is an author decision.

---

## 18. Kap

**1. Identity.** *Fact.* Kap, an array language by Elias Mårtenson, 2020. No article, book, standard or versioned
manual was found. The reference in the declared-only list (« Billet d'auteur … du 5 juin 2020, étiqueté ») is NOT VERIFIED:
the APL Wiki page answered 403 and the Kap reference site refused automated access. The project README (Codeberg) was
read as a locator only (VERIFIED, below the citation threshold): « Kap is an array-based language that is inspired by
APL »; listed features include « Lazy evaluation », « Parallel evaluation » and « Structural under (inspired by BQN) ».

**2. Mechanism.** No hypothesis was set. *Proposal.* Trait: « tacit array operators in the APL/BQN line, composed
without named arguments, as the vocabulary of layer 3 ». *Interpretation.* Two Kap features are contrary or only
partial: lazy evaluation clashes with « stricte en couches 1 et 3, par nécessité en couche 2 » (main
`C1/GerminalAxiomatics.lean:578`, #352 `:606`); the author's own remark puts laziness in the orchestration only (« les
automates compilés en couche 3 sont invoqués paresseusement par l'orchestrateur », #335 wiki `questions.md:1922`).
Parallel evaluation meets the Par and Vmap rules only partially (section 20).

**3. Traces.**
- #335 wiki `research.md:3509-3515` (recorded from the author, dossier 1, 2026-11-12): « La couche 3 utilise uniquement
  des opérateurs sur la stack issue des travaux historiques CBQN, Uiua, KAP, J, FIXAPL, etc. » Relates to K7PL: yes;
  this is a declared filiation of layer 3 by the author.
- #335 wiki `research.md:3095` and `questions.md:8284` (Q-DOS-002, « layer3 — … the line of CBQN, Uiua, KAP, J and
  FIXAPL »): the same statement reused.
- main and #352 `spec/Spec/C5.lean:71` / `:69`: « Les glyphes tacites hérités d'APL, de BQN et d'Uiua relèvent de cette
  couche de bibliothèque »: the lineage without Kap.
- main, #352, #335 tp: no hit for Kap.

**4. K7PL counterpart.** `Trains concaténatifs de couche 3, glyphes et alias` (`C5/SpecialisedNotations.lean:43`; main
`:43-46` defines trains « sans nommer leurs arguments, selon l'arité de leurs mots »). Partial: `Parallélisme en ordre
partiel, jonction précoce exclue` (`C4/OperationalSemantics.lean:27`). The coded cells for Kap are all « inconnu ».

**5. Verdict.** **COUNTERPART ONLY IN THE WIKI** for the name (one author quote in #335); the trait has a spec
counterpart through the APL/BQN/Uiua lineage. Corrected statement for the registers: « zéro de trace vérifié » is
wrong. Proposed trait as in point 2; lazy evaluation to be recorded as a contrast. Source: no citable reference
(HUMAN ACTION REQUIRED: accept a below-threshold source or leave the reference « à établir »).

---

## 19. Logo

**1. Identity.** *Fact.* Logo, BBN 1967 (Wallace Feurzeig, Seymour Papert, Cynthia Solomon). References:
Abelson and diSessa, *Turtle Geometry*, MIT Press, 1981, DOI 10.7551/mitpress/6933.001.0001 — VERIFIED (abstract only:
« turtle geometry grew out of the Logo Group at MIT. Directed by Seymour Papert »); Feurzeig, Papert, Bloom, Grant,
Solomon, « Programming-languages as a conceptual framework for teaching mathematics », *ACM SIGCUE Outlook* 4(2),
1970, p. 13-17, DOI 10.1145/965754.965757 — RECORD-ONLY. Papert's *Mindstorms* (1980): the OpenAlex match is a review
of the book, not the book — NOT VERIFIED. Harvey, *Berkeley Logo User Manual* — VERIFIED (partial read): a procedure's
default input count is « the number of inputs that it will accept if its invocation is not enclosed in parentheses ».

**2. Mechanism.** Hypothesis: « langage d'apprentissage et géométrie de tortue comme interface, lecture simple sans
prérequis ». *Fact.* The turtle and the learner's reading are Logo's traits. *Fact (K7PL).* The spec claims no
learnability: « Ces justifications conceptuelles ne suffisent pas à établir la facilité d'apprentissage de K7PL »
(main and #352 `C5/EmpiricalDiscussion.lean:21`); the cost of learning « reste une question » open (`:43`).
*Interpretation.* Logo's reader drops most parentheses by fixed default arities; K7PL delimits every form and gives
the delimiter a meaning (three layers). This is a contrast, not a filiation.

**3. Traces.** No hit by name in any copy (only « logos » and logo images). No turtle, no learner language.

**4. K7PL counterpart.** None for the turtle or for learnability. Coded cells: partiel on `AST algèbre initiale`
(`C5/SpecialisedNotations.lean:107`, lists as code) and on `Lecteur S-expressions, délimiteurs de couche, refus codés`
(`C5/UniversalSExpressions.lean:26`), both as Lisp kinship only.

**5. Verdict.** **NO COUNTERPART FOUND.** Corrected trait (*Proposal*): « Lisp-descended learner's language: words
and lists, procedures with fixed default arity read without parentheses, turtle as a local relative state »; relation
to K7PL: contrast on reading (fully delimited forms). Sources: Abelson and diSessa VERIFIED (abstract); UCBLogo manual
VERIFIED (partial).

---

## 20. MultiLisp

**1. Identity.** *Fact.* Multilisp, Robert H. Halstead Jr., MIT, early 1980s. Reference: « MULTILISP: A Language for
Concurrent Symbolic Computation », *ACM TOPLAS* 7(4), October 1985, p. 501-538, DOI 10.1145/4472.4478 — VERIFIED
(abstract and p. 504-511 read, scanned copy rendered page by page).

**2. Mechanism.** Hypothesis: « futures et parallélisme implicite dans un Lisp, ancêtre des effets de parallélisme
gradués ». *Fact (article).* Multilisp is placed in the category « Explicit parallelism, side effects, and shared
memory » (p. 504); « The default in Multilisp is sequential execution » (p. 510); « pcall thus embodies an implicit
fork-join followed by a procedure call » (p. 510); futures are « Only tokens, or place-holders » that « promise to
deliver » a value, and « pcall can be implemented in terms of futures » (p. 511, §3.1.2); a footnote compares them to
Hibbard's « eventual values » of Algol 68 and says futures « cannot be distinguished from the type of the value they
take on »; the abstract names an « unfair scheduling policy ». *Interpretation.* « Parallélisme implicite » is wrong:
parallelism is explicit, by `pcall` and `future`; only the join is implicit (touching a future).

**3. Traces.** No hit by name in any copy. Concept:
- main `C3/TypingRules.lean:1288` (`eq:regles-parallele`, Par and Vmap) and `:1321` `thm:determinisme_parallele`
  (#352 `:1258`, `:1305`); main `C4/OperationalSemantics.lean:214` (#352 `:369`): « La mise en parallèle et
  l'application vectorisée se réduisent par _fourche et jointure_ ». Relates to K7PL: yes, fork-join.
- main `wiki/primitives.md:122, 129` (#335 `:124, 133`): `delay` and `force` are « le mot de Scheme pour la promesse »;
  K7PL keeps `force` and refuses `delay` (« un délai n'est pas une suspension »).
- No « future » or « promesse » construct in the spec (searched main and #352).

**4. K7PL counterpart.** `Parallélisme en ordre partiel, jonction précoce exclue` (`C4/OperationalSemantics.lean:27`);
`Ordonnanceur, équité, famine` (`C4/SystemScale.lean:346`) as a contrast with Multilisp's unfair policy.
*Interpretation.* `pcall` in side-effect-free code matches Par with `thm:determinisme_parallele` (« Mettre en
parallèle ne change pas ce qui est calculé »). Transparent futures have no counterpart: K7PL types the suspension
(U/force) and the temporal modality (Del) separately.

**5. Verdict.** **CORRECTED.** Corrected trait (*Proposal*): « explicit parallelism in a Lisp with side effects and
shared memory: `pcall` (implicit fork-join before a call) and `future` (a placeholder indistinguishable from the type
of its value), default sequential, unfair scheduling »; relation: fork-join kinship with Par/Vmap, futures as
contrast. Source: Halstead 1985 VERIFIED.

---

## 21. Nim

**1. Identity.** *Fact.* Nim, Andreas Rumpf, public since 2008. Reference: *Nim Manual* (declared version 2.4.5,
NOT VERIFIED at that version). Read instead: *Nim's Memory Management* and *Nim Tutorial (Part III)*, both v2.4.4 —
VERIFIED (official documentation).

**2. Mechanism.** Hypothesis: « macros typées vers natif et mémoire déterministe par RC, borne exacte du refus K7PL du
RC ». *Fact (memory doc).* « ORC is the default memory management strategy »; it is « primarily based on reference
counting », cycles being collected by « trial deletion »; reference-count operations « do not use atomic instructions
and do not have to »; « mm:atomicArc is a threadsafe variant of ARC »; `--mm:none` means « No memory management strategy
nor a garbage collector ». *Fact (tutorial).* « A macro is a function that is executed at compile-time and transforms a
Nim syntax tree into a different tree »; `untyped` arguments are passed « before they are semantically checked »;
`typed` and `static` arguments exist. *Interpretation.* « Déterministe » holds for ARC; the default ORC adds a cycle
collector. The hypothesis is otherwise right.

**3. Traces.** No hit by name. Concept, with a divergence between copies:
- main `C6/WhatTheSolverReturns.lean:350-354`: « Le comptage de références, que la couche 1 emploie là où le partage
  est gradué, n'est pas davantage un expédient d'implantation » (cites Perceus).
- #352 `C6/WhatTheSolverReturns.lean:361-364` reverses it: « La linéarité du calcul de référence est donc compatible
  avec un mécanisme que K7PL exclut. La couche 1 doit assurer le partage gradué sans ramasse-miettes ni comptage de
  références. »
- #352 `C4/MemoryModels.lean:159`: « K7PL vise la sûreté mémoire sans ramasse-miettes ni comptage de références, même
  local et non atomique. » main `C4/MemoryModels.lean:140-141`: no level relies on « un ramasse-miettes ou un comptage
  de références atomique ».
- main and #352 `C1/Introduction.lean:23`: « sans ramasse-miettes ni comptage de références »; #352
  `C4/ActorScale.lean:127`, `C1/GerminalAxiomatics.lean:906`.
- #335 wiki `research.md:3502-3503` (author): layer 2 is « un Lisp/Scheme classique, sur le heap (sans gc ni rc, avec
  borrow checking et tout le reste.) »
- *Interpretation.* Nim's default (local, non-atomic RC) is exactly the case #352 adds by « même local et non
  atomique », and main still admits it in C6 while its Introduction excludes it. The « borne exacte » of the
  hypothesis is confirmed, but only in #352.

**4. K7PL counterpart.** Rejection: `Partage gradué et comptage résiduel éventuel` (`C6/WhatTheSolverReturns.lean:351`),
`Sûreté spatiale sans GC ni RC, par couche` (`C4/MemoryModels.lean:41`). Kinship: `Régime d'expansion et comptime
bornés` (`C6/CompilationProcess.lean:62`), `Interface de macro comme jugement germinal`
(`C5/WhatAMacroDeclares.lean:37`).

**5. Verdict.** **CONFIRMED** (as a contrast for memory, as kinship for macros), with one precision: default ORC is
non-atomic RC plus a cycle collector. Remaining point for the author: the main C6 sentence that admits RC where
sharing is graded contradicts main C1 and #352 (not a genealogy question; recorded, not acted on). Sources: Nim docs
v2.4.4 VERIFIED; manual v2.4.5 NOT VERIFIED.

---

## 22. Prolog

**1. Identity.** *Fact.* Prolog, Alain Colmerauer and Philippe Roussel (Marseille, 1972), with Robert Kowalski's
procedural reading of Horn clauses. References: ISO/IEC 13211-1:1995 — RECORD-ONLY (paid, not read); Colmerauer and
Roussel, « The birth of Prolog », HOPL-II, 1993, DOI 10.1145/154766.155362 — VERIFIED (abstract only); Körner et al.,
« Fifty Years of Prolog and Beyond », *TPLP* 22(6), 2022, p. 776-858, DOI 10.1017/s1471068422000102 — VERIFIED (read).

**2. Mechanism.** Hypothesis: « unification, variables logiques et recherche pour narrowing et complétion ».
*Fact (Körner et al.).* Prolog is Horn clauses with SLD-resolution, « unification of arbitrary terms which may contain
logic variables at any position » and « automatic depth-first exploration of the proof tree », ISO being depth-first
« via backtracking » (p. 6); Prolog IV works by « narrowing the domain ranges of its variables » with interval narrowing
and propagation « until a fixed point »; Curry « is based on the technique of narrowing ». *Fact (K7PL).* The glossary
defines narrowing as « Procédure de résolution qui restreint pas à pas l'ensemble des valeurs qu'une variable peut
prendre, jusqu'à décider si une contrainte est satisfiable » (main `Refs/GlossList.lean:354`, #352 `:353`); a hole is
completed by a type- and grade-directed synthesis (main `C3/OpenStructuresEffectsAndMetatheory.lean:166-172`).
*Interpretation.* Unification and logic variables are kin to K7PL's holes. K7PL's « narrowing » is close to the
domain narrowing of constraint logic programming (Prolog IV), not to core Prolog; and depth-first search with
backtracking has no counterpart (completion is synthesis, layer 3 is total).

**3. Traces.**
- #335 wiki `questions.md:6593` (Q-LEM-202, option C): « Non-linear patterns, as Prolog and Erlang ». The author chose
  A (`:6596-6600`, VOC-2026-11-06-001). Relates to K7PL: yes, as a rejected option.
- #335 wiki `questions.md:7760` (Q-FRM-007): « In contrast to Prolog, CHR rules are multi-headed and are executed in a
  committed-choice manner ». Contrast fact.
- #335 wiki `questions.md:7755` (Q-FRM-007, object): « The hole is the variable of logic programming and of constraint
  solving alike: Phase 3 unifies, and the solver of Phase 7 decides at compile time what it can of a pattern ».
  Relates to K7PL: yes (no Prolog name). Q-FRM-007 is unanswered.
- main and #352: no hit by name.

**4. K7PL counterpart.** `Types liquides, narrowing contre solveur` (`C3/ValueConstraints.lean:26`; main `:24-29`);
`Typestate` (`C3/ValueConstraints.lean:120`, unification of states); hole completion (main
`C6/WhatTheSolverReturns.lean:252`, « la complétion par narrowing »).

**5. Verdict.** **CORRECTED.** Corrected trait (*Proposal*): « unification of terms with logic variables, kin to typed
holes and Phase 3 unification; depth-first search with backtracking not taken; K7PL's narrowing is the domain
narrowing of the CLP line (Prolog IV), not core Prolog »; non-linear patterns proposed and rejected
(VOC-2026-11-06-001). Sources: Körner et al. 2022 VERIFIED; ISO RECORD-ONLY.

---

## 23. REXX

**1. Identity.** *Fact.* REXX, Mike Cowlishaw, IBM, 1979. References: ANSI X3.274-1996 — RECORD-ONLY (paid);
Cowlishaw, « The design of the REXX language », *IBM Systems Journal* 23(4), 1984, p. 326-335, DOI
10.1147/sj.234.0326 — VERIFIED (abstract only: a « personal language » for « command and macro programming »);
IBM *z/OS TSO/E REXX Reference* (2.4), instruction PARSE — VERIFIED (read).

**2. Mechanism.** Hypothesis: « parse par gabarit et langage de commande lisible pour la lecture et les littéraux ».
*Fact (IBM reference).* « PARSE assigns data … to one or more variables according to the rules of parsing »; « each
template is a list of symbols separated by blanks or patterns or both ». The hypothesis is right about REXX.

**3. Traces.** No hit by name. Concept:
- #335 wiki `questions.md:7546` (Q-FRM-003, « The pattern: a construction with holes »), the author's answer at
  `:7593-7597` (VOC-2026-11-12-016, kept open): a pattern can be « une regex, une table de caractère, etc. ce qui
  signifie que je pourrais demander @"jul?" », with research asked on TXR Lisp, AWK, jq, Perl and Raku. Earlier:
  « Il manque … de pouvoir faire des motifs à trous (comme like avec des wildcards en SQL) » (`:6598`,
  VOC-2026-11-06-001). Relates to K7PL: yes; destructuring text by a pattern with holes.
- main and #352 `C5/UniversalSExpressions.lean:283-291`: qualified literals `{sql|…|sql}`; « Un trou dans un littéral
  qualifié est un trou typé, passé en paramètre et jamais collé dans le texte ». This is the construction side, not
  parsing.

**4. K7PL counterpart.** `R-expressions et automates de motifs gradués` (`C4/LocalScale.lean:30`) and `Lecteur
S-expressions, délimiteurs de couche, refus codés` (`C5/UniversalSExpressions.lean:26`), both coded partiel. The
command-language trait has no counterpart.

**5. Verdict.** **COUNTERPART ONLY IN THE WIKI.** Corrected trait (*Proposal*): « parsing a string into variables by a
template of literal patterns and positions; taken only as the open request for text patterns with holes
(VOC-2026-11-12-016) »; the readable command language is not taken. Sources: IBM reference VERIFIED; ANSI RECORD-ONLY.

---

## 24. RTL de GCC

**1. Identity.** *Fact.* The Register Transfer Language of GCC (GCC from 1987; concept from Davidson and Fraser).
References: *GCC Internals*, « RTL Representation » — VERIFIED (read, current unversioned page; the declared GCC 11.2.0
edition NOT VERIFIED); Davidson and Fraser, « The Design and Application of a Retargetable Peephole Optimizer », *ACM
TOPLAS* 2(2), 1980, p. 191-202, DOI 10.1145/357094.357098 — VERIFIED (abstract only: a « symbolic machine
description »).

**2. Mechanism.** No hypothesis was set. *Fact (GCC Internals).* RTL is a « low-level intermediate representation
called Register Transfer Language »; instructions are « described … in an algebraic form »; « RTL is inspired by Lisp
lists », with an internal form and a textual form in nested parentheses. *Proposal.* Trait: « low-level IR of register
transfers written as S-expressions and matched by machine-description patterns ».

**3. Traces.** No relevant hit (one k7os record mentions « GCC -O1 » for CompCert performance: noise). No
instruction-selection or register-transfer passage.

**4. K7PL counterpart.** None for the IR. K7PL lowers through MLIR then LLVM (`Génération native MLIR puis LLVM`,
`C6/WhatTheSolverReturns.lean:402`, dialect `K7PL.FSM`). Notation kinship only with `Lecteur S-expressions`
(`C5/UniversalSExpressions.lean:26`).

**5. Verdict.** **NO COUNTERPART FOUND** (new hypothesis as in point 2). Sources: GCC Internals VERIFIED; Davidson and
Fraser VERIFIED (abstract).

---

## 25. Red, couche haute et Red/System

**1. Identity.** *Fact.* Red, Nenad Rakocevic, 2011, with Red/System. References: Ivo Balbaert, *Learn Red –
Fundamentals of Red*, Packt, 2018, ISBN 9781789130706 — RECORD-ONLY (OpenAlex W2890788538, exact); *Red/System
Language Specification*, Nenad Rakocevic — VERIFIED (author specification, read up to its first 100,000 characters;
the page states « Revision: 60 », « Date: 08/09/2022 », whereas the registers mention another revision: to check).

**2. Mechanism.** No hypothesis was set. *Fact (Red/System spec).* « Red/System is a dialect (DSL) of the Red
programming language »; it « can be seen as a C-level language with memory pointer support and a very basic and
limited set of datatypes »; it is « a tool to build Red's runtime low-level library » and « will live inside Red, so
will be embedded in Red scripts ». The spec read says nothing explicit on garbage collection. *Proposal.* Trait: « one
language with two levels: a high-level homoiconic dynamic layer with dialects, and an embedded C-level dialect with
pointers used to write the runtime ».

**3. Traces.** No hit for Red or Red/System. Second degree, through Rebol (Red's origin):
- main and #335 wiki `questions.md:1193, 1197` (Q-STR-203): Rebol's `%` path mark as option B; the author chose A
  with percent-encoding of spaces (`:1200-1203`, VOC-2026-10-27-024). Rejected.
- main and #335 wiki `questions.md:2634` (Q-LEX-608): Rebol refinements cited; the author chose B, `+name` as a
  shorthand for `:name t` (`:2640-2642`, VOC-2026-10-27-086). Adapted.
- main and #335 wiki `research.md:921, 926`: Rebol files.

**4. K7PL counterpart.** *Interpretation.* `Sédimentation L3 cartésien, L2 affine, L1 linéaire`
(`C1/GerminalAxiomatics.lean:820`) for the two-level structure, coded partiel (« deux niveaux … sans restrictions »);
`Frontière étrangère` (`C4/SystemScale.lean:46`). Contrast: `Sûreté spatiale sans GC ni RC` (C-level pointers without
guaranteed spatial safety, coded absent vérifié).

**5. Verdict.** **COUNTERPART ONLY IN THE WIKI** (second degree, via Rebol; new hypothesis as in point 2). The
two-level structure is a neighbour of sedimentation, without grades. Sources: Red/System spec VERIFIED (author
specification); Balbaert RECORD-ONLY.

---

## 26. SPARQL

**1. Identity.** *Fact.* SPARQL, W3C (1.0 in 2008). References: *SPARQL 1.1 Query Language*, W3C Recommendation,
21 March 2013, editors Steve Harris and Andy Seaborne — VERIFIED (partial read); Pérez, Arenas, Gutierrez, « Semantics
and complexity of SPARQL », *ACM TODS*, 2009, DOI 10.1145/1567274.1567278 — RECORD-ONLY.

**2. Mechanism.** Hypothesis: « motifs de triplets, chemins de propriétés et fédération pour requêtes sur graphes
ouverts ». *Fact (W3C).* « a set of triple patterns called a basic graph pattern »; property paths « match
connectivity of two resources by an arbitrary length path »; « NOT EXISTS and MINUS represent two ways of thinking about
negation »; `SERVICE` is defined in the separate *SPARQL 1.1 Federated Query*. *Interpretation.* Triple patterns and
paths are right; federation belongs to another recommendation, and the open graph is contrary to K7PL's closed world.

**3. Traces.** No hit by name (RDF hits are Zotero export notes). Concept:
- #335 wiki `questions.md:7755` (Q-FRM-007): a rule's « pattern joins facts through shared holes »; `:7746`: « the
  semipositive rule for negation, taken in the closed world of the values present ».
- main and #335 wiki `questions.md:2482-2488` (Q-SPEC-301): semipositive Datalog¬ (Abiteboul, Hull, Vianu); « a
  negation needs a universe — the closed world of the values present ».
- main and #352 `C4/SystemScale.lean:274-320` (deductive extension, semi-naive evaluation); `C5/UniversalSExpressions.lean:289`
  (`[sql|…|sql]` pure and terminating, stratified negations); `C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean:29`
  (reachability in a call graph).

**4. K7PL counterpart.** `Saturation déductive semi-naïve` (`C4/SystemScale.lean:302`); `Point fixe déductif borné,
porteurs finis` (`C7/CaseStudyIII…:44`) for paths; `Stratification et négation stratifiée`
(`C2/AdjunctionsAndEnrichment.lean:427`) against NOT EXISTS / MINUS. No counterpart for federation.

**5. Verdict.** **CORRECTED** (partial). Corrected trait (*Proposal*): « basic graph patterns joined through shared
variables, property paths as transitive closure, two negations; federation is a separate recommendation »; K7PL takes
the joins through shared holes and the closure in a closed world; open-graph federation is a contrast. Sources: W3C
VERIFIED (partial); Pérez et al. RECORD-ONLY.

---

## 27. Scala

**1. Identity.** *Fact.* Scala, Martin Odersky, EPFL (design 2001, release 2004). References: *Scala Language
Specification* 3.4 — NOT VERIFIED; *Scala 3 Reference*, « Capture Checking » — VERIFIED (read: « a research project
that modifies the Scala type system to track references to capabilities in values »); Odersky et al., « An Overview of
the Scala Programming Language », EPFL report, 2004 — RECORD-ONLY.

**2. Mechanism.** Hypothesis: « types algébriques, implicites et effets par bibliothèques contre grades intégrés ».
*Fact.* Herlihy, Shaikhha, Ailamaki, Odersky, « Modular Substructural Constraints … », GPCE '26, p. 60-71, DOI
10.1145/3814885.3816411 — VERIFIED (abstract only): « modular substructural constraints on function arrows in embedded
domain-specific languages », « a Scala 3 implementation that uses type-level programming to enforce constraints at
compile-time without host-compiler modifications », with a « Linear Datalog case study ». *Interpretation.* The
« by libraries against integrated » contrast is real, but it is traced on substructural usage constraints, not on
effects; ADTs and implicits have no trace.

**3. Traces.**
- main `spec/Spec/C5.lean:38-41` (#352 `:39-40`) cites `herlihyModularSubstructuralConstraints2026`: « une discipline
  unique s'adapte mal à des domaines aux besoins hétérogènes … K7PL en retient toutefois trois fragments fixes, là où
  cette littérature explore la personnalisation des contraintes ». Relates to K7PL: yes (contrast).
- main and #335 wiki `references.json:4093`: Odersky as co-author of that entry.
- No hit for Scala by name in prose.

**4. K7PL counterpart.** `Modes et zone comme mode, échange restreint` (`C3/GradedSystem.lean:117`) and `Conjonction
des trois axes` (`C1/Introduction.lean:22`) for the three fixed fragments; *Interpretation:* `Capacités, révocation,
génération` (`C3/GradedSystem.lean:409`) as a neighbour of capture checking.

**5. Verdict.** **CORRECTED.** Corrected trait (*Proposal*): « substructural constraints programmed at the type level
in a library (Scala 3 EDSL), against K7PL's three fixed fragments integrated in the judgement; capture checking as a
neighbour of capabilities »; ADTs and implicits dropped for want of a trace. Sources: GPCE '26 VERIFIED (abstract);
Scala 3 Reference VERIFIED; language specification NOT VERIFIED.

---

## 28. Simula

**1. Identity.** *Fact.* Simula I (1962-1965) and Simula 67, Ole-Johan Dahl and Kristen Nygaard, Norwegian Computing
Center. References: Dahl and Nygaard, « SIMULA: an ALGOL-based simulation language », *CACM* 9(9), 1966, p. 671-678,
DOI 10.1145/365813.365819 — VERIFIED (abstract only: « the most important new concept is that of quasi-parallel
processing »); Dahl, Myhrhaug, Nygaard, *SIMULA 67 Common Base Language*, NCC, 1968 — RECORD-ONLY (OpenAlex W2762094);
Nygaard and Dahl, « The development of the SIMULA languages », HOPL 1978, DOI 10.1145/960118.808391 — RECORD-ONLY;
Dahl and Hoare, « Hierarchical Program Structures », in *Structured Programming*, Academic Press, 1972 (OpenAlex
W1913831283) — VERIFIED (chapter 4, « Coroutines », p. 185-187, read from a course copy with a text layer).

**2. Mechanism.** No hypothesis was set. *Fact (Dahl and Hoare, p. 186).* A generated object returns control by a
parameterless « detach » and is resumed by « call (X) »; « Thus a main program may establish a coroutine relationship
with an object that it has generated, using the call/detach mechanism instead of the more symmetric resume/resume
mechanism. In this case, the generated object remains subordinate to the main program, and for this reason is
sometimes known as a Semicoroutine. » *Proposal.* Trait: « class objects as quasi-parallel processes: call/detach
semicoroutines and resume coroutines, sequenced on a simulated-time event list ».

**3. Traces.** No hit by name (« simulation » is noise). Term-level trace:
- main `C4/LocalScale.lean:193` (#352 `:208`): « Les flux infinis de la couche 2 (`@:stream`) sont des semicoroutines
  asymétriques »; `:183-190` (#352 `:198-205`): fibrille (coroutine without own stack) and fibre (coroutine with its own
  stack, layer 1 only); main `C7/CaseStudyINativeReactiveArchitecture.lean:48`, `AnnexA/TerminationAndProductivity.lean:46`.
  Relates to K7PL: yes; the spec uses Simula's term without citing Simula.

**4. K7PL counterpart.** *Interpretation.* The `@:stream` semicoroutines and fibres (main `C4/LocalScale.lean:183-193`);
`Acteur coalgèbre, état privé` (`C4/ActorScale.lean:39`), coded partiel; `Débit comme calendrier déclaré dans le type`
(`C4/SystemScale.lean:677`) and `Modalités temporelles` (`C3/TypingRules.lean:499`), coded partiel, against the event
list. Contrast: quasi-parallelism is sequential, so `Parallélisme en ordre partiel` is coded absent vérifié.

**5. Verdict.** **CORRECTED** (new hypothesis; no trace by name, term-level trace in the spec). Proposed trait as in
point 2, with the filiation located on the semicoroutine (call/detach). Sources: Dahl and Hoare 1972 VERIFIED (p.
185-187); 1966 article VERIFIED (abstract); Common Base Language RECORD-ONLY.

---

## 29. Soufflé

**1. Identity.** *Fact.* Soufflé, Herbert Jordan, Bernhard Scholz, Pavle Subotić, 2016. References: « Soufflé: On
Synthesis of Program Analyzers », CAV 2016, LNCS 9780, p. 422-430, DOI 10.1007/978-3-319-41540-6_23 — RECORD-ONLY (no
abstract in the record); Scholz et al., « On fast large-scale program analysis in Datalog », CC 2016, DOI
10.1145/2892208.2892226 — VERIFIED (abstract only: synthesis of C++ analysers, semi-naive evaluation, specialised
relational data structures); Zhao, Subotić, Scholz, « Debugging Large-scale Datalog: A Scalable Provenance
Evaluation Strategy », *ACM TOPLAS* 42(2), 2020, DOI 10.1145/3379446 — VERIFIED (abstract only: proof annotations,
partial proof trees of minimal height, integrated into Soufflé).

**2. Mechanism.** Hypothesis: « Datalog natif parallèle comme réalisation de la requête de couche 3, provenance des
dérivations ». *Fact.* Confirmed for parallel native Datalog (synthesised C++) and for provenance as proof trees.

**3. Traces.** No hit by name. Second degree and concept:
- main `C4/SystemScale.lean:282` (#352 `:281`) cites `sahebolamriBringYourOwn2023` (Sahebolamri et al., « Bring Your Own
  Data Structures to Datalog », PACMPL 7(OOPSLA2), 2023, DOI 10.1145/3622840); its OpenAlex reference list includes the
  Soufflé CAV 2016 paper (W2493901872) — VERIFIED at record level.
- main and #352 `C4/SystemScale.lean:274-320`: rules compiled to a fixpoint over layer-1 arenas, semi-naive evaluation
  (« ne considère que les faits nouveaux du tour précédent », main `:300`).
- main and #352 `C7/CaseStudyIII…:29`: « une analyse statique de programme : l'accessibilité dans un graphe d'appels ».
- #352 `C7/CaseStudyIII…:78-87`: provenance as semiring annotation (« la provenance additionne les dérivations et
  multiplie les annotations des prémisses », citing `greenProvenance2007`).
- #335 wiki `research.md:2777-2782`: PR 356 compares three Datalog interfaces (typed library, embedded rules, common
  representation), open as dossier 4.

**4. K7PL counterpart.** `Saturation déductive semi-naïve` (`C4/SystemScale.lean:302`); `Point fixe déductif borné`
(`C7/CaseStudyIII…:44`); `Provenance des dérivations` (`C7/CaseStudyIII…:71`, « encore à démontrer » in the CSV note).

**5. Verdict.** **CONFIRMED** for semi-naive native Datalog and the program-analysis use (second-degree trace through
Sahebolamri 2023); **CORRECTED** for provenance: K7PL (#352) uses semiring provenance (Green, Karvounarakis, Tannen,
PODS 2007, DOI 10.1145/1265530.1265535, RECORD-ONLY), not Soufflé's proof-tree annotations. Sources as in point 1.

---

## 30. TRAC

**1. Identity.** *Fact.* TRAC (Text Reckoning And Compiling), Calvin N. Mooers with L. Peter Deutsch, 1959-1964.
References: Mooers and Deutsch, « TRAC, a text handling language », *Proceedings of the 1965 20th National Conference*,
ACM, 1965, DOI 10.1145/800197.806048 — RECORD-ONLY (OpenAlex W1972868898; the declared pages 229-246 NOT VERIFIED);
Mooers, « TRAC, a procedure-describing language for the reactive typewriter », *CACM* 9(3), 1966, p. 215-219, DOI
10.1145/365230.365270 — VERIFIED (abstract only).

**2. Mechanism.** Hypothesis: « macros de texte pures et réécriture comme ancêtre des macros de lecture écartées par
K7PL ». *Fact (1966 abstract).* One can treat « any string at any time as an executable procedure, or as a name, or as
text »; « The TRAC language is based upon an extension and generalization to character strings of the programming
concept of the "macro." » *Interpretation.* TRAC is a string-macro processor whose result is read again; reader
macros extend a reader of structured data. No source read calls TRAC an ancestor of reader macros: the « ancêtre »
claim is unsupported.

**3. Traces.** No hit by name. Nearest passage: main `spec/Spec/C5.lean:57-62` (#352 `:55`): « Cette décision écarte
les _macros de lecture_, qui étendent l'analyseur lui-même … Avec des macros ordinaires, la grammaire reste fixe et
l'AST demeure lisible » (Hickey's « île »). Relates to K7PL: yes, but without TRAC.

**4. K7PL counterpart.** Contrast: `Hygiène des expansions` (`C5/SpecialisedNotations.lean:214`), `AST algèbre initiale`
(`C5/SpecialisedNotations.lean:107`), `Interface de macro comme jugement germinal` (`C5/WhatAMacroDeclares.lean:37`),
all coded absent vérifié for TRAC; `Régime d'expansion et comptime bornés` (`C6/CompilationProcess.lean:62`) coded
partiel.

**5. Verdict.** **CORRECTED.** Corrected trait (*Proposal*): « macro expansion over character strings, the result
rescanned; text, name and procedure not distinguished »; relation: contrast with K7PL's AST-level hygienic macros
and fixed grammar, not an ancestor of the reader macros K7PL rejects. Sources: Mooers 1966 VERIFIED (abstract);
Mooers and Deutsch 1965 RECORD-ONLY.

---

## 31. Tea de Jorge Nunes

**1. Identity.** *Fact.* Tea, a scripting language for the Java platform, Jorge Nunes (PDM&FC), first release 1997.
No article, book, standard or dated manual was found. The PDM&FC white paper of 2000 named in the declared-only list was
not found — NOT VERIFIED. Locators only: the project repository README (« Tea is a scripting language for the Java
environment », GPL-3.0, « 4.y.z master development branch », VERIFIED, below the citation threshold); Wikipedia,
« Tea (programming language) » (influences Scheme, Tcl and Java; developer Jorge Nunes; 1997; carries a notability
warning; VERIFIED as a locator). *Homonym:* Hunter and Crawford, *Java Servlet Programming*, 2nd ed., O'Reilly, 2001,
chapter 14 « The Tea Framework », describes the TeaServlet template language of the Walt Disney Internet Group, a
different Tea. Wikipedia cites this book (p. 423) for Nunes's Tea; that citation may be a conflation — NOT VERIFIED.

**2. Mechanism.** No hypothesis was set. *Proposal.* Trait: « Scheme- and Tcl-influenced scripting hosted on the JVM,
calling Java libraries directly by reflection » (from the locators only; no syntax read).

**3. Traces.** No hit by name or concept in any copy. All coded cells are « inconnu ».

**4. K7PL counterpart.** None. *Interpretation:* at most `Frontière étrangère` (`C4/SystemScale.lean:46`) for direct
calls to a host library.

**5. Verdict.** **NO COUNTERPART FOUND** (new hypothesis as in point 2). Source: no citable reference
(HUMAN ACTION REQUIRED, see A-G17 below).

---

## 32. Verilisp

**1. Identity.** *Fact.* Two distinct projects share the name; neither has a scholarly reference.
- (a) `verilisp`, « a Common Lisp macro system that generates Verilog HDL code », « Originally based on code from
  Google Code (no longer maintained) »; a fork (GitHub `ryos36/verilisp`, MIT) was « substantially rewritten with a new
  AST-based compiler architecture »: « Pass 1 expands CL macros to produce AST nodes; Pass 2 emits Verilog text from the
  AST » — VERIFIED (README, locator). Original author and year not stated (« 2009, trace publique seulement » in the
  registers: NOT VERIFIED).
- (b) « Verilisp: a very Lisp approach to hardware synthesis », Simon Dobson, © 2024-2025, « implemented as a
  domain-specific language embedded into Common Lisp », aimed at old processors (Z80, 6502, 6809) on FPGAs — VERIFIED
  (project documentation, locator).
- Nearest scholarly precursor: Jennings and Beuscher, « Verischemelog: Verilog embedded in Scheme », DSL '99, DOI
  10.1145/331960.331978 — RECORD-ONLY (a related Scheme system, not Verilisp).

**2. Mechanism.** Hypothesis: « génération de matériel par macros, descente de couche 2 vers une cible à parallélisme
spatial ». *Fact.* Macro generation of Verilog is confirmed for (a); high-level synthesis for (b). *Interpretation.*
« Descente de couche 2 » is a K7PL reading with no counterpart in the spec.

**3. Traces.** No hit by name; no FPGA, HDL or hardware-synthesis passage in main, #352 or #335 (only `handle.net`
URLs). Nearest: main `spec/Spec/C5.lean:42-44` (#352 `:43`) cites de Muijnck-Hughes and Vanderbauwhede, « Wiring
Circuits Is Easy as {0,1,ω}, or Is It… », ECOOP 2023, LIPIcs 263, 8:1-8:28, DOI 10.4230/LIPIcs.ECOOP.2023.8 —
VERIFIED (abstract: quantitative types retrofitted onto SystemVerilog netlists): « dans l'étude du typage quantitatif
des circuits, les auteurs constatent que la linéarité peut imposer une verbosité excessive ». This concerns linearity
ergonomics, not hardware generation.

**4. K7PL counterpart.** None for hardware generation. Coded cells: one partiel (`Lecteur S-expressions`, Lisp front
end), the rest « inconnu ».

**5. Verdict.** **NO COUNTERPART FOUND.** Hypothesis kept as a Verilisp trait (macro generation of HDL), without a K7PL
relation; the circuits citation is a different point. Source: none citable (HUMAN ACTION REQUIRED: choose (a) or (b)).

---

## 33. ed / sed

**1. Identity.** *Fact.* ed (Ken Thompson, 1969) and sed (Lee McMahon, 1973-1974), Bell Labs. References: IEEE Std
1003.1-2024, utility `sed` — VERIFIED (read); utility `ed` — NOT VERIFIED (not read); IEEE Std 1003.1-2024, Base
Definitions, chapter 9 « Regular Expressions » — VERIFIED (read); Thompson, « Regular expression search algorithm »,
*CACM* 11(6), 1968, p. 419-422, DOI 10.1145/363347.363387 — VERIFIED (abstract only: a compiler that « accepts a regular
expression as source language and produces an IBM 7094 program »).

**2. Mechanism.** Hypothesis: « adresse par motif et édition comme calcul sur texte, ancêtre des R-expressions ».
*Fact (POSIX sed).* sed is « a stream editor that shall read one or more text files … make editing changes according
to a script of editing commands, and write the results to standard output »; « A context address has either the form
'/RE/' »; a command with one address selects « each pattern space that matches the address »; pattern space and hold
space. *Fact (POSIX ch. 9).* « A character class expression is expressed as a character class name enclosed within
bracket-<colon> » delimiters; the same rules hold for BREs and EREs. *Interpretation.* R-expressions descend from regex
matching compiled to automata (Thompson's line), not from address-plus-edit. The address → command scheme over a line
stream is a neighbour of the layer-2 `case` that reacts to a read fact.

**3. Traces.** No hit by name (« Sed » in #352 `C1/GerminalAxiomatics.lean:725` is « Sédimentation »). Concept:
- main `C4/LocalScale.lean:28-33` (#352 `:36`): « Les R-expressions unifient sous une seule interface, `(match ...)`, le
  filtrage structurel, PCRE, PEG et les grammaires », annotated `@linear` (DFA) to `@backtrack`. Names PCRE, not POSIX
  or ed.
- main and #352 `C5/UniversalSExpressions.lean:294-297`: `:alpha:` class names; « les noms POSIX y désignent les
  propriétés Unicode que leur associe l'UTS #18 ». Relates to K7PL: yes, the POSIX bracket class names.
- #335 wiki `questions.md:7909` (VOC-2026-11-12-016): `case` is « le mot de déclanchement d'action par réaction à un fait
  observé/lu ». Neighbour, without ed or sed.

**4. K7PL counterpart.** `R-expressions et automates de motifs gradués` (`C4/LocalScale.lean:30`) and `Lecteur
S-expressions …` (`C5/UniversalSExpressions.lean:26`), both coded partiel.

**5. Verdict.** **CORRECTED.** Corrected trait (*Proposal*): « a regex address selects lines of a stream, a script of
editing commands rewrites them, with pattern and hold spaces »; relation to K7PL: the POSIX class names reused by the
literals, and regex compiled to automata as the shared ancestry of R-expressions (via Thompson 1968); in-place
editing is not taken. Sources: POSIX sed and chapter 9 VERIFIED; Thompson 1968 VERIFIED (abstract).

---

## A-G17: identity notes for the entries of this range

- **Tea.** The entry is Jorge Nunes's Tea (PDM&FC, 1997, JVM scripting). It is not the TeaServlet template language of
  the Walt Disney Internet Group (Hunter and Crawford 2001, ch. 14). No citable reference was found. HUMAN ACTION
  REQUIRED: accept a below-threshold source (repository or white paper) or leave the reference « à établir ».
- **POSIX or GNU `sed`.** Recommendation: POSIX (IEEE Std 1003.1-2024), which is a standard and was read. GNU sed is an
  implementation of it; its manual was not read here.
- **GCC RTL.** Recommendation: the RTL of *GCC Internals* as the incarnation, with Davidson and Fraser 1980 as the
  concept origin (as in the registers). The declared edition, GCC 11.2.0, was not checked; the current page was read.
- **Red.** Recommendation: one entry, « Red with Red/System ». The author specification states that Red/System is a
  dialect of Red used to build Red's runtime. The revision of the specification needs checking: the page says
  revision 60, dated 08/09/2022.
- **Verilisp.** Ambiguous: (a) the Google Code `verilisp` macro system for Verilog, forked by `ryos36`, or (b) Simon
  Dobson's Verilisp (2024-2025). The registers' date of 2009 points to (a) but was not verified. HUMAN ACTION REQUIRED.
- **TRAC.** Recommendation: TRAC as described by Mooers and Deutsch 1965 and Mooers 1966. Which TRAC version
  (T-64 or later) is meant was not checked.

## Summary table

| Name | Assumed trait (source) | Verdict | Corrected trait (proposal) | K7PL constituent | Best trace | Reference source |
|---|---|---|---|---|---|---|
| Kap | none («aucun mécanisme tracé»), C3 (declared-only list) | COUNTERPART ONLY IN THE WIKI | tacit array operators in the APL/BQN line for layer 3; lazy evaluation as a contrast | Trains concaténatifs de couche 3, glyphes et alias | #335 wiki `research.md:3509-3515`, author: «opérateurs sur la stack … CBQN, Uiua, KAP, J, FIXAPL» | none citable; README (locator, VERIFIED); author's post NOT VERIFIED |
| Logo | learner's language, turtle as interface, simple reading (declared-only list) | NO COUNTERPART FOUND | Lisp-descended learner's language with fixed default arities read without parentheses; turtle as relative local state | none (partial: Lecteur S-expressions, AST, as Lisp kinship) | contrast: main and #352 `C5/EmpiricalDiscussion.lean:21` (learnability not established) | Abelson and diSessa 1981, DOI 10.7551/mitpress/6933.001.0001 (VERIFIED, abstract only); UCBLogo manual (VERIFIED, partial) |
| MultiLisp | futures and implicit parallelism (declared-only list) | CORRECTED | explicit parallelism with side effects and shared memory: `pcall` (implicit fork-join) and transparent `future`; unfair scheduling | Parallélisme en ordre partiel; Ordonnanceur, équité (contrast) | concept: main `C4/OperationalSemantics.lean:214` (fork-join), `C3/TypingRules.lean:1321` | Halstead 1985, TOPLAS 7(4), DOI 10.1145/4472.4478 (VERIFIED) |
| Nim | typed macros to native code, deterministic RC as the exact bound of K7PL's refusal (declared-only list) | CONFIRMED (precision: ORC = non-atomic RC + cycle collector) | as assumed; RC is a contrast, macros and comptime are kin | Partage gradué et comptage résiduel; Sûreté sans GC ni RC; Régime d'expansion et comptime; Interface de macro | #352 `C4/MemoryModels.lean:159` («même local et non atomique»); main `C6/WhatTheSolverReturns.lean:350` diverges | Nim Memory Management and Tutorial III v2.4.4 (VERIFIED); Manual 2.4.5 (NOT VERIFIED) |
| Prolog | unification, logic variables and search for narrowing and completion (declared-only list) | CORRECTED | unification and logic variables kin to typed holes; no backtracking search; K7PL's narrowing is the CLP domain narrowing (Prolog IV) | Types liquides, narrowing contre solveur; Typestate | #335 wiki `questions.md:6593` (non-linear patterns «as Prolog», rejected, VOC-2026-11-06-001); `:7755` | Körner et al. 2022, TPLP, DOI 10.1017/s1471068422000102 (VERIFIED); ISO/IEC 13211-1 (RECORD-ONLY) |
| REXX | template parse and readable command language (declared-only list) | COUNTERPART ONLY IN THE WIKI | parsing a string into variables by a template; taken only as the open request for text patterns with holes | R-expressions et automates de motifs (partial); Lecteur (partial) | #335 wiki `questions.md:7593-7597` (VOC-2026-11-12-016, `@"jul?"`, open) | IBM z/OS TSO/E REXX Reference, PARSE (VERIFIED); ANSI X3.274-1996 (RECORD-ONLY) |
| RTL de GCC | none (new) | NO COUNTERPART FOUND | low-level IR of register transfers in S-expression notation matched by machine descriptions | none (K7PL lowers to MLIR then LLVM) | none | GCC Internals, RTL Representation (VERIFIED, current page); Davidson and Fraser 1980, DOI 10.1145/357094.357098 (VERIFIED, abstract) |
| Red / Red/System | none (new) | COUNTERPART ONLY IN THE WIKI (second degree, via Rebol) | one language with a dynamic dialecting layer and an embedded C-level dialect used to write its runtime | Sédimentation (partial); Frontière étrangère | main and #335 wiki `questions.md:1197` (Rebol `%`, rejected), `:2634` (refinements, adapted as `+name`) | Red/System spec, rev. 60 (VERIFIED, author spec); Balbaert 2018, ISBN 9781789130706 (RECORD-ONLY) |
| SPARQL | triple patterns, property paths, federation over open graphs (declared-only list) | CORRECTED (partial) | graph patterns joined through shared variables, paths as closure, two negations; federation separate and contrary to the closed world | Saturation déductive semi-naïve; Point fixe déductif borné; Stratification | #335 wiki `questions.md:7755` (joins through shared holes); main wiki `questions.md:2484` (closed world) | W3C SPARQL 1.1 Query Language 2013 (VERIFIED, partial); Pérez et al. 2009, DOI 10.1145/1567274.1567278 (RECORD-ONLY) |
| Scala | ADTs, implicits, effects by libraries against integrated grades (declared-only list) | CORRECTED | substructural constraints programmed in a Scala 3 library against K7PL's three fixed fragments; capture checking as a neighbour of capabilities | Modes et zone comme mode; Conjonction des trois axes; Capacités (neighbour) | main `spec/Spec/C5.lean:38-41` citing Herlihy, …, Odersky 2026 | Herlihy et al., GPCE '26, DOI 10.1145/3814885.3816411 (VERIFIED, abstract); Scala 3 Reference (VERIFIED); SLS 3.4 (NOT VERIFIED) |
| Simula | none (new) | CORRECTED (new hypothesis; term-level trace) | class objects as quasi-parallel processes: call/detach semicoroutines, resume coroutines, event list in simulated time | `@:stream` semicoroutines and fibres; Acteur coalgèbre (partial); Débit comme calendrier (partial) | main `C4/LocalScale.lean:193` («semicoroutines asymétriques»), #352 `:208` | Dahl and Hoare 1972, ch. 4, p. 186 (VERIFIED); Dahl and Nygaard 1966, DOI 10.1145/365813.365819 (VERIFIED, abstract) |
| Soufflé | parallel native Datalog for the layer-3 query, provenance (declared-only list) | CONFIRMED (Datalog, program analysis); CORRECTED (provenance) | semi-naive parallel Datalog synthesised to native code; K7PL provenance is semiring-based, not proof trees | Saturation déductive semi-naïve; Point fixe déductif borné; Provenance des dérivations | main `C4/SystemScale.lean:282` citing Sahebolamri 2023, which references Soufflé CAV 2016 | Jordan, Scholz, Subotić, CAV 2016, DOI 10.1007/978-3-319-41540-6_23 (RECORD-ONLY); Scholz et al. CC 2016 and Zhao et al. 2020 (VERIFIED, abstracts) |
| TRAC | pure text macros, ancestor of the reader macros K7PL rejects (declared-only list) | CORRECTED | string macro expansion with rescanning; text, name and procedure undistinguished; a contrast, not an ancestor of reader macros | contrast: Hygiène des expansions; AST algèbre initiale; Interface de macro | nearest: main `spec/Spec/C5.lean:57` (reader macros rejected), without TRAC | Mooers 1966, CACM 9(3), DOI 10.1145/365230.365270 (VERIFIED, abstract); Mooers and Deutsch 1965, DOI 10.1145/800197.806048 (RECORD-ONLY) |
| Tea de Jorge Nunes | none (new) | NO COUNTERPART FOUND | Scheme- and Tcl-influenced JVM scripting with reflective Java calls | none (at most Frontière étrangère) | none | none citable; README and Wikipedia (locators); PDM&FC white paper (NOT VERIFIED) |
| Verilisp | hardware generation by macros, layer 2 down to a spatial target (declared-only list) | NO COUNTERPART FOUND | Common Lisp macros generating Verilog (identity (a)) | none | nearest: main `spec/Spec/C5.lean:42-44` (circuits citation, a different point) | none citable; READMEs (locators); de Muijnck-Hughes and Vanderbauwhede 2023, DOI 10.4230/LIPIcs.ECOOP.2023.8 (VERIFIED, abstract; context only) |
| ed / sed | pattern address and editing, ancestor of R-expressions (declared-only list) | CORRECTED | regex addresses select lines of a stream and an editing script rewrites them; shared ancestry is regex compiled to automata, plus the POSIX class names | R-expressions et automates de motifs (partial); Lecteur (partial) | main and #352 `C5/UniversalSExpressions.lean:297` («les noms POSIX … UTS #18») | IEEE Std 1003.1-2024, `sed` and ch. 9 (VERIFIED); Thompson 1968, DOI 10.1145/363347.363387 (VERIFIED, abstract) |

## Remaining human actions

- HUMAN ACTION REQUIRED (A-G18): validate or reject each proposed trait above, name by name. For Kap, confirm that the
  #335 wiki quote (dossier 1, 2026-11-12) is the filiation to record. For Simula, confirm the semicoroutine as the
  located filiation.
- HUMAN ACTION REQUIRED (A-G17): for Tea and Verilisp, choose the identity and accept or refuse a below-threshold
  source. For Red, confirm one entry with two levels.
- Recorded, not acted on (outside genealogy): main `C6/WhatTheSolverReturns.lean:350-351` admits reference counting
  where sharing is graded, which contradicts main `C1/Introduction.lean:23` and #352 C6 and C4. This is for the author.
- To verify:
  - the Nim Manual at 2.4.5 (2.4.4 documents were read);
  - GCC Internals at 11.2.0;
  - the Red/System revision;
  - the page range of TRAC 1965 (229-246);
  - the Verilisp year (2009);
  - Wikipedia's citation of Hunter and Crawford for Nunes's Tea.
- Not read (paid, closed or blocked):
  - ISO/IEC 13211-1;
  - ANSI X3.274-1996;
  - the Soufflé CAV 2016 paper;
  - the SIMULA 67 Common Base Language;
  - Balbaert 2018;
  - the Kap author's post (the APL Wiki returned 403);
  - the POSIX `ed` page.
