<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Filiations of the names declared without a trace, entries 1 to 17

> **Provenance.** An AI assistant prepared this research on 31 December 2026, at the author's request
> (« Il y a plein de questions pour lesquelles je n'ai pas de réponse et que tu devrais rechercher
> directement »). Every recommendation is a proposal for the author to ratify; nothing here is decided.
> Local working paths were replaced by the branch and commit they denote. The *declared-only list* is the
> 33 languages of [`genealogy-data/language.csv`](genealogy-data/language.csv) whose evidence is
> « déclaration-seule », joined with their rows in `relation_k7pl.csv` and `language_origin.csv`, in
> code-point order of names; it was extracted for this research and is not committed. Helper scripts are
> not committed either; each computed figure states what it was computed from.

Date of the research: 31 December 2026. Read-only on every repository; this file is the only output.

## Scope, copies and conventions

- Entries: 1 to 17 of the declared-only list, in its order: AWK, Alef, Analytica de Lumina, Ballerina,
  CLAIRE de Caseau, Chapel, Curry, Cypher, Dylan, ECL de HPCC Systems, Eiffel, Elixir, Forsp, Fortran, Gambit Scheme,
  Janus concurrent par contraintes, Joy.
- Assumed trait: the `mecanisme` hypothesis of the declared-only list. Five entries have no hypothesis there (Analytica,
  CLAIRE, Cypher, ECL, Janus); for them the hypothesis of the pilot annex record
  ([`genealogy-annex-pilot-2026-12-27.md`](genealogy-annex-pilot-2026-12-27.md), relation table,
  lines 165-233) is used and named as such.
- Copies searched (case-insensitive, name variants and mechanism terms in French and English):
  - **main**: `main` at `4e4a401e` (`spec/`, `wiki/`, `lexicon/`, `theoretical-projects/`, root `*.md`);
  - **#352**: `spec/` of #352 at `ee7cc707`;
  - **#335 wiki**: `wiki/` of #335 at `31e10576`; **#335 tp**: `theoretical-projects/` of #335 at `31e10576`.
  - A supplementary sweep of the branches of #350, #356, #358, #359, #360, #362 and #363, and of
    #361 outside `theoretical-projects/benchmark/`, found no further trace of any of
    the 17 names (only false positives: the French adjective « claire », `awk` in shell scripts, a co-author named Dylan
    in a bibliography).
- Main observation for the method: every name-level trace found is in the **#335 wiki** (`wiki/` of #335 at `31e10576`), which
  the earlier pass (pilot at `915c6d6c` of #352) did not read. AWK and Elixir are therefore not « déclaration-seule »:
  both carry recorded answers of the author.
- K7PL constituents: lemmas and anchors from `constituant.csv` (anchors set at `915c6d6c` of #352). Where I cite a
  line, it is the line I read in main or #352, which can differ from the CSV anchor.
- Source statuses: **VERIFIED** (text read), **RECORD-ONLY** (bibliographic record checked in OpenAlex or a catalogue,
  content not read), **NOT VERIFIED**. A website is used only to locate or read an official manual or specification;
  it is never the reference by itself.
- Labels used in the text: *Fact* (observed in a source or file), *Interpretation* (my reading), *Proposal* (a trait or
  verdict offered to the author for arbitration). No verdict below is an author decision.

---

## 1. AWK

**1. Identity.** *Fact.* AWK, Alfred V. Aho, Peter J. Weinberger, Brian W. Kernighan; written 1977. References:
IEEE Std 1003.1-2024 (The Open Group Base Specifications Issue 8), utility `awk` — VERIFIED (read on
pubs.opengroup.org); Aho, Kernighan, Weinberger, « Awk — a pattern scanning and processing language », *Software:
Practice and Experience* 9(4), 1979, DOI 10.1002/spe.4380090403 — RECORD-ONLY (OpenAlex W1986640084, exact match).

**2. Mechanism.** *Fact (POSIX, read).* « An awk program is composed of pairs of the form: pattern { action } »;
« Input shall be interpreted as a sequence of records »; « The awk utility shall denote the first field in a record
$1, the second $2, and so on »; for each record « the action associated with each pattern that matches the current
record » is executed. The hypothesis (« flux de lignes, champs et motifs comme modèle de traitement de texte en flux »)
is right about AWK but vague about what K7PL takes. *Interpretation.* The trait the author actually took (see traces)
is the dispatch rule: every pattern–action pair whose pattern matches runs on the record, plus the implicit input
source (a pattern placed on a source receives it).

**3. Traces.**
- #335 wiki `questions.md:6781` (Q-LEM-208, « Which clause wins »): AWK quoted from POSIX; option B « Every clause that
  matches runs, as AWK » (`:6788`). Relates to K7PL: yes.
- #335 wiki `questions.md:6797-6802`: **author's answer VOC-2026-11-12-001**: « All of them as AWK but the flow is rooted
  to automatas (eg. 1 flow and 3 patterns to catch with dedicated actions to run on them, the flow is divided and piped
  to 3 sub-automatas ; …) ». This is a recorded filiation of the dispatch rule, by the author.
- #335 wiki `questions.md:7507` (Q-FRM-002) and `:7708`: the same answer recorded again as the basis of `case`.
- #335 wiki `questions.md:7076-7081, 7090` (Q-LEM-218): option A « Implicit, data-flow: a pattern placed on a source
  receives it. As AWK »; author's answer VOC-2026-11-12-008: OPEN.
- #335 wiki `questions.md:7593-7597` (VOC-2026-11-12-016): « Réexplorer TXR Lisp, AWK, Jq, Perl/Raku » for patterns
  (kept open, research asked).
- #335 wiki `questions.md:8049, 8058, 8150`: AWK's `$0` (nothing named) and AWK's pattern as « any valid expression »
  as facts for the observer word and for the logical operators on patterns.
- #335 wiki `research.md:2466, 2531, 2546, 3220-3227`; `decisions.md:946, 975, 997` (« every case that matches runs,
  as AWK »).
- main, #352, #335 tp: no hit (only `awk` in shell scripts outside the searched folders).

**4. K7PL counterpart.** `R-expressions et automates de motifs gradués` (`spec/Spec/C4/LocalScale.lean:30`; main
`:28-33`: « Les R-expressions unifient sous une seule interface, `(match ...)` … »); `Graphe de câblage acyclique et
initialisation topologique` (`C4/SystemScale.lean:247`) for the routing of flows to automata. *Fact.* The « every
matching clause runs » rule itself is not in `spec/` (main or #352): it lives only in the #335 wiki answers.

**5. Verdict.** **CORRECTED**; the filiation is a **counterpart only in the wiki** (#335). Corrected trait (*Proposal*):
« pattern–action pairs where every matching pair runs on each record of an implicitly read input; taken by K7PL as the
rule that every matching `case` runs and the flow is routed to automata (VOC-2026-11-12-001) ». Layer C2 kept. Fields
(`$1`, `$2`) are only a contrast fact, not a taken trait. Sources: POSIX VERIFIED; 1979 article RECORD-ONLY.

---

## 2. Alef

**1. Identity.** *Fact.* Alef, Phil Winterbottom, Bell Labs, Plan 9 (first edition 1992). Reference: Phil Winterbottom,
« Alef Language Reference Manual », *Plan 9 Programmer's Manual*, Volume Two — VERIFIED (the PDF at
plan9.io/sources/extra/old-doc/alef.pdf, text extracted and read; its font encoding had to be decoded; the edition of
that copy is not printed on its first page). OpenAlex has no record (expected for a manual). The User's Guide (same
author) was located but not read.

**2. Mechanism.** *Fact (manual, read).* Introduction: « Alef is a concurrent programming language designed for systems
software … Programs can be written using both shared variable and message passing paradigms … The language does not
provide garbage collection, so programs are expected to manage their own memory. » §4.3.1: « A channel declaration
without a buffer specification produces a synchronous communication channel … The two threads rendezvous … If buffers
are specified then an asynchronous channel is produced. The constant-expression defines the number of buffers to be
allocated. » « If chan-type is a comma-separated list of types the channel supplies a variant protocol. A variant
protocol allows messages to be demultiplexed by type during a receive operation. » `alt`: « provides a fair select
between ready channels »; for variant protocols « Alef requires the match against types to be exhaustive ». `par`
« implements fork/process/join »; `proc` and `task` distinguish processes from cooperatively scheduled tasks. The
manual names no CSP, Hoare or Newsqueak. *Interpretation.* « sessions avant la lettre » is too strong: a variant
protocol is a set of message types demultiplexed by type, with no order of exchanges and no duality, so it is not a
session type.

**3. Traces.** No hit for « Alef » in any copy. Plan 9 / Limbo hits (main and #335 tp
`theoretical-projects/k7os/R8-operating-systems-comparison.md:352-353, 439-453`) concern the K7OS OS comparison
(namespaces, 9P, Inferno), not Alef's channels: no filiation. Indirect lineage traces (CSP, which Alef inherits through
Newsqueak per the data):
- main `spec/Spec/C4/ActorScale.lean:26-28`: « Le calcul de processus communicants de Hoare complète l'intuition côté
  communication, un canal typé dont l'alternance stricte d'émission et de réception fonde la dualité des protocoles du
  chapitre 3 ». Relates CSP typed channels to K7PL: yes.
