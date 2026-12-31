<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Genealogy of the SNOBOL family and the string-pattern lineage

> **Provenance.** An AI assistant prepared this research on 31 December 2026, at the author's request
> (« il faut approfondir à tous les autres langages » ; « il est tout a fait possible de tracer la
> généalogie ne serait-ce qu'au regard de la fondation des calculi »). Every recommendation is a proposal for the author to ratify; nothing here is decided.
> Local working paths were replaced by the branch and commit they denote. The *declared-only list* is the
> 33 languages of [`genealogy-data/language.csv`](genealogy-data/language.csv) whose evidence is
> « déclaration-seule », joined with their rows in `relation_k7pl.csv` and `language_origin.csv`, in
> code-point order of names; it was extracted for this research and is not committed. Helper scripts are
> not committed either; each computed figure states what it was computed from.

Provenance: read-only research over `main` at `4e4a401e`, the branch of #335 at `31e10576`, the branch of #361,
#352 at `ee7cc707`, the branch of #356 at `cb8315fd`, the notes archive and the four printed conversations; bibliographic
checks with OpenAlex and two web searches. No repository was modified.

## 0. Scope and conventions

- **Family.** COMIT, SNOBOL (and its versions to SNOBOL4), SPITBOL, SL5, Icon, Unicon, TRAC, QED, ed, grep and
  egrep, sed, AWK, Perl and Perl 5, Raku (grammars), jq, the TXR pattern language, plus the pattern formalisms
  the project uses with them: PCRE, PEG and K7PL's own R-expressions. The text-processing filiation the author
  named on 27 December 2026 also lists Tcl, REXX, Tea and Rebol (notes archive, `k7pl-annexe-genealogie.md:13`).
  For these four I only record their place in the data (§4), because earlier reports cover them.
  TXR Lisp belongs to the Lisp report. Prolog and the query languages belong to the logic report.
- **States read.**
  - The Org manuscript frozen on 1 October 2026 (`93468086:archives/manuscrit-org/`), called « Org state » below.
  - The early corpus (`93468086:docs/recherche/corpus.md`).
  - The early Verso spec (`72ed0100`).
  - Main at `4e4a401e`, #352 at `ee7cc707` and the #335 wiki at `31e10576`.
  - #356 `theory-sources.md` at `cb8315fd` (the file reports reading #352 at `36e0db34`).
  - The genealogy data of #361 at `94ecb7ee`.
- **Layer numbering.** The Org state numbers the layers as today. Couche 1 is strict linear, couche 2 affine with
  effects and couche 3 free copy without effect, with termination as its guarantee
  (`93468086:archives/manuscrit-org/K7PL-glossary.org:46-48`; these three lines are commented out in the
  glossary). The brackets are those of today: « Structure de couche 2 ~( )~ instanciée dans un bloc de couche 3
  ~[ ]~ » (`K7_Errors.org:22`). The *content* of couche 3 did change later (§3.1).
- **Prior work.** I extend these reports and do not redo them:
  - `language-study-early-history-research-2026-12-31.md`, which already found the Sushi trace for AWK and sed;
  - `language-study-later-history-research-2026-12-31.md`;
  - `declared-filiations-1-17-research-2026-12-31.md` (AWK) and `declared-filiations-18-33-research-2026-12-31.md`
    (TRAC, ed/sed, REXX, Tea);
  - `identities-keys-families-research-2026-12-31.md`.
- **Not read.**
  - The full text of any SNOBOL, Icon or COMIT primary source. Their records were checked; the content was not
    read, except where a report cited here read it.
  - TXR Lisp's structural matcher.
  - The 8,236-line corpus end to end. I used targeted greps.
- **Labels.** *Fact*: observed at the place cited. *Interpretation*: my reading. *Proposal*: a recommendation nobody
  has decided.
- **Source statuses.**
  - **RECORD-ONLY**: the bibliographic record was checked in OpenAlex or a catalogue; the content was not read.
  - **VERIFIED**: the text was read, here or in a prior report that I name.

## 1. Calculus anchor

### 1.1 Anchor nodes (primary sources)

| Node | Primary source | Status |
|---|---|---|
| Thue string rewriting (semi-Thue systems) | A. Thue, *Probleme über Veränderungen von Zeichenreihen nach gegebenen Regeln*, 1914 (OpenAlex W7248107759, zbMATH record) | RECORD-ONLY |
| Post canonical systems | E. L. Post, « Formal Reductions of the General Combinatorial Decision Problem », *Amer. J. Math.* 65(2), 1943, DOI 10.2307/2371809 | RECORD-ONLY |
| Markov normal algorithms | A. A. Markov, « Teoriya algorifmov », *Trudy MIAN* 42, 1954, p. 3-375 ([Math-Net.Ru tm1178](https://www.mathnet.ru/eng/tm1178)); English translation, Israel Program for Scientific Translations, 1961 ([CiNii](https://ci.nii.ac.jp/ncid/BA64672250?l=en)); reviewed in *J. Symbolic Logic* ([Cambridge Core](https://www.cambridge.org/core/journals/journal-of-symbolic-logic/article/a-markov-teoria-algorifmov-theory-of-algorithms-trudy-matematiceskogo-instituta-imeni-v-a-steklova-vol-42-izdatelstvo-akademii-nauk-sssr-moscowleningrad1954-375-pp/17B6606184FD54436D28E3649BD23CBD)). Not in OpenAlex. | RECORD-ONLY (catalogue) |
| Chomsky grammars | N. Chomsky, « Three models for the description of language », *IRE Trans. IT*, 1956, DOI 10.1109/tit.1956.1056813 | RECORD-ONLY; already proposed by #356 |
| Kleene regular events | S. C. Kleene, « Representation of Events in Nerve Nets and Finite Automata », *Automata Studies* (AM-34), 1956, DOI 10.1515/9781400882618-002 | RECORD-ONLY |
| Finite automata, subset construction | Rabin and Scott 1959, DOI 10.1147/rd.32.0114 | RECORD-ONLY; already in #356 |
| Regular-expression derivatives | Brzozowski 1964, DOI 10.1145/321239.321249 | RECORD-ONLY; already in #356 |
| Regular-expression compilation (Thompson construction) | K. Thompson, « Regular expression search algorithm », *CACM* 11(6), 1968, DOI 10.1145/363347.363387 | VERIFIED (abstract only, in `declared-filiations-18-33…:551-552`) |
| Backtracking pattern matching (SNOBOL4 patterns) | J. F. Gimpel, « A theory of discrete patterns and their implementation in SNOBOL4 », *CACM* 16(2), 1973, DOI 10.1145/361952.361960 | RECORD-ONLY |
| Goal-directed evaluation and generators | Griswold, Hanson and Korb, « Generators in Icon », *TOPLAS* 3(2), 1981, DOI 10.1145/357133.357136 | RECORD-ONLY |
| Parsing expression grammars and packrat | Ford 2004, DOI 10.1145/964001.964011; Ford 2002, DOI 10.1145/581478.581483 | in the spec bibliography |
| Visibly pushdown languages | Alur and Madhusudan 2004; Jia, Kumar and Tan 2021, DOI 10.1145/3485528 | in the spec and in #356 |
| Rewriting calculus (ρ) | Cirstea and Kirchner, « The rewriting calculus, Part I », *Logic J. IGPL* 9(3), 2001, DOI 10.1093/jigpal/9.3.339 | in #352 |

### 1.2 How K7PL anchors to them today

- **Not anchored at all** (*Fact*).
  - Searched with `git log --all -S` over the whole history: « Post canonical », « canonical system »,
    « système(s) canonique(s) », « Thue », « normal algorithm », « algorithme(s) normal/normaux », « Yngve »,
    « SPITBOL », « goal-directed », « Gimpel ». Every count is 0.
  - « Markov » has four commits. Every hit is about Markov processes (probabilistic calculi, PEPA): `d1468e1a`,
    `6f883465`, `e2647762`, `93468086`. None is about Markov's normal algorithms.
  - The brief's quick finding is therefore confirmed. No string-rewriting calculus (Thue, Post, Markov) appears
    anywhere in the git history.
- **Main `4e4a401e`** (*Fact*).
  - `spec/Spec/C4/LocalScale.lean:25-26`: « Cette section décrit les deux automates de couche 3 (l'un pour le
    filtrage, l'autre pour le calcul) ».
  - `:28-33`: R-expressions unify « le filtrage structurel, PCRE, PEG et les grammaires » under `(match ...)`,
    with `@linear` (DFA), `@polynomial` (NFA), `@stack` (PDA) and `@backtrack` (« seul exponentiel »).
  - `:45-46`: the complexity check « prévient structurellement le déni de service par expression régulière ».
  - `:59-100`: table `tab:classes-motifs`, where the classes recognised are regular languages, context-free
    languages with a bounded stack, and « motifs avec références arrière ».
  - `:136`, `:142`, `:146`: Ford PEG, Ford packrat, Jia et al.
  - `:180-181`: « toute exécution de couche 3 est un automate dont la mémoire se calcule avant l'exécution ».
  - `spec/Spec/C6.lean:45`: « l'étoile de Kleene », in the regular-expression borrow check of
    `nowackiTrackingBorrowsRegular`.
  - None of the spec cites Kleene 1956, Thompson 1968 or any SNOBOL or Icon source.
  - `C5/UniversalSExpressions.lean:179-181`: PCRE or PEG « n'y sont pas des langages étrangers : K7PL les compile
    en automates ».
  - `Refs/AcronymList.lean:130-132` expands PCRE as « Perl Compatible Regular Expressions ». This is the only Perl
    link in the spec, besides the novice study at `C5/EmpiricalDiscussion.lean:24`.
- **#352 `ee7cc707`** (*Fact*). The same R-expression text sits at `C4/LocalScale.lean:36-41` and `:195-196`.
  #352 adds a rewriting anchor at `:28-34`: « Dans le ρ-calcul de Cirstea et Kirchner … la règle forme une
  abstraction », and « Reconnaître un motif en couche 3 ne confère donc pas à une règle de réécriture le statut de
  valeur ». It also adds Jay's pattern calculus at `C5/UniversalSExpressions.lean:169-174`, and `:176-177`:
  « K7PL vise la compilation de PCRE et de PEG en automates. La preuve doit préciser leur domaine et préserver les
  captures. »
- **Homonymy** (*Fact*). `Sed_{3,2,1}` at #352 `C1/GerminalAxiomatics.lean:725, 732` is « Sédimentation », not
  sed. The « générateurs » of `72ed0100:spec/Spec/C2/AlgebresCoalgebresEtPointsFixes.lean:225, 299` are
  coinductive stream generators of couche 2, and those of `AnnexeE/ReglesDeTypage.lean:626` are algebraic
  generators. Neither is the Icon generator.
- **#356 `theory-sources.md`** (*Fact*).
  - Rows that touch this family:
    - `:82` Pattern calculus (Jay);
    - `:83` Rewriting and ρ-calculi;
    - `:97` Automata, categorical and coalgebraic;
    - `:98` Parsing expression grammars (Ford);
    - `:245` Finite automata (Rabin–Scott, Nerode);
    - `:246` Pushdown automata and visibly pushdown languages;
    - `:247` Context-free grammars, Chomsky 1956 proposed for `C6.lean:33`;
    - `:248` Brzozowski derivatives;
    - `:249` Regular-expression denial of service, Davis et al. 2018 proposed.
  - There is no row for Kleene 1956, Thompson 1968, string rewriting (Thue, Post, Markov), backtracking pattern
    matching (Gimpel, Griswold) or goal-directed evaluation. `:239` notes « Kleene's 1952 book was not found in
    OpenAlex ». That book is about fixed points, a different object.
- **Calculi notes** (untrusted data).
  - The ρ of rewriting « borde les R-expressions et la réécriture de motifs … de loin » and should be invoked
    « que si la réécriture de motifs devient normative » (notes archive, `k7pl-ancrage-calculi-par-calcul.md:435, 443`).
  - Pattern calculus is a « voisin direct », covering « R-expressions compilées en automates, analyse de motifs
    ancrée par PEG, packrat et dérivée » (`:167`).
  - The word « motif » covers three objects that need disambiguation (`:171`).
  - The notes name no string-rewriting calculus and no SNOBOL.

### 1.3 Edges from calculus to the first languages (for the backbone)

| Edge | Relation type | Source status |
|---|---|---|
| Post 1943 / Markov 1954 / Thue 1914 → COMIT, SNOBOL, TRAC | mechanism kinship (rule-based string rewriting) | **no source found.** Griswold's history was searched for a Markov link and nothing was found (web search, no full text). Open question Q3. |
| Chomsky 1956 → COMIT | context of design (COMIT was built for mechanical translation; Yngve 1958, OpenAlex W2620800383, no DOI) | RECORD-ONLY; the content of the link is not read |
| Kleene 1956 → Thompson 1968 | formalism → algorithm | *Interpretation*; Thompson's paper not read beyond the abstract |
| Thompson 1968 → QED (CTSS) → ed → grep/sed → egrep/AWK | implementation lineage | QED → ed: Ritchie, « An incomplete history of the QED text editor » ([bell-labs.com/usr/dmr/www/qed.html](https://bell-labs.com/usr/dmr/www/qed.html)), an author's web essay below the data's citation rule; grep from ed: McIlroy, *A Research UNIX Reader*, CSTR 139, 1987 ([PDF](https://www.cs.dartmouth.edu/%7Edoug/reader.pdf)), located, not read |
| Gimpel 1973 → SNOBOL4 | after-the-fact theory of SNOBOL4 patterns (not an origin) | RECORD-ONLY |
| Griswold, Hanson and Korb 1981 → Icon | designers' formalisation of generators and goal-directed evaluation | RECORD-ONLY |
| Chomsky 1956 / Ford 2004 / Alur–Madhusudan 2004 → K7PL R-expressions | « fondement théorique », cited or proposed in the spec | spec and #356 |
| Cirstea–Kirchner 2001 → K7PL `match` in couche 3 | bordering anchor, #352 only | #352 |

*Interpretation.* For the main session's backbone, this family hangs off **string rewriting**
(Thue → Post → Markov) and off **formal languages and automata** (Chomsky, Kleene, Rabin–Scott, Brzozowski). The
second branch is the only one K7PL actually anchors to, through the R-expressions. The rewriting branch gets its
only link to K7PL through #352's ρ-calculus, which is a term-rewriting calculus and not a string one.

## 2. Family tree

Dates are those of first design or release as given by the sources. Every source is RECORD-ONLY unless noted.

| Language (date) | → Ancestor | Relation | Source |
|---|---|---|---|
| COMIT (1957-58, Yngve, MIT) | → Chomsky grammars (context) | context of design | Yngve 1958, W2620800383 |
| SNOBOL (1962-64, Farber, Griswold, Polonsky) | → COMIT; → SCL | designer-attested influence; design context | Farber, Griswold and Polonsky 1964, *JACM* 11(1), DOI 10.1145/321203.321207; data rows `language_origin.csv:2-3` (SNOBOL4 book) |
| SNOBOL2, SNOBOL3 (1964-66) | → SNOBOL | descendance (same designers) | « The SNOBOL3 Programming Language », *BSTJ* 45(6), 1966, DOI 10.1002/j.1538-7305.1966.tb04224.x; SNOBOL2 only through Griswold 1978 |
| SNOBOL4 (1967; book 1968/1971) | → SNOBOL3 | descendance | Griswold, Poage and Polonsky, *The SNOBOL4 Programming Language*, 2nd ed., 1971; Griswold, « A history of the SNOBOL programming languages », HOPL 1978, DOI 10.1145/960118.808393 |
| SPITBOL (1971; Macro SPITBOL 1977) | → SNOBOL4 | implementation lineage (a compiler for the same language) | Dewar and McCann, « Macro SPITBOL—a SNOBOL4 compiler », *SP&E* 7(1), 1977, DOI 10.1002/spe.4380070106 |
| SL5 (c. 1975-78) | → SNOBOL4 | descendance by the same group | Hanson and Griswold, « The SL5 procedure mechanism », *CACM* 21(5), 1978, DOI 10.1145/359488.359502 |
| Icon (1977-78) | → SNOBOL4; → SL5 | descendance | Griswold and Griswold, « History of the Icon programming language », HOPL II, 1993, DOI 10.1145/155360.155363; data rows `language_origin.csv:4-6` |
| Unicon (late 1990s) | → Icon; → Idol | descendance | Jeffery 2001, DOI 10.1145/372202.372347; data rows `:7-9` |
| TRAC (1959-64, Mooers) | → McIlroy's macros; → Macro SAP; contrast with COMIT, Lisp, IPL-V | designer-attested | Mooers 1966, DOI 10.1145/365230.365270; data rows `:218-222` |
| QED (Deutsch and Lampson 1965-66; Thompson's CTSS version with regular expressions) | → Thompson 1968 | implementation | Ritchie (web essay, below the citation rule) |
| ed (1969, Thompson) | → QED | descendance | Ritchie; data row `:71` (cites POSIX, which does not state the lineage) |
| grep (1973) | → ed | tool extracted from the editor | McIlroy 1987 (located) |
| sed (1973-74, McMahon) | → ed | descendance | data row `:72`, POSIX |
| egrep (Aho) | → grep | descendance | not verified |
| AWK (1977) | → sed; → Rochkind's language; → egrep (mechanism) | designer-attested | Aho, Kernighan and Weinberger 1979, DOI 10.1002/spe.4380090403; data rows `:68-70` |
| Perl (1987) / Perl 5 (1994) | → AWK; → sed; → Unix shell; → C; → Lisp | designer-attested | *Programming Perl*, 4th ed. 2012; data rows `:16-20` |
| PCRE (1997) | → Perl 5 regular expressions | dialect compatibility (its own name) | spec `Refs/AcronymList.lean:130-132`; no primary source read |
| Raku (2000 design; v6.c 2015) | → Perl 5 (family without compatibility); → Haskell; → Ruby; → Smalltalk | as in the data | data rows `:21-24` |
| Lua patterns | → SNOBOL; → AWK (associative arrays) | influence | data rows `:215-216`, Lua HOPL |
| jq (2012) | → sed (« sed for JSON »); → AWK; → Haskell; → Icon (reported) | as in the data | data rows `:73-76`; the Icon link is unconfirmed (`language.csv:151`) |
| TXR pattern language (2009, Kylheku) | → (none sourced) | — | TXR manual (`kylhekuTxrReferenceManual`, #356 `:258`); its ancestry is not researched here |
| PEG (2004) | → Chomsky CFG (contrast); → recursive-descent with backtracking | formalism | Ford 2004 |
| K7PL R-expressions (Org state, 2026) | → PCRE, PEG, structural matching, grammars | « unifient sous une seule interface » | `93468086:…/c4-automates.org:21`; main `C4/LocalScale.lean:28` |

Notes.

- *Fact.* The data's SNOBOL row is dated 1962 but references the 1971 SNOBOL4 book (`language.csv:176`).
  SNOBOL4 also exists as a separate external-antecedent row (`language.csv:77`). Icon descends from « SNOBOL4 »
  (`language_origin.csv:4`), while Unicon descends from « SNOBOL » (`:9`). See §4.
- *Interpretation.* Two lines meet in K7PL's R-expressions. One is the **Bell Labs SNOBOL line**: patterns as
  first-class data, with backtracking and goal-directed control (SNOBOL4 → SL5 → Icon). The other is the
  **Thompson regular-expression line**: patterns compiled to automata (QED → ed → grep/sed → AWK → Perl → PCRE).
  K7PL takes the first line's object (a built-in pattern data type) and the second line's machine (automata), and
  it puts backtracking in a separate, explicitly costed class (`@exponential` in the Org state, `@backtrack` on
  main).

## 3. What the project studied

### 3.1 « Couche 3 » and its initial ambition: the author's statement against the history

The author's statement (31 December 2026): « Toute la filliation SNOBOL est à inclure aussi car elle fonde
l'ambition initiale de la couche 3 ».

**What couche 3 held in the early states** (*Fact*).

1. Before the manuscript, the assistant reports that a plan « reprend exactement ce que tu avais demandé », with
   « automates L3 en 4.2 » in chapter 4 (Spec:15-16).
   The next plan writes « 4.3 Échelle locale — R-expressions (hiérarchie DFA/NFA/PDA, compilation SIMD) et le
   calcul tacite de L3 … les deux visages des « automates de couche 3 » » (Spec:158-160).
2. In the Org state, the opening of the local scale describes « les deux automates de couche 3 — l'un pour le
   filtrage, l'autre pour le calcul » (`93468086:archives/manuscrit-org/chapitres/c4-automates.org:19`).
   - `:21`: « Les R-expressions unifient sous une seule interface, ~(match ...)~, le filtrage structurel, PCRE,
     PEG et les grammaires ; leur compilation ne masque jamais la complexité qu'un motif engage, elle l'expose »,
     with `@linear`, `@polynomial` and `@exponential` (« automate à pile ou du retour arrière explicite »).
   - `:48`: « R-expressions et calcul tacite sont ainsi les deux visages d'une même exigence : toute exécution de
     couche 3 est un automate dont la mémoire se calcule avant l'exécution, jamais pendant. »
3. The Org Sushi annex (`K7_Sushi.org:7`, and in Verso `72ed0100:spec/Spec/AnnexeC.lean:36-40`): `sed`, `awk`
   and `xargs` are « remplacés par des combinateurs de flux (~stream-sed~, ~stream-awk~, ~spawn-fibrilles~)
   opérant directement sur les R-expressions … Un filtre shell n'est ainsi qu'un motif compilé en automate, avec
   les mêmes garanties de terminaison et de complexité que n'importe quel usage de ~match~ en couche 3. » At
   `:9`: « À explorer … l'argument de la convergence commande/requête (jq, Miller) ; … les combinateurs de flux
   Unix comme fragment d'un calcul plus général (McIlroy) ».
4. The Org glossary (`K7PL-glossary.org:118`): an R-expression is an « Expression décrivant un motif à
   reconnaître, compilée en automate, et qui unifie sous une seule interface le filtrage structurel et les
   grammaires ». `c5-syntaxe.org:95`: R-expressions and X-expressions are « des types de données intégrés au
   langage, avec une syntaxe qui leur est propre ».
5. The Org annex of glyphs (`K7_Semantique.org:1581-1604`) gives R-expressions their own glyph table « organisé
   selon la même hiérarchie de complexité ».
   - It covers literals, classes, Unicode properties, greedy, lazy and possessive quantifiers, sequence and
     alternation, capture, assertions, look-around, back-reference and recursion.
   - Two rows are of particular interest here. `:1601` « Contrôle | ↯ | Transformation de contrôle (échec,
     coupure, engagement...) ». `:1602` « Approximatif | ≈ / ≈ᵘ | Correspondance floue (distance de
     Levenshtein) ».
   - The author asked for this table: « Les glyphes R-expressions doivent être intégrées avec les autres »
     (Spec:1036-1037).

**Where SNOBOL appears in those states** (*Fact*).

- **Nowhere** in the Org manuscript, the early Verso spec (`72ed0100`), main `spec/` or #352 `spec/`. I grepped
  them for « SNOBOL », « Griswold », « Icon », « Unicon », « SPITBOL », « COMIT », « TRAC » and « Mooers ».
- The four printed conversations contain no hit for any of these names.
- In the August–September folder SNOBOL appears only for its **syntax** lessons:
  - `93468086:docs/recherche/corpus.md:370-384`: Griswold 1974, « LU: t », to be cited for « R-56 format général ;
    arbitrage 23 par contraste ». Quotes at `:376` (« filtrage, remplacement et affectation ne s'effectuent que sur
    le sujet … obstacle de fait au développement des mécanismes de contrôle ») and `:380` (the same symbol for two
    jobs).
  - `corpus.md:394-404`: Griswold 1978, « LU: t », for « quatrième critère de tri ; arc G ». It records indirect
    reference as « une faute avouée » (`:400`) and the disproportionate cost of blanks (`:404`).
  - `docs/bibliographie/a-charger.md:13, 185` and `docs/historique/2026-09-02-plan.md:41`: « la révision de SNOBOL4
    par son auteur ».
  - Zotero holdings in arc H (`archives/outillage-org/donnees/arcs.json`). These are holdings, not readings: three
    SNOBOL Bulletins, Farber et al. 1964, Griswold 1972 (macro implementation), the 1973 primer, Griswold 1974,
    Hockey 1985, Wexelblat 1981, and a mis-keyed « STRUCTURED SNOBOL4 » item.
- SNOBOL is first named for strings on 26 October 2026, in the #335 wiki:
  - `wiki/questions.md:186`, VOC-2026-10-26-005: « We shall further explore how strings are handled in SNOBOL
    (Icon), Tcl, Emacs Lisp, TeX, SQL, Raku … »;
  - `wiki/research.md:547-552`, literals without escapes;
  - `wiki/questions.md:563`, option C « As SNOBOL4 ».

**What couche 3 holds later** (*Fact*). On 12 November 2026 the author corrected the reading of the layers.

- VOC-2026-11-12-016 (#335 `wiki/questions.md:7596`): « `case` est le mot de déclanchement d'action par réaction
  à un fait observé/lu ce qui est une propriété exclusive de la couche 2 (la couche 3 est passive, pure, sans
  effets) donc créer un case en couche 3 est incohérent. La couche 3 utilise uniquement des opérateurs sur la
  stack issue des travaux historiques CBQN, Uiua, KAP, J, FIXAPL, etc. »
- VOC-2026-11-12-020 (`:7879`): couche 3 « a vocation à accueillir des calculs de très haute performance
  (tenseurs, calcul matriciel, prise en charge de protocol strictement borné, etc.) ».
- Earlier, VOC-2026-11-03-012 (`:4978-4981`) chose « `case` everywhere, R-expressions included ».
- The spec was not changed: main `C4/LocalScale.lean:25-26, 180-181` and #352 `:33, 195-196` still put the
  filtering automaton in couche 3.

**Discrepancies** (*Fact*; both sides cited; not reconciled).

- **D1.** The data has SNOBOL `couche` = « C2 lecture, R-expressions » (`relation_k7pl.csv:2`, inherited from
  `genealogy-annex-pilot-2026-12-27.md:170`). Against it:
  - the Org state and the early spec put the R-expression automaton in couche 3 (`c4-automates.org:19, 48`;
    `K7_Sushi.org:7`; `72ed0100:spec/Spec/C4/EchelleLocale.lean:25-27, 134-135`);
  - main and #352 still do (above);
  - the author's statement of 31 December ties SNOBOL to couche 3.

  The pilot also codes the R-expression constituent « L2/L1 » (`genealogy-annex-pilot-2026-12-27.md:470`), while
  the spec anchor it cites (`C4/LocalScale.lean:30`) is in the « deux automates de couche 3 » section.
- **D2.** The only SNOBOL trace the data cites is lexical (literals: `wiki/research.md:547`,
  `wiki/questions.md:563`). No file in any state ties SNOBOL to R-expressions or to couche 3 before the author's
  statement of 31 December 2026. The pilot's identity line « SNOBOL4 pour les motifs de chaînes de première
  classe » (notes archive, `k7pl-annexe-genealogie.md:241`) is an assistant note of 27 December, not a project
  trace.
- **D3.** The November answers attribute couche 3's operators to the array lineage (« CBQN, Uiua, KAP, J,
  FIXAPL »). The 31 December statement attributes « l'ambition initiale de la couche 3 » to the SNOBOL lineage.
  The word « initiale » may mark the difference between the two states (*Interpretation*). Only the author can
  say (Q1).

*Interpretation.* The statement fits the Org state better than any later state. There, couche 3 was where pattern
recognition became a built-in, first-class, compiled automaton with declared cost, and where sed and awk were
« replaced ».

- That is SNOBOL4's distinctive move, patterns as first-class values (Gimpel 1973; Griswold 1978), carried out
  with automata.
- Backtracking, SNOBOL4's and Icon's evaluation strategy, survives only as the outer, exponential class.
- The early `↯` glyph (« échec, coupure, engagement ») is close to SNOBOL4's `FAIL`/`FENCE`/`ABORT` and to PCRE's
  backtracking verbs. The text names neither, and I did not read either source, so this kinship is unverified.

### 3.2 Member by member

**COMIT.**
- No trace before `d0563c6f` (31 December 2026, benchmark data); « Yngve » has 0 commits.
- Status: « déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux disponibles ».
- It enters only as an antecedent of SNOBOL, Icon and TRAC in the data.

**SNOBOL to SNOBOL4.**
- Corpus (August 2026): syntax and design lessons (R-56, arbitrage 23, the « quatrième critère de tri », blanks).
  These are **contrasts** for the syntax, not for a layer.
- #335 wiki (26 October 2026): SNOBOL4 literals without escapes, as option C of Q-LEX (`questions.md:563`).
  - The author did not keep it. Their later decision was « j'accepte que `\` échappe le caractère qui le suit »
    (quoted at `questions.md:1594`).
  - A data row says « aucune règle reprise énoncée ».
  - Layer: C2 reading.
- Notes (27 December): « traitement de texte dans la filiation SNOBOL, Icon et Raku » as a benchmark corpus (notes
  archive, `k7pl-collective-competitive-platform.md:84`). Also the text family as « 11 noms déclarés … dont aucun
  ne vit en prose de spec » (`k7pl-annexe-genealogie-proposition.md:29`).
- 31 December: the author's statement (§3.1).

**SNOBOL2, SNOBOL3, SPITBOL.**
- Each has 0 commits by name.
- Status: « déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux disponibles ». The author
  did not name them explicitly; they are intermediate ancestors.

**SL5.**
- No trace before the 31 December data (`language_origin.csv:5`).
- It is an intermediate ancestor of Icon.

**Icon.**
- #335 wiki, 26 October 2026: backslash escapes « As Emacs Lisp, Tcl and Icon » (`questions.md:561`), and the
  research step (`questions.md:186-187`).
- VOC-2026-10-26-008 (`questions.md:300`): « explore TXR Lisp's, Raku's and Icon's way as they are precisely
  designed to handle texts ».
- Read through the Unicon reference only; « The Icon reference itself was not checked » (`research.md:553-564`).
- Layer: C2 reading. The data's hypothesis « échec comme contrôle et générateurs pour les motifs » has **no
  trace**: « goal-directed » has 0 commits and « dirigée par le but » has 1 (the 31 December data).

**Unicon.**
- First on 26 October 2026 (`ce76f31d`): continuation of a literal by underscore (`questions.md:576, 1013`;
  `research.md:553-564`).
- Layer: C2 reading. Its goal-directed object model is not studied.

**TRAC.**
- No trace by name in any state (`declared-filiations-18-33…`, TRAC section).
- The data's hypothesis relates it to reader macros that K7PL rejects.

**QED, ed, grep, egrep, sed.**
- Org state: `sed` is named and **replaced** by `stream-sed` over R-expressions, in couche 3's matching regime
  (`K7_Sushi.org:7`). This was normative prose at `72ed0100:spec/Spec/AnnexeC.lean:36-40` until `d84021fd`
  (6 October 2026). Prior reports found this trace.
- `ed`, `grep` and `QED` are not named in any state (I searched for « QED » with case and word boundaries).
- `egrep` first appears in the 31 December data.
- The spec reuses the POSIX class names (`C5/UniversalSExpressions.lean:294-297` per `declared-filiations-18-33…`).

**AWK.**
- Org state: `awk` is replaced by `stream-awk` (as sed).
- #335 wiki: the dispatch rule « All of them as AWK but the flow is rooted to automatas » (VOC-2026-11-12-001,
  `questions.md:6800`), and the implicit source (`:7081`). Both were found by the earlier pass.
- Layer: couche 3 in the Org state (shell filters as couche-3 `match`); couche 2 in the wiki state (`case` is
  couche 2 only).

**Perl, Perl 5.**
- Corpus: novice accuracy « Perl et Java » (`corpus.md:2334`), and an elegant one-line Perl regex « exigeait aussi
  une page entière de commentaires » (`corpus.md:6089`). Both are contrasts.
- Spec: PCRE's expansion and Stefik and Siebert (`C5/EmpiricalDiscussion.lean:24`).
- Wiki: the `<<~` heredoc (`questions.md:1048`), `tr` from a character table (`research.md:3257`), and « Réexplorer
  TXR Lisp, AWK, Jq, Perl/Raku » (VOC-2026-11-12-016).

**Raku.**
- Corpus (August 2026): grammars and slangs are a **contrast**. « là où notre bac à sable refuse le métaniveau,
  Raku l'ouvre entièrement » (`corpus.md:6890`, ARB-018).
- Wiki: Q and qq quoting, corner brackets taken as `""…""` (`questions.md:1039-1041`), identifier rule B
  (`:702`), ranges and classes (`:3410-3420`, « comme Raku »), smartmatch and junctions read for patterns
  (`research.md:3241-3256`).
- Its grammars are not taken in any state.

**jq.**
- First in the Org Sushi annex, as « À explorer » with Miller (`K7_Sushi.org:9`; `72ed0100:spec/Spec/AnnexeC.lean:44`).
- Wiki: filters, `|` and `,` routing, `select` (`research.md:3230-3239`), and the reexploration request.
- Layer: the Sushi annex (couche-3 `match`) in the Org state; couche 2 routing in the wiki state.

**TXR pattern language.**
- VOC-2026-10-27-044 (#335 `wiki/questions.md:1685`): « Et le "@" je le réserve vraiment pour le pattern-matching
  inspiré de TXR Lisp ». The man page given is for TXR, whose `@` notation belongs to the pattern language
  (*Interpretation*).
- Read for patterns: unbound variables bind, a variable can carry a regex, and `all`/`some`/`none` combine
  (`research.md:2474-2485, 3207-3218`).
- Outcome: `@` belongs to patterns, and the four R-expression annotations stay as pattern properties
  (`questions.md:2444`). Taken.
- The Lisp report owns the rest of TXR.

**PCRE and PEG.**
- Spec-invoked since the Org state (`c4-automates.org:21`).
- PEG carries an explicit warning: ambiguity is « déplacée du texte analysé vers la grammaire ». Packrat « nomme le
  temps et tait l'espace ».
- Both come from the corpus readings of Ford (`corpus.md:2022-2048`, « LU: partiel ») and from main
  `C4/LocalScale.lean:136-146`.
- The derivative-based VPG parser is preferred « sur le postulat » (`corpus.md:2046-2048`).

**Other pattern sources in the early folder.**
- Li and Pedrycz's lattice-valued regular expressions as the frame of « R-expressions graduées »
  (`93468086:docs/recherche/questions.md:681-687`; main `C1/GerminalAxiomatics.lean:316`).
- Nowacki et al., borrows tracked by regular expressions (`corpus.md:2530-2546`).
- Holdings without readings in arc C: Fischer et al. « A Play on Regular Expressions », Turoňová et al., Mamouras
  et al., Moseley et al., Hosoya's regular-expression patterns. None is read in the corpus (grep).

## 4. Against the genealogy data (#361, `94ecb7ee`)

**Present rows** (*Fact*).
- `language.csv`, inspirations: AWK (`:121`), Icon (`:148`), JQ (`:151`), Lua (`:159`), Perl 5 (`:165`), REXX
  (`:168`), Raku (`:171`), SNOBOL (`:176`), TRAC (`:184`), Tcl (`:185`), Unicon (`:188`), ed / sed (`:192`).
- `language.csv`, external antecedents: COMIT (`:15`), Perl (`:63`), SCL (`:71`), SL5 (`:76`), SNOBOL4 (`:77`),
  « ed pour sed » (`:96`), egrep (`:97`), « langage de Marc Rochkind » (`:100`), qed (`:111`), sed (`:114`).
- `language_origin.csv`: rows 2-9, 16-24, 68-76, 194, 211-222.
- `relation_k7pl.csv`: SNOBOL (`:2`), Icon (`:3`), Unicon (`:4`), Perl 5 (`:7`), Raku (`:8`), AWK (`:23`),
  ed / sed (`:24`), JQ (`:25`), Lua (`:63`), TRAC (`:64`).

**Values quoted.**
- SNOBOL: `couche` « C2 lecture, R-expressions »; `preuve` « hors-spec-seulement ; wiki/research.md:547 littéraux
  SNOBOL4 ; wiki/questions.md:563 option sans échappement ».
- AWK: `preuve` « déclaration-seule ; aucune trace, déclaration d'auteur seule ».
- ed / sed: `couche` « C2 motifs », `preuve` « déclaration-seule ; aucune trace, déclaration d'auteur seule ».

**Missing.** SNOBOL2/SNOBOL3, SPITBOL, grep, PCRE, the TXR pattern language (TXR is in no `language.csv` row), and
every calculus node of §1.1.

**Rows that look wrong** (*Fact*; *Proposal* for the fix).

- **W1, SNOBOL identity.** SNOBOL is dated 1962 with the SNOBOL4 book as reference (`language.csv:176`), and
  SNOBOL4 is a separate antecedent (`:77`). Icon points to SNOBOL4 and Unicon to SNOBOL. Lua points to SNOBOL,
  Lua's HOPL being about SNOBOL4 tables (*Interpretation*). *Proposal:* the author chooses between two options.
  (a) SNOBOL is the family name, dated 1962 with the 1964 *JACM* article, and SNOBOL4 is a version with the book.
  (b) The inspiration row is renamed SNOBOL4, since its only trace is SNOBOL4 literals.
- **W2, two sed nodes.** « ed / sed » (inspiration) coexists with « sed » (antecedent, the target of AWK, Perl 5
  and JQ) and with « ed pour sed » (an artefact of the row ed / sed → ed). *Proposal:* split ed and sed, or alias
  « sed » and « ed pour sed » to them, by the author's decision (identities report, POSIX choice).
- **W3, AWK and ed/sed « aucune trace ».** Both rows contradict `72ed0100:spec/Spec/AnnexeC.lean:36-40` and
  `93468086:archives/manuscrit-org/K7_Sushi.org:7`. AWK also contradicts the #335 answers (VOC-2026-11-12-001).
  The same holds for `language.csv:121` `statut_trace` « déclaration-seule » for AWK.
- **W4, SNOBOL `couche`.** See D1; not reconciled. Proposed alternatives are in the block below. The author
  chooses.
- **W5, the ed/sed → qed source.** The row cites only POSIX (`language_origin.csv:71`), which does not state the
  lineage. Ritchie's QED history does, but it is a web essay, below the data's rule « jamais dépôt ou site seul ».
- **W6, Griswold 1974 DOI.** The corpus gives `10.1145/987298.987299 (à vérifier)` (`corpus.md:372`;
  `a-charger.md:13, 185`). OpenAlex gives **10.1145/987424.987426** (W2101895593, same title, SIGPLAN Notices,
  1974). Griswold 1978 `10.1145/960118.808393` matches OpenAlex (W4245586963).

Proposed rows. **Not written to the data.** New controlled values are flagged in a comment line.

```csv
# language.csv — new values: none for the calculus rows (same pattern as « théorie des types de Martin-Löf »)
name,year,reference,memorymng,memorymodel,runtime,datamodel,paradigm,origins,note_identite,statut_trace,type_entite,inconnus_restants
réécriture de chaînes de Thue,,,,,,,,,,antécédent externe,antecedent_externe,
systèmes canoniques de Post,,,,,,,,,,antécédent externe,antecedent_externe,
algorithmes normaux de Markov,,,,,,,,,,antécédent externe,antecedent_externe,
événements réguliers de Kleene,,,,,,,,,,antécédent externe,antecedent_externe,
grammaires de Chomsky,,,,,,,,,,antécédent externe,antecedent_externe,
recherche par expression régulière de Thompson,,,,,,,,,,antécédent externe,antecedent_externe,
SNOBOL3,,,,,,,,,,antécédent externe,antecedent_externe,
SPITBOL,,,,,,,,,,antécédent externe,antecedent_externe,
grep,,,,,,,,,,antécédent externe,antecedent_externe,
PCRE,,,,,,,,,,antécédent externe,antecedent_externe,
COMIT,1957,"Victor H. Yngve, « A programming language for mechanical translation », *Mechanical Translation* 5(1), 1958",,,,,,,,antécédent externe,antecedent_externe,"Référence vue en notice seulement, contenu non lu"
```

```csv
# language_origin.csv — new type_relation value flagged: « implémentation de compilateur » (SPITBOL); « extraction d'outil » (grep)
language,origine,type_relation,preuve,source
SNOBOL,COMIT,influence attestée,"Article de définition de 1964, à relire pour la filiation","Farber, Griswold et Polonsky, SNOBOL, A String Manipulation Language, JACM 11(1), 1964, DOI 10.1145/321203.321207"
SNOBOL3,SNOBOL,descendance attestée,"Mêmes concepteurs, article de 1966, notice vue","Farber, Griswold et Polonsky, The SNOBOL3 Programming Language, BSTJ 45(6), 1966, DOI 10.1002/j.1538-7305.1966.tb04224.x"
SNOBOL4,SNOBOL3,descendance attestée,"Histoire par le concepteur, HOPL 1978, notice vue","Griswold, A history of the SNOBOL programming languages, 1978, DOI 10.1145/960118.808393"
SPITBOL,SNOBOL4,implémentation de compilateur,"Compilateur du même langage, notice vue","Dewar et McCann, Macro SPITBOL - a SNOBOL4 compiler, SP&E 7(1), 1977, DOI 10.1002/spe.4380070106"
SL5,SNOBOL4,descendance attestée,"Même groupe de conception, notice vue","Hanson et Griswold, The SL5 procedure mechanism, CACM 21(5), 1978, DOI 10.1145/359488.359502"
Icon,SNOBOL4,descendance attestée,"Histoire par les concepteurs, HOPL II, notice vue","Griswold et Griswold, History of the Icon programming language, 1993, DOI 10.1145/155360.155363"
qed,recherche par expression régulière de Thompson,fondement théorique,"Article de 1968, résumé lu ; lien à QED à vérifier dans le texte","Thompson, Regular expression search algorithm, CACM 11(6), 1968, DOI 10.1145/363347.363387"
recherche par expression régulière de Thompson,événements réguliers de Kleene,fondement théorique,"Notation de Kleene, lien non lu dans le texte de 1968","Kleene, Representation of Events in Nerve Nets and Finite Automata, Automata Studies, 1956, DOI 10.1515/9781400882618-002"
grep,ed,extraction d'outil,"Récit de McIlroy, rapport localisé, non lu","McIlroy, A Research UNIX Reader, CSTR 139, AT&T Bell Laboratories, 1987"
PCRE,Perl 5,influence attestée,"Nom même de la bibliothèque, développement de l'acronyme dans la spec","spec/Spec/Refs/AcronymList.lean:130-132 ; source primaire PCRE non lue"
```

```csv
# relation_k7pl.csv — corrections (W3, W4) and new rows; no new value except the couche alternatives offered to the author
language,type_relation,mecanisme,couche,preuve,origine
AWK,influence déclarée,"trace : awk remplacé par stream-awk sur les R-expressions, filtre compilé en automate (annexe Sushi) ; tout case qui filtre s'exécute, comme AWK (VOC-2026-11-12-001)","état org : C3 filtrage ; état wiki : C2, flux et motifs","spec-prose jusqu'au 2026-10-06 ; 72ed0100:spec/Spec/AnnexeC.lean:36-40 ; 93468086:archives/manuscrit-org/K7_Sushi.org:7 ; wiki/questions.md:6800",Influences déclarées vers K7PL
ed / sed,influence déclarée,"trace : sed remplacé par stream-sed sur les R-expressions (annexe Sushi) ; ed sans trace","état org : C3 filtrage ; état wiki : C2 motifs","spec-prose jusqu'au 2026-10-06 ; 72ed0100:spec/Spec/AnnexeC.lean:36-37 ; 93468086:archives/manuscrit-org/K7_Sushi.org:7",Influences déclarées vers K7PL
SNOBOL,influence déclarée,"trace : littéraux SNOBOL4 sans échappement, non repris ; déclaration d'auteur du 2026-12-31 : la filiation SNOBOL fonde l'ambition initiale de la couche 3 ; aucune trace ne relie SNOBOL aux R-expressions","à arbitrer : C2 lecture (trace) ; C3 R-expressions (état org, spec main et #352) ; C2 R-expressions (lecture de case du 2026-11-12)",hors-spec-seulement ; wiki/research.md:547 ; wiki/questions.md:563 ; c4-automates.org:19-21 (état org),Influences déclarées vers K7PL
PCRE,influence attestée,"compilé en automate sous les R-expressions, interface unique (match ...)",C3 filtrage (spec),spec-prose ; spec/Spec/C4/LocalScale.lean:28 ; spec/Spec/C5/UniversalSExpressions.lean:179-181,Spec
TXR (langage de motifs),influence déclarée,"trace : @ réservé au filtrage de motifs inspiré de TXR, variables de motif et directives all/some/none lues","C2 motifs","hors-spec-seulement ; wiki/questions.md:1685 (VOC-2026-10-27-044) ; wiki/questions.md:2444 ; wiki/research.md:3207-3218",Influences déclarées vers K7PL
```

- *Fact.* The rows for Tcl (`relation_k7pl.csv:5`), Rebol (`:6`), REXX (`:22`) and Tea (`:56`) carry the « C2 »
  reading or embedding couches. Tcl and Rebol are named in the corpus only as witnesses of the « cent langages »
  thread (`corpus.md:5785`). REXX appears there only through Winkler and Flatscher's education paper
  (`corpus.md:6607`).
- *Proposal.* The TXR row must be coordinated with the Lisp report, which owns TXR Lisp, to avoid two identities.

## 5. Open questions and human actions

- **Q1, HUMAN ACTION REQUIRED.** Which state does « l'ambition initiale de la couche 3 » refer to? Is it the Org
  state, where R-expressions and `match` are the couche-3 filtering automaton and sed and awk are replaced (§3.1)?
  If so, which `couche` value should the SNOBOL row carry (D1, W4)? Should the spec sentence « les deux automates
  de couche 3 », still on main and #352, be put to the author against VOC-2026-11-12-016? Under the manuscript
  rule, nothing changes in `spec/` without the author.
- **Q2, HUMAN ACTION REQUIRED.** What exactly does K7PL take from SNOBOL? Choose among first-class patterns
  (SNOBOL4), backtracking as a costed class (`@backtrack`), success and failure as control (`↯`, Icon), the syntax
  lessons of Griswold 1974/1978, or several. No trace in any state names a SNOBOL mechanism for patterns.
- **Q3, OPEN.** Is there a designer-attested link from Post, Markov or Thue string rewriting to COMIT, SNOBOL or
  TRAC? None was found (§1.3). Reading Yngve 1958 and Griswold 1978 in full would settle it.
- **Q4, HUMAN ACTION REQUIRED.** SNOBOL identity: family or SNOBOL4 (W1)? The sed nodes (W2)? A source for QED → ed
  below the citation rule, or none (W5)?
- **Q5, OPEN.** Was the `↯` row of the early glyph table (« échec, coupure, engagement ») taken from SNOBOL4, PCRE
  or Prolog? Was the `≈` row (Levenshtein) taken from agrep or TRE? Neither is sourced in the Org state.
- **Q6, ACTION.** Correct the Griswold 1974 DOI in any bibliography that reuses it (W6). Check whether
  `wiki/references.json` carries either key; I did not search it.
- **Q7, FUTURE.** If the author confirms SNOBOL's place, #356 lacks rows for Kleene 1956, Thompson 1968, Gimpel 1973
  (SNOBOL4 patterns) and Griswold, Hanson and Korb 1981 (generators). These would be proposed sources only.

**Unchecked.**
- The full texts of Griswold 1978, Griswold and Griswold 1993, Gimpel 1973, Yngve 1958 and Mooers 1966.
- The jq → Icon claim.
- egrep's lineage.
- Whether the data rows for Lua → SNOBOL rest on SNOBOL or on SNOBOL4.
- `wiki/references.json` for these keys.
