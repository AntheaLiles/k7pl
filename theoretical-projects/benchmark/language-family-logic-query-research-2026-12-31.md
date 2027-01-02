<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Genealogy of the logic, constraint and query languages studied by K7PL

> **Provenance.** An AI assistant prepared this research on 31 December 2026, at the author's request
> (« il faut approfondir à tous les autres langages » ; « il est tout a fait possible de tracer la
> généalogie ne serait-ce qu'au regard de la fondation des calculi »). Every recommendation is a proposal for the author to ratify; nothing here is decided.
> Local working paths were replaced by the branch and commit they denote. The *declared-only list* is the
> 33 languages of [`genealogy-data/language.csv`](genealogy-data/language.csv) whose evidence is
> « déclaration-seule », joined with their rows in `relation_k7pl.csv` and `language_origin.csv`, in
> code-point order of names; it was extracted for this research and is not committed. Helper scripts are
> not committed either; each computed figure states what it was computed from.

Research report, 31 December 2026. Read-only. Nothing in any worktree, branch or dataset was changed.
Provenance: the shared brief of the six family reports (not committed); main `4e4a401e` (early commits included),
#335 `31e10576`, #361 `94ecb7ee`, #356 `cb8315fd`, #352 `ee7cc707` (and `36e0db34`); the notes archive and the
text extracted from the printed conversations.

## 0. Scope and conventions

- **Family.** Logic, rule, constraint and query languages: Prolog, Datalog and its engines (Soufflé, bddbddb,
  Doop), Curry and narrowing, Oz/Mozart (constraint side only), Janus, AKL, Parlog, FGHC, concurrent logic
  programming, constraint logic programming, CLAIRE, LAURE, OPS5, SQL/SEQUEL, SPARQL, RDQL, SquishQL, Cypher,
  XPath, ECL (HPCC Systems), Analytica and influence diagrams. Added because the materials name them: Datafun,
  CHR, Mercury, linear logic programming (Lolli line), Prolog III/IV, XQuery, Formulog, Flix, fuzzy logic.
  Oz's concurrency, Erlang and actors belong to another report and appear only as cross-references.
- **States read.** `spec/` at main `4e4a401e` and at #352 `ee7cc707`; #356 reads #352 at `36e0db34`
  (`cb8315fd:theoretical-projects/theory-sources.md:14-16`). I checked that the five narrowing places #356
  cites have the same line numbers at `36e0db34` and `ee7cc707`. Wikis: main and #335. Early folder:
  `93468086` (Aug–Sept 2026; the Org manuscript then numbered the layers and phases differently, e.g.
  « Phase 5 » for today's Phase 7 at `93468086:archives/manuscrit-org/chapitres/c3-types.org:186`).
  Conversations EdA (27 July–2 August 2026), Spec. Data: `genealogy-data/` of #361. On #335 the layers were
  re-read on 2026-11-12: « Layer 2 is a classic Lisp or Scheme on the heap, where one computes, orchestrates and
  reacts. Layer 3 is passive and pure » (`31e10576:wiki/questions.md:7893`, confirmed VOC-2026-11-12-019 to -021).
- **Extends, does not redo.** Identity and mechanism verdicts for Analytica, CLAIRE, Curry, Cypher, ECL, Janus,
  Prolog, SPARQL and Soufflé are in #361 (`declared-filiations-1-17-…`, `declared-filiations-18-33-…`,
  `identities-keys-families-…`, history and conversation reports). I cite them and add only what they lack.
- **Source statuses.** VERIFIED (text or header read by me, or in a #361 report, which I say), RECORD-ONLY
  (OpenAlex record or catalogue checked, content not read), NOT VERIFIED, NOT FOUND. Zotero holdings in
  `arcs.json` are holdings, not readings.
- **Not read.** Paywalled standards (ISO/IEC 13211-1, 9075, 39075); the full text of most primary papers below
  (records only); the 1471-page Datalog corpus the author composed in August (not in the repository). My
  OpenAlex budget ran out after the last check; three references stayed NOT FOUND (Fay 1979, Cleary 1987,
  Howard and Matheson's 1984 printing).
- **Labels.** *Fact*, *Interpretation*, *Proposal*. Relation kinds: designer-attested influence; implementation
  lineage; dialect or standard; kinship claimed by a later analyst; homonymy.

## 1. Calculus anchor

### 1.1 Anchor nodes and first edges

| Node | Primary source (status) | First languages it founds |
|---|---|---|
| L1 Resolution and first-order unification | Robinson, « A Machine-Oriented Logic Based on the Resolution Principle », *JACM* 1965, DOI 10.1145/321250.321253 (RECORD-ONLY) | Prolog; unification also feeds Hindley–Milner/Damas–Milner (ML family) |
| L2 Horn clauses read as procedures | Kowalski, « Predicate Logic as Programming Language », IFIP 1974, OpenAlex W1578088218 (RECORD-ONLY); Colmerauer, Roussel, « The birth of Prolog », HOPL-II 1993, DOI 10.1145/154766.155362 (RECORD-ONLY) | Prolog (1972) |
| L3 Least-fixpoint semantics of Horn programs | van Emden, Kowalski, « The Semantics of Predicate Logic as a Programming Language », *JACM* 1976, DOI 10.1145/321978.321991 (RECORD-ONLY; the fixpoint content is known from the title and literature, not read here); Tarski 1955, DOI 10.2140/pjm.1955.5.285 (cited by K7PL) | Datalog; K7PL's `fix` |
| L4 Datalog, deductive databases, stratified negation | Gallaire, Minker (eds.), *Logic and Data Bases*, 1978, DOI 10.1007/978-1-4684-3384-5 (RECORD-ONLY); Chandra, Harel, « Horn clause queries and generalizations », *JLP* 1985, DOI 10.1016/0743-1066(85)90002-0 (RECORD-ONLY); Apt, Blair, Walker 1988, DOI 10.1016/b978-0-934613-40-8.50006-3 (RECORD-ONLY, cited by K7PL); Ceri, Gottlob, Tanca 1989, DOI 10.1109/69.43410 (RECORD-ONLY) | Datalog, Soufflé, bddbddb, Doop, Datafun |
| L5 Relational model and algebra | Codd, « A relational model of data for large shared data banks », *CACM* 1970, DOI 10.1145/362384.362685 (RECORD-ONLY). Codd 1972, « Relational completeness … »: OpenAlex holds only a 2000-dated record (NOT VERIFIED) | SEQUEL/SQL, Datalog (as query semantics), SPARQL by form |
| L6 Constraint logic programming | Jaffar, Lassez, « Constraint logic programming », POPL 1987, DOI 10.1145/41625.41635 (RECORD-ONLY); Colmerauer, « An introduction to Prolog III », *CACM* 1990, DOI 10.1145/79204.79210 (RECORD-ONLY); interval narrowing: Benhamou, Older, *JLP* 1997, DOI 10.1016/s0743-1066(96)00142-2 (RECORD-ONLY); Cleary 1987 NOT FOUND | Prolog III/IV, CHR, CLAIRE (search), Oz (constraints) |
| L7 Concurrent logic and concurrent constraint programming | Shapiro, « The family of concurrent logic programming languages », *ACM Comput. Surv.* 1989, DOI 10.1145/72551.72555 (RECORD-ONLY); Saraswat, Rinard, POPL 1990, DOI 10.1145/96709.96733 (RECORD-ONLY); Saraswat, *Concurrent Constraint Programming*, MIT Press 1993, DOI 10.7551/mitpress/2086.001.0001 (RECORD-ONLY) | Parlog, GHC/FGHC, Janus, AKL, Oz |
| L8 Narrowing (rewriting + unification) | Slagle, *JACM* 1974, DOI 10.1145/321850.321859 (RECORD-ONLY); Hullot, « Canonical forms and unification », CADE 1980, DOI 10.1007/3-540-10009-1_25 (RECORD-ONLY); Reddy, « Narrowing as the Operational Semantics of Functional Languages », SLP 1985, W100098737 (RECORD-ONLY); Antoy, Echahed, Hanus, « A needed narrowing strategy », POPL 1994, DOI 10.1145/174675.177899 (abstract VERIFIED; OpenAlex merges the *JACM* 2000 DOI 10.1145/347476.347484 into this record) | Curry; functional-logic languages |
| L9 Linear logic programming | Miller, Nadathur, Pfenning, Scedrov, « Uniform proofs … », *APAL* 1991, DOI 10.1016/0168-0072(91)90068-w; Hodas, Miller, « Logic Programming in a Fragment of Intuitionistic Linear Logic », *Inf. Comput.* 1994, DOI 10.1006/inco.1994.1036; Cervesato, Hodas, Pfenning, *TCS* 2000, DOI 10.1016/s0304-3975(99)00173-5 (all RECORD-ONLY) | λProlog, Lolli; joins linear logic (Girard) |
| L10 Production rules (not a calculus) | Forgy, *OPS5 User's Manual*, 1981, DOI 10.21236/ada106558 (RECORD-ONLY) | OPS5 → LAURE/CLAIRE rules |
| L11 Influence diagrams (not a calculus) | Howard, Matheson, « Influence Diagrams », reprint *Decision Analysis* 2005, DOI 10.1287/deca.1050.0020 (RECORD-ONLY; the 1984 printing NOT FOUND); Shachter, « Evaluating Influence Diagrams », *Oper. Res.* 1986, DOI 10.1287/opre.34.6.871 (RECORD-ONLY) | Demos → Analytica |

*Interpretation*, for the backbone. The family joins the other backbones at four points: (i) unification (L1) is
shared with the ML family's type inference; (ii) the least fixpoint on lattices (L3, Tarski) is shared with
the μ-calculus pole of the calculi notes; (iii) linear logic programming (L9) is the proof-search side of
linear logic, whose type side is K7PL's graded λ; (iv) concurrent constraint programming (L7) meets the
π-calculus through Niehren and Müller's ρ-calculus, which K7PL cites (below).

### 1.2 How K7PL anchors to these nodes today

| Node | main `4e4a401e` | #352 `ee7cc707` | #356 `theory-sources.md` row |
|---|---|---|---|
| L1 unification | Phase 3 unification, no source for unification itself | `C6/CompilationProcess.lean:103-134` (bidirectional, « Ce même parcours unifie les types concrets », Damas–Milner named at :112); typestate « validée par unification » `C3/ValueConstraints.lean:134`; anti-unification `C5/WhatAMacroDeclares.lean:31` | `:163` Hindley–Milner/Damas–Milner only; **no row for Robinson unification, none for anti-unification** |
| L2 resolution, Horn clauses | none by name | none by name | **no row** |
| L3/L4 fixpoint, Datalog, stratification | `C2/AdjunctionsAndEnrichment.lean:104-105` (Datafun), `:416-453` (stratification, `ERR-TER-002`); `C4/SystemScale.lean:282` (Sahebolamri), `:712` (« l'extension Datalog envisagée au chapitre 4 » out of scope); `C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean:35-40`, `:60-64` | theorem `thm:terminaison_lfp` `C2/AdjunctionsAndEnrichment.lean:379-409` (Tarski at :403, state « under-review »); Apt–Blair–Walker `:422-426`; Abiteboul–Hull–Vianu `:428-431`; corollary `thm:terminaison_strates` `:433-463` (state « proposed »); `C4/SystemScale.lean:274-315` (positive Datalog case, semi-naive with Bancilhon–Ramakrishnan :301-302, limit Datalog :310-314); `C7/CaseStudyIII…:35` « une requête du fragment positif de Datalog », semi-naive :58, provenance semirings :86-87 (Green et al.); `C2/ExponentialComonadAndFragments.lean:97-104` (Datalog over semirings, booléen semiring) | `:114` Datalog, deductive databases and provenance (8 keys); `:239` least fixed points (Tarski, Datafun; proposes Cousot and Cousot 1979); `:317` stratified negation « cited elsewhere »; `:94` lattice fixed points |
| L5 relational model | no trace (« interprétation relationnelle », `C2/RefinementSystem.lean`, is Reynolds' parametricity: homonym) | same; `[sql|…|sql]` `C5/UniversalSExpressions.lean:283-293` refers to « le SQL standard » | **no row** |
| L6 CLP, solving | `logic` keyword: « aucune — il guide le _narrowing_ » / « la résolution de contraintes, sans pouvoir ajouté » `C5/UniversalSExpressions.lean:329` | same `:328-330`; SMT in Phase 7 | `:233` SMT (Nelson–Oppen, de Moura–Bjørner); `:175` liquid types; **no CLP row** |
| L7 concurrent constraint | none | Niehren and Müller, « Constraints for Free in Concurrent Computation » (ASIAN 1995, LNCS 1023): « le système trivial de contraintes donne un fragment strict du calcul π polyadique asynchrone » `C4/UnderlyingProcessCalculus.lean:43-46` | `:83` « Rewriting and ρ-calculi » (Niehren–Müller among 4 keys); **no Saraswat row** |
| L8 narrowing | glossary `Refs/GlossList.lean:354`; 8 places (§3.4) | glossary `:353-356`; same places | `:184` Antoy, Echahed, Hanus 1994 « (likely) », status « proposed » |
| L9 linear logic programming | « programmation logique linéaire » `C3/OpenStructuresEffectsAndMetatheory.lean:175` (Hughes, Orchard 2021) | `:180-181` « le schéma soustractif de gestion des ressources, dérivé du modèle de contexte entrée-sortie de la programmation logique linéaire » | inside graded-types keys `:75`; **no row for the I/O model** |

*Fact.* #352 deepens the Datalog anchor relative to main: on main, case study III cites nothing and the
extension is « hors périmètre » (`4e4a401e:spec/Spec/C4/SystemScale.lean:712`); on #352 it states a
positive-Datalog case, a theorem under review and a proposed corollary, with five cited keys.
*Interpretation.* Datalog (L3–L4) is the only node of the family that K7PL anchors normatively by citation.
Resolution, Horn clauses, the relational model, CLP and concurrent constraint programming are present as
mechanisms or words, not as cited theories.

### 1.3 What the calculi notes say

- *Fact.* `notes archive, k7pl-ancrage-calculi-par-calcul.md:247-259`, « Datalog et calcul déductif à point
  fixe »: « Pertinence : voisin direct »; risk: « un relecteur y voit une réinvention de Datalog sans le dire »;
  to do: « Nommer Datalog dans le cas d'étude III, situer fix monotone et semi-naïf, stratification comme
  corollaire à démontrer contre Apt, Blair et Walker, provenance par semi-anneaux ». #352 did all four
  (§1.2), which `notes archive, k7pl-arbitrage-ajustements-pr352.md:43-45` records as arbitration 10.
- *Fact.* The ρ entry calls the four ρ-calculi « hors périmètre, homonymie à désarmer »
  (`k7pl-ancrage-calculi-par-calcul.md:431-443`); the CSP entry warns that « l'homonymie avec la satisfaction de
  contraintes, centrale dans K7PL, doit être désambiguïsée par écrit » (`:397`).
- *Fact.* The notes have no entry for resolution, Horn clauses, CLP, concurrent constraint programming or
  narrowing. *Interpretation.* The logic backbone is missing from the calculi study, except Datalog.
- *Fact.* `notes archive, k7pl-opportunites-lean-veille.md:49`: « Moteur Datalog stratifié avec provenance absent
  de l'écosystème : développement propre ». The early folder holds Tantow, Gerlach, Mennicke, Krötzsch,
  « Verifying Datalog Reasoning with Lean » (`93468086:docs/recherche/corpus.md:4174-4178`, unread;
  `93468086:archives/outillage-org/donnees/arcs.json:2818`). Whether it contradicts the note is NOT VERIFIED.

## 2. Family tree

Edges `language → ancestor or calculus`. « data » = already in `language_origin.csv`.

| # | Edge | Date | Relation | Source (status) |
|---|---|---|---|---|
| 1 | Prolog → L1 resolution | 1972 → 1965 | foundation | Robinson 1965 (RECORD-ONLY); data cites only ISO 13211-1 « texte payant non consulté » |
| 2 | Prolog → L2 Kowalski | 1972 → 1974 | foundation, co-origin | Kowalski 1974; Colmerauer–Roussel 1993 (RECORD-ONLY) |
| 3 | Prolog → Q-systems | data | implementation lineage | data; Colmerauer–Roussel 1993 (RECORD-ONLY) |
| 4 | Datalog → Prolog; → Codd | data | syntactic subset; foundation | Ceri et al. 1989 (RECORD-ONLY) |
| 5 | Datalog → L3 least fixpoint | 1976 | foundation | van Emden–Kowalski 1976 (RECORD-ONLY) |
| 6 | stratified Datalog¬ → Datalog | 1985–1988 | extension | Chandra–Harel 1985; Apt–Blair–Walker 1988 (RECORD-ONLY) |
| 7 | Datafun → Datalog + typed λ | 2016 | designer-attested (title « A Functional Datalog ») | DOI 10.1145/2951913.2951948 (K7PL key `DATAFUN`) |
| 8 | Soufflé → Datalog; bddbddb; Doop | data | specialisation; tool predecessors | Jordan, Scholz, Subotić 2016 (RECORD-ONLY); bddbddb: Whaley, Lam, PLDI 2004, DOI 10.1145/996841.996859 (RECORD-ONLY; that it names bddbddb NOT VERIFIED); Doop: Bravenboer, Smaragdakis, OOPSLA 2009, DOI 10.1145/1640089.1640108 (RECORD-ONLY) |
| 9 | SEQUEL → L5 Codd | 1974 → 1970 | foundation | Chamberlin, Boyce, DOI 10.1145/800296.811515 (RECORD-ONLY; OpenAlex dates it 1976 under « FIDET '76 », to check) |
| 10 | SQL → SEQUEL, SQUARE, Codd | data | original form; foundation | data |
| 11 | RDQL → SquishQL | 2004 → 2002 | designer-attested | W3C Member Submission « RDQL - A Query Language for RDF », 9 January 2004, A. Seaborne: « RDQL is an evolution from several languages » and its ref. [1] is the SquishQL paper (header VERIFIED); Miller, Seaborne, Reggiori, ISWC 2002, DOI 10.1007/3-540-48005-6_36 (RECORD-ONLY) |
| 12 | SPARQL → RDQL, SquishQL, SQL, RDF | data | descent; form | data |
| 13 | Cypher → SQL, SPARQL, XPath | data | declared influence | data (Francis et al. 2018, read in #361); XPath 1.0: W3C Recommendation 16 November 1999, editors Clark and DeRose (header VERIFIED). The XPath influence itself is NOT VERIFIED by me |
| 14 | CLP → Prolog + constraint solving | 1987 | scheme | Jaffar–Lassez 1987 (RECORD-ONLY) |
| 15 | Prolog III → Prolog, CLP | 1990 | same designer | Colmerauer 1990 (RECORD-ONLY) |
| 16 | CHR → CLP; contrast with Prolog | 1998 | mechanism | Frühwirth, *JLP* 1998, DOI 10.1016/s0743-1066(98)10005-5 (RECORD-ONLY) |
| 17 | Parlog, GHC/FGHC → concurrent LP | 1985–86 | family | Clark, Gregory, *TOPLAS* 1986, DOI 10.1145/5001.5390; Ueda, « Guarded Horn Clauses », LP'85, LNCS 1986, DOI 10.1007/3-540-16479-0_17; Shapiro 1989 (RECORD-ONLY). FGHC as the flat subset of GHC: NOT VERIFIED |
| 18 | CCP → concurrent LP + CLP | 1989–1993 | foundation | Saraswat–Rinard 1990; Saraswat 1993 (RECORD-ONLY) |
| 19 | Janus → CCP, FGHC, Parlog, actors | data | foundation; idioms; special case | Kahn, Saraswat 1990, DOI 10.1145/97945.97955 (VERIFIED in #361) |
| 20 | AKL → concurrent LP, Prolog | 1991 | family | Janson, Haridi 1991, W14628396 (RECORD-ONLY, record has no venue) |
| 21 | Oz → AKL, CCP, LP, CLP | data | direct precursor; foundation | data; Van Roy et al., HOPL 2020, DOI 10.1145/3386333 (VERIFIED in #361) |
| 22 | ρ-calculus (Niehren–Müller) → CCP; → asynchronous π | 1995 | analyst's encoding | K7PL key `niehrenConstraintsFree1995` (#352 only; content NOT VERIFIED by me) |
| 23 | narrowing → L1 + term rewriting | 1974–1980 | foundation (E-unification) | Slagle 1974, Hullot 1980 (RECORD-ONLY); Fay 1979 NOT FOUND |
| 24 | needed narrowing → narrowing; Huet–Lévy needed reduction | 1994 | designer-attested (abstract: « extends the Huet and Lévy notion of a needed reduction step ») | AEH 1994 (abstract VERIFIED) |
| 25 | Curry → Haskell, Prolog (data); → needed narrowing + residuation | 1995–97 | design | Hanus, POPL 1997, DOI 10.1145/263699.263710 (RECORD-ONLY); Hanus, *JLP* 1994 survey, DOI 10.1016/0743-1066(94)90034-5 (RECORD-ONLY); report 0.9.0 VERIFIED in #361 |
| 26 | Lolli → linear logic, uniform proofs | 1994 | foundation | Hodas–Miller 1994; Miller et al. 1991 (RECORD-ONLY) |
| 27 | LAURE → (deductive objects) | 1991 | — | Caseau, « An object-oriented deductive language », *Ann. Math. AI* 1991, DOI 10.1007/bf01530926 (RECORD-ONLY) |
| 28 | CLAIRE → LAURE, LORE, OPS5, SETL, Smalltalk, Lisp, ML | data | author-declared | Caseau et al. 2002 (VERIFIED in #361) |
| 29 | OPS5 → production rules | 1981 | — | Forgy 1981 (RECORD-ONLY) |
| 30 | Analytica → Demos, influence diagrams | data | predecessor; notation | Morgan–Henrion ch. 10 (VERIFIED in #361 for the 1998 reprint); Howard–Matheson; Shachter 1986 (RECORD-ONLY) |
| 31 | ECL (HPCC) → (none named) | data | — | Middleton et al. 2011, DOI 10.1007/978-1-4614-1415-5_3 (RECORD-ONLY) |

*Interpretation.* Three trunks: (a) resolution → Prolog → {Datalog → Soufflé/Datafun; CLP → Prolog III/IV, CHR,
CLAIRE search; concurrent LP → Parlog, GHC → CCP → Janus, AKL → Oz}; (b) Codd → SEQUEL/SQL → (form) SPARQL,
Cypher, with RDF query languages (SquishQL → RDQL → SPARQL) and XPath as a side branch; (c) rewriting +
unification → narrowing → Curry. OPS5/LAURE/CLAIRE and Analytica hang off rules and influence diagrams, not off
a calculus. ECL hangs off nothing named.

## 3. What the project studied

### 3.1 Datalog (and Datafun): the family member the author studied most

- *Fact (author).* EdA:7143-7148, the author's message with « datalog.pdf »: « Maintenant on va traiter le cas
  datalog. J'ai fait des recherches et ai composé un corpus. Les choix sur datalog vont structurer profondément la
  suite des recherches alors je veux que l'on décortique cela maintenant avant la redéfinition de la couche 2 et les
  PMC. » The assistant's report is dated 1 August 2026 and counts « 44 entrées, 1471 pages » (EdA:7152, 7164-7166).
- *Fact.* Its outcome: « la récursion Datalog n'est pas un cycle de graphe mais un point fixe local » (EdA:7399-7400);
  T-13 and T-30 decoupled (EdA:7421-7422, 7534); integer arithmetic makes the extension undecidable (limit Datalog,
  EdA:7221-7226, 7596); « l'étude III » written (EdA:8638-8661). The #361 conversation report already lists
  these (`author-conversations-research-2026-12-31.md:191`, `:279`).
- *Fact.* Datalog was « planned, non spécifié » since v0.0.1 (Spec:803-806, assistant quoting the old document).
- *Fact (early folder).* 28 items segmented from `corpus/datalog.txt` on 27 August, « PDF disponible, référence non
  importée, contenu non lu » (`93468086:docs/recherche/corpus.md:4116-4340`, e.g. Ceri et al. 1989 at `:4128`,
  « Right-Adjoints for Datalog Programs », FlowLog, Datalog with First-Class Facts, Tantow et al.). Read entries:
  `DATAFUN` « LU: t » (`:1316-1318`), Kaminski et al. (`:3480-3482`), Sahebolamri et al. (`:3920-3922`), Zhao et al.
  (`:4092-4094`). The Zotero arc « L donnees-requetes » (`arcs.json:2683`) holds 160 keys, about 67 of them on Datalog,
  relations or queries (my count, holdings only). *Interpretation.* The corpus `datalog.txt` is very likely the
  corpus of EdA:7143; 28 of 44 entries were segmented. Not established.
- *Fact.* `fix` became a primitive, « REF: DATAFUN | VERDICT: primitive — tranché le 8 septembre »
  (`93468086:docs/suivi/primitives.md:438`; `4e4a401e:wiki/primitives.md:510-519`, « Le terme de la littérature
  des treillis et de Datafun »).
- *Fact (author answers).* Q-SPEC-206, negation in a recursive layer-3 query: choice C, « J'ai besoin d'en connaitre
  les limites et effets d'opportunités » (VOC-2026-10-27-048, `4e4a401e:wiki/questions.md:1748-1765`); Q-SPEC-301:
  choice B, « B me parait plus propre, on reprend Q-SPEC-206 en conséquence » (VOC-2026-10-27-079, `:2482-2498`),
  i.e. stratified negation checked at compile time, with a statement to write and prove. That statement is the
  corollary `thm:terminaison_strates`, state « proposed », at #352 `C2/AdjunctionsAndEnrichment.lean:433-463`.
- *Fact.* The author's anchoring statement of 2026-11-12: « Reprend l'objectif phylosophique de K7PL notamment dans
  son ancrage pattern-matching, data-flow, control-flow, constraint programming, logic programming et fonctionnel »
  (`31e10576:wiki/questions.md:7338`, VOC-2026-11-12-009). The first dossier read « Logic programming | a case whose
  pattern joins facts is a rule » (`31e10576:wiki/research.md:3743`) and posed card Q-FRM-007, « Rules: the same
  form for logic and for constraints » (`wiki/questions.md:7741-7760`). The author then corrected that `case`
  « belongs to layer 2 only » (`:7853`); Q-FRM-007 was left unanswered (`:7858`) and withdrawn: « it wrote `case` in
  layer 3; rules go to a later dossier (Q-DOS-002) » (`:7899`). The second version reads: « A rule is an observer
  that correlates facts and publishes one; its fixed point is a computation of very high performance, hence of
  layer 3. Left to a later dossier » (`31e10576:wiki/research.md:3293-3296`). On 2026-11-14 the author chose the
  dossier « rules — Rules and deduction » among four, with « Je veux qu'on consolide les actions de couches 1 avant
  d'approfondir les autres couches qui en dérivent » (VOC-2026-11-14-008, `wiki/questions.md:8292`, `:8298-8301`).
  *Interpretation.* On #335 rules and deduction are an open dossier, chosen but not yet written.
- **Took** (layer 3, with layer-1 arenas and a layer-2 actor): least fixpoint on finite lattices, monotonicity
  tracked by types (Datafun, « sans en retenir la présentation à deux zones », main `C2/…:104-105`), semi-naive
  evaluation, stratified negation in a closed world, semiring provenance (#352). **Rejected:** unbounded integer
  arithmetic; the recursion-as-cycle reading. **Contrasted:** the grade semiring is not an efficient Datalog
  semiring (`C2/ExponentialComonadAndFragments.lean:97-104`).

### 3.2 SQL, SEQUEL, the relational model

- *Fact (author).* VOC-2026-10-27-075: « We can use SQL as a basis for this feature and define a sql tag (standard
  sql, not pgsql, nor other rdbms) » (`4e4a401e:wiki/questions.md:2420-2423`); the four forms and « avec la couche 3
  limitée au fragment monotone » (`4e4a401e:wiki/decisions.md:1296-1311`); now spec at both heads
  `C5/UniversalSExpressions.lean:283-293` (`[sql|…|sql]` pure and terminating, stratified negations).
- *Fact.* SQL is a lexical comparator: doubled quote (`4e4a401e:wiki/questions.md:562`), literals joined across
  lines (`:577`), SQL among the « string-capable » languages to study (`:186`). Early folder: « WE CAN DO BETTER THAN
  SQL » (grey literature, `93468086:docs/recherche/corpus.md:6196`), Shin 2020 on SQL learning (`:6631`).
- *Fact.* Codd, SEQUEL and relational algebra have no trace outside `genealogy-data/` (git log over all refs;
  « algèbre relationnelle » appears once, about Gilray et al., EdA:7238).
- **Took:** a qualified literal type (C1 declaration, C2 execution, C3 pure query). **Rejected:** vendor dialects;
  pasted parameters (OWASP, `wiki/questions.md:2411`).

### 3.3 Prolog, unification, CHR, Mercury, linear logic programming

- Prolog: early lesson only on case convention (`93468086:docs/recherche/corpus.md:180`); Prolog history holdings in
  arc H (`arcs.json:2964`; e.g. `kowalskiLogicProblemSolving1982` `:3275`, `colmerauerIntroductionPrologIII`
  `:3122`); non-linear patterns « as Prolog and Erlang » offered and not chosen (VOC-2026-11-06-001,
  `31e10576:wiki/questions.md:6593`); « logic comme moteur de backtracking complet … écarté » is the assistant's
  phrase (Spec:1029-1030). Platform notes: « systèmes de règles dans la filiation Prolog et Datalog » (#361 later
  history report). All already in #361.
- *Fact.* Unification is K7PL's Phase 3 mechanism (#352 `C6/CompilationProcess.lean:103-134`). The withdrawn card
  Q-FRM-007 read the hole as « the variable of logic programming and of constraint solving alike: Phase 3 unifies,
  and the solver of Phase 7 decides » (`31e10576:wiki/questions.md:7755`).
- CHR: « In contrast to Prolog, CHR rules are multi-headed and are executed in a committed-choice manner »
  (`31e10576:wiki/questions.md:7760`, the withdrawn Q-FRM-007, via Wikipedia); propagation versus simplification
  rules (`:7524`). No row.
- Mercury: QH-5, « Les langages à discipline de ressource — Cyclone, Rust, Clean, Alms, Mercury »
  (`93468086:docs/recherche/questions.md:1687`), with « Cyclone, Alms et Mercury sont MENTIONNÉS au fonds … aucune
  rétrospective » (`93468086:docs/recherche/manques.md:181`); type-class resolution « en Haskell, Mercury et
  PureScript » (EdA:2602). No row.
- Linear logic programming: K7PL keeps « le schéma soustractif … dérivé du modèle de contexte entrée-sortie de la
  programmation logique linéaire » (#352 `C3/OpenStructuresEffectsAndMetatheory.lean:180-181`; main `:175`), cited
  to Hughes and Orchard 2021. *Interpretation.* The I/O model is usually traced to Hodas and Miller 1994 and
  Cervesato, Hodas and Pfenning 2000; whether Hughes and Orchard cite them is NOT VERIFIED. Holdings:
  `millerUniformProofsFoundation1991` (`arcs.json:3317`), `nadathurHigherorderHornClauses1990`.

### 3.4 Curry and « narrowing »: the open disagreement

**Places, at main and #352 (same text, different lines).**

| # | Place (#352 `ee7cc707`; main `4e4a401e`) | What the text says narrowing does |
|---|---|---|
| P1 | `Refs/GlossList.lean:353-356`; main `:354` | « Procédure de résolution qui restreint pas à pas l'ensemble des valeurs qu'une variable peut prendre, jusqu'à décider si une contrainte est satisfiable » |
| P2 | `C3/ValueConstraints.lean:24-30`; main `:24-29` | the liquid-types split « que K7PL reprend entre le narrowing et la Phase 7 »; « reste au narrowing ce dont le coût de vérification est prévisible **sans recherche**, part au solveur ce qui exige une exploration » |
| P3 | `C3/OpenStructuresEffectsAndMetatheory.lean:172-178`; main `:166-172` | the compiler answers a hole « par narrowing en proposant les termes qui le raffinent »: « une synthèse dirigée par les types et les grades, donc **une recherche de preuve**, avec espace de recherche et possibilité d'échec », cited to Hughes and Orchard 2024 |
| P4 | `C7/CaseStudyIIInteractiveDevelopmentAndLibrary.lean:34-38`; main `:36` | completion « par narrowing », the same derivation slice as an error message |
| P5 | `C6/WhatTheSolverReturns.lean:259-262`, `:295`; main `:252`, `:287` | an undischarged obligation becomes a hole, « la complétion par narrowing comme sa réponse » |
| P6 | `C6/CompilationProcess.lean:139-140`; main `:120` | « Le narrowing déjà mobilisé en Phase 3 raffine au passage le type de chaque branche d'un `match` » |
| P7 | `C5/UniversalSExpressions.lean:328-330`; main `:329` | `logic`: « aucune — il guide le _narrowing_ » / « la résolution de contraintes, sans pouvoir ajouté » |
| P8 | `C4/OperationalSemantics.lean:835-840`; main `:662` | hypothesis `D_det` fixes « l'_ordre de recherche_ du narrowing et de la synthèse dirigée par les grades » |

*Fact (history).* The word and these sentences are already in the Org manuscript deposited at `93468086`
(`archives/manuscrit-org/K7PL-glossary.org:78`, `chapitres/c3-types.org:186`, `:349`, `c5-syntaxe.org:76`,
`c6-compilation.org:42`, `:170`, `:188`, `c7-integration.org:31`, `K7_LSP_REPL.org:7`), never with a citation key.
In EdA the author decided the narrowing/SMT boundary: item « H4 · Frontière narrowing/SMT (T-09) » with option
« a — documenter le critère comme empirique, en faveur de la prévisibilité (P3) » (EdA:5505-5507), answered
« H4. Option A. » (EdA:5576-5577). The early research question QB-26 asks « Le narrowing par les trous `_` et la
synthèse dirigée par les types : quel est le coût réel » and answers it from Hughes and Orchard 2024
(`93468086:docs/recherche/questions.md:599-603`). A reviewer listed « SUB, SUBBOX, CASE, WITH, narrowing » as typing
rules to be subsumed by a coercion-coherence theorem (`93468086:docs/relectures/pr-02/gpt.md:940`;
`93468086:docs/relectures/pr-02/taches-consolidees.md:955`, « Doit absorber : SUB, SUBBOX, CASE, WITH, narrowing »). The Spec conversation puts « narrowing » in « l'appareil algorithmique (HM étendu,
narrowing, full grounding, unification dirigée par les kinds) » (Spec:72). No trace names Curry, Hanus or Antoy;
the only trace of the Curry community is an unread Zotero holding, `antoyFUNCTIONALPEARLConcurrent2004`
(`arcs.json:1321`, arc F).

**Reading A (#356): functional-logic narrowing, Antoy, Echahed and Hanus 1994.** `theory-sources.md:184` proposes it
« (likely) », status « proposed ». For: the AEH abstract opens « Narrowing is the operational principle of
languages that integrate functional and logic programming », which fits P7 (`logic` guides narrowing); narrowing
instantiates variables by unification step by step, and as an E-unification procedure (Slagle 1974, Hullot 1980)
it solves equations, which fits P1's « décider si une contrainte est satisfiable »; P3, P4 and P8 describe a
non-deterministic search with an order, which is what a narrowing strategy fixes. Against: K7PL's narrowing acts
at compile time on types, refinements and holes (Phase 3), not on program terms at run time; no rewrite system,
definitional tree, residuation or Curry appears anywhere; layer 3 is total.

**Reading B (#361 filiation reports): a homonym; at most CLP domain narrowing.** The 1-17 report:
« The two "narrowings" are homonyms » (`declared-filiations-1-17-research-2026-12-31.md`, §7). The 18-33 report:
« K7PL's "narrowing" is close to the domain narrowing of constraint logic programming (Prolog IV), not to core
Prolog » (§22). For: P1's wording (restricting the set of values a variable can take) is the vocabulary of
domain and interval narrowing (Benhamou–Older 1997, RECORD-ONLY); P2 and P7 pair narrowing with constraint
solving and the SMT boundary. Against: no CLP source either; the « without search » of P2 fits propagation, the
« search » of P3 does not.

**Reading C (added here): type narrowing in branches.** P6 describes the refinement of a variable's type per
`match` branch, the phenomenon Tobin-Hochstadt and Felleisen call occurrence typing (POPL 2008, DOI
10.1145/1328438.1328486, RECORD-ONLY; whether they use the word « narrowing » NOT VERIFIED). The reviewer's list
(SUB, SUBBOX, CASE, WITH, narrowing) and Spec:72 treat narrowing as a typing rule or inference step.

**Reading D (the spec's own citation): type- and grade-directed synthesis.** P3 identifies the completion « par
narrowing » with synthesis and cites Hughes and Orchard 2024 (DOI 10.1007/978-3-031-57262-3_4), the only key that
stands next to the word.

*Interpretation.* The spec uses one word for at least two procedures: a search-free refinement step during
unification (P2, P6) and a proof search with failure (P3, P4, P8). P2 says narrowing keeps what is predictable
« sans recherche »; P3 says its answer is « une recherche de preuve ». The disagreement between #356 and #361 is
partly a disagreement about which of these sentences defines the word. I do not decide. Any rewording or citation
is a change to `spec/` and needs the author.

### 3.5 Oz, Janus, AKL, Parlog, FGHC, concurrent constraint programming

- Oz (constraint and search side): early fiche on Van Roy et al. 2020: « Quatre opérations rendues implicites au
  départ ont été retirées après usage : la concurrence, l'état mutable, la paresse, la recherche. … C'est P3 »
  (`93468086:docs/recherche/corpus.md:280`); two comparisons withdrawn, the origin of the transport rule
  (`:290-292`; #361 early-history report). Holdings: `vanroy19831993WonderYears1994` (`arcs.json:3444`),
  `niehrenUniformConfluenceConcurrent2000` (`:1519`). Mozart: no trace. **Took:** explicit search as P3.
- Concurrent constraint: only Niehren and Müller at #352 (`C4/UnderlyingProcessCalculus.lean:43-46`): the ρ
  correspondence « éclaire les services, mais laisse à justifier les canaux linéaires ». Saraswat, ask/tell,
  Janus, AKL, Parlog, GHC/FGHC: no trace (searched all heads and `93468086`), except the holding
  `clarkNotesImplementationPARLOG1985` (`arcs.json:3111`). Janus, AKL, Parlog, FGHC therefore carry the status
  « déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux disponibles » (searches: `Janus`,
  `Saraswat`, `ask|tell`, `asker|teller`, `concurrent constraint`, `contraintes concurrentes`, `AKL`, `Andorra`,
  `Parlog`, `FGHC`, `\bGHC\b` (hits are Glasgow Haskell), `Strand` (hits are K7PL's workflow `strand`: homonym)).

### 3.6 CLP, solvers, CLAIRE, LAURE, OPS5, fuzzy logic

- *Fact.* Constraint solving is everywhere as mechanism (SMT Phase 7; liquid types; `logic`), never as CLP by name.
  Holdings: `colmerauerIntroductionPrologIII` (`arcs.json:3122`), `schrijversMonadicConstraintProgramming2009`
  (`:186`).
- CLAIRE, LAURE, OPS5: no trace (searches `CLAIRE` case-sensitive, `Caseau`, `Laburthe`, `LAURE`, `OPS5`, `Rete`
  (all hits are « concrete »/« discrete »)). Status « déclaration … sans trace ».
- *Fact (author).* « les glyphes à la BQN/Uiua, comme la recherche en logique floue est de l'outillage de la
  stdlib » (EdA:5585-5586). Fuzzy logic is placed in library tooling, not in the core.

### 3.7 Query languages: SPARQL, RDQL, SquishQL, Cypher, GQL, XPath, XQuery, ECL

- No trace by name for SPARQL, RDQL, SquishQL, Cypher, GQL (searches as in #361, plus `RDQL`, `SquishQL`, `GQL`).
  XPath: hits on main are CI scripts (`scripts/ci/navigation_graph/*.py`): tooling, not a study. XQuery: one
  holding, `genevesXQueryStaticTyping` (`arcs.json:2745`).
- ECL: no trace; the token names Embeddable Common Lisp elsewhere in the study (#361 identities report, §5).
- Analytica, influence diagrams: no trace (only « analytical »).
- These names are « déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux disponibles ».

### 3.8 Holdings that are not readings

Arc L holds Formulog (`bembenekFormulogDatalogSMTbased2020`, `arcs.json:2707`), Flix (`madsenFixpointsMassesProgramming2020`,
`:2784`), Datalog with first-class facts (`:2750`), Modern Datalog (`:2773`). *Interpretation.* Formulog (Datalog
plus SMT) and Flix (Datalog on lattices) are the closest published neighbours of K7PL's deductive extension plus
Phase 7 solver; neither is read or cited. Listed for the author, not as filiations.

## 4. Against the genealogy data (#361 `genealogy-data/`)

### 4.1 Present rows (values quoted)

`language.csv`: Prolog (1972, ISO/IEC 13211-1:1995, origins « Q-systems; clauses de Horn de Kowalski; résolution de
Robinson »), Datalog (1977, Ceri et al. 1989, `spec-prose`), Soufflé (2016), Curry (1995), Oz (1991), « Janus
concurrent par contraintes » (1989-1990), « CLAIRE de Caseau » (1994), SQL (1974), SPARQL (2008), Cypher (2011),
« ECL de HPCC Systems » (2000, origins empty), « Analytica de Lumina » (« fin des années 1980 à 1991 »); antecedent
rows with every field empty but the status: AKL, Doop, FGHC, LAURE, OPS5, Parlog, RDQL, SEQUEL, SquishQL, XPath,
bddbddb, « clauses de Horn de Kowalski », « diagrammes d'influence », « modèle de contraintes concurrentes de
Saraswat », « modèle relationnel de Codd », « programmation logique concurrente », « programmation logique par
contraintes », « programmation par contraintes concurrentes de Saraswat », « résolution de Robinson ».
`relation_k7pl.csv`: rows for Prolog, CLAIRE, Oz, Analytica, Datalog, SQL, Cypher, SPARQL, ECL, Curry, Janus, Soufflé.

### 4.2 Rows that look wrong

1. **Janus.** `relation_k7pl.csv` keeps « hypothèse : réversibilité et inversion locale pour rejeu, journal et
   exécution durable » (the reversible Janus) while `language.csv` and the 24 coded cells are the
   concurrent-constraint Janus. Confirmed. Correction below (option (a) of the #361 identities report).
2. **ECL.** `relation_k7pl.csv`: « selon l'identité, Lisp embarquable compilé en C, flux de données massif, ou
   programmation par contraintes » names three languages (Embeddable Common Lisp, ECL of HPCC, ECLiPSe). The
   identity is decided as HPCC; the row predates it. Correction below.
3. **Duplicate entity.** « modèle de contraintes concurrentes de Saraswat » (origin of Oz) and « programmation par
   contraintes concurrentes de Saraswat » (origin of Janus) are one calculus under two names. Proposal: keep one,
   record the other in `alias.csv`.
4. **Foundation edges sourced to a standard.** Prolog → « résolution de Robinson » and → « clauses de Horn de
   Kowalski » cite ISO 13211-1, « texte payant non consulté »; a standard does not attest a theoretical
   foundation. Proposal: Robinson 1965 and Kowalski 1974 as sources.
5. **Curry and Prolog relations** describe the contested narrowing as settled (« voisin du narrowing du registre »;
   « pour narrowing et complétion »). Proposal: record both readings (§3.4) until the author decides.
6. **Datalog relation** anchors are main's (`C7/…:35`, `C4/SystemScale.lean:283` « extension hors périmètre »); #352
   changed both, and the author's answers VOC-2026-10-27-048/079 are not cited.
7. **Dates to check.** Datalog « 1977 » rests on a workshop date I did not verify (the book is 1978); SEQUEL: OpenAlex
   dates DOI 10.1145/800296.811515 to 1976. NOT VERIFIED either way.

### 4.3 Proposed rows (not written to the data)

`language.csv`: references for existing antecedent rows, and new rows. Only existing controlled values are used in
`statut_trace`, `type_entite` and the label columns; « narrowing en réécriture », « narrowing nécessaire d'Antoy
Echahed et Hanus », « programmation logique linéaire », Datafun, « Constraint Handling Rules » and Mercury are new
entity names.

```csv
name,year,reference,memorymng,memorymodel,runtime,datamodel,paradigm,origins,note_identite,statut_trace,type_entite,inconnus_restants
résolution de Robinson,1965,"John Alan Robinson, « A Machine-Oriented Logic Based on the Resolution Principle », *Journal of the ACM* 12(1), 1965, DOI 10.1145/321250.321253",,,,,,,,antécédent externe,antecedent_externe,"notice vérifiée, texte non lu"
clauses de Horn de Kowalski,1974,"Robert Kowalski, « Predicate Logic as Programming Language », IFIP Congress 1974, OpenAlex W1578088218",,,,,,,,antécédent externe,antecedent_externe,"notice vérifiée sans DOI, texte non lu"
modèle relationnel de Codd,1970,"E. F. Codd, « A relational model of data for large shared data banks », *Communications of the ACM* 13(6), 1970, DOI 10.1145/362384.362685",,,,,,,,antécédent externe,antecedent_externe,"notice vérifiée, texte non lu ; aucune trace dans spec, wiki ou historique"
programmation logique par contraintes,1987,"Joxan Jaffar et Jean-Louis Lassez, « Constraint logic programming », POPL 1987, DOI 10.1145/41625.41635",,,,,,,,antécédent externe,antecedent_externe,"notice vérifiée, texte non lu"
programmation logique concurrente,1989,"Ehud Shapiro, « The family of concurrent logic programming languages », *ACM Computing Surveys* 21(3), 1989, DOI 10.1145/72551.72555",,,,,,,,antécédent externe,antecedent_externe,"article de synthèse, année du paradigme antérieure, notice vérifiée"
modèle de contraintes concurrentes de Saraswat,1990,"Vijay A. Saraswat et Martin Rinard, « Concurrent constraint programming », POPL 1990, DOI 10.1145/96709.96733 ; Vijay A. Saraswat, *Concurrent Constraint Programming*, MIT Press, 1993, DOI 10.7551/mitpress/2086.001.0001",,,,,,,"doublon de « programmation par contraintes concurrentes de Saraswat », à fusionner",antécédent externe,antecedent_externe,"thèse de 1989 non vérifiée"
Parlog,1986,"Keith L. Clark et Steve Gregory, « PARLOG: parallel programming in logic », *ACM TOPLAS* 8(1), 1986, DOI 10.1145/5001.5390",,,,,,,,antécédent externe,antecedent_externe,"notice vérifiée, texte non lu"
FGHC,1985,"Kazunori Ueda, « Guarded Horn Clauses », Logic Programming '85, LNCS, 1986, DOI 10.1007/3-540-16479-0_17",,,,,,GHC,,antécédent externe,antecedent_externe,"source de GHC ; FGHC comme sous-ensemble plat non vérifié"
AKL,1991,"Sverker Janson et Seif Haridi, « Programming paradigms of the Andorra Kernel Language », 1991, OpenAlex W14628396",,,,,,,,antécédent externe,antecedent_externe,"lieu de publication absent de la notice"
OPS5,1981,"Charles L. Forgy, *OPS5 User's Manual*, Carnegie Mellon University, 1981, DOI 10.21236/ada106558",,,,,,,,antécédent externe,antecedent_externe,"rapport technique, notice vérifiée"
LAURE,1991,"Yves Caseau, « An object-oriented deductive language », *Annals of Mathematics and Artificial Intelligence* 3, 1991, DOI 10.1007/bf01530926",,,,,,,,antécédent externe,antecedent_externe,"notice vérifiée, texte non lu"
SEQUEL,1974,"Donald D. Chamberlin et Raymond F. Boyce, « SEQUEL: A structured English query language », atelier ACM SIGFIDET, DOI 10.1145/800296.811515",,,,,,modèle relationnel de Codd,,antécédent externe,antecedent_externe,"OpenAlex date la notice de 1976, année à vérifier"
SquishQL,2002,"Libby Miller, Andy Seaborne et Alberto Reggiori, « Three Implementations of SquishQL, a Simple RDF Query Language », ISWC 2002, LNCS 2342, DOI 10.1007/3-540-48005-6_36",,,,,,,,antécédent externe,antecedent_externe,
RDQL,2004,"Andy Seaborne, *RDQL - A Query Language for RDF*, W3C Member Submission, 9 janvier 2004",,,,,,SquishQL,,antécédent externe,antecedent_externe,"soumission, non recommandation"
XPath,1999,"*XML Path Language (XPath) Version 1.0*, W3C Recommendation, 16 novembre 1999, éditeurs James Clark et Steve DeRose",,,,,,,,antécédent externe,antecedent_externe,"influence sur Cypher non vérifiée dans l'article de 2018"
bddbddb,2004,"John Whaley et Monica S. Lam, « Cloning-based context-sensitive pointer alias analysis using binary decision diagrams », PLDI 2004, DOI 10.1145/996841.996859",,,,,,,,antécédent externe,antecedent_externe,"le nom bddbddb dans cet article non vérifié"
Doop,2009,"Martin Bravenboer et Yannis Smaragdakis, « Strictly declarative specification of sophisticated points-to analyses », OOPSLA 2009, DOI 10.1145/1640089.1640108",,,,,,,,antécédent externe,antecedent_externe,
diagrammes d'influence,1984,"Ronald A. Howard et James E. Matheson, « Influence Diagrams », réimpression *Decision Analysis* 2(3), 2005, DOI 10.1287/deca.1050.0020 ; Ross D. Shachter, « Evaluating Influence Diagrams », *Operations Research* 34(6), 1986, DOI 10.1287/opre.34.6.871",,,,,,,,antécédent externe,antecedent_externe,"impression de 1984 non trouvée"
narrowing en réécriture,1980,"Jean-Marie Hullot, « Canonical forms and unification », CADE 1980, LNCS 87, DOI 10.1007/3-540-10009-1_25 ; James R. Slagle, *Journal of the ACM* 21(4), 1974, DOI 10.1145/321850.321859",,,,,,résolution de Robinson,,antécédent externe,antecedent_externe,"Fay 1979 non trouvé"
narrowing nécessaire d'Antoy Echahed et Hanus,1994,"Sergio Antoy, Rachid Echahed et Michael Hanus, « A needed narrowing strategy », POPL 1994, DOI 10.1145/174675.177899 ; version *Journal of the ACM* 2000, DOI 10.1145/347476.347484",,,,,,narrowing en réécriture,,antécédent externe,antecedent_externe,"résumé lu ; lien au narrowing de K7PL disputé"
programmation logique linéaire,1994,"Joshua S. Hodas et Dale Miller, « Logic Programming in a Fragment of Intuitionistic Linear Logic », *Information and Computation* 110(2), 1994, DOI 10.1006/inco.1994.1036 ; Iliano Cervesato, Joshua S. Hodas et Frank Pfenning, *Theoretical Computer Science* 232, 2000, DOI 10.1016/s0304-3975(99)00173-5",,,,,,,,antécédent externe,antecedent_externe,"rattachement par Hughes et Orchard 2021 non vérifié"
Datafun,2016,"Michael Arntzenius et Neelakantan R. Krishnaswami, « Datafun: A Functional Datalog », ICFP 2016, DOI 10.1145/2951913.2951948",inconnu,inconnu,inconnu,relationnel,déclaratif; fonctionnel,Datalog,,spec-prose,inspiration,"prénoms des auteurs à vérifier sur la notice ; mémoire et runtime non recherchés"
Constraint Handling Rules,1998,"Thom Frühwirth, « Theory and practice of constraint handling rules », *Journal of Logic Programming* 37, 1998, DOI 10.1016/s0743-1066(98)10005-5",inconnu,inconnu,inconnu,autre précisé,déclaratif; logique,programmation logique par contraintes,,hors-spec-seulement,inspiration,"seule trace au wiki de #335, citée par Wikipedia"
Mercury,,à établir,inconnu,inconnu,inconnu,list,déclaratif; fonctionnel; logique,Prolog,,hors-spec-seulement,inspiration,"source primaire non vérifiée, année et référence à établir ; traces 93468086 QH-5 et EdA:2602"
```

`language_origin.csv`:

```csv
language,origine,type_relation,preuve,source
Prolog,résolution de Robinson,fondement théorique,"Notice de l'article de 1965 vérifiée, texte non lu","Robinson 1965, DOI 10.1145/321250.321253"
Prolog,clauses de Horn de Kowalski,fondement théorique,"Notice IFIP 1974 vérifiée ; histoire de Colmerauer et Roussel en notice","Kowalski 1974, OpenAlex W1578088218 ; Colmerauer et Roussel 1993, DOI 10.1145/154766.155362"
Datalog,clauses de Horn de Kowalski,fondement théorique,"Sémantique par plus petit point fixe des programmes de Horn, notice vérifiée, texte non lu","van Emden et Kowalski 1976, DOI 10.1145/321978.321991"
Datafun,Datalog,descendance attestée,"Titre de l'article : « A Functional Datalog » ; monotonie suivie par les types, citée par K7PL","Arntzenius et Krishnaswami 2016, DOI 10.1145/2951913.2951948"
Curry,narrowing nécessaire d'Antoy Echahed et Hanus,fondement théorique,"Résumé lu : « Narrowing is the operational principle of languages that integrate functional and logic programming »","Antoy, Echahed et Hanus 1994, DOI 10.1145/174675.177899 ; Hanus 1997, DOI 10.1145/263699.263710"
narrowing nécessaire d'Antoy Echahed et Hanus,narrowing en réécriture,descendance attestée,"Résumé lu : étend la réduction nécessaire de Huet et Lévy au narrowing","Antoy, Echahed et Hanus 1994, DOI 10.1145/174675.177899"
RDQL,SquishQL,influence attestée,"En-tête de la soumission W3C lu : « RDQL is an evolution from several languages », référence [1] l'article SquishQL","Seaborne, RDQL, W3C Member Submission, 9 janvier 2004"
SEQUEL,modèle relationnel de Codd,fondement théorique,"Notice vérifiée, texte non lu","Chamberlin et Boyce, DOI 10.1145/800296.811515 ; Codd 1970, DOI 10.1145/362384.362685"
Constraint Handling Rules,programmation logique par contraintes,parenté de mécanisme,"Notice vérifiée ; contraste avec Prolog rapporté au wiki de #335","Frühwirth 1998, DOI 10.1016/s0743-1066(98)10005-5"
Parlog,programmation logique concurrente,filiation de famille,"Synthèse de Shapiro en notice","Shapiro 1989, DOI 10.1145/72551.72555"
FGHC,programmation logique concurrente,filiation de famille,"Synthèse de Shapiro en notice","Shapiro 1989, DOI 10.1145/72551.72555"
modèle de contraintes concurrentes de Saraswat,programmation logique concurrente,descendance de concepts attestée,"Notices POPL 1990 et livre de 1993","Saraswat et Rinard 1990, DOI 10.1145/96709.96733"
modèle de contraintes concurrentes de Saraswat,programmation logique par contraintes,descendance de concepts attestée,"Notices POPL 1990 et livre de 1993","Saraswat 1993, DOI 10.7551/mitpress/2086.001.0001"
```

`relation_k7pl.csv`. New `origine` value flagged: « Ancrages de la spécification et de l'historique, recherche du
31 décembre 2026 », for rows the author did not declare.

```csv
language,type_relation,mecanisme,couche,preuve,origine
Janus concurrent par contraintes,influence déclarée,"hypothèse : variable logique scindée en droit de demander et droit de dire, canal point à point, cohérence du magasin garantie à la compilation, acteurs comme cas particulier ; réversibilité retirée, propre au Janus réversible","C1 et C2, capacités et sessions","déclaration-seule ; identité tranchée par [l'auteur] ; aucune trace ; Kahn et Saraswat 1990, DOI 10.1145/97945.97955, lu en #361",Influences déclarées vers K7PL
ECL de HPCC Systems,influence déclarée,"hypothèse : définitions déclaratives sans ordre d'exécution, évaluées à la demande par des actions, ordonnancées et parallélisées par le compilateur sur le graphe de dépendances","C3, actions en C2","déclaration-seule ; identité HPCC retenue en #361 ; aucune trace ; manuel 9.4.4-1 lu en #361",Influences déclarées vers K7PL
Curry,influence déclarée,"deux lectures ouvertes : narrowing nécessaire d'Antoy, Echahed et Hanus comme source du narrowing de K7PL (#356), ou homonymie avec le narrowing par domaines et la synthèse de trous (#361) ; variables libres déclarées et résiduation sans contrepartie","C2 et C3","déclaration-seule ; aucune trace du langage ; theory-sources.md:184 de #356 ; spec/Spec/Refs/GlossList.lean:353 à ee7cc707",Influences déclarées vers K7PL
Datalog,influence déclarée,"trace : plus petit point fixe sur treillis fini, monotonie par les types, évaluation semi-naïve, négation stratifiée vérifiée à la compilation, provenance par semi-anneaux ; arithmétique entière non bornée écartée","C3 requête, arènes C1, acteur C2","spec-prose ; ee7cc707 spec/Spec/C2/AdjunctionsAndEnrichment.lean:379 et :433 ; C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean:35 ; VOC-2026-10-27-048 et VOC-2026-10-27-079 ; EdA:7145",Influences déclarées vers K7PL
Datafun,influence de conception,"monotonie déclarée et vérifiée par le grade ; présentation à deux zones écartée ; fix primitive","C3 point fixe","spec-prose ; 4e4a401e spec/Spec/C2/AdjunctionsAndEnrichment.lean:104 ; wiki/primitives.md:510","Ancrages de la spécification et de l'historique, recherche du 31 décembre 2026"
programmation logique linéaire,influence de conception,"schéma soustractif de gestion des ressources pour la complétion des trous","C3 synthèse","spec-prose ; ee7cc707 spec/Spec/C3/OpenStructuresEffectsAndMetatheory.lean:180, par Hughes et Orchard 2021","Ancrages de la spécification et de l'historique, recherche du 31 décembre 2026"
modèle de contraintes concurrentes de Saraswat,comparaison déclarée,"calcul ρ de Niehren et Müller : le système trivial de contraintes comme fragment du π asynchrone polyadique, canaux linéaires à justifier","C2 services","spec-prose à #352 seulement ; ee7cc707 spec/Spec/C4/UnderlyingProcessCalculus.lean:43","Ancrages de la spécification et de l'historique, recherche du 31 décembre 2026"
Constraint Handling Rules,contraste,"règles à plusieurs têtes en choix engagé, propagation et simplification","C2 règles","hors-spec-seulement ; 31e10576 wiki/questions.md:7524 et :7760, carte Q-FRM-007 retirée, dossier des règles à venir (VOC-2026-11-14-008)","Ancrages de la spécification et de l'historique, recherche du 31 décembre 2026"
SQL,influence déclarée,"trace : étiquette sql d'après le SQL standard, trous passés en paramètres, forme de couche 3 limitée aux requêtes stratifiables ; dialectes écartés","C2 littéraux, C3 requête","spec-prose ; C5/UniversalSExpressions.lean:283 aux deux têtes ; VOC-2026-10-27-075",Influences déclarées vers K7PL
```

## 5. Open questions and human actions

1. HUMAN ACTION REQUIRED (narrowing). Which reading, or several named senses: A functional-logic (#356), B CLP
   domain narrowing or homonym (#361), C type narrowing in branches, D type- and grade-directed synthesis? Related:
   P2 says « sans recherche », P3 « une recherche de preuve ». Any citation or rewording is a `spec/` change.
2. HUMAN ACTION REQUIRED (Janus, ECL). Confirm the corrected relations (§4.3), or keep the reversible Janus as a
   second entity if replay is the wanted filiation.
3. HUMAN ACTION REQUIRED (data). Merge the two Saraswat entities; source the Prolog foundation edges; say whether
   Datafun, CHR, Mercury, linear logic programming and the ρ comparison become rows, and whether the new
   `origine` value is accepted.
4. HUMAN ACTION REQUIRED (sources). The Datalog corpus of EdA:7143 (`datalog.pdf`, 44 entries) and
   `corpus/datalog.txt` are not in the repository; they are the main primary trace of the author's Datalog study.
   Deposit, or record their absence.
5. Open (#356). No row for Robinson unification, resolution or Horn clauses, Codd, CLP, concurrent constraint
   programming (beyond ρ), the I/O model of linear logic programming, or anti-unification
   (#352 `C5/WhatAMacroDeclares.lean:31`); candidates in §1.1, unchecked for fit.
6. Open (#335). The rules-and-deduction dossier (Q-DOS-002, chosen VOC-2026-11-14-008) is not written; where a
   rule lives (layer 2 observer, layer 3 fixpoint) is the author's to settle there.
7. Open. Saraswat, Janus, AKL, Parlog, FGHC, CLAIRE, LAURE, OPS5, SPARQL, RDQL, SquishQL, Cypher, GQL, XPath,
   ECL, Analytica: « déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux disponibles ».
   The « témoin des cent langages » remains the only lead (#361 README).
8. Open (Lean). Tantow et al., « Verifying Datalog Reasoning with Lean » (unread holding), against the note that a
   stratified Datalog engine is « absent de l'écosystème ».
9. Open. Formulog and Flix as unread neighbours of « deductive extension + solver ».
10. Not checked: the content of every RECORD-ONLY paper; Hughes and Orchard's citations; the SEQUEL and Datalog
   dates; Fay 1979, Cleary 1987, Codd 1972, Howard–Matheson 1984; bddbddb's naming; FGHC as a subset of GHC; a
   primary source for Mercury.
