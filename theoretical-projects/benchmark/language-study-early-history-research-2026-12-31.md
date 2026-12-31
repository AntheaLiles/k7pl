<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Early history of the language study (August to September 2026)

> **Provenance.** An AI assistant prepared this research on 31 December 2026, at the author's request
> (« L'historique de l'étude des langage est à chercher dans les premiers commits du projet »). Every recommendation is a proposal for the author to ratify; nothing here is decided.
> Local working paths were replaced by the branch and commit they denote. The *declared-only list* is the
> 33 languages of [`genealogy-data/language.csv`](genealogy-data/language.csv) whose evidence is
> « déclaration-seule », joined with their rows in `relation_k7pl.csv` and `language_origin.csv`, in
> code-point order of names; it was extracted for this research and is not committed. Helper scripts are
> not committed either; each computed figure states what it was computed from.

Research report. Read-only. Source: the repository's history at commit `93468086` (2026-10-01, « docs: ranger les notes, relectures et artefacts du dossier de travail »). Every `file:line` below is at `93468086` unless another commit or checkout is named.

## 0. Scope, conventions and why earlier research missed these traces

**Labels.** *Fact* means observed in the file at the line cited. *Interpretation* is my reading. *Proposal* is a recommendation that nobody has decided.

**Quotes.** Text inside « » is verbatim. Bold and italic markers are dropped, and cuts are shown as `…`. Where the files give the author's personal first name, I write `[l'auteur]` in the quote. The early folder and the December 2026 benchmark notes use two different first names for the person who decides. I replace both and do not interpret the difference. My own prose is in English.

**Corpus voice (Interpretation).** The header of `docs/recherche/corpus.md:5` says « Les synthèses et les analyses sont celles de l'auteur. » But the fiches are written by a first-person « je » that names the author in the third person, for example « Ce recensement corrige un chiffre que j'avais donné trop bas » (`corpus.md:21`) and « Correction d'[l'auteur] » (`corpus.md:292`). I therefore separate three voices:
- **author**: words or decisions that the text explicitly attributes to the author;
- **fiche**: the drafting voice, probably an assistant, which the header attributes to the author;
- **source**: a quoted third party, such as a paper or a forum post. The corpus has translated these quotes into French.

**Library holdings are not readings (Fact).** `archives/outillage-org/donnees/arcs.json` is produced by `archives/outillage-org/outils/corpus.py:180-244`. It sorts the Zotero library by keyword and date (arc H = any item before 1995 or matching retrospective keywords). A key in `arcs.json` shows that the library holds the item, not that anyone read it. I report such keys as "holding (unread)".

**Published works.** A published work named by the corpus is given as the corpus gives it and is RECORD-ONLY: I did not check it.

**Why these traces were invisible (Fact).**
- The Sushi annex carried the AWK/sed passage into the Verso spec at `72ed0100:spec/Spec/AnnexeC.lean:36-40`. Commit `d84021fd` (2026-10-06, « chore(tooling): extract BCD prototypes ») removed it from `spec/`. `d84021fd:docs/migration/L1-ANNEXES-EXTRACTION.md:42` then reclassified the combinators « comme propositions d'outillage, et non comme primitives ».
- Commit `6f883465` (2026-10-25, « docs: consolidate documentation into wiki and close docs ») deleted the early folder from main, including `docs/research/corpus.md` (8,236 lines), `docs/method/protocole.md`, `docs/method/doctrine.md` and `docs/archives/manuscrit-org/*`.
- At main `HEAD` (`4e4a401e`), none of these strings appear in `wiki/` or `theoretical-projects/`: `Forsp`, `Winkler`, `langage frère`, `Gambit-C`, `convention de casse`, `DO15I`, `cent langages`, `Bone Lisp`, `stream-awk`.

*Interpretation.* The status « déclaration-seule » is defined relative to « le périmètre lu ». The December pilot defines it as « un nom déclaré par [l'auteur] sans trace trouvée dans le périmètre lu » (the branch of #361 at `40ff157b`, `theoretical-projects/benchmark/genealogy-annex-pilot-2026-12-27.md:50`). That status stays correct for the current head. It is wrong as a historical claim of "no trace ever" for the 10 names listed in §3.

---

## 1. Chronology and method of the language study

### 1.1 Timeline reconstructed from dated sections (Fact unless marked)

| Date (2026) | Event | Evidence |
|---|---|---|
| before 7 Aug (undated) | **T-57 exploration**: an ordered list of entries (« l'ordre arrêté de T-57 »), a « fil TXR », a « témoin des cent langages » and an analysis instrument with an « axe B ». No date for T-57 appears in the deposit. | `corpus.md:5784-5785`, `8226`, `6882` |
| by 7 Aug | T-57 is already closed. Kamilalisp is filed as « matériau T-57 et T-58 … arrivé après la clôture de l'exploration ». *Interpretation:* T-57 closed on or before 7 August. | `corpus.md:6898` |
| 7 Aug | 29 articles on cognitive load and HCI « fournis le 7 août » (this is where REXX enters). The nine T-66 reflection sources are also « Fournies le 7 août » (this is where Forsp enters). The T-63/T-65 corpus is « cartographié le 7 août sans être lu ». | `corpus.md:6330`, `6866`; `docs/historique/2026-09-02-plan.md:130` |
| 10 Aug | Zotero loading list « T-68, 10 août 2026 » (primitives). | `docs/bibliographie/a-charger.md:27` |
| Aug (undated) | **T-63 forum threads and grey literature.** `OLD/chantier/litterature-grise.org` holds « 6 561 lignes et 154 sections de dépouillement : trente-cinq fils de discussion dépouillés selon une fiche unique conçue avant lecture … et une campagne autonome en trois phases ». That file is **not** in the deposit; only its distilled fiches are, at `corpus.md:5754-6330`. | `corpus.md:29` |
| 28 Aug | **Arc H** (« histoire, retours d'expérience, entretiens »): lots D–G of language histories are loaded during the day and night. The protocol, doctrine, questions, manques and plan files are dated 28 August. The same day brings the two withdrawn Oz comparisons, the transport rule, the APL2 rule, and « l'arc déclaré clos le 28 août ». | `a-charger.md:127-220`; `docs/methode/protocole.md:3`, `87-101`; `docs/historique/2026-09-02-plan.md:185` |
| 28 Aug | Census: « de l'ordre de cinq cents pièces » explored. | `corpus.md:19`, `31` |
| 31 Aug | Consistency check: the arc H questions were never carried into `questions.org` (« ÉCART À SIGNALER, TROUVÉ LE 31 AOÛT »). The arc G method is written « AVANT toute lecture de l'arc ». | `plan.md:185`; `docs/recherche/arc-g-methode.md:3` |
| 1 Sep | The author's manual pass over the RDF export (« APPORT DU 1er SEPTEMBRE »). | `corpus.md:35` |
| 2 Sep | Arc H is « RÉTRO-PORTÉ LE 2 SEPTEMBRE ». The nine remaining QH questions are mapped. The arc G names collection is done « par CATÉGORIE et non par langage ». The parallel-languages comparison is requested by the author. | `plan.md:187-189`; `docs/recherche/arc-g-collecte.md:3`; `docs/historique/2026-09-02-arbitrages.md:245-284` |
| 3 Sep | « L'ARC PASSE À 15 SUR 15 LE 3 SEPTEMBRE »; « ÉTAT AU 3 SEPTEMBRE » (a single inventory of 4,326 entries). | `plan.md:193`; `corpus.md:7-9` |
| 1 Oct | Deposit `93468086`. | git |
| 6 Oct / 25 Oct | Sushi annex removed from `spec/` (`d84021fd`); early folder deleted from main (`6f883465`). | git |

### 1.2 Method (Fact)

- **Five-agent protocol.** It governs « Les travaux de vérification contre la littérature, conduits par cinq agents dont les rôles sont fixés ci-dessous » (`protocole.md:11`). A1 « RÉSUMÉ FORMEL » is forbidden « toute comparaison avec K7PL ». A2 is the comparison matrix (`protocole.md:15`).
- **Grey literature.** Each piece is processed with one fiche « conçue avant lecture » (`corpus.md:29`). Every grey fiche is marked « non citable — sert l'instruction, pas la démonstration » (e.g. `corpus.md:6054`).
- **Arc H question set.** There are 15 QH questions (`docs/recherche/questions.md:1647-1805`):
  - QH-1 (`1647`): retired signature features;
  - QH-2 (`1657`): tooling;
  - QH-3 (`1667`): syntax change after adoption;
  - QH-4 (`1677`): glyph languages;
  - QH-5 (`1687`): resource-discipline languages;
  - QH-6 (`1697`): moded or three-layer languages;
  - …
  - QH-14 (`1785`): what kills a language.
- **What arc H yields** (`protocole.md:103-113`, « APRÈS ONZE PIÈCES »): a « PRÉCÉDENT », a « FACTURE » and an « ACQUIS ». It adds: « Les articles techniques donnent des théorèmes ; les rétrospectives donnent ces trois-là. »
- **The transport rule** (`protocole.md:87-91`). Author quote: « Les mots sont effectivement très proches mais le CONTEXTE est hyper important pour bien évaluer leur poids. » — « [l'auteur], 28 août » (`:89`). Rule: « AVANT DE TRANSPORTER UNE LEÇON D'UN LANGAGE À K7PL, VÉRIFIER QUE L'OBJET DONT ELLE PARLE FAIT CHEZ NOUS LE MÊME TRAVAIL. » (`:91`). The trigger was two Oz comparisons on 28 August (see §3, Oz). `docs/methode/doctrine.md:178-184` counts « six occurrences » of the transport fault and then a seventh on 2 September.
- **The APL2 rule** (`protocole.md:97`), « ajoutée le 28 août »: « DEVANT UN CAS QU'UNE RÈGLE NE COUVRE PAS, CHERCHER D'ABORD LA MESURE QUI RENDRAIT LA RÈGLE INUTILE. »
- **The hundred-languages witness.** It is cited twice as a T-57 witness: Tcl « beau dans sa simplicité » and Rebol « minuscule mais puissant, qui n'a pas tout à fait pris » (`corpus.md:5785`). It also appears as strengthening evidence for the falsification of the notation arc (`corpus.md:8230`). Its per-language notes « existent une par entrée et ne sont pas lues. C'est le gisement le mieux identifié et le moins coûteux. » (`corpus.md:8214`). *Fact:* the deposit never identifies the witness. I do not guess what it is.

### 1.3 What the corpus was for (Fact, with attribution)

- **Notation and adoption questions P-1…P-5, T-61 (elegance), T-58 (glyphs) and the "falsification d'arc".**
  - Adoption: four witnesses show that design quality does not predict adoption (`corpus.md:5780-5789`). The fiche concludes: « aucune des trois ne prédit l'adoption ».
  - Elegance criteria « tous chiffrables » (`corpus.md:6224-6230`). One of them: « le volume de la spécification — Scheme en sept pages, l'inférence de ML en une, TXR en 951 ».
- **Grounding the postulates and the "distillation" method in language histories.** Author reading, `doctrine.md:133-141` (« lecture d'[l'auteur] »):
  - « l'approche par DISTILLATION est pertinente — trois précédents indépendants le disent »;
  - « le refus de l'objet au profit de FP + catégories + λΠ + grades ».
- **Arc H's net product** (`plan.md:185`): « quatre critères de tri indépendants, tirés de quatre langages différents … Trois précédents pour la méthode de distillation, six appuis pour le postulat d'autonomie physique, un ancêtre de 1970 pour trois des quatre postulats ».

---

## 2. Every language the early folder names, grouped by the roles the corpus uses

Voice key: **A** = attributed to the author; **F** = fiche (drafting voice); **S** = quoted source; **M** = manuscript (Org source of the normative text).

### 2.1 Manuscript « filiations », « héritage », « emprunt » (M)

| Language(s) | Role in the text | Location |
|---|---|---|
| Lisp tradition; « TXR Lisp, Gerbil, LFE » | taken: « la syntaxe parenthésée de la couche 2 doit plus précisément aux Lisps applicatifs modernes » | `archives/manuscrit-org/chapitres/c5-syntaxe.org:32` |
| APL → BQN → Uiua | taken: « les glyphes tacites de la couche 3, hérités à travers APL puis BQN et Uiua » | `c5-syntaxe.org:32`; `K7_Semantique.org:1533`, `1569` |
| Forth / Factor | taken: « la notation tacite héritée de la tradition Forth/Factor » | `c4-automates.org:48` |
| Clean | taken: « Cette unicité, empruntée à Clean » | `c3-types.org:124` |
| Hewitt actors, Pony | « Trois filiations se rejoignent ici » | `c4-automates.org:61` |
| Futhark, Idris; liquid types | « Deux filiations gouvernent cette section » (liquid types) | `c3-types.org:186-188` |
| Elm, React | FRP lineage: « la famille dont Elm et React ont fait une pratique courante » | `c7-integration.org:9` |
| GEDANKEN (Reynolds 1970) | ancestor: « un ancêtre plus ancien qu'on ne l'attendrait » | `c1-prolegomenes.org:124` |
| Cyclone, C++11, Rust, Linear Lisp, Clean, Alms | comparison (resource systems) | `c1-prolegomenes.org:61` |
| Granule, DFuzz, OCaml modes | comparison / precedent | `c1:165`, `c3:9`, `c3:73`, `c6-compilation.org:36` |
| Rust, Zig | comparison (memory without GC) | `c4-automates.org:140` |
| Terra | model | `c5-syntaxe.org:99` |
| C, Perl, Java (Stefik measure) | contrast: C-style syntax loses its support | `c5-syntaxe.org:14` |
| reader macros (Lisp) | **rejected**: « une macro de lecture les rend dépendants du programme lu » | `c5-syntaxe.org:10` |
| Rust, Elm, Roc | error-message models | `K7_Errors.org:7` |
| Agda, Idris, Hazel | typed holes | `K7_LSP_REPL.org:40` |
| `sed`, `awk`, `xargs` | **replaced** by stream combinators on R-expressions | `K7_Sushi.org:7` |
| Nushell, PowerShell, Elvish, jq, Miller; Nix, Guix, Unison | « À explorer pour un futur état de l'art » | `K7_Sushi.org:9`; `K7_Sugoi.org:11` |
| SML | comparison | `c6-compilation.org:109` |

### 2.2 Arc H language histories: « précédent / facture / acquis » (F, from S; RECORD-ONLY)

All of these fiches are in `corpus.md:64-424` (« LES RÉFÉRENCES À CITER »).

- **GEDANKEN.** Reynolds 1970 is the ancestor of the postulates (`corpus.md:66-92`).
- **Haskell.** Hudak et al. 2007: the space cost of laziness supports P3; hierarchical names are borrowed from Java (`94-130`).
- **Standard ML.**
  - Berry 1993: the library (`134-160`).
  - Appel 1993, a critique (`162-184`). Line `180` holds the **Prolog** case convention (see §3).
  - MacQueen et al. 2020: the « Bare » language, a precedent for T-68 (`186-216`).
- **Scheme.** Clinger & Wand on hygienic macros: Rabbit 1977 and R7RS (`218-240`).
- **Clojure.** Hickey 2020 (`242-272`):
  - reader macros are refused: « de tels langages sont des îles »;
  - adoption through hosting;
  - the transducers regret;
  - macro error messages.
- **Oz.** Van Roy et al. 2020, HOPL IV (`274-292`); see §3.
- **Common LISP.** Brooks & Gabriel 1984 (`294-308`).
- **F#.** Syme 2020: `async { }` is the precedent for the regime delimiter; it spread to C#, TypeScript, Kotlin, Python, Java and JS (`310-328`; `a-charger.md:184`).
- **APL2 and APL.** Brown 1985 on binding strength (`330-352`); Saal 1978, an APL compiler (`354-368`).
- **SNOBOL4.** Griswold 1974 (`370-384`): « Même symptôme que la verbosité d'Oz sur la lambda » (`384`). Also Griswold's history of SNOBOL (`394-404`).
- **Groovy.** King 2020: user-defined operators refused (`406-424`).
- **HOPL 1978 transcripts** (`386-392`): marked LU nil.

### 2.3 QH questions: languages as named cases (F)

- QH-1 (`questions.md:1647`): Haskell, SML, APL. « ce qui se retire n'est presque jamais un TRAIT, c'est une PROMESSE ».
- QH-3 (`1667`): APL2.
- QH-4 (`1677`): « APL, J, K, BQN, Uiua ».
- QH-5 (`1687`): « Cyclone, Rust, Clean, Alms, Mercury ». The corpus gap is confirmed in `docs/recherche/manques.md:171-193`.
- QH-6 (`1697`): OCaml modes, Haskell, Idris, Granule.
- QH-11 (`1751`): COBOL migrations.
- QH-13 (`1775`): Haskell, SML, Clojure, F#.
- QH-14 (`1785`): IBM's 1969 unbundling, Algol 60, PL/I.

### 2.4 Grey-literature witnesses: T-57, T-63, the campaign (F quoting S; non-citable)

All lines are in `corpus.md`.

**Adoption and elegance.**
- TXR and the « témoin des cent langages », with Tcl and Rebol (`5784-5785`).
- Lisp: « du côté « bien pensé et inemployé » » (`5789`).
- Ruby: aesthetic adoption, « Ruby gagne le deuxième registre et perd le troisième ».
- Ada: « remporte le vote esthétique et n'est pas employé ».
- Python and Java (`6111-6139`).

**Comparisons.**
- The Slap chimera of APL/J/K, Rust, Lisp/Forth, C/Zig and Elm/Roc: « les cinq engagements de K7PL » (`5827-5876`).
- Futhark (`5878-5904`).
- C `char a[..]` (`5906-5918`).
- Common Lisp (`5932-5954`).
- C3 (`5956`).
- Rust gamedev (`5984`).

**Notation damage.**
- **Fortran** (`6072`). Fortress is a precedent for V-3, but « Le projet a été abandonné » (`6077`).
- Koneko: the identifier rule (`6066`).

**Boundaries and governance.**
- Elm: the closed border; Coalton: escape allowed with a promise (`6147`).
- Hare: a parody (`6150-6156`).
- Go: error handling (`6158`).
- RethinkDB, and « We can do better than SQL » (`6188-6194`).

**Alternative Lisp syntaxes, all failed.**
- Readable lists M-expressions, IACL2 and **Dylan** (`6220`).
- One forum comment lists SRFI-49, **Dylan** / Marlais Dylan, **Gambit-C** `six` and Bigloo's ML-like syntax: « CINQ TENTATIVES NOMMÉES, ET UNE SEULE A SURVÉCU EN CHANGEANT DE LANGAGE — Dylan. » (`8106`).
- R6RS/R7RS: the community split (`8108-8110`).

**Targets for future search.** « Ada, Smalltalk, Forth, Rebol, APL » (`8212`); Bone Lisp (`8226`).

**Concatenative and stack languages in the notation debate.** « la pile de Koneko », « les mots-clés de Cognate » (`6443`).

### 2.5 Cognitive-load corpus (7 Aug), T-66 reflection (7 Aug), T-58 glyphs (F, S)

- **REXX.** Winkler & Flatscher, CECIIS 2023 (`corpus.md:6345`, `6607-6621`); see §3.
- **Quorum, Python, Ruby.** The Stefik measure (`corpus.md:2334`).
- **T-66** (`corpus.md:6864-6946`):
  - **Forsp** (`6880-6882`);
  - April, APL as a Common Lisp macro library (`6884`);
  - Raku slangs (`6888-6890`);
  - Kamilalisp (`6896-6898`);
  - Odersky et al., « Classifying Capabilities » (`6908`, no language named);
  - Tcl reflection (`6936-6941`);
  - Haskell typeclass metaprogramming; Racket and Hackett (`6946`, `6980`);
  - Java (`7012`).
- **T-58** (`corpus.md:7098-7490`): BQN (Lochbaum), the Uiua design page, and the history of APL (Iverson, Falkoff, Hui & Kromberg). Also k as ASCII (`7467`) and J (`7490`).
- **Reflection** (`corpus.md:7592-7700`): 3-Lisp (Smith 1984).

### 2.6 Comparisons requested by the author (A asks, F answers)

- « Question d'[l'auteur] : comment Go et les autres bornent-ils le flux, et avec combien de mots ? » (`docs/historique/2026-09-02-arbitrages.md:247`). The answer covers Go, Erlang, Rust async, Java Loom, Kotlin, C++20 coroutines, Embassy, and Idris 1 versus Idris 2.
- Verdict: « L'argument « Go n'a qu'un mot, donc K7PL peut n'en avoir qu'un » NE SE TRANSPORTE PAS tel quel » (`:280`), and « Le bon transport n'est donc pas Go, c'est Idris » (`:282`).

### 2.7 Arc G naming corpus (F)

- « La doctrine en nomme huit : APL, BQN, Uiua, Scheme, ML, Haskell, Clojure, Rust. » (`docs/recherche/arc-g-methode.md:90`).
- Availability counts: APL 43, Scheme/Lisp 178, Haskell 105, ML/OCaml 33, Rust 26, Forth/Factor 25, Clojure 3, BQN zero, Uiua zero (`arc-g-methode.md:96-104`).
- « BQN et Uiua sont absents du fonds » (`arc-g-collecte.md:15`).
- Naming per primitive draws on Scheme, Clojure, Common Lisp, SML and Oz: « Oz a échoué en partie sur la verbosité de sa lambda » (`docs/suivi/primitives.md:19-22`).

### 2.8 Withdrawn comparisons: transport faults (A corrects, F records)

- The three delimiter pairs of Oz, and Oz's syntax threshold (`corpus.md:290-292`; `protocole.md:91`; `doctrine.md:182`).
- Clojure's delimiters: « Comme chez Oz, les mêmes paires font un travail différent du nôtre. » (`corpus.md:260`).

None of the 33 names belongs to the eight arc G languages, the six arc H fiches loaded on 28 August, or the QH case lists (*Fact*, by the scans in §3).

---

## 3. The 33 names (plus Oz/Mozart): every trace in the early folder

Method (Fact):
- Whole-word scans of the 33 names at `93468086`, both case-sensitive and case-insensitive, over `docs/` and `archives/`.
- Each hit was then read in context.
- `arcs.json` holdings were checked separately. None of the keys below is cited anywhere else in the deposit.

False positives discarded:
- `CLAIRE` is the French adjective in « ELLE EST CLAIRE » (`corpus.md:6555`).
- `Red` is part of « Redéfinition » (`docs/historique/2026-09-05-cascade-polices.md:44`).
- `Curry` is Curry-Howard and « curryfication » (`corpus.md:150`, `1064`).
- `sed` is a shell tool in `archives/outillage-org/Makefile:46` and `docs/journal/2026-09-07-passe-theoremes.md:64`.
- « magicien d'Oz » is the Wizard-of-Oz method (`corpus.md:6216`, `6277`, `6355`).
- The bibliography keys `pitchanathanFalconScalableAnalytical2024` and `cyphertSolvablePolynomialIdeals2024` (`arcs.json:657`, `1057`) are not Analytica or Cypher.
- `flakeVerilogHDLIts2020` (`arcs.json:3165`) is Verilog, not Verilisp.

### 3.1 Names with a real early trace

**AWK and sed (ed is not named).**
- *Fact:*
  - The manuscript annex E (Sushi) says: « Les utilitaires POSIX usuels — ~sed~, ~awk~, ~xargs~ — y sont remplacés par des combinateurs de flux (~stream-sed~, ~stream-awk~, ~spawn-fibrilles~) opérant directement sur les R-expressions du chapitre 4 … Un filtre shell n'est ainsi qu'un motif compilé en automate, avec les mêmes garanties de terminaison et de complexité que n'importe quel usage de ~match~ en couche 3. » (`archives/manuscrit-org/K7_Sushi.org:7`)
  - The passage was normative spec prose at `72ed0100:spec/Spec/AnnexeC.lean:36-40` until `d84021fd` (2026-10-06).
- Who: M, the normative text in its Org state.
- Mechanism: awk and sed are taken as stream-and-pattern tools and **replaced**. Their pattern/address role becomes R-expressions compiled to automata.
- *Interpretation:* this is the strongest early trace among the 33. It directly supports the declared relation « ed/sed … ancestor of R-expressions » and the AWK trait « flux de lignes, champs et motifs ». The relation is "replaced by", not "descends from". `ed` has no trace.

**Forsp.**
- *Fact:* T-66 fiche, sources « Fournies le 7 août » (`corpus.md:6866`), at `corpus.md:6880-6882`:
  - heading: « FORSP — le minimum de formes spéciales, et l'axe B de T-57 par une autre porte »;
  - source: « Anthony Bonkoski, xorvoid.com — Forth + Lisp » (RECORD-ONLY);
  - counts: « 3 formes spéciales syntaxiques seulement : `'` `^` `$` ; 1 seule forme spéciale à l'évaluation : `quote` ; 10 fonctions primitives pour s'auto-implémenter »;
  - phases: « le couple `thunk` / `force` de l'appel par poussée de valeur est une distinction de PHASES portée par une parenthèse, sans tour et sans niveau. « `force` n'est pas une primitive » »;
  - « Sert aussi T-61 : la réimplantabilité, avec deux chiffres. »
- Who: F, quoting S.
- Lesson: a minimum of special forms; CBPV thunk/force as a phase distinction relevant to question 16 (the phase tower); reimplementability as an elegance criterion.

**Fortran.**
- *Fact:*
  - Microfeatures thread: « Le fil rapporte l'anecdote du Fortran, où les espaces sont ignorées : `DO 15 I = 1.100` au lieu de `DO 15 I = 1,100` est lu comme une affectation à une variable `DO15I`, et la sonde est perdue. Un défaut de notation avec une conséquence nommée et catastrophique. » (`corpus.md:6072`)
  - It is reused as evidence for the falsification of the notation arc: « les espaces du Fortran » (`corpus.md:8230`).
  - Holdings (unread): `backusFORTRANAutomaticCoding1957` (`arcs.json:844`, `3027`); `allenTechnologicalReviewFORTRAN1982` (`1766`, `3011`); `wexelblatHISTORYFORTRANII1981` (`3475`); `reidHistoryCoarraysSPMD` (`3372`).
- Who: F, from a forum thread (S).
- Lesson: whitespace significance in identifiers (P-3). This is a contrast. It is unrelated to the declared array, aliasing and parallelism trait.

**Prolog.**
- *Fact:*
  - Appel 1993 fiche: « un constructeur mal orthographié est accepté par le compilateur. Le remède connu est la convention de casse de Prolog, adoptée par Haskell. Règle générale : là où deux espaces de noms se recouvrent sans que le langage les sépare, une faute de frappe devient un programme bien typé. » (`corpus.md:180`)
  - Holdings (unread): `colmerauerIntroductionPrologIII` (`arcs.json:3122`), `colmerauerProlog10Figures1985` (`3123`), `kowalskiEarlyYearsLogic1988` (`3273`), `warrenPrologLanguageIts` (`3464`), `colmerauerPrologSessionChair` (`1373`).
- Who: F, from S (RECORD-ONLY).
- Lesson: a lexical separation of namespaces, recorded as a general rule. The line does not say that K7PL adopts it.

**REXX.**
- *Fact:*
  - Listed: « Cognitive Load in Programming Education: Easing the Burden on Beginners with REXX », Winkler et Flatscher — « cite Stefik et Siebert » (`corpus.md:6345`).
  - The fiche is at `6607-6621`. The source is « Till Winkler, Rony G. Flatscher, … CECIIS 2023 » (`6609`, RECORD-ONLY).
  - Its rules: the word over the misused abbreviation (`repeat` versus `for`), and `=` over `==` (`6613-6614`).
  - Its general rule: « un langage intuitif devrait être conçu de sorte que les connaissances antérieures NON informatiques puissent s'appliquer comme prévu » (`6616`).
  - The fiche derives its own rule: « EMPRUNTER AUX SCHÉMAS UNIVERSELLEMENT PARTAGÉS — mathématiques, notation musicale, typographie —, FORGER LE RESTE, ET N'EMPRUNTER À L'ANGLAIS COURANT QU'EN DERNIER RECOURS » (`6621`), « avec la mention que c'est une déduction du projet et non une conclusion citée ».
- Who: F, from S.
- Lesson: lexicon and beginner readability. REXX is the vehicle of the paper. No REXX mechanism (`parse` templates) is discussed.

**Elixir.**
- *Fact:* in the Oz history fiche, under « Changer de syntaxe après adoption »: « Le remède connu est un langage frère sur la même machine — Elixir sur la machine d'Erlang — et non une révision en place. Répond à QH-3. » (`corpus.md:288`)
- Who: F, summarising Van Roy et al. 2020 (RECORD-ONLY; I did not check whether the source says this).
- Lesson: a syntax change after adoption is handled by a sibling language on the same VM. This is not about macros, BEAM actors or the pin operator.

**Dylan.**
- *Fact:*
  - « Le projet Readable nomme les tentatives ratées de rendre Lisp lisible — M-expressions, IACL2, Dylan — et la cause : elles n'étaient ni génériques ni homoiconiques. » (`corpus.md:6220`)
  - A forum comment: « divers dialectes de Scheme qui ont fini par se muer en des choses comme Dylan … » The fiche adds: « CINQ TENTATIVES NOMMÉES, ET UNE SEULE A SURVÉCU EN CHANGEANT DE LANGAGE — Dylan. » (`corpus.md:8106`)
- Who: S, then F.
- Lesson: a contrast for adopting an alternative notation in a Lisp. The fiche turns it into « pression de falsification » for P-2 (the glyph/alias pair).

**Gambit Scheme.**
- *Fact:*
  - The same comment: « Divers Scheme ont également inclus des syntaxes ALTERNATIVES : `six` dans Gambit-C me vient immédiatement à l'esprit. » (`corpus.md:8106`)
  - The fiche concludes: « C'EST LE COÛT D'ENTRÉE NUL QUI EXPLIQUE LE TAUX DE SURVIE NUL » (`8106`).
  - Indirect only: Gerbil, which is built on Gambit, appears among the « Lisps applicatifs modernes » (`c5-syntaxe.org:32`).
- Who: S, then F.
- Lesson: a contrast on alternative syntaxes. This is not compilation to native code or continuations.

**Rebol (the family of Red; Red and Red/System are not named).**
- *Fact:*
  - « T-57, témoin des cent langages — … Rebol « minuscule mais puissant, qui n'a pas tout à fait pris » » (`corpus.md:5785`).
  - Search target: « fils de discussion sur des langages admirés et peu employés — Ada, Smalltalk, Forth, Rebol, APL » (`corpus.md:8212`).
- Who: F, quoting the witness (S).
- Lesson: the adoption paradox. Nothing about dialecting or a system-level dialect.

### 3.2 Names with no name trace, but holdings, a shared term or a concept

- **Simula.**
  - No prose mention.
  - Holdings (unread): `dahlSIMULAALGOLbasedSimulation1966` (`arcs.json:3132`), `wexelblatDEVELOPMENTSIMULALANGUAGES1981` (`3474`), `kristennygaardTranscriptPresentationSIMULA` (`1477`).
  - Term only: « Les flux infinis de la couche 2 (~@:stream~) sont des semicoroutines asymétriques » (`c4-automates.org:52`). This is the same term-level trace that the earlier report found in main.
  - Context (A): « le refus de l'objet au profit de FP + catégories + λΠ + grades » (`doctrine.md:139`).
  - *Interpretation:* the author's reading refuses the object half of a Simula filiation. Only the coroutine half has a term.
- **Scala.**
  - Not named.
  - « ODERSKY ET AL., « CLASSIFYING CAPABILITIES » — à T-64 et à la mécanisation » (`corpus.md:6908`): « Touche notre système d'effets ».
  - Holdings: `giarrussoScalaStepbystepSoundness2020` (`arcs.json:452`), `oderskyPuttingTypeAnnotations` (`1704`).
- **Soufflé.**
  - Not named.
  - The Datalog concept only: « l'extension Datalog envisagée au chapitre 4 » is declared « hors périmètre » (`c4-automates.org:379`).
  - `cite:@zhaoEvaluatingDatalogSemirings2024` (`c2-fondements.org:51`).
  - A segmented Datalog dossier, unread: « LU: nil » (`corpus.md:4120-4152`).
- **Joy.** Not named. The concatenative family appears as « tradition Forth/Factor » (`c4-automates.org:48`), together with Koneko and Cognate (`corpus.md:6443`) and Forsp.
- **Kap.** Not named. The APL family is everywhere (QH-4, T-58, April).
- **Curry.** Not named. « narrowing » is a K7PL concept (`K7_LSP_REPL.org:7`, `c3-types.org:186`, `K7PL-glossary.org:78`), and it is a homonym.

### 3.3 None found

Alef, Analytica, Ballerina, CLAIRE, Chapel, Cypher, ECL, Eiffel, Janus, Logo, MultiLisp, Nim, GCC RTL, Red/System as distinct from Rebol, SPARQL, TRAC, Tea, Verilisp, and `ed` as distinct from `sed`.

These mechanism keywords were also searched and none was found: tortue/turtle, Papert, Plan 9, Newsqueak, PGAS, coarray (outside holdings), réversible (outside tooling), Rochkind, Halstead, `pcall`.

### 3.4 Oz / Mozart

- *Fact:*
  - **Arc H fiche:** `vanroyHistoryOzMultiparadigm2020`, HOPL IV, « 10.1145/3386333 (à vérifier) », marked « LU: t » (`corpus.md:274-276`). RECORD-ONLY.
  - **Explicitness:** « Quatre opérations rendues implicites au départ ont été retirées après usage : la concurrence, l'état mutable, la paresse, la recherche. … C'est P3, tiré d'un retour d'expérience de trente ans. » (`:280`)
  - **Implementer and theoretician:** « K7PL est théoricien seul. R-42 se précise » (`:282-284`).
  - **Sibling language:** the Elixir remedy (`:288`).
  - **Two comparisons withdrawn on 28 August:** « Les trois paires de délimiteurs d'Oz servent des constructeurs de données … R-44 est retirée avec son motif. … Oz inventait sa forme, K7PL hérite de celle de Lisp. Correction d'[l'auteur] : les mots sont proches, le contexte décide de leur poids. » (`:290-292`)
  - These withdrawals are the stated origin of the transport rule (`protocole.md:91`) and the first two of the six transport faults (`doctrine.md:182`).
  - **Family:** the Clojure fiche says « Avec Oz, cela fait deux Lisps hors du courant majoritaire, deux issues opposées » (`corpus.md:248`).
  - **Lambda verbosity:** `corpus.md:384` and `docs/suivi/primitives.md:19`.
  - **Holdings:** `vanroy19831993WonderYears1994` (`arcs.json:3444`), `haridiOverviewDesignDistributed1997` (`1432`), `vanroyMobileObjectsDistributed1997` (`1598`).
  - **Mozart:** no hit.
- *Interpretation:* Oz is the best-documented language study in the early folder and the methodological root of the transport rule. The fiche classes Oz among Lisps « hors du courant majoritaire ». That classification is the fiche's, unchecked. It matters for the family assignment in the identities report.

---

## 4. Comparison with the earlier reports' verdicts

The earlier reports are [`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md), [`declared-filiations-18-33-research-2026-12-31.md`](declared-filiations-18-33-research-2026-12-31.md) and [`identities-keys-families-research-2026-12-31.md`](identities-keys-families-research-2026-12-31.md).

*Fact:* those reports searched the current spec, the wiki, #352 and the benchmark data, not `93468086`. So "none found" there and a trace here are not in conflict.

| Name | Earlier verdict (as recorded) | Early history | Change |
|---|---|---|---|
| AWK | CORRECTED; counterpart only in the #335 wiki | Normative manuscript annex E names `awk`, replaced by `stream-awk` on R-expressions (`K7_Sushi.org:7`; `72ed0100:spec/Spec/AnnexeC.lean:36-40`) | **YES.** Not "declared only": it was spec prose until 2026-10-06. The mechanism is consistent with the earlier correction (patterns to automata); the relation is replacement. |
| ed / sed | CORRECTED (shared regex-to-automata ancestry; POSIX class names) | `sed` is named in the same passage; `ed` is absent | **YES for sed**, which corroborates the "ancestor of R-expressions" reading as replacement. **NO for ed.** |
| Forsp | CONFIRMED; none by name (CBPV link) | Read fiche by name, 7 Aug, CBPV thunk/force (`corpus.md:6880-6882`) | **YES.** Confirmation now has a dated reading. It adds two lessons: minimal special forms and phases without a tower. |
| Fortran | CONFIRMED; none by name | By name, a notation catastrophe (`corpus.md:6072`, `8230`); arc H holdings unread | **YES, with a different lesson** (whitespace or lexical, a contrast). The declared array trait still has no early trace. |
| Prolog | CORRECTED; wiki questions (non-linear patterns rejected) | Case convention as remedy (`corpus.md:180`); Prolog III and history holdings unread | **YES, with a different lesson** (namespace by case, recorded as a rule). The earlier "unification/CLP" correction is untouched. The Prolog III holding is relevant to the CLP reading but unread. |
| REXX | COUNTERPART ONLY IN THE WIKI (template parse) | Winkler & Flatscher fiche (`corpus.md:6345`, `6607-6621`) | **YES** in status: the early trace precedes the wiki. Different lesson: lexicon and beginner readability, not `parse`. |
| Elixir | CORRECTED; wiki only (pin approach) | Sibling-language remedy for syntax change (`corpus.md:288`) | **YES, with a different lesson.** The macros and actors trait is still untraced early. |
| Dylan | CORRECTED (sealing; contrast ERR-POL-001) | Failed or escaped readable-Lisp attempt (`corpus.md:6220`, `8106`) | **YES (adds a contrast)** on notation adoption. Sealing and dispatch are untraced early. |
| Gambit Scheme | CORRECTED; indirect via Gerbil | By name: Gambit-C's `six` alternative syntax (`corpus.md:8106`); Gerbil at `c5-syntaxe.org:32` | **YES**: indirect becomes direct by name, as a contrast (alternative syntax). The native-compilation and continuations trait is untraced early. |
| Red / Red/System (Rebol) | wiki only, second degree via Rebol | Rebol by name as an adoption-paradox witness (`corpus.md:5785`, `8212`) | **PARTIAL.** It strengthens the Rebol degree with an earlier trace. Red and Red/System are still none. |
| Simula | CORRECTED (term-level semicoroutine trace) | Same term (`c4-automates.org:52`); three Simula history holdings unread; object refused (`doctrine.md:139`) | **NO change in status.** Adds unread holdings and the author's refusal of objects (Interpretation: it bears on the object half). |
| Scala | CORRECTED via Odersky citation | Odersky capabilities fiche, Scala unnamed (`corpus.md:6908`) | **NO.** Corroborates the capabilities neighbourhood. |
| Soufflé | CONFIRMED / CORRECTED | Datalog concept only, extension declared out of scope (`c4-automates.org:379`) | **NO.** Concept-level context only. |
| Joy | CONFIRMED (lineage « tradition Forth/Factor ») | Same phrase (`c4-automates.org:48`) | **NO.** Same lineage, older location. |
| Kap | COUNTERPART ONLY IN THE WIKI | APL family only | **NO** |
| Curry | CORRECTED; none (hits are Haskell Curry) | narrowing as a K7PL concept only | **NO** |
| Alef, Analytica, Ballerina, CLAIRE, Chapel, Cypher, ECL, Eiffel, Janus, Logo, MultiLisp, Nim, GCC RTL, SPARQL, TRAC, Tea, Verilisp | as recorded (CORRECTED / NO COUNTERPART / CONFIRMED) | none found | **NO** |
| Oz / Mozart (extra) | identity Oz 3 / Mozart 1.4.0 | Largest early study; origin of the transport rule; « deux Lisps hors du courant majoritaire » | **No identity change.** Adds history, lessons and a family claim made by the fiche. |

*Interpretation.* Ten of the 33 names carry an early trace by name: AWK, sed, Forsp, Fortran, Prolog, REXX, Elixir, Dylan, Gambit, and Rebol for Red. In seven of them, the lesson the early folder draws is **not** the trait the December declaration assumes. The exceptions are AWK, sed and Forsp. This matches the transport rule itself: the early study took lessons about notation and adoption from these languages, not the mechanisms now attributed to them.

---

## 5. Origin of the list of 33 and of the genealogy idea

### 5.1 Facts

- **The list of 33 is not in the early folder.** No file at `93468086` lists the 65 or 33 names together, and 23 of the 33 have no trace at all.
- **The December benchmark notes date the list.** They give it as an author declaration:
  - « la généalogie déclarée par [l'auteur] compte 65 noms, dont 15 en prose de spec, 18 hors spec seulement et 32 en déclaration seule » (`genealogy-annex-proposal-2026-12-27.md:31`, `k7pl-benchmark@40ff157b`). It was later 33 (`genealogy-annex-pilot-2026-12-27.md:46`; the drift « 32 then 33 » is noted at `README.md:145`).
  - The same notes record the author's declared genesis: « plusieurs années de lecture de documentation, de livres et de blogs sur ce qui existait, puis une grande phase de comparaison » (`genealogy-annex-pilot-2026-12-27.md:34`).
- **The early folder holds three per-language objects that were never deposited.** They are the only places where a broad comparative list could have lived:
  1. « les notes par langage du témoin des cent langages, qui existent une par entrée et ne sont pas lues » (`corpus.md:8214`);
  2. « l'ordre arrêté de T-57 », whose only missing entry is « Bone Lisp » (`corpus.md:8226`);
  3. `OLD/chantier/litterature-grise.org`, with 6,561 lines and 154 sections (`corpus.md:29`). The fiches mention it; its content is not in the deposit.
- **Proto-genealogy vocabulary in the early folder.**
  - The manuscript uses « filiations » (`c3-types.org:186`, `c4-automates.org:61`), « hérités à travers APL puis BQN et Uiua » (`c5-syntaxe.org:32`), « tradition Forth/Factor » (`c4-automates.org:48`), « empruntée à Clean » (`c3-types.org:124`) and « un ancêtre » (`c1-prolegomenes.org:124`).
  - Arc H types each lesson as « PRÉCÉDENT / FACTURE / ACQUIS » (`protocole.md:103-113`).
  - The transport rule asks whether an object « fait chez nous le même travail » (`protocole.md:91`).
- **Not the origin: « trente-trois constructeurs ».** This is the count of K7PL term constructors (« neuf valeurs et vingt-quatre calculs », `plan.md:67`; `arc-g-methode.md:28`). It is a numeric coincidence. « trente-trois théorèmes » (`plan.md:253`) is also unrelated.

### 5.2 Interpretation

- The genealogy idea has early roots in three places: the manuscript's filiation sentences, arc H's typed lessons, and the transport rule. The rule's demand that a lesson do « le même travail » corresponds closely to the December annex's « Écart » and « Discriminant » annotations. That correspondence is my reading, not stated in either source.
- The list of 33 itself is a December 2026 author declaration. If it had a written source in August, the most plausible candidates are the per-language notes of the « témoin des cent langages » and the T-57 ordered list. Both are unread or undeposited, so this stays a hypothesis.
- The ten early traces cluster in text processing (AWK, sed, REXX), Lisp notation (Dylan, Gambit, Forsp) and adoption or notation witnesses (Fortran, Rebol, Prolog, Elixir). The early study entered these languages through notation and adoption, not through their semantic mechanisms.

### 5.3 Proposals (not decided)

1. Give the ten names in §3.1 a distinct trace status, for example "historical trace, pinned to `93468086`", rather than « déclaration-seule ». Keep the declared mechanism separate from the early lesson, as the transport rule requires.
2. **HUMAN ACTION REQUIRED.** Ask the author to identify the « témoin des cent langages », and to say whether `OLD/chantier/litterature-grise.org` (with the T-57 ordered list) still exists and can be deposited. Those are the only early objects that could explain the other 23 names.
3. Cite AWK and sed through `72ed0100:spec/Spec/AnnexeC.lean:36-40`, which was normative prose at the time. Also note its later reclassification as tooling (`d84021fd:docs/migration/L1-ANNEXES-EXTRACTION.md:42`).
4. Do not use « trente-trois constructeurs » as a source for the 33 names.

Status: **VERIFIED** for the file:line facts at `93468086` and the commits named. **HUMAN ACTION REQUIRED** for the witness's identity and the undeposited grey-literature file. **RECORD-ONLY** for every published work named.

---

## Summary table: the 33 names

| Name | Early trace (file:line at 93468086) | What it says | Changes the verdict? |
|---|---|---|---|
| AWK | `archives/manuscrit-org/K7_Sushi.org:7` (also `72ed0100:spec/Spec/AnnexeC.lean:36-40`) | `awk` replaced by `stream-awk` on R-expressions; « un motif compilé en automate » | **YES**: it was spec prose until 2026-10-06; the relation is replacement |
| Alef | none found | — | NO |
| Analytica | none found (`arcs.json:657` is a false positive) | — | NO |
| Ballerina | none found | — | NO |
| CLAIRE | none found (`corpus.md:6555` is the French adjective) | — | NO |
| Chapel | none found | — | NO |
| Curry (language) | none found (Curry-Howard and « curryfication » hits are false positives; narrowing is a K7PL concept) | — | NO |
| Cypher | none found (`arcs.json:1057` is a false positive) | — | NO |
| Dylan | `docs/recherche/corpus.md:6220`, `8106` | A failed readable-Lisp attempt; « une seule a survécu en changeant de langage » | **YES**: adds a contrast on notation adoption |
| ECL | none found | — | NO |
| Eiffel | none found (objects refused in general, `doctrine.md:139`) | — | NO |
| Elixir | `corpus.md:288` | A sibling language on the same VM as the remedy for syntax change (QH-3) | **YES**: different lesson from the wiki's pin |
| Forsp | `corpus.md:6880-6882` (sources of 7 Aug, `6866`) | 3+1 special forms, 10 primitives; CBPV thunk/force as phases without a tower; reimplementability | **YES**: CONFIRMED, now with a dated by-name reading |
| Fortran | `corpus.md:6072`, `8230`; holdings `arcs.json:844`, `1766`, `3372`, `3475` (unread) | Ignored spaces, `DO15I`: a notation catastrophe | **YES**: different lesson (lexical contrast) |
| Gambit Scheme | `corpus.md:8106`; Gerbil at `c5-syntaxe.org:32` | Gambit-C `six` alternative syntax, zero survival | **YES**: indirect becomes direct by name (contrast) |
| Janus | none found | — | NO |
| Joy | none by name; « tradition Forth/Factor » at `c4-automates.org:48` | concatenative lineage only | NO |
| Kap | none by name; APL family only | — | NO |
| Logo | none found | — | NO |
| MultiLisp | none found | — | NO |
| Nim | none found | — | NO |
| Prolog | `corpus.md:180`; holdings `arcs.json:1373`, `3122-3123`, `3273`, `3464` (unread) | The case convention separates constructors from variables | **YES**: different lesson (namespace by case) |
| REXX | `corpus.md:6345`, `6607-6621` | Winkler & Flatscher: notation rules for beginners, which lead to a lexicon rule | **YES**: the early trace precedes the wiki; different lesson |
| GCC RTL | none found | — | NO |
| Red / Red/System (Rebol) | Rebol only: `corpus.md:5785`, `8212` | Rebol « minuscule mais puissant, qui n'a pas tout à fait pris » (adoption paradox) | **PARTIAL**: Rebol trace is earlier; Red still none |
| SPARQL | none found | — | NO |
| Scala | none by name; Odersky capabilities at `corpus.md:6908`; holdings `arcs.json:452`, `1704` | Capabilities touch the effect system | NO (corroboration) |
| Simula | none by name; semicoroutine term at `c4-automates.org:52`; holdings `arcs.json:1477`, `3132`, `3474` (unread) | coroutine term only; objects refused (`doctrine.md:139`) | NO |
| Soufflé | none by name; Datalog extension out of scope at `c4-automates.org:379` | concept only | NO |
| TRAC | none found | — | NO |
| Tea | none found | — | NO |
| Verilisp | none found (`arcs.json:3165` is Verilog) | — | NO |
| ed / sed | `sed`: `K7_Sushi.org:7`; `ed`: none | `sed` replaced by `stream-sed` on R-expressions | **YES for sed**, NO for ed |
| *Oz / Mozart (extra)* | `corpus.md:248`, `260`, `274-292`, `384`; `protocole.md:89-91`; `doctrine.md:182`; `primitives.md:19`; Mozart none | Explicitness (P3); implementer and theoretician; two comparisons withdrawn, which gave the transport rule; « deux Lisps hors du courant majoritaire » | No identity change; history and family claim added |
