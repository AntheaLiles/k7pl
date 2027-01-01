<!--
SPDX-FileCopyrightText: 2027 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# SNOBOL and the string-pattern lineage: questions settled by sedimentation (research record, 1 January 2027)

On 1 January 2027 the author asked that the questions choosing between theories, provenances, references and
mechanisms be researched and compared instead of being put to them:

> « Il y a de nombreuses questions me demandant de faire des choix entre des théories, des provenances, des
> références et des mécanismes => toutes ces questions doivent faire l'objet d'un travail de recherche et de
> comparaison et suivre la méthodologie de sédimentation. »

This record applies the [working protocol of #356](https://github.com/AntheaLiles/k7pl/blob/4dc3f279/theoretical-projects/sedimentation-protocol.md) to F-S1 to F-S5. An assistant did the research on 1 January 2027, reading only; its report is
kept below as written, with local paths replaced by the commits they name.

The outcomes are positions reached by the protocol, not decisions. Each stays a dated position until the global lot
ratifies it (VOC-2026-10-26-002), and the author can reopen it with a note. A narrowed question goes back to the author
in its narrower form. Under F-X4 no correction of the genealogy data is applied before every family is answered: the
corrections below are proposals. Nothing in `spec/` changes. The family report it builds on is [language-family-snobol-research-2026-12-31.md](language-family-snobol-research-2026-12-31.md).

## Conventions

Repository facts are given as `path:line` at these commits:

| Prefix | Tree | Commit |
|---|---|---|
| `main:` | `main` | `4e4a401e` |
| `#352:` | #352 | `ee7cc707` |
| `#335:` | #335 (wiki) | `67aaf413` |
| `#361:` | #361, under `theoretical-projects/benchmark/` | `be9d1b43` |
| `org:` | the Org state in the history of #335 | `93468086` |

`Spec:N` is line N of the text extracted from the printed conversation « K7PL - Spécification », the one called
**Spec** in [the report on the four printed conversations](author-conversations-research-2026-12-31.md). Neither the
PDF nor its text is committed; its SHA-256 is in [README.md](README.md#history-of-the-language-study). It is an
extraction, used as data.

Every item below is tagged as a *fact* (observed in a source), an *interpretation* (my reading) or a
*hypothesis* (to be checked). The outcomes are positions, not decisions.

## Sources used

"Checked" means the record was found in Crossref or OpenAlex. "Read" means I read the text myself. Page numbers
are the printed pages unless the entry says otherwise.

| Key | Source | Record check | Read |
|---|---|---|---|
| S1 | R. E. Griswold, narrative, Computer Oral History Collection (AC0196), Archives Center, NMAH, 14, 21 and 28 May 1972, 38 pp., `https://mads.si.edu/mads/id/NMAH-AC0196_gris720521` | Archival. Not in Crossref or OpenAlex, so it cannot be checked there | In full; pages are PDF pages |
| S2 | V. H. Yngve, « A programming language for mechanical translation », *Mechanical Translation* 5(1):25-41, July 1958 | OpenAlex W2620800383 (no DOI) | In full (ACL Anthology mt-archive copy) |
| S3 | R. E. Griswold, D. R. Hanson, « An Alternative to the Use of Patterns in String Processing », *ACM TOPLAS* 2(2):153-172, April 1980, DOI 10.1145/357094.357096 | Crossref and OpenAlex W2023675244 | In full (copy hosted by the second author, `drh.github.io/documents/patterns.pdf`). The OCR of that copy reads « SNOBOIA » for SNOBOL4 |
| S4 | R. E. Griswold, D. R. Hanson, « String Processing Languages », Princeton Research Report CS-TR-306-91, February 1991 | Not found in OpenAlex. Cannot be checked there | In full, as page images |
| S5 | M. Piróg, S. Staton, « Backtracking with cut via a distributive law and left-zero monoids », *JFP* 27:e17, 2017, DOI 10.1017/S0956796817000077 | OpenAlex W2734348649 | Abstract only |
| S6 | D. Moseley et al., « Derivative Based Nonbacktracking Real-World Regex Matching with Backtracking Semantics », *PACMPL* 7(PLDI):1026-1049, 2023, DOI 10.1145/3591262 | OpenAlex W4379518504 | Abstract only |
| S7 | C. Câmpeanu, K. Salomaa, S. Yu, « A formal study of practical regular expressions », *IJFCS* 14(6):1007-1018, 2003, DOI 10.1142/S012905410300214X | OpenAlex W2083735143 | Abstract only |
| S8 | S. Wu, U. Manber, « Fast text searching: allowing errors », *CACM* 35(10):83-91, 1992, DOI 10.1145/135239.135244 | OpenAlex W2045821558 | Record only |
| S9 | E. W. Myers, W. Miller, « Approximate matching of regular expressions », *Bull. Math. Biol.* 51(1):5-37, 1989, DOI 10.1007/BF02458834 | Crossref | Record only |
| S10 | D. J. Farber, R. E. Griswold, I. P. Polonsky, « SNOBOL, A String Manipulation Language », *JACM* 11(1):21-30, 1964, DOI 10.1145/321203.321207 | Crossref | Record only |
| S11 | J. F. Gimpel, « A theory of discrete patterns and their implementation in SNOBOL4 », *CACM* 16(2):91-100, 1973, DOI 10.1145/361952.361960 | Crossref | Record only |
| S12 | R. E. Griswold, D. R. Hanson, J. T. Korb, « Generators in Icon », *ACM TOPLAS* 3(2):144-161, 1981, DOI 10.1145/357133.357136 | Crossref | Record only |
| S13 | R. E. Griswold, « Suggested revisions and additions to the syntax and control mechanisms of SNOBOL4 », *SIGPLAN Notices* 9(2):7-23, 1974, DOI 10.1145/987424.987426 | OpenAlex W2101895593 (listed as open access) | Not read: the ACM PDF answered HTTP 403 |
| S14 | R. E. Griswold, « A history of the SNOBOL programming languages », *SIGPLAN Notices* 13(8):275-308, 1978, DOI 10.1145/960118.808393 | OpenAlex W4245586963 (closed) | Not read: ACM answered 403, and the archive.org copy of the HOPL volume is access-restricted |
| S15 | C. N. Mooers, « TRAC, a procedure-describing language for the reactive typewriter », *CACM* 9(3):215-219, 1966, DOI 10.1145/365230.365270 | Crossref | Abstract, as quoted by #361 |
| S16 | R. E. Griswold, M. T. Griswold, « History of the Icon programming language », *SIGPLAN Notices* 28(3):53-68, 1993, DOI 10.1145/155360.155363 | Crossref (closed) | Not read |
| S17 | A. Caracciolo di Forino, « String processing languages and generalized Markov algorithms », IFIP Working Conference on Symbol Manipulation Languages, 1968 | OpenAlex W7248514782 (zbMATH record, no DOI) | Not read; known through S4 p.17 |
| S18 | S. Martini, « Alfonso Caracciolo di Forino and Generalized Markov Algorithms », *Formal Aspects of Computing* 38(3):1-21, 2026, DOI 10.1145/3770758 | OpenAlex W4414934576 | Abstract only; the full text answered 403 |

Some sources do not meet the citation rule: they are sites with no record. I use them only as evidence of wording:

- L. Wall, « Apocalypse 5 », perl.com, 2002;
- `perlre` on perldoc.perl.org;
- the PCRE2 `pcre2pattern` manual, 10.50, on pcre.org;
- the PyPI description of the Python `regex` module (mrab-regex).

The TRE site answered HTTP 500 and was not read.

Two corrections to the early corpus came out of these checks (*fact*):

- The corpus gives 10.1145/987298.987299 as the DOI of Griswold 1974 (`org:docs/recherche/corpus.md:372`, marked « à vérifier »). Crossref answers « Resource not found ». The DOI is 10.1145/987424.987426.
- The corpus gives Griswold 1978 the venue « ACM Computing Surveys » (`org:docs/recherche/corpus.md:396`). OpenAlex gives *SIGPLAN Notices* 13(8).

A DOI to avoid: 10.1145/357094.357097 resolves to a 1980 TOPLAS paper by Cattell, not to S3.

---

### F-S1 — which state holds the initial ambition of layer 3, what layer 3 holds, and the layer of SNOBOL's row

- **Kind:** a split card, in three parts.
  - Provenance, taken: which state holds the ambition.
  - Mechanism, taken: where a string-pattern recogniser deposits.
  - Reference, taken: the layer cell of the data row.
  - Left to the author: the *ambition* of layer 3, a value (protocol `:54`). The author has written that
    layer 3 « a vocation à accueillir des calculs de très haute performance (tenseurs, calcul matriciel, prise en
    charge de protocol strictement borné, etc.) » (VOC-2026-11-12-020, `#335:wiki/questions.md:8197`).
    Whether that vocation names string recognition is the author's word.

- **Property (step 1).** A compiled R-expression recogniser is admissible in layer 3; the reaction to its result
  is not. The recogniser is a finite automaton (`@linear`, `@polynomial`) or a pushdown automaton whose stack is
  bounded by a grade (`@stack`). It is applied to a subject of bounded length, has no effects, and returns a
  match result and capture offsets. Under these hypotheses it is pure, terminating and deterministic.
  - Layers: 3 and 2.
  - Axes: effects (the recogniser against the reaction) and polarity (a finite subject, μ, against a flow, ν).

- **Candidates (step 2).**
  - *The state* (facts).
    - (a) The pre-repository KonSept drafts v0-0-1 and v0-0-2, given in the conversation (Spec:755-1000). They
      are not on disk and are unread.
    - (b) The Org manuscript (`org:`), which holds the ambition:
      - « les deux automates de couche 3 » (`org:archives/manuscrit-org/chapitres/c4-automates.org:19`);
      - the R-expressions under `(match ...)` (`:21`);
      - « R-expressions et calcul tacite sont ainsi les deux visages d'une même exigence » (`:48`);
      - `sed`, `awk` and `xargs` « remplacés par des combinateurs de flux … opérant directement sur les
        R-expressions du chapitre 4 … avec les mêmes garanties de terminaison et de complexité que n'importe
        quel usage de ~match~ en couche 3 » (`org:archives/manuscrit-org/K7_Sushi.org:7`).
    - (c) The first Verso state, which carries the same Sushi text (`72ed0100:spec/Spec/AnnexeC.lean:36-40`)
      until `d84021fd` (2026-10-06).
    - (d) Main: the two automata of layer 3 stay (`main:spec/Spec/C4/LocalScale.lean:24-26`); the Sushi annex
      is gone.
    - SNOBOL is named in none of these states (`#361:language-family-snobol-research-2026-12-31.md:239`).
    - In the early corpus, the SNOBOL sources are classed under the arcs « G syntaxe-legibilite » and « H
      histoire-retours », not under « C automates » (`org:archives/outillage-org/donnees/arcs.json`). That
      classification was made by keyword (`org:archives/outillage-org/outils/corpus.py:168`).
  - *What layer 3 holds.* The options are:
    - (a) both lineages;
    - (b) array operators only, after VOC-2026-11-12-016: « La couche 3 utilise uniquement des opérateurs sur
      la stack issue des travaux historiques CBQN, Uiua, KAP, J, FIXAPL, etc. » (`#335:wiki/questions.md:7596`);
    - (c) string patterns only.
  - Sources for these options:
    - The recogniser is lowered to « instructions de masquage vectoriel qui avancent par blocs de 16, 32 ou 64
      octets » (`main:spec/Spec/C4/LocalScale.lean:35-37`).
    - A fold is run as « une machine à pile » (`:173-181`).
    - « toute exécution de couche 3 est un automate dont la mémoire se calcule avant l'exécution, jamais
      pendant » (`:180-181`).
    - In the table of dimensions, layer 3 has effects « Aucun » (`main:spec/Spec/C1/GerminalAxiomatics.lean:912-915`)
      and branching by « `select` vectoriel (dispatch) » (`:940-943`).
    - `case` « est le mot de déclanchement d'action par réaction à un fait observé/lu ce qui est une propriété
      exclusive de la couche 2 » (`#335:wiki/questions.md:7596`).
    - A pattern is « compiled into an automaton put in production by an actor or an orchestrator »
      (VOC-2026-11-04-001, reading at `#335:wiki/questions.md:5283`); the spec speaks of « opérateurs atomiques »
      (`main:spec/Spec/C5/UniversalSExpressions.lean:179-181`).
    - Patterns « can be a regular expression or a character table » (`#335:wiki/research.md:3126-3127`).
  - *The layer of the row.* Either C3, or « C2 lecture, R-expressions » as now
    (`#361:genealogy-data/relation_k7pl.csv:2`).

- **Hypotheses (step 3).**
  - *The recogniser.*
    - Contraction: the subject is read, not consumed. Captures « ne sont jamais copiées : ce sont des paires
      d'offsets dans le texte source lui-même » (`main:spec/Spec/C4/LocalScale.lean:51-52`), so the subject is
      shared with its captures.
    - No effects: a capture is an offset, not an assignment.
    - Inductive polarity: a run over a finite subject is a fold (`:173-181`).
    - Determinism of the result.
    - A subject whose length is bounded at compile time, or a stack bounded by a grade (`:48-50`).
  - *The reaction* (`case`): an effect, and coinductive when applied to a flow.
  - *The array reading* (interpretation): a recogniser run over a byte array is an array operator. It produces
    a mask or a vector of offsets, as the vector lowering at `:35-37` describes.

- **Deposit and ascent (steps 4 and 5).**
  - The recogniser deposits in layer 3. Contraction is admitted only by the Cartesian fragment
    (`main:spec/Spec/C1/GerminalAxiomatics.lean:838-842`), the recogniser has no effects, and a fold over a
    finite subject is μ.
  - The reaction and the flow deposit in layer 2, as an effect and ν.
  - Ascent, tested on the effects axis: a layer-3 recogniser used by a layer-2 `case` only forgets « no
    effects ». It is an inclusion (« on monte vers le libre en oubliant une contrainte »,
    `main:spec/Spec/C1/GerminalAxiomatics.lean:821-822`).
  - The reverse fails: a `case` inside layer 3 would bring an operation of layer 2 into layer 3, which is
    refused (`#352:spec/Spec/C1/GerminalAxiomatics.lean:994`).
  - Option (c) fails: layer 3 also holds the computing automaton (`main:spec/Spec/C4/LocalScale.lean:25-26`).
  - Options (a) and (b) coincide on the mechanism when the recogniser is read as an array operator. They part
    only if (b) excludes R-expressions from layer 3, and that would contradict the normative text (next step).

- **Prevalence (step 6).**
  - No postulate conflict:
    - P3 (« aucune abstraction de K7PL ne dissimule un coût », `main:spec/Spec/C1/Postulates.lean:125`) is met
      by the class annotations;
    - P4 (layer 3 « déterministe *par construction* », `:165`) is met because the recogniser has no effects.
  - Against the specification: main and #352 both place the filtering automaton in layer 3
    (`LocalScale.lean:25-26` in both). Reading VOC-2026-11-12-016 as excluding it would need a change to
    `spec/`, which is the author's.
  - Unmatched, as obligations:
    - (i) No text says how layer 3 consumes a match result. Its branching is `select` vectoriel
      (`main:…/GerminalAxiomatics.lean:943`), and on #335 `select` leaves layer 3 (VOC-2026-11-05-003,
      `#335:wiki/questions.md:7651`). Consuming a mask with array operators is my reading, not a text.
    - (ii) `match` does two jobs in main: the R-expression interface (`main:spec/Spec/C4/LocalScale.lean:28`)
      and dispatch in layers 1 and 2 (`main:spec/Spec/C1/GerminalAxiomatics.lean:941-942`). On #335 `case`
      replaces it (`#335:wiki/decisions.md:1086-1087`). This is exactly the double use that Griswold's lesson
      warns against (F-S2d).
  - Nothing needs adding: this is a deposit, with no new construct.

- **Evidence status (step 7).** The state is a fact transcribed from the git history. The deposit is an argued
  assertion from the specification's prose; it is neither formalised nor proved.

- **Outcome (step 8).**
  - *The state*: **Settled**, at step 2: the Org manuscript (`org:`, `93468086`). It is the earliest state in
    the repository that holds R-expressions and `match` as the filtering automaton of layer 3, with `sed` and
    `awk` replaced. If the author meant the earlier KonSept drafts, nothing here contradicts it; they are unread.
  - *What layer 3 holds*: **Settled** for the mechanism, at step 4 and confirmed at step 6: both lineages. The
    string recogniser is a pure array or stack operator that returns a mask or offsets; the reaction (`case`) and
    flows stay in layer 2. Whether the stated vocation of layer 3 names string recognition is left to the author.
  - *The layer of the row*: **Settled**, at step 4 under the working hypothesis (the layer of the borrowed
    mechanism): C3, for patterns as values compiled to recognisers (F-S2a).
    - « C2 lecture » has no basis left. Its only trace was SNOBOL4 literals without escapes
      (`#335:wiki/research.md:547-552`, `#335:wiki/questions.md:563`), which the author did not keep: « j'accepte
      que `\` échappe le caractère qui le suit » (`#335:wiki/questions.md:1594`).
    - If F-S2c is answered (b) or (c), C2 is added for the reaction.

- **Against #352.** The outcome agrees with #352, which:
  - keeps « les deux automates de couche 3 » (`#352:spec/Spec/C4/LocalScale.lean:25-26`);
  - adds that a recognised pattern does not make a rewrite rule a value: « Reconnaître un motif en couche 3 ne
    confère donc pas à une règle de réécriture le statut de valeur » (`:33-34`), which fits recognisers, not rules,
    in layer 3;
  - keeps the operations of layer 2 out of layer 3 (`#352:spec/Spec/C1/GerminalAxiomatics.lean:994`).

---

### F-S2 — what K7PL takes from SNOBOL

Common facts:

- No state names SNOBOL for a pattern mechanism (`#361:language-family-snobol-research-2026-12-31.md:239`).
- The author attaches the lineage to layer 3: « Toute la filliation SNOBOL est à inclure aussi car elle fonde
  l'ambition initiale de la couche 3 » (`#361:README.md:526-527`).

Each of the four mechanisms is worked on its own.

#### F-S2a — first-class patterns (SNOBOL4)

- **Kind:** mechanism, and the provenance it brings.
- **Property (step 1).** A pattern is a value: it is built by operations on patterns, passed and stored, and
  applied later. Its construction is pure, and its structure, and so its automaton and cost class, is fixed at
  compile time or bounded by a grade.
  - Layers: 3, or 2 for construction at run time from unbounded data.
  - Axes: resources (sharing a pattern needs contraction) and effects.
- **Candidates (step 2).**
  - (i) SNOBOL4, attested by its designer:
    - « when I got the idea that patterns should be data objects, not a syntactic notation » (S1 p.18);
    - « I suddenly got the idea that a pattern could be a data object, that there could be operations on
      patterns to construct other patterns. This would free the patterns from the syntactic constraint that they
      had in SNOBOL and SNOBOL III » (S1 p.19);
    - « In SNOBOL4, patterns are data objects constructed during program execution. » (S3 p.154);
    - « In Comit and the earlier SNOBOL languages, different types of patterns are indicated by specific
      notations. In SNOBOL4, patterns are data objects that are constructed by functions and operations. »
      (S4 p.8);
    - the theory is in S11 (record only).
  - (ii) Jay's first-class patterns, which #352 cites (`#352:spec/Spec/C5/UniversalSExpressions.lean:169-171`).
  - On the K7PL side (facts):
    - R-expressions are « des types de données intégrés au langage »
      (`main:spec/Spec/C5/SpecialisedNotations.lean:71-73`, and `#352:…/SpecialisedNotations.lean:101`);
    - « `@` appartient aux motifs, et tout est motif » (`main:spec/Spec/C5/UniversalSExpressions.lean:175-176`);
    - `@name` defines a pattern (`#335:wiki/decisions.md:1395`).
- **Hypotheses (step 3).** SNOBOL4 patterns are built at run time (S3 p.154). They admit deferred evaluation:
  « Evaluation of an expression in a pattern may be deferred by prefacing the expression by *. » (S4 p.9).
  Immediate assignment brought side effects into matching (S1 p.35). Griswold and Hanson count « Inefficiency
  inherent in the run-time construction of patterns » among the problems of patterns (S3 p.160, item 6). K7PL
  compiles each pattern to an automaton whose class is always inferred (VOC-2026-11-05-002,
  `#335:wiki/questions.md:6737`), so the structure must be known when the class is inferred.
- **Deposit and ascent (steps 4 and 5).**
  - A pattern value built from static parts by pure combinators deposits in layer 3: contraction, no effects,
    and a construction that terminates on a finite structure. Used by a layer-2 actor, it ascends by inclusion
    on the effects axis.
  - Building a pattern at run time from data of unbounded size sits in layer 3 only with a grade (step 6).
    Otherwise it goes to layer 2 by recourse.
  - Deferred evaluation with effects during matching sits only in layer 2 (see F-S2b for why the ascent fails).
- **Prevalence (step 6).**
  - P3 rejects « toute allocation dynamique dont la taille n'est pas bornée statiquement »
    (`main:spec/Spec/C1/Postulates.lean:138-139`). An automaton built at run time from unbounded data is such an
    allocation unless it is graded.
  - #352's limit holds: a SNOBOL replacement (`subject pattern = object`) is a rule, not a recogniser, and is not
    a value in layer 3 (`#352:spec/Spec/C4/LocalScale.lean:33-34`).
  - Unmatched: no text of the specification speaks of building a pattern at run time.
- **Evidence status (step 7).** A literature result attested by its designer (S1, S3, S4), with its hypotheses
  matched for static patterns. Construction at run time stays an obligation.
- **Outcome (step 8).** **Settled**, at step 4: **yes**.
  - Patterns as values in layer 3, for patterns whose structure is static or graded.
  - SNOBOL4 is the origin of patterns as data objects in the string-processing line, attested by its designer
    (S4 p.8; S1 p.19). It is cited where R-expressions are defined as data types (F-L4).
  - Construction at run time from unbounded data is not borrowed; it would be layer 2.
- **Against #352.** The outcome agrees. #352 adds Jay's calculus as a second source, and its limit matches the
  line drawn here between recognisers and rules.

#### F-S2b — backtracking as a class with a cost (`@backtrack`)

- **Kind:** mechanism, and the provenance it brings.
- **Property (step 1).** A class of patterns whose matching explores alternatives by backtracking has an
  exponential worst-case work and a space proportional to the depth of backtracking. The class is inferred and
  its cost exposed. A match in this class is pure and terminating when the subject's length is bounded
  statically or by a grade, and when matching has no effects.
  - Layers: 3 and 2.
  - Axes: effects (no effect during matching) and polarity (a bounded subject against a flow).
- **Candidates (step 2).**
  - (i) SNOBOL4's search and backtracking (facts):
    - « If no alternative succeeds, backtracking to an earlier state is attempted to seek alternatives to a
      formerly successful match. » (S3 p.154);
    - « embodies a powerful search and backtrack algorithm that the programmer need not understand beyond an
      abstract functional level, much less implement. The algorithm includes the maintenance of state
      information and the reversal of effects during backtracking. » (S3 p.155);
    - « the lack of control over this algorithm may result in hidden but substantial inefficiencies in
      processing » (S3 p.157);
    - « Unnecessary backtracking and lack of control over the pattern-matching algorithm » (S3 p.160, item 3);
    - « a powerful search and backtrack algorithm that is particularly complex and obscure » (S4 p.10).
  - (ii) PCRE, which the specification names (`main:spec/Spec/C4/LocalScale.lean:28`).
    - The row `@backtrack` reads « retour arrière explicite / exponentiel / proportionnel à la profondeur de
      retour / motifs avec références arrière » (`:85-89`).
    - Back-references in string patterns go back to Comit: « The integer n matches the same string that the nth
      constituent of the left-half matched. » (S4 p.3).
  - (iii) The class with a cost is K7PL's own:
    - « `@backtrack` pour le retour arrière explicite, seul exponentiel » (`main:spec/Spec/C4/LocalScale.lean:32-33`);
    - « pas une hiérarchie totale » (`:166-168`);
    - the class is inferred (VOC-2026-11-05-002).
  - Literature on the cost (abstracts):
    - S6 gives a non-backtracking algorithm that « supports anchors and counting, preserves backtracking
      semantics, and can be extended with lookarounds ». So the exponential cost does not follow from
      backtracking *semantics* for these features.
    - S7: the languages of regexes with back-references « are incomparable with context-free languages ». This
      agrees with « pas une hiérarchie totale ».
- **Hypotheses (step 3).**
  - SNOBOL4 matching has effects and undoes them on backtracking (S3 p.155). Its designer records what followed:
    « the real problem was that now, during pattern matching, side effects were commonplace, at least in
    complicated patterns. And the heuristics that had been introduced into the algorithm for pattern matching to
    speed it up now were visible » (S1 p.36). That led to the full-scan mode in February 1968 (S1 p.36).
  - Work is exponential in the subject length n; space is at most proportional to the depth of backtracking.
  - On a finite subject the search space is finite (interpretation, absent unguarded recursion).
  - The result is deterministic for a fixed order of alternatives.
- **Deposit and ascent (steps 4 and 5).**
  - Effect-free `@backtrack` on a subject whose length is bounded statically or by a grade deposits in layer 3:
    a finite search over the subject, with contraction and no effects.
  - With effects during matching, as in SNOBOL4, it sits in layer 2. Keeping it in layer 3 would need « the
    reversal of effects during backtracking » (S3 p.155): purity recovered by undoing an ambient effect, which is
    the retraction that `main:spec/Spec/C1/GerminalAxiomatics.lean:811-818` refuses. The ascent fails on the
    effects axis.
  - On a subject whose length is not bounded (a flow) there is no static bound on the work. It goes to layer 2
    by recourse, under productivity obligations (`#352:spec/Spec/C1/GerminalAxiomatics.lean:1041-1044`).
  - Productivity on a flow needs the backtrack history to be pruned (F-S4, `↯`).
- **Prevalence (step 6).**
  - P3 bounds work and depth and forbids a hidden cost (`main:spec/Spec/C1/Postulates.lean:125-128`). K7PL meets
    it by exposing the class; SNOBOL4's cost was hidden (S3 p.157). K7PL takes that lesson by contrast.
  - Unmatched hypothesis, as an obligation:
    - The specification grades the PDA's stack (`main:spec/Spec/C4/LocalScale.lean:46-51`).
    - It rejects only non-linear structure in `@linear` contexts: ERR-CMP-001,
      `main:spec/Spec/AnnexA/TerminationAndProductivity.lean:39-40`, the only Annex A code on R-expression classes.
    - It states no bound and no rejection for the work of `@backtrack` on a subject whose length is not bounded at
      compile time.
    - Parameterising fits better than adding: a grade on the subject's length, as for the stack. That is a change
      to chapters 4 and 6, so it is the author's.
- **Evidence status (step 7).** Literature results (S1, S3, S6, S7), with their hypotheses matched in the
  bounded, effect-free case. The deposit is an argued assertion. The bound for unbounded subjects stays an
  obligation.
- **Outcome (step 8).** **Settled**, at step 4 with step 6: **yes**.
  - Backtracking is a class inferred with its cost exposed.
  - It sits in layer 3 when effect-free and bounded statically or by a grade, and in layer 2 by recourse
    otherwise.
  - SNOBOL4 is cited for the search-and-backtrack mechanism and for its hidden-cost lesson. PCRE stays cited, as
    the specification already does, for what the class contains (back-references).
- **Against #352.** The outcome agrees. The text is the same (`#352:spec/Spec/C4/LocalScale.lean:36-41`,
  `:93-97`), and « La preuve doit préciser leur domaine et préserver les captures »
  (`#352:spec/Spec/C5/UniversalSExpressions.lean:177`) states the same obligation from PCRE's side.