- #352 `spec/Spec/C4/ActorScale.lean:70-74`: the rewrite reverses this: « En K7PL, le dépôt en boîte et le retrait
  peuvent survenir à des instants distincts. Le rendez-vous ne justifie donc ni la dualité des sessions ni le transport
  par anneaux sans verrou. » Relates: yes, as a contrast.
- main `spec/Spec/C3/TypingRules.lean:1367-1369`: « l'_asynchronie est primitive_ : … le rendez-vous synchrone se dérive
  d'une émission suivie d'une attente » (the reverse of Alef's default).
- #335 wiki `questions.md:7079`: Go channels « of a specified element type » as an option for naming a flow's source
  (Go descends from Alef through Limbo, per the pilot register; Alef is not named).

**4. K7PL counterpart.** `Sessions asynchrones, boîtes aux lettres bornées` (`C3/ValueConstraints.lean:230`; main
`C4/SystemScale.lean:549-550`: « Cette borne mémoire est connue à la compilation : … chaque anneau a une capacité qui
est un grade ») matches Alef's declared buffer count. `Motifs de jonction, réception jointe atomique`
(`C4/SystemScale.lean:449`, coverage checked) is a partial match for the exhaustive `alt` over a variant protocol.
Contrast: K7PL's primitive is asynchrony; Alef's is the rendezvous.

**5. Verdict.** **CORRECTED.** Corrected trait (*Proposal*): « typed channels, synchronous rendezvous by default or
asynchronous with a constant, declared number of buffers; variant protocols demultiplexed by type in an exhaustive,
fair `alt`; no garbage collector ». Counterparts: bounded mailboxes whose capacity is a grade; partial: coverage-checked
joins. Not a session discipline. Source: manual VERIFIED.

---

## 3. Analytica de Lumina

**1. Identity.** *Fact.* Analytica, Max Henrion and colleagues (Carnegie Mellon, then Lumina Decision Systems), late
1980s to 1991; identity decided by the author. Reference: M. Granger Morgan and Max Henrion, *Uncertainty: A Guide to
Dealing with Uncertainty in Quantitative Risk and Policy Analysis*, Cambridge University Press, 1990, chapter 10 —
RECORD-ONLY (OpenAlex W4246039580 for the book, DOI 10.1017/cbo9780511840609; the chapter was not read). The current
product documentation (docs.analytica.com, « Intelligent Arrays ») was read as a manual, not as the reference.

**2. Mechanism.** No hypothesis in the declared-only list. Pilot hypothesis: « tableaux à dimensions nommées et propagation
sur graphe de dépendances pour la couche 3 ». *Fact (docs, read).* « Each index is a separate variable and can be used
as a dimension of many arrays »; « Analytica identifies each dimension by a named index »; expressions « automatically
generalize to work with arrays without you having to bother with subscripts and For loops ». The influence-diagram
part is not on that page; it rests on the book (not read). *Interpretation.* Named dimensions and automatic lifting of
scalar operations are verified; dependency propagation is plausible but NOT VERIFIED here.

**3. Traces.** No hit for « Analytica » or « Lumina » (only the English word « analytical » in main and #335 wiki).
No hit for named dimensions, named indexes or influence diagrams in any copy.

**4. K7PL counterpart.** None for named dimensions. Partial: automatic extension of operations over arrays is the
APL-line behaviour of layer-3 glyphs and trains (`Trains concaténatifs de couche 3, glyphes et alias`,
`C5/SpecialisedNotations.lean:43`); dependency-ordered evaluation resembles `Graphe de câblage acyclique et
initialisation topologique` (`C4/SystemScale.lean:247`), which is about actor templates, not variables of a model.

**5. Verdict.** **NO COUNTERPART FOUND** (for the defining trait, named dimensions). Proposed trait to validate: « arrays
whose dimensions are named indexes, with operations lifted over them, inside an influence diagram evaluated by
dependency ». Sources: book RECORD-ONLY; docs VERIFIED (manual, not a reference).

---

## 4. Ballerina

**1. Identity.** *Fact.* Ballerina, WSO2, 2017; *Ballerina Language Specification*, 2024R1, primary contributors James
Clark, Sanjiva Weerawarana, Sameera Jayasoma and Hasitha Aravinda — VERIFIED (read on ballerina.io; the page shows
« Copyright © 2018-2024 WSO2 » and no day of release; the date 18 July 2024 in the data is NOT VERIFIED). No article in
OpenAlex was sought beyond the specification.

**2. Mechanism.** Hypothesis: « services, transactions et observabilité intégrés au langage pour la résilience
distribuée ». *Fact (spec, read).* Services: « it provides language constructs specifically for consuming and providing
network services »; sequence diagrams: concurrency and network abstractions are « designed so that there is a close
correspondence with sequence diagrams ». Transactions (§7.24): « Ballerina provides language support for distributed
transactions »; static check by « transactional scope »; commit and rollback handlers; retry statement with a
`RetryManager` (§7.23.3, §5.7.6). Isolation: mutable state reachable from an isolated root « is accessed only within
the scope of a lock statement, which ensures that there is no data race ». Worker message passing (§7.8): « Each worker
maintains a separate queue for each peer worker to which it sends messages; thus for each queue a sending worker and a
receiving worker … The length of each queue's array is determined at compile-time … Each slot is written to at most
once and is read from at most once »; « The index of the slot used by each send-action and receive-action is determined
at compile time »; « It is a compile-time error if a send-action or receive-action occurs in a syntactic context …
where it could be executed more than once. » Observability: the word does not occur in the specification text (full
text downloaded and searched). *Interpretation.* « observabilité intégrée au langage » is not supported by the
reference; the strongest language trait is compile-time-matched, single-use message passing between peers.

**3. Traces.** No hit for « Ballerina » in any copy. Concept hits that are not filiations: main and #352
`C4/SystemScale.lean:569` (main) / `:757` (#352), figure `fig:circuit-breaker`, « Diagramme de séquence à trois lignes
de vie »: K7PL uses a sequence diagram as an illustration, not as a design principle.

**4. K7PL counterpart.** `Anneaux SPSC et pipeline réactif sous révocation` (`C4/SystemScale.lean:538`; main `:536-538`:
« un anneau SPSC par couple (émetteur, boîte) … un anneau n'a qu'un producteur, et la boîte n'a qu'un consommateur »)
and `Sessions asynchrones, boîtes aux lettres bornées` (main `C4/SystemScale.lean:549-550`, capacity known at
compilation) match the per-peer, single-writer, single-reader, compile-time-sized queues; `Sessions par implications
linéaires, dualité` (`C3/ValueConstraints.lean:146`) is the nearest K7PL form of statically matched send and receive;
`Abandon, timeout, circuit breaker de session` (`C3/ValueConstraints.lean:212`) and `Annulation contre commit`
(`C4/SystemScale.lean:562`) for retry and commit; `Isolation de faute entre acteurs` (`C4/SystemScale.lean:361`) only
loosely for `isolated`.

**5. Verdict.** **CORRECTED.** Corrected trait (*Proposal*): « worker message passing over one queue per (sender,
receiver) pair, with compile-time slot indices and length, each send and receive used at most once; network services,
distributed transactions with a static transactional scope and a retry manager ». Observability to be dropped from the
trait. Source: specification 2024R1 VERIFIED.

---

## 5. CLAIRE de Caseau

**1. Identity.** *Fact.* CLAIRE, Yves Caseau and François Laburthe (Bouygues e-Lab), 1994; identity decided by the
author, version (CLAIRE 3, CLAIRE 4) still open. Reference: Yves Caseau, François-Xavier Josset, François Laburthe,
« CLAIRE: Combining Sets, Search and Rules to Better Express Algorithms », *Theory and Practice of Logic Programming*
2(6), 2002, DOI 10.1017/S1471068401001363 — VERIFIED (OpenAlex W2327696470; full text read from arXiv cs/0405091).

**2. Mechanism.** No hypothesis in the declared-only list. Pilot hypothesis: « règles de production, ensembles de première
classe et retour arrière par versions pour recherche et rejeu ». *Fact (article, read).* Rules: « A rule in CLAIRE is
obtained by associating a logical condition to an expression. Each time the condition becomes true for some objects,
the expression will be evaluated »; rules are compiled into « demons » (procedural attachment) and triggered by events.
Sets: « Sets are "first-class citizens" with a choice of multiple representations ». Versions: « A version (also called
a world …) is a virtual copy of the state of the objects. The goal is to be able to return to a previously stored state
if a hypothetical branch fails during problem solving »; worlds form a stack, operated by `choice()`, `backtrack()`,
`commit()`; the implementation is « very close to the trailing stack of a constraint logic programming system ».
*Interpretation.* Rules, sets and versioned backtracking are verified; « pour … rejeu » is not: CLAIRE's worlds undo
updates for hypothetical search; they are not a log replayed after a failure.

**3. Traces.** No hit for CLAIRE, Caseau, Laburthe or LAURE (only the French adjective « claire » in main and #335
wiki, and in `C3/GradedSystem.lean:438` main / `:527` #352). Concept: « retour arrière » occurs only for the
`@backtrack` annotation of R-expressions (main `C4/LocalScale.lean:32`, #352 `:40`), which is pattern backtracking, not
versioned state: no filiation.

**4. K7PL counterpart.** Partial: `Saturation déductive semi-naïve` (`C4/SystemScale.lean:302`) and `Point fixe déductif
borné, porteurs finis` (`C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean:44`) for rule-based deduction, although
CLAIRE's rules are event-triggered forward chaining on objects, not a semi-naïve fixpoint. No counterpart for the stack
of worlds; `Journal complet et rejeu déterministe` (`C1/Postulates.lean:163`) and `Acteur virtuel, gel, instantané,
réactivation par rejeu` (`C4/SystemScale.lean:70`) have a different purpose (recovery, not search).

**5. Verdict.** **CORRECTED** (partial counterpart). Corrected trait (*Proposal*): « event-triggered forward-chaining
rules compiled into demons, first-class sets, and a stack of worlds (`choice`, `backtrack`, `commit`) that trails
defeasible updates for search ». Drop « rejeu ». Source: article VERIFIED.

---

## 6. Chapel

**1. Identity.** *Fact.* Chapel, Cray (HPCS programme), Bradford L. Chamberlain, David Callahan, Hans P. Zima and
others; year 2009 in the data (NOT VERIFIED here). Reference: Chamberlain, Callahan, Zima, « Parallel Programmability
and the Chapel Language », *International Journal of High Performance Computing Applications* 21(3), 2007, p. 291-312,
DOI 10.1177/1094342007078442 — RECORD-ONLY (OpenAlex W2090409324, abstract read, article closed). The Chapel language
specification (Chapel Documentation 2.11, chapel-lang.org) — VERIFIED for the chapters quoted.

**2. Mechanism.** Hypothesis: « parallélisme global à espace d'adressage partitionné, domaines et distributions pour
acteurs et tableaux ». *Fact (spec 2.11, read).* « A locale is a Chapel abstraction for a piece of a target architecture
that has processing and storage capabilities »; « The on statement controls on which locale a block of code should be
executed or data should be placed »; a distribution (domain map) « defines how domain indices and array elements are
mapped to locales »; « The forall statement is a concurrent variant of the for statement »; « Modifying promoted
expressions may introduce undesirable race conditions in code ». The pages read do not use the phrase « partitioned
global address space »; PGAS is the data's label (and the 2007 article's, not read). *Interpretation.* Chapel has no
actors; « pour acteurs » is wrong. The pilot itself says Chapel's locales are an implementation property, not a
filiation (pilot, §1).

**3. Traces.** No hit for « Chapel » or « PGAS » in any copy. « locale » hits are the French adjective (« échelle
locale »): no filiation.

**4. K7PL counterpart.** `Modalités graduées, neuf instances` (`C2/AdjunctionsAndEnrichment.lean:113`; main `:150-152`:
the instance « localité » over « le demi-treillis des localisations », « où une valeur réside ») matches locales and
`on`. `Parallélisme en ordre partiel, jonction précoce exclue` (`C4/OperationalSemantics.lean:27`) for `forall`. Contrast:
Chapel leaves races to the programmer; main `C3/GradedSystem.lean:442-444`: « Les _data races_ par aliasing ne sont
donc pas détectées, elles sont rendues inexprimables ».

**5. Verdict.** **CORRECTED.** Corrected trait (*Proposal*): « locales and `on` placing code and data, domains whose
distributions map indices and array elements to locales, and `forall` data parallelism », layer L3 (arrays) and the
locality grade; no actors. Sources: spec 2.11 VERIFIED; 2007 article RECORD-ONLY.

---

## 7. Curry

**1. Identity.** *Fact.* Curry, integrated functional logic language, initial design 1995 (Michael Hanus, Herbert
Kuchen, Juan José Moreno-Navarro). Reference: Michael Hanus (ed.), *Curry: An Integrated Functional Logic Language*,
version 0.9.0, January 13, 2016 — VERIFIED (report read, curry-lang.org PDF). Supporting articles: Hanus, « A unified
computation model for functional and logic programming », POPL 1997, DOI 10.1145/263699.263710 — RECORD-ONLY; Antoy,
Echahed, Hanus, « A needed narrowing strategy », POPL 1994, DOI 10.1145/174675.177899 — RECORD-ONLY (the report cites
the *Journal of the ACM* version).

**2. Mechanism.** Hypothesis: « narrowing et variables libres pour complétion et refus expliqués, voisin du narrowing
du registre ». *Fact (report, read).* Curry amalgamates « "residuation" and "narrowing" »; when a demanded value depends
on a free variable, either « Delay the evaluation of this expression until the corresponding free variable is bound
(this corresponds to the residuation principle …) » or « (non-deterministically) instantiate the free variable to the
different values required by these left-hand sides and apply reduction steps using the different rules (this
corresponds to narrowing principle …) »; « Curry requires that each free variable x must be explicitly declared ».
*Fact (K7PL).* main `spec/Spec/Refs/GlossList.lean:354-357`: narrowing is « Procédure de résolution qui restreint pas à
pas l'ensemble des valeurs qu'une variable peut prendre, jusqu'à décider si une contrainte est satisfiable »; the
completion of a hole is « une synthèse dirigée par les types et les grades, donc une recherche de preuve »
(main `C3/OpenStructuresEffectsAndMetatheory.lean:166-170`). *Interpretation.* The two « narrowings » are homonyms:
Curry's is instantiation of free variables plus rewriting; K7PL's is restriction of value sets during type checking,
with hole completion by synthesis. The neighbourhood is real (search producing candidate bindings or terms), the
identity is not.

**3. Traces.** No hit for Curry the language. Hits on « Curry » are Haskell Curry or currying (main
`C6/WhatTheSolverReturns.lean:304`, #352 `C6/VerificationAndTestStrategies.lean:62`, `references.json` titles): no
filiation. « narrowing » occurs widely in main and #352 (`C3/ValueConstraints.lean:26-29`, `C6/CompilationProcess.lean:120`
main, `C7/CaseStudyIIInteractiveDevelopmentAndLibrary.lean:36`), and in #335 wiki `questions.md:3685`; none names Curry.

**4. K7PL counterpart.** `Types liquides, narrowing contre solveur` (`C3/ValueConstraints.lean:26`) for the narrowing
step; hole completion (main `C3/OpenStructuresEffectsAndMetatheory.lean:166-171`, `C6/WhatTheSolverReturns.lean:246-252`)
and `Certificats à la frontière de paquet, retour du solveur` (`C6/WhatTheSolverReturns.lean:114`, obligation returned
as a typed hole) for « refus expliqués ».

**5. Verdict.** **CORRECTED.** Corrected trait (*Proposal*): « declared free variables instantiated by need (needed
narrowing), with residuation as the alternative that suspends until a variable is bound »; relation to K7PL: parenté
de mécanisme with hole completion as search, not the same procedure as K7PL's glossary « narrowing ». Source: report
VERIFIED.

---

## 8. Cypher

**1. Identity.** *Fact.* Cypher, Neo4j, 2011; spelling corrected by the author. Reference: Nadime Francis et al.,
« Cypher: An Evolving Query Language for Property Graphs », SIGMOD 2018, DOI 10.1145/3183713.3190657 — VERIFIED (OpenAlex
W2799059383; text read from HAL hal-01803524). ISO/IEC 39075:2024 (GQL), by proxy — NOT VERIFIED (paid text not read).

**2. Mechanism.** No hypothesis in the declared-only list. Pilot hypothesis: « motifs de graphe en art ASCII pour requêtes
sur relations ». *Fact (article, read).* « Patterns in Cypher are expressed in a visual form as "ASCII art", such as
(a)-[r]->(b). The MATCH clause in Cypher uses such a pattern and introduces new rows … with bindings of the matched
instances of the pattern »; its patterns « express a restricted form of regular path queries »; variable-length
relationship patterns express reachability. Hypothesis confirmed for Cypher.

**3. Traces.** No hit for Cypher, Cipher, openCypher, GQL or Neo4j; none for property graph, graph pattern or ASCII art.

**4. K7PL counterpart.** Partial. R-expressions (`C4/LocalScale.lean:30`) are patterns over words: #352
`C4/LocalScale.lean:111-126` says the classification assumes « partout que le foncteur est celui des mots », other
functors (trees, transition systems) being future work. Reachability in a graph is the C7 case study (main
`C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean:29`, « l'accessibilité dans un graphe d'appels »), with
`Saturation déductive semi-naïve` and `Point fixe déductif borné, porteurs finis`.

**5. Verdict.** **CORRECTED** (counterpart partial). Corrected trait (*Proposal*): « visual graph patterns in MATCH,
whose variable-length relationships are restricted regular path queries (reachability) »; K7PL covers reachability by
its deductive fixpoint, not graph patterns. Source: article VERIFIED; GQL NOT VERIFIED.

---

## 9. Dylan

**1. Identity.** *Fact.* Dylan, Apple Computer (with Harlequin and Carnegie Mellon implementations), 1992. Reference:
Andrew Shalit, *The Dylan Reference Manual*, Addison-Wesley, 1996, ISBN 0-201-44211-6 — RECORD-ONLY (OpenAlex
W1503831567, with David Moon and Orca Starbuck). The online edition « The Dylan Reference Manual » (opendylan.org,
dated 7 Apr 1998 on the Macros page) — VERIFIED for the pages quoted.

**2. Mechanism.** Hypothesis: « dispatch multiple typé et modules scellés pour optimisation sans perdre l'objet ».
*Fact (DRM, read).* « Dylan is designed to allow efficient, static compilation of features normally associated with
dynamic languages »; « Multi-method dispatch is an example of a Dylan feature »; « When a generic function is called,
the generic function uses the types of the arguments to determine which methods to call »; sealing lets a programmer
declare « that classes or functions will never be used in particular ways, or will never be extended in particular
ways », which « enable a range of compiler optimizations »; sealed classes, sealed generic functions and sealed domains
close extension from outside the defining library. « Dylan macros are always hygienic. » Hypothesis confirmed for
Dylan, with one correction: sealing applies to classes, generic functions and domains at the library boundary, not to
« modules ».

**3. Traces.** No hit for Dylan the language (only a co-author first name in `references.json:5957`). No hit for
multiple dispatch, multimethods or sealing. Concept hit that relates to K7PL as a contrast: main and #352
`spec/Spec/AnnexA/LayerBoundariesAndCompositionDiscipline.lean:44`, `ERR-POL-001`: « Distribution dynamique ou table
virtuelle détectée. Utiliser une résolution `comptime` ou des variantes monomorphes. »; main
`C2/AlgebrasCoalgebrasAndFixedPoints.lean:614`: « sans jamais recourir à une table de dispatch dynamique ».

**4. K7PL counterpart.** `Monomorphisation et budget de spécialisation` (`C6/CompilationProcess.lean:159`) and
`ERR-POL-001` match the static-resolution goal of sealing; `Hygiène des expansions` (`C5/SpecialisedNotations.lean:214`)
matches Dylan's hygienic macros. Run-time multiple dispatch has no counterpart and is refused by `ERR-POL-001`.

**5. Verdict.** **CORRECTED.** Corrected trait (*Proposal*): « sealing of classes, generic functions and domains at the
library boundary so that the compiler can resolve dispatch statically; always-hygienic macros ». Multiple dispatch
itself: contrast (rejected by K7PL). Sources: DRM online VERIFIED; book RECORD-ONLY.

---

## 10. ECL de HPCC Systems

**1. Identity.** *Fact.* ECL (Enterprise Control Language), Seisint then LexisNexis Risk Solutions, HPCC Systems, 2000;
identity decided by the author. Reference: *ECL Language Reference*, HPCC Systems, « 2023 Version 9.4.4-1 », Boca Raton
Documentation Team — VERIFIED (official versioned manual, PDF from cdn.hpccsystems.com, 462 pages, text read). No
reference article found (OpenAlex free-text search: no match).

**2. Mechanism.** No hypothesis in the declared-only list; the pilot's hypothesis hesitated between three identities and
is obsolete. *Fact (manual, read).* « Definitions only define what is to be done, they do not actually execute »; « the
order that Definitions appear in source code does not define their execution order--ECL is a non-procedural language.
When an Action (such as OUTPUT) executes, all the Definitions it needs to use … are compiled and optimized »; « This
concept of "orderless execution" … makes the code appear to execute "all at once." »; « forward references are not
allowed ». *Proposal.* Trait: separation of pure, orderless definitions from actions that demand them, with the
compiler free to schedule and parallelise the dependency graph on the cluster (Thor, Roxie).

**3. Traces.** No hit for ECL, HPCC, Embeddable Common Lisp or ECLiPSe. Concept hits on « flot de données » (main
`C4/SystemScale.lean:269`, #352 `:268`; main `C2/AlgebrasCoalgebrasAndFixedPoints.lean:274`) are about feedback loops
excluded by acyclicity: no filiation.

**4. K7PL counterpart.** Partial: `Parallélisme en ordre partiel, jonction précoce exclue`
(`C4/OperationalSemantics.lean:27`); `Pipeline de compilation en ordres de vérification` (`C6/CompilationProcess.lean:26`);
`Valeurs et calculs séparés, CBPV gradué` (`C1/GerminalAxiomatics.lean:558`) as an analogy for definitions versus
actions (*Interpretation*, not an equivalence).

**5. Verdict.** **CORRECTED** (new hypothesis, partial counterpart). Corrected trait (*Proposal*): « declarative
definitions evaluated on demand by actions, with no execution order implied by the text, scheduled and parallelised by
the compiler over the dependency graph », layer C3 with the C2 actions. Source: manual VERIFIED.

---

## 11. Eiffel

**1. Identity.** *Fact.* Eiffel, Bertrand Meyer, 1986. References: ISO/IEC 25436:2006 — NOT VERIFIED (paid); its
technical content is identical to ECMA-367, 2nd edition, June 2006, *Eiffel: Analysis, Design and Programming
Language* — VERIFIED (read, ecma-international.org); Meyer, « Eiffel: A language and environment for software
engineering », *Journal of Systems and Software*, 1988, DOI 10.1016/0164-1212(88)90022-2 — RECORD-ONLY; SCOOP:
Nienaltowski, Arslan, Meyer, « Concurrent object-oriented programming on .NET », *IEE Proceedings - Software* 150(5),
2003, DOI 10.1049/ip-sen:20030992 — RECORD-ONLY.

**2. Mechanism.** Hypothesis: « contrats vérifiables et préconditions pour grades et effets, sans dispositif séparé ».
*Fact (ECMA-367, read).* « The precondition binds the callers; the postcondition binds the routine »; « The underlying
theory of Design by Contract, the centerpiece of the Eiffel method »; « It is also possible to evaluate assertions at
run time … The implementation provides several levels of assertion monitoring »; a redefinition « must satisfy a
weaker or equal precondition and ensure a stronger or equal » postcondition. *Interpretation.* Contracts are in the
class text (no separate device), as the hypothesis says; but they are checked by optional run-time monitoring, whereas
K7PL discharges refinements statically.

**3. Traces.** No hit for Eiffel, Meyer's DbC or SCOOP in any copy. Concept hits that relate to K7PL but not to
Eiffel: main `C5/UniversalSExpressions.lean:174` (« marques de contrat `?` et `!` se placent devant le nom »), main
`C5/InPractice.lean:54` (« Le préfixe `?` engage le contrat du chapitre 3 … cette fonction ne peut ni déclencher d'effet
ni paniquer »), main `C1/GerminalAxiomatics.lean:55-57` (layer-1 interface contracts for the foreign boundary).

**4. K7PL counterpart.** `Raffinements de valeur {x : T | p} par solveur` (`C3/ValueConstraints.lean:78`) for
preconditions as statically discharged predicates; `Certificats à la frontière de paquet, retour du solveur`
(`C6/WhatTheSolverReturns.lean:114`); the `?` and `!` contract marks for effect contracts (in the text, no constituent
of their own).

**5. Verdict.** **CORRECTED.** Corrected trait (*Proposal*): « preconditions, postconditions and invariants written in
the class text, inherited under the weaker-precondition, stronger-postcondition rule, monitored at run time »;
relation: parenté de mécanisme with K7PL refinements and contract marks, which K7PL checks statically. Sources: ECMA-367
VERIFIED; ISO NOT VERIFIED; articles RECORD-ONLY.

---

## 12. Elixir

**1. Identity.** *Fact.* Elixir, José Valim (Plataformatec), 2011, compiled to the BEAM. Reference: official
documentation v1.18.0 — VERIFIED (elixir.hexdocs.pm/1.18.0, pages « Pattern matching », « Macros », « Supervisor »). No
reference article found in OpenAlex.

**2. Mechanism.** Hypothesis: « macros et outillage sur acteurs BEAM, supervision héritée d'OTP ». *Fact (docs v1.18.0,
read).* « Macros are hygienic: by default, variables defined inside a macro are not going to affect the user code »;
« A supervisor is a process which supervises other processes »; strategies `:one_for_one`, `:one_for_all`,
`:rest_for_one`; `max_restarts` « Defaults to `3` », `max_seconds` « Defaults to `5` »; pin operator: « Use the pin
operator ^ when you want to pattern match against a variable's existing value ». The hypothesis holds for Elixir, but
the traces show the author took another trait.

**3. Traces.**
- #335 wiki `questions.md:6583, 6587` (Q-LEM-202, « Matching a value already known »): the pin operator quoted from the
  docs; option A « A mark compares with the value held, as Elixir's `^` ».
- #335 wiki `questions.md:6596-6600`: **author's answer VOC-2026-11-06-001**, choice A: « Je pense que le symbole `^`
  n'est pas pertinent mais que l'approche d'elixir est intéressante. Il manque par contre de pouvoir faire des motifs à
  trous (comme like avec des wildcards en SQL) ». Recorded filiation: yes.
- #335 wiki `questions.md:7551, 7568` (Q-FRM-003): the same comment, used to design patterns with typed holes.
- #335 wiki `questions.md:6939, 6944, 6950` (Q-LEM-214): Elixir's `with` as option B; author's answer VOC-2026-11-12-004:
  OPEN.
- #335 wiki `questions.md:7106`, `research.md:2507-2510, 2545, 2650, 2656, 2663`: `IO.stream/2`, lazy streams and
  enumerables as ways to simulate a flow (facts in dossiers, no decision).
- main, #352, #335 tp: no hit.

**4. K7PL counterpart.** `R-expressions et automates de motifs gradués` (`C4/LocalScale.lean:30`) for patterns (the
comparison with a held value is not in `spec/`); `Supervision, redémarrage, reprise bornée` (`C4/SystemScale.lean:237`;
main `:235-238`, « battements de cœur et politiques de redémarrage ») for supervisors with bounded restarts;
`Hygiène des expansions` (`C5/SpecialisedNotations.lean:214`) for macros.

**5. Verdict.** **CORRECTED**; the traced filiation is a **counterpart only in the wiki** (#335). Corrected trait
(*Proposal*): « matching against a value already held inside a pattern (the pin operator's approach, without `^`),
recorded VOC-2026-11-06-001 »; the hypothesis's macros and OTP supervision stay as unrecorded candidate traits
(supervision has a spec counterpart). Source: docs v1.18.0 VERIFIED.

---

## 13. Forsp

**1. Identity.** *Fact.* Forsp, by the author of the xorvoid site (the data names Anthony Bonkoski; the page itself does
not state the author's name or a date). Reference: « Forsp: A Forth+Lisp Hybrid Lambda Calculus Language », author's
post — VERIFIED (xorvoid.com/forsp.html read); year 2024 from the data, NOT VERIFIED. No standard or article.

**2. Mechanism.** Hypothesis: « jonction exacte pile, fermetures lexicales et CBPV, régime déjà retenu par K7PL selon le
registre ». *Fact (post, read).* « An S-Expression syntax like Lisp »; « Lexically-scoped closures like Lisp (Scheme) »;
« A value/operand stack like Forth »; « Forsp is neither, it is Call-By-Push-Value (CBPV) »; « thunks are closures »;
`$foo`: « A value will be popped from the stack and bound to "foo" in the environment »; `^foo`: the name « will be
resolved in current environment and pushed to the stack »; `quote` « is the only form that requires special handling by
the evaluator »; « Forsp is inspired by Paul Levy's » CBPV work. *Interpretation.* « jonction exacte pile » is not a
term of the source; the precise trait is CBPV realised on a Forth operand stack.

**3. Traces.** No hit for Forsp or xorvoid. CBPV hits relate to K7PL but not to Forsp: main
`spec/Spec/C1/GerminalAxiomatics.lean:557` (« K7PL retient l'appel par poussée de valeur »), #352
`C1/GerminalAxiomatics.lean:733` (« L'appel par poussée de valeur distingue valeurs et calculs », citing
`levyCallByPushValue1999`), main `wiki/primitives.md:117-156` (CBPV vocabulary). Layer 3 on the stack: main
`wiki/questions.md:3325` (VOC-2026-10-28-020, « la couche 3 s'execute dans la stack, toujours, point »).

**4. K7PL counterpart.** `Valeurs et calculs séparés, CBPV gradué` (`C1/GerminalAxiomatics.lean:558`). K7PL takes CBPV
from Levy directly (Levy, « Call-by-Push-Value: A Subsuming Paradigm », TLCA 1999, DOI 10.1007/3-540-48959-2_17 —
RECORD-ONLY); Forsp is a convergent example, not the source.

**5. Verdict.** **CONFIRMED** (with a precision). Precise trait (*Proposal*): « call-by-push-value on an operand stack:
`$x` pops and binds, `^x` pushes from the environment, thunks are closures, `quote` the only special form ». Source:
post VERIFIED (author's post, below the citation rule's threshold).

---

## 14. Fortran

**1. Identity.** *Fact.* Fortran, John Backus and the IBM team, first compiler delivered 1957. References: ISO/IEC
1539-1:2023 — NOT VERIFIED (paid); its working draft J3/23-007r1 (« Draft Fortran 2023 », 13 June 2023, INCITS/Fortran
and ISO/IEC JTC1/SC22/WG5) — VERIFIED (read, j3-fortran.org); Backus et al., « The FORTRAN automatic coding system »,
Western Joint Computer Conference 1957, DOI 10.1145/1455567.1455599 — RECORD-ONLY.

**2. Mechanism.** Hypothesis: « tableaux denses, aliasing restreint et parallélisme de données pour la couche 3 et le
natif ». *Fact (draft, read).* §15.5.2.14 « Restrictions on entities associated with dummy arguments »: « Action that
affects the value of the entity or any subobject of it shall be taken only through the dummy argument unless » it has
the POINTER or TARGET attribute (or a coarray case); §11.1.7.5, constraint C1143: « A reference to an impure procedure
shall not appear within a DO CONCURRENT construct »; coarrays: « A coarray is a component …, or variable …, that has
nonzero corank ». *Interpretation.* The three parts of the hypothesis are present. Fortran's no-alias rule is a
requirement on conforming programs that compilers exploit, not a checked discipline.

**3. Traces.** No hit for Fortran or coarray. Concept hit that relates to K7PL, not to Fortran: main
`C3/GradedSystem.lean:442-444` (#352 `:532`): « Les _data races_ par aliasing ne sont donc pas détectées, elles sont
rendues inexprimables ».

**4. K7PL counterpart.** `Capacités, révocation, génération` (`C3/GradedSystem.lean:409`, linear `WriteCap`) and
`Sûreté spatiale sans GC ni RC, par couche` (`C4/MemoryModels.lean:41`) for exclusive access; `Dépendance pragmatique,
tailles et indices effacés` (`C3/ValueConstraints.lean:34`) and `Génération native MLIR puis LLVM`
(`C6/WhatTheSolverReturns.lean:402`, « les tableaux de couche 3 vers `memref.alloc` ») for dense arrays and native code;
`Parallélisme en ordre partiel, jonction précoce exclue` (`C4/OperationalSemantics.lean:27`) for data parallelism.

**5. Verdict.** **CONFIRMED** (difference noted: K7PL enforces by grades what Fortran states as a program
requirement). Trait kept, sharpened (*Proposal*): « exclusive access through dummy arguments, pure procedures in
DO CONCURRENT, dense arrays and coarrays ». Sources: draft VERIFIED; ISO NOT VERIFIED; 1957 paper RECORD-ONLY.

---

## 15. Gambit Scheme

**1. Identity.** *Fact.* Gambit, Marc Feeley (Université de Montréal), 1988. Reference: *Gambit* manual, release v4.9.8
— VERIFIED (gambitscheme.org/latest/manual read; the page shows no date, so « 9 août 2026 » in the data is NOT VERIFIED).
Article: Feeley and Miller, « A parallel virtual machine for efficient Scheme compilation », LFP 1990,
DOI 10.1145/91556.91606 — RECORD-ONLY. Termite (Erlang-style processes on Gambit): « Concurrency oriented programming in
Termite Scheme », Erlang Workshop 2006, DOI 10.1145/1159789.1159795 — RECORD-ONLY.

**2. Mechanism.** Hypothesis: « compilation Scheme vers natif et continuations pour acteurs et effets ». *Fact (manual,
read).* « The Gambit Scheme compiler translates Scheme code to another target language, currently C or JavaScript »;
`call/cc` and `continuation-capture` give « first-class continuations »; continuations can be serialized
(« Serialization of continuations can be achieved dependably by taking advantage of string-ports »); threads are
« managed entirely by Gambit's runtime »; « Gambit's runtime does not currently take advantage of multiprocessors (i.e.
at most one thread is running) »; « Each thread has a mailbox which is used for inter-thread communication ».
*Interpretation.* Native compilation (through C) and continuations are verified; but K7PL excludes multi-shot
continuations, so the continuations part is a contrast, not a taken trait. *Fact relevant to A-T6:* the v4.9.8 manual
states that the runtime does not use multiprocessors; SMP options were not found on the pages read.

**3. Traces.** No hit for Gambit. Indirect: main `spec/Spec/C5.lean:80` (#352 `:78`): layer 2's parenthesised syntax
« s'inspire plus particulièrement de Lisps applicatifs modernes (TXR Lisp …, Gerbil …, LFE …) »; Gerbil runs on Gambit
(its reference, cons.io, lists « Gambit Builtins » and « Gambit Runtime Options »; no explicit sentence found). Relates
to K7PL: yes for Gerbil's syntax, not for Gambit's mechanisms. Contrast: main `C1/GerminalAxiomatics.lean:290-296`:
« Les continuations _multiples_ sont exclues … une continuation invoquée plus d'une fois brise des lois fondamentales du
raisonnement ».

**4. K7PL counterpart.** `Génération native MLIR puis LLVM` (`C6/WhatTheSolverReturns.lean:402`), K7PL through MLIR and
LLVM rather than C; `Reprise comptée, continuations multiples exclues` (`C1/GerminalAxiomatics.lean:292`) as contrast;
`Acteur virtuel, gel, instantané, réactivation par rejeu` (`C4/SystemScale.lean:70`) for serializable thread
continuations (*Interpretation*).

**5. Verdict.** **CORRECTED.** Corrected trait (*Proposal*): « Scheme compiled to C (or JavaScript), lightweight runtime
threads each with a mailbox, serializable continuations »; first-class re-entrant continuations to be recorded as a
contrast. Source: manual VERIFIED.

---

## 16. Janus concurrent par contraintes

**1. Identity.** *Fact.* Janus, Vijay A. Saraswat, Kenneth M. Kahn, Jacob Levy (Xerox PARC), 1989-1990; identity
decided by the author (the concurrent constraint language, not the reversible Janus of Lutz and Derby). References:
Saraswat, Kahn, Levy, « Janus: A step towards distributed constraint programming », North American Conference on Logic
Programming 1990, p. 431-446 — RECORD-ONLY (OpenAlex W1583167984, no DOI); Kahn and Saraswat, « Actors as a special
case of concurrent constraint (logic) programming », OOPSLA/ECOOP 1990 workshop, DOI 10.1145/97945.97955 — VERIFIED
(OpenAlex W2058837981; scanned text read).

**2. Mechanism.** No hypothesis in the declared-only list. The pilot's hypothesis (« réversibilité et inversion locale pour
rejeu, journal et exécution durable ») describes the reversible Janus, not the identity decided. *Fact (Kahn and
Saraswat, read).* « A major characteristic of dc languages is the compile-time guarantee that the store of constraints
cannot become inconsistent at run-time … (such as the language Janus), no unification is necessary at run-time »;
« the term !X (called the teller for X) is used to indicate the right to tell constraints involving X. Legal Lucy (and
Janus) clauses must satisfy certain syntactic restrictions designed to ensure that a behavior cannot use a !X term to
"read" … the contents of X »; « In Lucy for any given variable there are only two references - one the asker and the
other the teller … Variables denote point-to-point communication channels »; « Many-to-1 communication is accomplished
using bags of askers »; Janus « is a superset of Lucy »; « Only for unreferenced cycles of Janus agents is a garbage
collector needed ». The exact « two occurrences » rule for full Janus is in the NACLP paper, not read.

**3. Traces.** No hit for Janus, Saraswat, ask/tell, asker/teller or concurrent constraint in any copy.

**4. K7PL counterpart.** `Capacités, révocation, génération` (`C3/GradedSystem.lean:409`; main `:404-406`: « Une
$`\mathsf{WriteCap}(T)` porte un grade linéaire strict … sa duplication est exclue ») for the teller as a write right
distinct from the read right; `Sessions par implications linéaires, dualité` (`C3/ValueConstraints.lean:146`) for
point-to-point channels with two dual ends; `Acteur coalgèbre, état privé, comportement observable`
(`C4/ActorScale.lean:39`) for actors as a subset (*Interpretation*).

**5. Verdict.** **CORRECTED** (identity and trait). Corrected trait (*Proposal*): « each logical variable split into an
ask right and a tell right, a point-to-point channel, with syntactic restrictions that guarantee at compile time that
the store never becomes inconsistent; actors as a subset (Lucy) », layers C1 and C2 (capabilities, sessions). The
reversibility hypothesis is to be withdrawn from the upstream registers, as the pilot already notes (its line 1046).
Sources: Kahn and Saraswat VERIFIED; NACLP paper RECORD-ONLY.

---

## 17. Joy

**1. Identity.** *Fact.* Joy, Manfred von Thun (La Trobe University), 2001. Reference: Manfred von Thun, « Joy: Forth's
Functional Cousin », 17th EuroForth Conference — VERIFIED (text read on a mirror, hypercubed.github.io/joy; the mirror
gives the conference as 23-26 November 2001, Schloss Dagstuhl, presented by Reuben Thomas on the author's behalf).
The date « 9 octobre 2001 » in the data matches only a secondary source (Wikipedia) and is probably the date of the
text; not confirmed in the proceedings. No DOI; OpenAlex: no match.

**2. Mechanism.** Hypothesis: « composition pure et quotations pour le tacite de couche 3, sans variables ». *Fact
(paper, read).* « there are no named formal parameters, no substitution of actual for formal parameters »; « Joy
eliminates abstraction and application and replaces them by program quotation and function composition »; « The
concatenation of two programs denotes the composition of the functions denoted by the two programs »; « A _quotation_
can be treated as passive data structure just like a list »; combinators `i`, `dip`, `map`, `filter`, `fold`.
Hypothesis confirmed for Joy.

**3. Traces.** No hit for Joy or von Thun. Lineage traces that relate to K7PL (Factor descends from Joy per the pilot
register, line 285):
- main `spec/Spec/C4/LocalScale.lean:175-176` (#352 `:191`): « c'est l'écriture tacite et concaténative de la couche
  3, héritée de la tradition Forth/Factor ».
- main `spec/Spec/C5/SpecialisedNotations.lean:46-48`: « Le train est lui-même l'écriture concaténative de la couche 3 :
  à arité fixe, il s'exécute de droite à gauche sur la pile ».
- main `wiki/questions.md:3325` (VOC-2026-10-28-020): « la couche 3 s'execute dans la stack, toujours, point ».
- Quotation: main `wiki/questions.md:2566-2570` (VOC-2026-10-27-083): `'` is Lisp's quote (a layer-2 reading form), not
  a layer-3 quotation.

**4. K7PL counterpart.** `Trains concaténatifs de couche 3, glyphes et alias` (`C5/SpecialisedNotations.lean:43`).
No counterpart for quotations as layer-3 values.

**5. Verdict.** **CONFIRMED** for composition without variables (through the Forth/Factor tradition named in the
spec), with quotations not taken. Trait kept (*Proposal*): « concatenation as composition, with no named parameters »;
quotations to be removed from the trait. Source: paper VERIFIED (mirror).

---

## Summary table

| Name | Assumed trait (source) | Verdict | Corrected trait (proposal) | K7PL constituent | Best trace | Reference source |
|---|---|---|---|---|---|---|
| AWK | flux de lignes, champs et motifs (declared-only list) | CORRECTED; counterpart only in the wiki | every matching pattern–action pair runs on each record of an implicit input; taken as « every matching `case` runs, flow routed to automata » | R-expressions et automates de motifs gradués; Graphe de câblage acyclique | #335 wiki `questions.md:6797-6802`, author's answer VOC-2026-11-12-001 « All of them as AWK » | IEEE Std 1003.1-2024, `awk` (VERIFIED); Aho, Kernighan, Weinberger 1979, DOI 10.1002/spe.4380090403 (RECORD-ONLY) |
| Alef | canaux typés, sessions avant la lettre (declared-only list) | CORRECTED | typed channels, rendezvous by default or a declared constant buffer count; variant protocols in an exhaustive fair `alt`; no GC; not sessions | Sessions asynchrones, boîtes aux lettres bornées; partial: Motifs de jonction | none by name; CSP lineage: main `C4/ActorScale.lean:26-28`, reversed in #352 `C4/ActorScale.lean:70-74` | Winterbottom, Alef Language Reference Manual, Plan 9 Programmer's Manual vol. 2 (VERIFIED) |
| Analytica de Lumina | tableaux à dimensions nommées et graphe de dépendances (pilot) | NO COUNTERPART FOUND | arrays with named indexes as dimensions, operations lifted over them, in an influence diagram | none (partial: Trains concaténatifs de couche 3) | none | Morgan and Henrion 1990, ch. 10, DOI 10.1017/cbo9780511840609 (RECORD-ONLY) |
| Ballerina | services, transactions et observabilité (declared-only list) | CORRECTED | per-peer single-use message slots matched at compile time; services; distributed transactions with static scope and retry; observability not in the language | Anneaux SPSC; Sessions asynchrones, boîtes bornées; Sessions, dualité; Abandon, timeout | none | Ballerina Language Specification 2024R1 (VERIFIED) |
| CLAIRE de Caseau | règles, ensembles, retour arrière par versions pour recherche et rejeu (pilot) | CORRECTED (partial) | event-triggered forward-chaining rules compiled to demons; first-class sets; stack of worlds for search; no replay | partial: Saturation déductive semi-naïve; none for worlds | none | Caseau, Josset, Laburthe 2002, TPLP, DOI 10.1017/S1471068401001363 (VERIFIED) |
| Chapel | PGAS, domaines et distributions pour acteurs et tableaux (declared-only list) | CORRECTED | locales and `on`, domains with distributions to locales, `forall`; no actors | Modalités graduées (instance localité); Parallélisme en ordre partiel | none | Chamberlain, Callahan, Zima 2007, DOI 10.1177/1094342007078442 (RECORD-ONLY); spec 2.11 (VERIFIED) |
| Curry | narrowing et variables libres, voisin du narrowing du registre (declared-only list) | CORRECTED | declared free variables instantiated by need (needed narrowing), with residuation; homonym of K7PL's narrowing | Types liquides, narrowing contre solveur; hole completion | none (« Curry » hits are Haskell Curry) | Hanus (ed.), Curry Report v0.9.0, 2016 (VERIFIED) |
| Cypher | motifs de graphe en art ASCII (pilot) | CORRECTED (partial) | visual MATCH patterns; variable-length paths as restricted regular path queries | Point fixe déductif borné; Saturation déductive (reachability); R-expressions over words only | none | Francis et al., SIGMOD 2018, DOI 10.1145/3183713.3190657 (VERIFIED) |
| Dylan | dispatch multiple typé et modules scellés (declared-only list) | CORRECTED | sealing of classes, generic functions and domains for static resolution; hygienic macros; run-time multiple dispatch is a contrast | Monomorphisation et budget de spécialisation; Hygiène des expansions | contrast: main and #352 `AnnexA/LayerBoundariesAndCompositionDiscipline.lean:44` (`ERR-POL-001`) | Shalit 1996, *The Dylan Reference Manual* (RECORD-ONLY); DRM online (VERIFIED) |
| ECL de HPCC Systems | identity-dependent, obsolete (pilot) | CORRECTED (new hypothesis, partial) | declarative definitions evaluated on demand by actions, orderless, scheduled and parallelised by the compiler | partial: Parallélisme en ordre partiel; Pipeline de compilation | none | ECL Language Reference, HPCC Systems, 9.4.4-1, 2023 (VERIFIED) |
| Eiffel | contrats et préconditions, sans dispositif séparé (declared-only list) | CORRECTED | pre/postconditions and invariants in the class text, inheritance rule, run-time monitoring; K7PL checks statically | Raffinements de valeur par solveur; Certificats à la frontière de paquet | none | ECMA-367 2nd ed. 2006 (VERIFIED), = ISO/IEC 25436:2006 (NOT VERIFIED) |
| Elixir | macros et acteurs BEAM, supervision OTP (declared-only list) | CORRECTED; counterpart only in the wiki | matching against a held value inside a pattern (pin's approach, without `^`); supervision and macros as candidates | R-expressions et automates de motifs; Supervision, redémarrage, reprise bornée | #335 wiki `questions.md:6596-6600`, author's answer VOC-2026-11-06-001 « l'approche d'elixir est intéressante » | Elixir documentation v1.18.0 (VERIFIED) |
| Forsp | pile, fermetures lexicales et CBPV (declared-only list) | CONFIRMED | CBPV on an operand stack: `$x` pops and binds, `^x` pushes, thunks are closures | Valeurs et calculs séparés, CBPV gradué | none by name; CBPV: main `C1/GerminalAxiomatics.lean:557` | Forsp author's post, xorvoid.com (VERIFIED, below citation threshold) |
| Fortran | tableaux denses, aliasing restreint, parallélisme de données (declared-only list) | CONFIRMED | exclusive access through dummy arguments, pure procedures in DO CONCURRENT, dense arrays, coarrays | Capacités, révocation, génération; Sûreté spatiale; Dépendance pragmatique; Génération native | none by name; concept: main `C3/GradedSystem.lean:442-444` | ISO/IEC 1539-1:2023 (NOT VERIFIED); J3/23-007r1 draft (VERIFIED) |
| Gambit Scheme | compilation vers natif et continuations (declared-only list) | CORRECTED | Scheme to C or JavaScript, runtime threads with mailboxes, serializable continuations; re-entrant continuations as contrast | Génération native MLIR puis LLVM; contrast: Reprise comptée, continuations multiples exclues | indirect: main `spec/Spec/C5.lean:80` (Gerbil, hosted on Gambit) | Gambit manual v4.9.8 (VERIFIED); Feeley and Miller, LFP 1990, DOI 10.1145/91556.91606 (RECORD-ONLY) |
| Janus concurrent par contraintes | réversibilité pour rejeu (pilot, wrong Janus) | CORRECTED | ask and tell rights per variable, point-to-point channels, compile-time consistency of the store; actors as a subset | Capacités (WriteCap linéaire); Sessions, dualité; Acteur coalgèbre | none | Kahn and Saraswat 1990, DOI 10.1145/97945.97955 (VERIFIED); Saraswat, Kahn, Levy, NACLP 1990 (RECORD-ONLY) |
| Joy | composition pure et quotations, sans variables (declared-only list) | CONFIRMED (quotations not taken) | concatenation as composition, no named parameters | Trains concaténatifs de couche 3, glyphes et alias | lineage: main `C4/LocalScale.lean:175-176` (« tradition Forth/Factor ») | von Thun, « Joy: Forth's Functional Cousin », EuroForth 2001 (VERIFIED, mirror) |

## Remaining human actions

- HUMAN ACTION REQUIRED (A-G18): validate or reject each proposed trait above, name by name; for AWK and Elixir,
  confirm that the #335 wiki answers (VOC-2026-11-12-001, VOC-2026-11-06-001) are the filiation to record.
- HUMAN ACTION REQUIRED: for Janus, withdraw the reversibility hypothesis from the upstream registers.
- To verify: the Joy date (9 October 2001 or the conference of 23-26 November 2001), the Ballerina date (18 July 2024),
  the Gambit manual date, the Forsp author and year, the Chapel year (2009).
- Not read (paid or closed): ISO/IEC 25436, ISO/IEC 1539-1:2023, ISO/IEC 39075, the Chapel 2007 article, the Janus
  NACLP paper, Morgan and Henrion chapter 10.