#### F-S2c — success and failure as control (`↯`, Icon)

- **Kind:** mechanism, and the provenance it brings.
- **Property (step 1).** The outcome of a match decides what is computed next. It takes four forms:
  - (c1) failure as a value returned by the matcher;
  - (c2) success or failure directing control (SNOBOL's gotos; `case`);
  - (c3) goal-directed evaluation with generators resumed on failure across the whole language (Icon);
  - (c4) control inside the matcher (`↯`: failure, cut, commit).
  - Layers: 3 and 2. Axis: effects.
- **Candidates (step 2).**
  - Comit:
    - « When a left-half fails to match, the remainder of the rule is not performed and control passes to the
      next rule in line. » (S4 p.5);
    - in Yngve, one of the conditions under which control passes to the next rule is « (2) the constituents
      written in the left half of the rule were not found in the workspace » (S2 p.27).
  - SNOBOL:
    - « Somewhere along the line, we developed the concept of success and failure out of pattern matching »
      (S1 p.6);
    - « Gotos can be unconditional to a labeled statement, or conditional on the success or failure of pattern
      matching. » (S4 p.7).
  - Icon: « a goal-directed evaluation mechanism … which embodies a search and backtrack algorithm similar, but
    simpler, than that used in SNOBOL4 pattern matching. An important aspect of this mechanism is that it
    pervades the entire language, instead of being restricted to a component of the language. » (S4 p.11).
    Generators are described at p.15; S12 is a record only.
  - AWK, the author's model for `case`:
    - « All of them as AWK but the flow is rooted to automatas » (VOC-2026-11-12-001,
      `#335:wiki/questions.md:6800`);
    - « Si le pattern n'est pas trouvé alors il ne se passe rien » (VOC-2026-11-12-003, `:6897`).
  - Jay and Kesner: « L'appariement donne une substitution, un échec ou une attente. »
    (`#352:spec/Spec/C5/UniversalSExpressions.lean:171`).
  - An algebraic model: « We employ the framework of algebraic effects to augment the list monad with the
    pruning cut operator known from Prolog … The scope delimiter of cut arises as a handler. » (S5, abstract).
- **Hypotheses (step 3).**
  - c1 is a value, with no effect.
  - c2 transfers control to a continuation, and reacts on a flow.
  - c3 is nondeterminism with resumption across the language, an algebraic effect with a handler (S5).
  - c4 is an effect closed by the match itself, if the match is its handler (hypothesis).
- **Deposit and ascent (steps 4 and 5).**
  - c1 deposits in layer 3.
  - c2 deposits in layer 2: `case` exists in layer 2 only (VOC-2026-11-12-016), and layer 2 has effects
    « Explicites, algébriques » (`main:spec/Spec/C1/GerminalAxiomatics.lean:914`).
  - c3 would deposit in layer 2 as an algebraic effect with a handler. No state takes it: « aucun handler
    algébrique sourcé » (`#361:genealogy-data/language_constituant.csv:329`).
  - c4 deposits in layer 3 when the match is the handler, because the result leaving the match is a value.
  - Ascent, tested on the effects axis: c1 and c4 results used by a layer-2 `case` pass by inclusion. c2 and c3
    cannot sit in layer 3 (`#352:spec/Spec/C1/GerminalAxiomatics.lean:994`).
- **Prevalence (step 6).**
  - P4 requires layer 3 to be deterministic by construction (`main:spec/Spec/C1/Postulates.lean:165`). An
    unhandled c3 is excluded from layer 3.
  - Parameterising rather than adding: c3 would add a mechanism to the whole language, with no request from the
    author.
  - Provenance under F-L4: the designer of K7PL attests AWK for `case`. The statement on SNOBOL is about layer 3,
    whereas c2 deposits in layer 2. So SNOBOL's gotos do not meet the conditions for `case`.
  - c4's provenance is F-S4, which is narrowed.
- **Evidence status (step 7).** Literature attested by its designers (S1, S4; S2 for Comit), with its hypotheses
  matched; S5 from its abstract. The deposits are argued assertions.
- **Outcome (step 8).** **Narrowed.** The deposits are fixed:
  - c1 in layer 3;
  - c2 in layer 2, cited to AWK;
  - c3 in layer 2, if ever taken;
  - c4 in layer 3, when closed by the match.

  The remaining question depends on F-S4. *From SNOBOL and Icon, for success and failure, K7PL takes:*
  - (a) nothing. `case` is AWK's, failure inside a match is a value, and `↯` comes from PCRE. **This is the
    position.**
  - (b) SNOBOL4 for `↯` only: FAIL, FENCE and ABORT inside the matcher, in layer 3.
  - (c) also Icon's generators, as a layer-2 effect with a handler.
- **Against #352.** The outcome agrees on c1 (Jay and Kesner). #352 says nothing of c2 or c3.

#### F-S2d — Griswold's syntax lessons

- **Kind:** reference, with no layer.
- **Property (step 1).** A design criterion K7PL uses is supported by a primary source that states it. Four are
  at stake:
  1. an operand in a privileged position creates operations outside the general format (R-56);
  2. the same symbol for different jobs is a debt (the contrast behind arbitrage 23);
  3. indirect reference, a name computed at run time, is a fault;
  4. a minor choice of syntax, such as blanks, costs out of proportion.
- **Candidates (step 2).**
  - S13, through `org:docs/recherche/corpus.md:370-384` and `org:docs/bibliographie/a-charger.md:185`.
  - S14, through `org:docs/recherche/corpus.md:394-404`.
  - S4 p.7 describes indirect referencing (« A string may be computed and then used as a name. ») without
    judging it.
- **Hypotheses (step 3).** The corpus entries are French paraphrases marked « LU: t »
  (`org:docs/recherche/corpus.md:372`, `:396`), with no English wording and no page. I could not read either
  paper (S13: 403; S14: closed, 403). The corpus carries a wrong DOI for S13 and a wrong venue for S14 (see
  Sources).
- **Deposit (working hypothesis for references).** The reference is the primary source stating the exact result,
  cited where it is used. The lesson is in use: « ce que l'arbitrage 23 proscrit »
  (`#335:wiki/primitives.md:179`; `main:wiki/primitives.md:169`). It also bears on the double use of `match`
  (F-S1).
- **Prevalence (step 6).** No postulate or axiom is involved.
- **Evidence status (step 7).** A paraphrase transcribed by the project corpus, not read again by me. Reading the
  papers and recording page and wording before citing stays an obligation.
- **Outcome (step 8).** **Settled**, at step 2: **yes**, as references. They were taken in the early state and are
  still used. Before they are cited:
  - correct the DOI of S13 to 10.1145/987424.987426 and the venue of S14 to *SIGPLAN Notices* 13(8);
  - quote each lesson exactly, with its page.
- **Against #352.** Not applicable: #352 does not cite Griswold.

---

### F-S3 — identity in the data: SNOBOL or SNOBOL4; `sed` as one node or three

- **Kind:** reference (the identity of nodes).
- **Property (step 1).** A node stands for one language as its designers name it, dated and sourced by its own
  defining document. The node that holds the borrowed element carries the relation to K7PL (F-L4).
- **Candidates (step 2).**
  - *SNOBOL.*
    - The data now:
      - the row `SNOBOL` is dated 1962 and cites « *The SNOBOL4 Programming Language*, 2e édition, … 1971 »
        (`#361:genealogy-data/language.csv:176`);
      - SNOBOL4 is a separate antecedent (`:77`);
      - the edge Icon → SNOBOL4 is at `#361:genealogy-data/language_origin.csv:4`.
    - (i) One node for the family, as now.
    - (ii) SNOBOL4 as the node carrying the relation, with SNOBOL (1962) as its antecedent, sourced by S10.
    - The designer on the languages:
      - « SNOBOL was superseded by SNOBOL3 in 1965. … SNOBOL3 was in turn superseded by SNOBOL4 in 1967. »
        (S4 p.8);
      - « SNOBOL4 [8] is a natural descendant of earlier SNOBOL languages » (S4 p.8);
      - patterns as data objects free them « from the syntactic constraint that they had in SNOBOL and SNOBOL
        III » (S1 p.19).
  - *`sed`.* It is entered as three nodes:
    - « ed / sed » (`#361:genealogy-data/language.csv:192`, inspiration, POSIX, with origins « ed pour sed; qed »);
    - « sed » (`:114`), the target of AWK, Perl 5 and JQ (`#361:genealogy-data/language_origin.csv:68`, `:17`,
      `:73`);
    - « ed pour sed » (`:96`), the target of « descendance directe » (`language_origin.csv:72`).
    - The author's answer A-G17 gives POSIX `sed` as the identity (`#361:README.md:297`).
    - K7PL's trace is on `sed` (stream-sed, `org:archives/manuscrit-org/K7_Sushi.org:7`); « `ed` has no trace »
      (`#361:language-study-early-history-research-2026-12-31.md:254`).
- **Hypotheses (step 3).**
  - The element borrowed in F-S2a exists only from SNOBOL4 (S4 p.8; S1 p.19). The literal trace is SNOBOL4's as
    well (`#335:wiki/research.md:547-552`).
  - « ed pour sed » is an origin cell read as a language name (interpretation).
- **Deposit (working hypothesis).**
  - The relation row sits on the node that holds the borrowed element, SNOBOL4, in layer C3 (F-S1).
  - `sed` is one node (POSIX `sed`), into which « ed / sed » and « sed » merge. « ed pour sed » becomes `ed`, an
    antecedent of `sed` through the existing POSIX-sourced edge; I did not read POSIX again.
- **Prevalence (step 6).** « Toute la filliation SNOBOL est à inclure » (`#361:README.md:526-527`) asks for the
  members of the family. Option (ii) includes them, where (i) collapses them. When the rows are added (F-X4) is
  not decided here.
- **Evidence status (step 7).** Literature attested by its designer (S4, S1); S10 is a record only.
- **Outcome (step 8).** **Settled**, at step 2.
  - *SNOBOL*: **SNOBOL4** carries the relation: the row is re-identified as SNOBOL4 (1967, the 1971 book).
    SNOBOL (1962) stays as its antecedent, sourced by the 1964 JACM paper (S10).
  - *`sed`*: **one node**, POSIX `sed` (A-G17), with `ed` as a separate antecedent in place of the artefact « ed
    pour sed ».
- **Against #352.** Not applicable.

---

### F-S4 — where the `↯` and `≈` rows of the early glyph table come from

- **Kind:** provenance of two rows of K7PL's own table, and the layer of the mechanism each brings. The designer
  who can attest them is the author of K7PL.
- **Property (step 1).** Each of the two rows comes from a named source, and the mechanism it brings deposits in
  a layer.
  - « Contrôle | ~↯~ | Transformation de contrôle (échec, coupure, engagement...) »
    (`org:archives/manuscrit-org/K7_Semantique.org:1601`).
  - « Approximatif | ~≈~ / ~≈ᵘ~ | Correspondance floue (distance de Levenshtein) » (`:1602`).
  - They are unchanged in main (`main:spec/Spec/C1/GlyphTable.lean:250-256`) and in #352 (same lines).
  - Axes: effects (`↯`) and resources or cost (`≈`).
- **Candidates (step 2).**
  - *Facts on the table.*
    - It is unsourced in every state. No `↯`, `≈` or Levenshtein appears in the wiki of #335.
    - It was integrated at the author's request: « Les glyphes R-expressions doivent être intégrées avec les
      autres » (Spec:1036-1037).
    - The conversation proposed « une annexe G pour les glyphes R-expressions ( ℓ, ⊙, ◇, ⊕, ⋈... ) »
      (Spec:1020-1023), so the glyphs already existed in material older than the Org state. That material is
      not on disk.
    - The other rows follow the inventory of a PCRE-style engine: possessive quantifiers, Unicode property
      classes, look-behind, back-reference, recursion (`org:archives/manuscrit-org/K7_Semantique.org:1588-1600`).
  - *For `↯`.*
    - **SNOBOL4**: « ABORT terminate matching with failure / FAIL fail to match / FENCE abort during
      backtracking / SUCCEED succeed during backtracking » (S3 p.155). FAIL matches « échec »; FENCE is a barrier
      close to a cut; nothing matches « engagement ».
    - **Prolog**: « the pruning cut operator known from Prolog » (S5). It gives « coupure »; standard Prolog has
      no commit.
    - **PCRE, Perl and Raku** (site-only):
      - PCRE2 lists « "Backtracking Control Verbs" (to use Perl's terminology) », among them `(*FAIL)`,
        `(*COMMIT)`, `(*PRUNE)`, `(*SKIP)`, `(*THEN)` and `(*ACCEPT)` (`pcre2pattern`, « Backtracking control »);
      - `perlre`: `(*COMMIT)` « is the Raku "commit pattern" <commit> or ::: », and `(*THEN)` is « similar to
        the "cut group" operator :: from Raku »;
      - Wall (Apocalypse 5): « You can think of all of these as variants on Prolog's “cut” operator. » and «
        When you're matching on a potentially infinite string, it's important that you have a way of discarding
        that part of the match that you've already committed to. »
      - The three words failure, cut and commit, followed by « ... » for further verbs, match this family word
        for word (interpretation).
    - Outside the card: the Python `regex` module has `(*PRUNE)`, `(*SKIP)` and `(*FAIL)` and also fuzzy matching
      in one engine (PyPI description, site-only).
  - *For `≈`.*
    - **agrep**: S8 (record only).
    - **TRE**: its site answered HTTP 500, not read.
    - Python `regex`: « A fuzzy regex specifies which types of errors are permitted, and, optionally, either the
      minimum and maximum or only the maximum permitted number of each type. » (site-only).
    - The distance: Levenshtein 1965, OpenAlex W7248284536 (a zbMATH record only).
    - The algorithm for approximate regular-expression matching: S9 (record only).
    - No source explains the variant `≈ᵘ`.
- **Hypotheses (step 3).**
  - `↯`:
    - the verbs make the result depend on the order of backtracking, so they are defined only in a backtracking
      semantics, the class `@backtrack` (interpretation);
    - they are pure when the match is their handler (S5, « The scope delimiter of cut arises as a handler »);
    - they only reduce the search;
    - on a flow, commit or cut bound the memory (Wall).
  - `≈`: approximate search within a fixed edit distance k (S8, S9 by title). Whether the result stays within a
    class of finite automata is not established here (hypothesis; S9 unread).
- **Deposit and ascent (steps 4 and 5).**
  - `↯` closed within a match deposits in layer 3 and forces the inferred class `@backtrack` (hypothesis).
  - `↯` used on a flow, to discard history, deposits in layer 2 (ν, productivity).
  - `≈` with a fixed k on a bounded subject deposits in layer 3, with its class to infer (hypothesis). Otherwise
    it goes to layer 2.
  - Ascent on the effects axis: inclusions.
- **Prevalence (step 6).**
  - No postulate conflict.
  - Unmatched: no class is given for `↯` or `≈` (`main:spec/Spec/C1/GlyphTable.lean:250-256`; the classes in
    `main:spec/Spec/C4/LocalScale.lean:59-101`).
  - Parameterising rather than adding: infer their class (VOC-2026-11-05-002) rather than add one.
- **Evidence status (step 7).** For the provenance, lexical evidence only (interpretation); no attestation. For
  the deposits, argued assertions.
- **Outcome (step 8).** **Narrowed.**
  - *`↯`*:
    - The position is **PCRE**: the backtracking-control verbs of the Perl and Raku family, which their designer
      ties to Prolog's cut.
    - SNOBOL4's FAIL, FENCE and ABORT are the earlier string-pattern analogue.
    - *Question: `↯` comes from (a) PCRE's verbs (the position), (b) SNOBOL4, or (c) I don't know?*
  - *`≈`*:
    - The position is **I don't know**: no evidence favours agrep over TRE.
    - *Question: `≈` comes from (a) agrep, (b) TRE, or (c) I don't know, and then the mechanism is cited where
      `≈` is defined: Levenshtein for the distance, Wu and Manber for the search (the position)?*
- **Against #352.** #352 keeps the table unchanged (`#352:spec/Spec/C1/GlyphTable.lean:203-264`, identical to
  main) and sources neither row. There is no disagreement.

---

### F-S5 — a designer-attested link from string rewriting (Post, Markov, Thue) to COMIT, SNOBOL or TRAC

- **Kind:** provenance: an edge from a calculus node (F-X1).
- **Property (step 1).** An edge from a string-rewriting calculus (Thue, Post, Markov) to COMIT, SNOBOL or TRAC
  holds if and only if the designers of the language attest it (F-X1).
- **Candidates (step 2).** The research, done as far as the sources were accessible:
  - **Yngve 1958 (S2), read in full.**
    - None of Markov, Post, Thue, Chomsky, « rewrit », « canonical » or « normal algorithm » occurs, and the
      article has no reference list.
    - The design considerations are stated as: « That the rules be convenient for the linguist » and « That the
      rules be flexible and powerful — that they not only reflect the current linguistic views on what grammar
      rules are, but also that they be easily adaptable to other linguistic views » (p.26).
    - « Some of the linguistic devices and operations that COMIT has been designed to express are: immediate
      constituent structure, discontinuous constituents, coordination, subordination, transformations and
      rearrangements » (p.26).
  - **Griswold 1972 (S1), read in full.**
    - The precursors are SCL (« a precursor of the SNOBOL Languages », p.3) and COMIT, transcribed « COMET »
      (« COMET is also, in some sense, a precursor of SNOBOL and influenced the development of the first SNOBOL
      languages », p.5).
    - His background is « logic automata theory » and « recursive function theory » (p.1).
    - No string-rewriting calculus is named.
  - **Griswold and Hanson 1991 (S4), read in full.**
    - « Comit [11], designed in 1957–58, was the first string-processing language. It was motivated by the need
      for a tool for mechanical language translation. » (p.2).
    - The only mention of Markov: « Panon [2] is based on generalized Markov algorithms » (p.17). Panon is a
      separate language (S17), listed among « Other String-Processing Languages ».
  - **Griswold and Hanson 1980 (S3):** no Markov, Thue or Post.
  - **TRAC:** « The TRAC language is based upon an extension and generalization to character strings of the
    programming concept of the "macro." » (S15 abstract, quoted in
    `#361:declared-filiations-18-33-research-2026-12-31.md:468`; not read again by me).
  - Unread: S14 (closed, 403), and the full text of S18, whose abstract ties Markov's normal algorithms to
    Caracciolo's generalized algorithms for defining languages.
- **Hypotheses (step 3).** Not applicable to a provenance. One interpretation, not an edge: Yngve's words
  (« immediate constituent structure », « transformations ») are those of the linguistics of his time. The article
  states no rewriting lineage.
- **Deposit (working hypothesis).** No attested edge, so no calculus node from string rewriting enters SNOBOL's
  line (F-X1). The backbone row « Formal languages and automata | SNOBOL's patterns, the R-expressions of the
  manuscript; no trace of string rewriting » stands (`#361:README.md:645`).
- **Prevalence (step 6).** Not applicable.
- **Evidence status (step 7).** A negative result on the sources read. It is not conclusive, because S14 is unread.
- **Outcome (step 8).** **Watch.** The research is done as far as the sources were accessible, and no link attested
  by a designer was found.
  - An attested Markov edge exists towards Panon (S4 p.17), outside SNOBOL's line and outside K7PL's inspirations.
  - Next trigger: reading S14 (or its HOPL transcript), S18, S10, or Yngve's *Computer programming with COMIT II*
    (OpenAlex W1500823460).
- **Against #352.** The outcome agrees. #352 anchors filtering in the ρ-calculus (`#352:spec/Spec/C4/LocalScale.lean:28-34`),
  a term-rewriting calculus, not in string rewriting, and claims no SNOBOL edge.

---

## Summary

| ID | Outcome | Option or position | Deciding step | Residual question |
|---|---|---|---|---|
| F-S1, the state | Settled | The Org manuscript (`93468086`) | 2 | — (the KonSept drafts are unread) |
| F-S1, what layer 3 holds | Settled (mechanism) | Both lineages: the string recogniser is a pure array or stack operator; `case` and flows are in layer 2 | 4, confirmed at 6 | The word on the vocation of layer 3 stays the author's; excluding R-expressions from layer 3 would change `spec/` |
| F-S1, the layer of the row | Settled | C3 (C2 added only if F-S2c is answered (b) or (c)) | 4 | — |
| F-S2a, first-class patterns | Settled | Yes: layer 3 for static or graded patterns; SNOBOL4 cited | 4 | — |
| F-S2b, `@backtrack` | Settled | Yes: layer 3 when effect-free and bounded, layer 2 by recourse otherwise; SNOBOL4 cited for the mechanism and its lesson, PCRE for back-references | 4 and 6 | Obligation for the author in `spec/`: a bound on the work for unbounded subjects |
| F-S2c, success and failure | Narrowed | (a) nothing from SNOBOL or Icon: `case` is AWK's, failure is a value, `↯` is F-S4 | 6 | (a) nothing / (b) SNOBOL4 for `↯` only / (c) also Icon's generators in layer 2 |
| F-S2d, the syntax lessons | Settled | Yes, as references; correct the DOI and the venue, quote with pages | 2 | — |
| F-S3, SNOBOL | Settled | SNOBOL4 carries the relation; SNOBOL (1962) is its antecedent, sourced by S10 | 2 | — |
| F-S3, `sed` | Settled | One node, POSIX `sed`; `ed` as its antecedent in place of « ed pour sed » | 2 | — |
| F-S4, `↯` | Narrowed | PCRE (the Perl and Raku verbs) | 2 (lexical evidence only) | (a) PCRE / (b) SNOBOL4 / (c) I don't know |
| F-S4, `≈` | Narrowed | I don't know: cite Levenshtein and Wu and Manber where `≈` is defined | 2 | (a) agrep / (b) TRE / (c) I don't know |
| F-S5 | Watch | No link attested by a designer in the sources read | 2 | Next trigger: Griswold 1978 (S14), Martini 2026 (S18) |

By question: Settled 2 (F-S1, F-S3), Narrowed 2 (F-S2 through part c, F-S4), Watch 1 (F-S5). By part: Settled 8,
Narrowed 3, Watch 1.

What is the author's:

- the word on the vocation of layer 3 (F-S1);
- any change to `spec/` that the obligations point to: the bound on `@backtrack` for unbounded subjects, the
  classes of `↯` and `≈`, and the double use of `match` in main (F-S1, F-S2b, F-S4);
- the narrowed questions.

Nothing here touches #350.

## Sources not checked or not read

- S14, Griswold 1978: closed, and ACM answered 403. The archive.org copy of the HOPL I volume is access-restricted.
- S13, Griswold 1974: listed as open access, but ACM answered 403.
- S18, Martini 2026: abstract only; ACM and the Bologna repository answered 403.
- S16 (Icon, HOPL II), S10 (SNOBOL 1964), S11 (Gimpel 1973), S12 (generators), S8 (Wu and Manber), S9 (Myers and
  Miller) and S17 (Caracciolo 1968): records only, not read.
- The technical reports from the Icon project at Arizona (for example TR 82-20, « The Control of Searching and
  Backtracking in String Pattern Matching »): HTTP 503, and the Wayback Machine connection was reset.
- TRE (laurikari.net): HTTP 500.
- The KonSept drafts v0-0-1 and v0-0-2: not on disk.
- POSIX `sed` and `ed`: not read again; the edge between them rests on the data as it stands.
- S4 and S1 are not in Crossref or OpenAlex. They were checked only by reading the documents at their archive or
  report locations.
