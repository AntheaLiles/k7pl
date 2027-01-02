<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# The language study in the later history (October to December 2026)

> **Provenance.** An AI assistant prepared this research on 31 December 2026, at the author's request
> (« L'historique de l'étude des langage est à chercher dans les premiers commits du projet »). Every recommendation is a proposal for the author to ratify; nothing here is decided.
> Local working paths were replaced by the branch and commit they denote. The *declared-only list* is the
> 33 languages of [`genealogy-data/language.csv`](genealogy-data/language.csv) whose evidence is
> « déclaration-seule », joined with their rows in `relation_k7pl.csv` and `language_origin.csv`, in
> code-point order of names; it was extracted for this research and is not committed. Helper scripts are
> not committed either; each computed figure states what it was computed from.

Date of the research: 31 December 2026 (UTC). Read-only on every repository; this file is the only output.
Source: the repository's history, all refs (`git log --all`: 2,828 commits; local branches, `origin/*`, the detached
heads of the other local copies, whose tips are all reachable here, including `claude/lemma-lot-1` for #335 and
`origin/r352` / `origin/research/calculi-foundations-demonstrations` for #352).

## Conventions, method and limits

- **Fact**: observed in a commit (hash, date, `file:line` at that commit). **Interpretation**: my reading.
  **Proposal**: offered to the author, decides nothing. Quotes in « » are verbatim; French is not translated.
  Where a quoted line contains the author's personal name, the quote stops before it.
- Searches: `git log --all --reverse -G<ERE> --name-only` (pickaxe, so a commit is listed when it adds or removes a
  matching line), once case-sensitive and once with `-i`; then `git grep` at the commits found and at every branch tip
  for today's state; `git show` for context. Patterns used, besides each name: `Caseau`, `HPCC`, `openCypher|GQL`,
  `Rebol|REBOL|Red/System`, `Mozart`, `Gambit` (catches Gambit-C), `\bed\b`, `` `ed` ``, and identity keywords
  (Winterbottom, Newsqueak, Limbo, PGAS, Halstead, Nygaard, Saraswat, Mooers, Nunes, Henrion, Hanus, von Thun,
  Mårtenson, Papert, Rumpf, WSO2, « design by contract »).
- Excluded as the study itself: `d0563c6f` and `40ff157b` (2026-12-31, `theoretical-projects/benchmark/`). Other
  studies committed on 2026-12-31 on other branches (usability `0bb9c192`, platform `22e175ac`) are kept and named.
- False positives removed by reading each hit: French « claire »/« CLAIRE » (corpus `:6555`, `:7433`); « tracé »
  (matches `\btrac\b` under `-i`); « Analytical » (`arcs.json:657`, theory inventories of 2026-12-30); the
  citation key `cyphertSolvablePolynomialIdeals2024` (`arcs.json:1057`); Haskell Curry and Curry–Howard (all
  « Curry » hits outside the study); the co-author « Dylan » McDermott (`biblio/references.json:5700` at
  `72ed0100`); Scala-Steward and a fuzzing-language list in `docs/security/workstreams/scorecard/AUDIT.md:84,88`
  (`b94a4e31`); `tea.xyz` in the platform study; « Redémarrage », « Redéfinition », the Lean definition `Red` in
  `proofs/Metatheory/LambdaNormalization.lean` (`e4462a5d`), « Red words » of colorForth; « magicien d'Oz »
  (Wizard-of-Oz protocol, corpus `:6216`, `:6277`, `:6355`); `sed`/`awk` as shell commands in scripts, CI and
  `docs/journal/2026-09-07-passe-theoremes.md:64`, `wiki/calculi-specification-evidence.md:194`; « ed. » (editor)
  in references.
- Limits. (1) Pickaxe sees text diffs only; PDFs and other binaries are not searched. (2) **History gap (Fact)**:
  1,897 commits in October, 65 in November, 850 in December; only 3 commits between 2026-11-03 and 2026-12-24
  (`ede6d365`, `81475383`, `a9410aa2`). The #335 author answers dated November (VOC-2026-11-06-…, VOC-2026-11-12-…)
  enter this repository only through the rebase `817b6ad0` (2026-12-26, « Preserve the complete PR #335 research
  record »), on `claude/lemma-lot-1` only; their November commits are not in any ref here. (3) The working folder
  of `93468086` was not read in depth (another agent's scope); I only located the 34 names in it and followed what
  became of it.

---

## 1. Where the language-study content of the early folder went

### 1.1 The chain of moves (Fact)

| Step | Commit, date | What happened to the language-study material |
|---|---|---|
| Deposit | `93468086`, 2026-10-01 | `docs/recherche/corpus.md` (8,236 lines), `questions.md` (2,465), `manques.md`, `arc-g-*.md`; `docs/methode/doctrine.md`, `protocole.md`; `docs/suivi/primitives.md`; `archives/outillage-org/donnees/arcs.json` (bibliography keys by arc A–M); `archives/manuscrit-org/` (Org manuscript). Message: « Ne sont pas repris : … les résumés d'éditeurs du corpus. docs/PROVENANCE.md dit d'où vient chaque fichier. » |
| Same day | `dc08eff9`, 2026-10-01 | Six « À explorer pour un futur état de l'art » comments removed from `spec/` and « archivés dans docs/recherche » (they become `docs/research/commentaires-du-manuscrit.md`). |
| Reorganisation | `7717c62e`, 2026-10-07 | Renames only: `docs/recherche` → `docs/research`, `docs/methode` → `docs/method`, `archives/` → `docs/archives/`, `docs/suivi/primitives.md` → `docs/tracking/primitives.md` (`git log --follow`). `corpus.md` is never edited between deposit and deletion (`git log --follow` shows only `93468086`, `7717c62e`, `6f883465`). |
| Retirement of registers | 2026-10-25, 12:09–12:14 (`decf008b`, `aa587ebd`, `36fb10fa`, `e2647762`, `5bf6f33e`, …) | « retire legacy register from active path »: `docs/research/questions.md` becomes a 9-line pointer « Registre historique déplacé » to `docs/history/2026-10-25-research-questions-register.md`; `docs/bibliography/a-charger.md` loses 218 lines, among them `` `vanroyHistoryOzMultiparadigm2020` | l'explicité comme leçon d'échec `` and `` `brooksCritiqueCommonLISP1984` `` (`5bf6f33e`, diff lines 168-169). |
| Closure | `6f883465`, 2026-10-25 19:52 | « docs: consolidate documentation into wiki and close docs »: 423 files, 75,212 deletions. Deleted: `docs/research/corpus.md`, `docs/archives/**` (Org manuscript, `arcs.json`), `docs/method/doctrine.md`, `protocole.md`, `docs/history/**`, `docs/PROVENANCE.md`. Added: `wiki/research.md` (770 lines), `wiki/method.md` (388), `wiki/decisions.md` (2,040) and others. Renamed with edits: `docs/tracking/primitives.md` → `wiki/primitives.md`; renamed unchanged: `docs/bibliography/decisions-bibliographiques.json` → `wiki/bibliography-decisions.json`. **The commit message has no body.** |

### 1.2 What the closure recorded about the corpus (Fact)

- `6f883465:wiki/research.md:653-661`: « **Corpus.** The 8,236-line corpus is a bibliographic and ergonomic working
  instrument, not content: the structured bibliography is already closed in the wiki assets, corpus constitution is
  already a section of [method]\(method.md), and segments identified but not imported and not read cannot be
  integrated. It is abandoned as an instrument, with its reason traced; only precise author syntheses, one by one,
  could one day join this page. » Still present today: main `4e4a401e:wiki/research.md:2716-2724`, #335
  `31e10576:wiki/research.md:4306-4314`.
- `6f883465:wiki/research.md:128-133`: « Detailed research history, including working analyses, research questions,
  and corpus notes, was kept in `docs/research/` until the research closing of 2026-10-25 and now survives in git
  history ».
- `6f883465:wiki/research.md:538-540`: « Verdicts, not registers, were carried forward; the detail of every file,
  with its reason, is in the migration matrix. »
- `6f883465:wiki/HOME.md:120-124`: « The per-lot correspondence between old and new files was recorded in a temporary
  migration matrix during the refactor; that matrix itself was deleted … and survives in git history. »
  **Fact: no file of that name (`_migration-matrix.md`, referenced in `6f883465:scripts/ci/wiki_export.mjs:7`) was
  ever committed in any ref** (`git log --all --name-only | grep migration-matrix`: none; `-S'_migration-matrix'`:
  only `6f883465`). The per-file reasons the wiki points to are therefore not retrievable from this repository.
- `6f883465:wiki/research.md:672-686` (« What was dropped in consolidation »): « That index is not reproduced here »;
  the former Arc G and corpus registers « have been retired from this active research list ».
- `6f883465:wiki/method.md:289-297` (« Corpus constitution »): « A literature corpus is constituted explicitly:
  criteria stated before collection … and a report of what was consulted without being taken. » (a method rule, no
  corpus content); `:367-368` leaves its placement open; `:375-379`: « The doctrine's dated lesson journal
  (September 2026 searches, export failures, probes and transport faults) is not transcribed ».
- Earlier disposition records: `93468086:docs/PROVENANCE.md:15` (« résumés d'éditeurs de `meta/corpus.org` (633 blocs
  `#+BEGIN_ABSTRACT`) | textes de tiers ; les synthèses et analyses de l'auteur sont conservées ») and `:59`
  (« `meta/corpus.org` | `docs/recherche/corpus.md` | org → md (résumés éditeurs retirés) »);
  `6f883465^:docs/RESEARCH.md:78` (« [corpus.md]\(research/corpus.md) — the literature corpus and what it allows one
  to read (28 August 2026, with a state note of 3 September); publisher abstracts removed »). Both files were deleted
  by `6f883465`. The core-vocabulary historical inventory of 2026-10-25 (entries H-G01 to H-G08) lists `questions.md`,
  `manques.md`, `arc-g-*.md`, `a-charger.md`, `protocole.md`, but not `corpus.md`.

### 1.3 What survives, and where (Fact)

- **`wiki/research.md`** (at `6f883465`): the arc taxonomy A–M of `arcs.json` (`:277-303`, « a historical taxonomy, not
  a current research claim »), but « the key-by-key map itself is not carried over … the old short keys no longer
  resolve » (`:281-286`); the six « Manuscript backlog » questions (`:542-573`), which come from the spec comments
  removed by `dc08eff9`, not from the corpus (Rust, Elm, Roc; Agda, Idris, Hazel; Nushell, PowerShell, Elvish; jq,
  Miller; Nix, Guix, Unison; APL/J/K/BQN/Uiua; Rust and Zig); three open questions of the research-question
  register (`:139-153`). Language names on the page at closure: only those of the backlog plus Granule.
- **`wiki/primitives.md`** (from `docs/suivi/primitives.md`, deposit `:19`): candidate words with language
  attestations (Lisp ×12, Haskell ×5, Scheme ×4, OCaml ×3, Clojure ×2, Standard ML, Rust, Koka, Granule, Oz). On main
  today: `4e4a401e:wiki/primitives.md:89` « Oz a échoué en partie sur la verbosité de sa lambda ».
- **`wiki/method.md`** and **`wiki/decisions.md`** at closure: no programming-language name except one « Nix » in
  decisions.
- **Spec** (already before the deposit): the language-history papers of the corpus's « LES RÉFÉRENCES À CITER »
  that the manuscript cites at `72ed0100` remain cited on main and #352: `hudakHistoryHaskellBeing2007`,
  `berryLessonsDesignStandard1993`, `appelCritiqueStandardML1993`, `macqueenHistoryStandardML2020`,
  `clingerHygienicMacroTechnology`, `hickeyHistoryClojure2020`, `symeEarlyHistory2020`,
  `brownDevelopmentAPL2Syntax1985`, `saalConsiderationsDesignCompiler1978`, `reynoldsGEDANKENSimpleTypeless1970`.
  Never cited, never in the bibliography, gone with the corpus: `vanroyHistoryOzMultiparadigm2020`,
  `brooksCritiqueCommonLISP1984`, `griswoldHistorySNOBOLProgramming`, `griswoldSuggestedRevisionsAdditions1974`,
  `perlisTranscriptsPresentations1978`, `kingHistoryGroovyProgramming`, and Winkler and Flatscher (REXX).
- **Later re-entries are fresh research, not carry-over**: from `ce76f31d` (2026-10-26) the « reading lot » in
  `wiki/questions.md` and `wiki/research.md` cites languages from primary sources (Rebol, Tcl, Raku, Nix, Ada,
  SNOBOL, Carp…), none attributed to the corpus.

### 1.4 What was dropped (Fact, from the absence of any later hit)

The per-language lessons and grey literature of the corpus: the Readable project and its list of failed readable
Lisps (Dylan), the Gambit-C `six` and Bigloo alternative syntaxes, SRFI-49, Forsp, April, Kamilalisp, Bone Lisp,
Raku slangs, the TXR thread, the Fortran ignored-spaces anecdote, the REXX notation rules, the Van Roy et al. Oz
lessons, the Elixir lesson, the Prolog case-convention remedy, the Rebol/Tcl lines of the « témoin des cent
langages » (T-57; `corpus.md:8214`: « les notes par langage du témoin des cent langages, qui existent une par entrée
et ne sont pas lues »), the key-by-key arc map, and the doctrine's « transport fault » lessons (Oz). None of these
strings (`April`, `Kamilalisp`, `Bone Lisp`, `Readable`, `SRFI-49`, `Bigloo`, `Slap`, `matklad`, `Groovy`,
`T-57`, `cent langages`) appears in any ref after `6f883465`.

*Interpretation.* The disposition is recorded in one wiki paragraph (abandoned as an instrument), not item by item;
the item-by-item record it relies on (the migration matrix) is missing. The deleted corpus therefore holds the only
traces of several « declared » names (section 2). *Fact, side note:* the wiki's « the old short keys no longer
resolve » is not exact: 178 of the 2,501 distinct keys of `arcs.json` are entry keys of `wiki/references.json` at
the same commit `6f883465` (e.g. `ABEL-COALG`, `BERNARDY`, `CICEK`).

---

## 2. The 33 names (and Oz/Mozart): first entry into tracked text and later traces

### 2.1 Names with a trace before the study

**AWK and sed (with ed).** *Fact.* First at `72ed0100` (2026-10-01), `spec/Spec/AnnexeC.lean:36-40` (annex « C. SUSHI
- The K7PL's (fake)Shell »): « Les utilitaires POSIX usuels — `sed`, `awk`, `xargs` — y sont remplacés par des
combinateurs de flux (`stream-sed`, `stream-awk`, `spawn-fibrilles`) opérant directement sur les R-expressions du
chapitre 4 … Un filtre shell n'est ainsi qu'un motif compilé en automate, avec les mêmes garanties de terminaison et
de complexité que n'importe quel usage de `match` en couche 3. » Org source: `93468086:archives/manuscrit-org/K7_Sushi.org:7`.
`3a194902` (2026-10-06) `docs/migration/L1-ANNEXES-EXTRACTION.md:42`: « Les combinateurs `stream-sed`, `stream-awk`
et `spawn-fibrilles` doivent être traités comme propositions d'outillage, et non comme primitives ou composants
implicites de la stdlib. » `d84021fd` (2026-10-06) removes annexes B, C, D from `spec/`; the tooling copy
`tooling/prototypes-bcd/AnnexeC.lean:28` (today `tools/prototypes-bcd/AnnexC.lean:28`, `170bd2a4`) keeps « Les
combinateurs de flux mentionnés ici restent des propositions d'outillage » but names none of them. K7_Sushi.org and
the migration note were deleted by `6f883465`. AWK re-enters only at `817b6ad0` (2026-12-26, `claude/lemma-lot-1`):
`wiki/questions.md:6781-6802` (Q-LEM-208, answer VOC-2026-11-12-001 « All of them as AWK but the flow is rooted to
automatas »), `:7076-7081`, `:7507`, `:7596-7597`, `:7893`, `:8049`, `:8058`, `:8150`; `wiki/research.md:2466`,
`:2531`, `:2546`, `:2653`, `:3081`, `:3220`, `:3399`, `:3530`, `:3670`; `wiki/decisions.md:946`, `:975`, `:997`. Not on
main. *Fact.* `ed` as a language: no trace in any ref.

**Dylan.** *Fact.* `93468086:docs/recherche/corpus.md:6220`: « Le projet *Readable* nomme les tentatives ratées de
rendre Lisp lisible — M-expressions, IACL2, Dylan — et la cause : elles n'étaient ni génériques ni homoiconiques. »
`:8106` (quoted discussion): « divers dialectes de Scheme qui ont fini par se muer en des choses comme ***Dylan*** »,
and « ***CINQ TENTATIVES NOMMÉES, ET UNE SEULE A SURVÉCU EN CHANGEANT DE LANGAGE — Dylan.*** » Deleted by `6f883465`;
nothing since.

**Elixir.** *Fact.* `93468086:docs/recherche/corpus.md:288`, under the entry `vanroyHistoryOzMultiparadigm2020`,
heading « Changer de syntaxe après adoption »: « Le remède connu est un langage frère sur la même machine — Elixir sur
la machine d'Erlang — et non une révision en place. Répond à QH-3. » (QH-3, `93468086:docs/recherche/questions.md:1667`:
« Quels langages ont changé de syntaxe APRÈS adoption, et à quel coût ? »). Deleted by `6f883465`. Re-enters at
`817b6ad0` (#335 only): `wiki/questions.md:6583-6600` (pin operator; answer VOC-2026-11-06-001 « l'approche d'elixir
est intéressante »), `:6939-6944` (`with`), `:7106`, `:7564-7568`; `wiki/research.md:2507-2510`, `:2545`, `:2650`,
`:2656`, `:2663`.

**Forsp.** *Fact.* `93468086:docs/recherche/corpus.md:6880`: « FORSP — *le minimum de formes spéciales, et l'axe B de
T-57 par une autre porte* »; `:6882`: « ***3 formes spéciales syntaxiques seulement*** », « `quote` EST LA SEULE FORME
QUE L'ÉVALUATEUR DOIT TRAITER SPÉCIALEMENT », and « le couple `thunk` / `force` de l'appel par poussée de valeur est
une distinction de PHASES portée par une parenthèse, sans tour et sans niveau ». Deleted by `6f883465`; nothing since.
(The case-sensitive search misses it: the corpus writes « FORSP ».)

**Fortran.** *Fact.* `93468086:docs/recherche/corpus.md:6072`: « Le fil rapporte l'anecdote du Fortran, où les espaces
sont ignorées : `DO 15 I = 1.100` au lieu de `DO 15 I = 1,100` est lu comme une affectation à une variable `DO15I` »;
`:8230` (« les espaces du Fortran »); bibliography keys in `archives/outillage-org/donnees/arcs.json:418`, `:844`
(`backusFORTRANAutomaticCoding1957`), `:1196`, `:1766`, `:1976`, `:3011`, `:3027`, `:3176`, `:3475`. All deleted by
`6f883465`; none of these keys is in `wiki/references.json`.

**Gambit Scheme.** *Fact.* `93468086:docs/recherche/corpus.md:8106`: « Divers Scheme ont également inclus des
***syntaxes ALTERNATIVES*** : `six` dans ***Gambit-C*** me vient immédiatement à l'esprit. » Deleted by `6f883465`.
Indirect: Gerbil (hosted on Gambit) in the spec since `72ed0100:spec/Spec/C5.lean:156`.

**Kap.** *Fact.* First at `817b6ad0` (2026-12-26, `claude/lemma-lot-1` only): `wiki/questions.md:7596` (answer
VOC-2026-11-12-016): « La couche 3 utilise uniquement des opérateurs sur la stack issue des travaux historiques CBQN,
Uiua, KAP, J, FIXAPL, etc. »; also `:7597`, `:8284`; `wiki/research.md:3095`, `:3514`.

**Logo.** *Fact.* First at `0bb9c192` (2026-12-31, usability study, branch `claude/usability-notes-…`),
`theoretical-projects/usability/usability-framing-synthesis-2026-12-27.md:223` (« ### Lisp, Logo et Scheme »),
`:227`: « Logo naît en 1966-1967 comme langage explicitement conçu pour les enfants en modifiant surface et
environnement hérités de Lisp »; `:229`: Pea and Kurland 1984 « ne rapportent aucun avantage des élèves Logo en
planification ». Other « logo » hits are images (licence text, badges).

**Prolog.** *Fact.* `93468086:docs/recherche/corpus.md:180` (entry `appelCritiqueStandardML1993`): « un constructeur
mal orthographié est accepté par le compilateur. Le remède connu est la convention de casse de Prolog, adoptée par
Haskell. »; keys in `arcs.json:1373` (`colmerauerPrologSessionChair`, arc F), `:1661`, `:1805`, `:2972`, `:3000`,
`:3092-3093`, `:3122-3123`, `:3214`, `:3335`, `:3394`, `:3420`, `:3437`, `:3464`. Deleted by `6f883465`. Then
`817b6ad0` (#335): `wiki/questions.md:6593` (option C « Non-linear patterns, as Prolog and Erlang », not chosen:
answer A), `:7760` (CHR « In contrast to Prolog »). Then `22e175ac` (2026-12-31, platform study, branch
`claude/platform-notes-…`): `theoretical-projects/platform/initial-framing-2026-12-28.md:106` « systèmes de règles
dans la filiation Prolog et Datalog », `intent-note-2026-12-28.md:85` « règles dans la lignée Prolog et Datalog ».

**REXX.** *Fact.* `93468086:docs/recherche/corpus.md:6345`: « « Cognitive Load in Programming Education: Easing the
Burden on Beginners with REXX » », Winkler et Flatscher; `:6607`: « *le seul article du corpus qui donne des règles de
notation, et il cite Stefik* »; `:6613-6614`: `repeat` rather than `for`, a single `=` rather than `==`. Deleted by
`6f883465`; nothing since.

**Red / Red/System (Rebol).** *Fact.* Red and Red/System: no trace in any ref. Rebol: `93468086:docs/recherche/corpus.md:5785`
(« T-57, témoin des cent langages — Tcl « beau dans sa simplicité », Rebol « minuscule mais puissant, *qui n'a pas
tout à fait pris* » »), `:8212` (« Ada, Smalltalk, Forth, Rebol, APL »); deleted by `6f883465`. Re-enters with the
reading lot: `c323765c` (2026-10-27, branch `claude/nifty-bardeen-whx5pv`) `wiki/questions.md` (« **B — A path mark,
Rebol style.** », answer VOC-2026-10-27-024: « option A mais avec l'encodage HTTP pour les espaces »), `4bd1047c`
(2026-10-27) refinements (answer VOC-2026-10-27-086: B, `+name` as `:name t`); on main via the squash `fefdab00`
(2026-11-02): `4e4a401e:wiki/questions.md:1193`, `:1197`, `:2634`, `wiki/research.md:921`.

**Oz / Mozart.** *Fact.* `93468086:docs/suivi/primitives.md:19` (« Oz a échoué en partie sur la verbosité de sa
lambda »), `docs/recherche/corpus.md:248`, `:260`, `:274-292` (entry `vanroyHistoryOzMultiparadigm2020`), `:384`;
`docs/methode/doctrine.md:182`, `docs/methode/protocole.md:91` (« ***AVANT DE TRANSPORTER UNE LEÇON D'UN LANGAGE À
K7PL, VÉRIFIER QUE L'OBJET DONT ELLE PARLE FAIT CHEZ NOUS LE MÊME TRAVAIL.*** »). Corpus `:280`: « Quatre opérations
rendues implicites au départ ont été retirées après usage : la concurrence, l'état mutable, la paresse, la recherche.
… C'est P3, tiré d'un retour d'expérience de trente ans. »; `:292`: « Les trois paires de délimiteurs d'Oz servent des
constructeurs de données — enregistrements, listes, fonctions — et non un marquage de couche : le rapprochement avec
K7PL ne tient pas, et R-44 est retirée avec son motif. » Corpus, doctrine and protocol deleted by `6f883465`. The
primitives line survives: `wiki/primitives.md:89` on main and on every branch tip. Mozart: no trace.

### 2.2 Names with no trace before the study (Fact)

No hit in any ref, in any tracked path, before `d0563c6f` (first file and line given in the study's
`genealogy-data/language.csv`): Alef (`:124`), Analytica de Lumina (`:125`), Ballerina (`:127`), CLAIRE de Caseau
(`:128`), Chapel (`:129`), Curry (`:130`), Cypher (`:131`), ECL de HPCC Systems (`:134`), Eiffel (`:135`), Janus
(`:152`), Joy (`:153`), MultiLisp (`:160`), Nim (`:161`), RTL de GCC (`:169`; no `RTL` in any sense anywhere),
Red/Red/System (`:173`), SPARQL (`:177`), Scala (`:179`), Simula (`:180`), Soufflé (`:181`), TRAC (`:184`), Tea de
Jorge Nunes (`:186`), Verilisp (`:189`). Nearest non-name traces worth recording:

- Alef: none of Winterbottom, Newsqueak, Alef; `18b69f7a` (2026-10-23) adds Plan 9 and Inferno with « Langage Limbo »
  to the K7OS OS comparison (main `theoretical-projects/k7os/R8-operating-systems-comparison.md:352-353`, `:439`), a
  K7OS document, not K7PL.
- Curry: `bc7bfa17` (2026-12-30, `research/notation-and-theory-coverage`) `theoretical-projects/theory-sources.md:184`
  proposes « [Antoy, Echahed and Hanus 1994](https://doi.org/10.1145/174675.177899) (likely) » as the source of the
  spec's « Narrowing », status « proposed ».
- Eiffel: the C5 `contract` regime « des pré- et post-conditions sur $`\Delta` » exists since
  `72ed0100:spec/Spec/C5/SExpressionsUniverselles.lean:151`; `bc7bfa17` `theory-sources.md:181` proposes « [Meyer
  1992](https://doi.org/10.1109/2.161279) » for « Pre- and postconditions (design by contract) ».
- Joy: « tradition Forth/Factor » since `72ed0100:spec/Spec/C4/EchelleLocale.lean:130` and
  `C5/NotationsSpecialisees.lean:47`; the C5 sentence is removed by `fefdab00` (2026-11-02), the C4 one remains.
- Simula: « semicoroutines asymétriques » since `72ed0100:spec/Spec/C4/EchelleLocale.lean:148`.
- Soufflé: `sahebolamriBringYourOwn2023` cited since `72ed0100:spec/Spec/C4/EchelleDuSysteme.lean:222`.
- Scala, Verilisp: the Herlihy et al. and de Muijnck-Hughes citations are in `72ed0100:spec/Spec/C5.lean:36`, `:40`,
  without naming Scala or Verilog.
- Nim: « même local et non atomique » enters at `b77c1c0d` (2026-12-28, #352)
  `spec/Spec/C4/MemoryModels.lean:144`.

---

## 3. The early spec at `72ed0100` and how its list of languages changed

`1876c537` (2026-09-28) was a three-file skeleton without language names; `72ed0100` (2026-10-01) is the first
converted manuscript (106 files under `spec/`).

### 3.1 Languages named at `72ed0100` (Fact)

- **C5 « SYNTAXE ET MISE EN PRATIQUE »**: `C5.lean:69` and `:151-152` (APL, BQN, Uiua, « glyphes tacites »); `:76`
  (« les langages à syntaxe traditionnelle de type C, Perl et Java ne donnent _pas_ de taux significativement
  supérieurs à ce témoin », Stefik); `:128-129` (JavaScript, Java, Lopes); `:153` (Lisp); `:155-157` (« La syntaxe
  parenthésée de la couche 2 doit plus précisément aux Lisps applicatifs modernes — TXR Lisp, Gerbil, LFE — qu'à la
  tradition générale, eux seuls ayant montré qu'une liste imbriquée reste praticable pour orchestrer des systèmes
  réels »); Clojure only through `hickeyHistoryClojure2020` (`:62`). `C5/NotationsSpecialisees.lean:28-29` (APL, BQN,
  Uiua), `:46-48` (« dans la tradition de Forth et Factor »), `:54-56` (APL and C++ retrospectives), `:90-94` (Terra,
  Racket), `:158` (APL), `:208-212` (F# `async`). `C5/SExpressionsUniverselles.lean:26` (Lisp), `:113` (Standard ML,
  Appel), `:151-154` (`contract`, `logic` regimes). `C5/CeQuUneMacroDeclare.lean:188` (Lisp).
- **Comparisons elsewhere**: C1 `AxiomatiqueGerminale.lean:45`, `:63` (Haskell), `:966-967` (Lisp-1/Lisp-2),
  `Postulats.lean:28-29` (Cyclone, C++11, Rust, Linear Lisp, Clean, Alms); C3 `LeSystemeGradue.lean:24`, `:172-176`
  (Granule, OCaml, Haskell, Idris), `:376` (Clean), `LesContraintesDeValeur.lean:37` (Futhark); C4
  `EchelleDeLActeur.lean:29` (Pony), `EchelleDuSysteme.lean:302` (WebAssembly), `:662` (Datalog),
  `EchelleLocale.lean:130` (Forth/Factor), `:172` (Idris); C6 `CeQueLeSolveurRetourne.lean:83-84` (« Standard ML a
  des signatures riches et pas d'effets dans son interface », « Haskell a les effets dans ses types »), `:388`
  (WebAssembly), `LeProcessusDeCompilation.lean:87` (Granule); C7 `EtudeDeCasIArchitectureReactiveNative.lean:25`
  (Elm, React); annexes: A `:46` (Rust, Elm, Roc), B `:91` (Agda, Idris, Hazel), C `:36-37`, `:44` (`sed`, `awk`,
  `xargs`; Nushell, PowerShell, Elvish; jq, Miller), D `:56` (Nix, Guix, Unison), E `GrammaireDesTermes.lean:52`
  (Standard ML), `TableDesGlyphes.lean:37` (APL/J/K/BQN/Uiua), `:167`, `:174` (BQN); `C4/ModelesDeMemoire.lean:97`
  (Rust, Zig); acronym list (APL, LFE « Lisp Flavoured Erlang », PCRE, MLIR, WAT).
- Of the 33, only **AWK and sed** are named in the manuscript, in annex C.

### 3.2 Changes (Fact)

| Commit, date | Change in the list |
|---|---|
| `dc08eff9`, 2026-10-01 | Six « À explorer » comments removed (Rust, Elm, Roc; Agda, Idris, Hazel; Nushell, PowerShell, Elvish, jq, Miller; Nix, Guix, Unison; APL/J/K/BQN/Uiua; Rust and Zig), archived, then carried to `wiki/research.md:542-573`. Zig and Roc leave the spec. |
| `d84021fd`, 2026-10-06 | Annexes B, C, D out of `spec/`: `sed`, `awk`, `xargs`, `stream-sed`, `stream-awk` leave the spec. |
| `280305be`, 2026-10-21 | C5 introduction rewritten: Clojure named (« décrit dans la réflexion de Hickey sur l'histoire de Clojure »); Stefik's languages detailed (Java, Perl; « contrairement à Python, Ruby et Quorum »); Coblenz's study names Obsidian and Solidity; TXR Lisp, Gerbil, LFE kept, the claim softened (« s'inspire plus particulièrement de Lisps applicatifs modernes … dont les usages illustrent »). The empirical paragraphs later live in `C5/EmpiricalDiscussion.lean` (created by `0c679385`, 2026-11-02; main `:24-26`, `:31-37`). |
| `fefdab00`, 2026-11-02 (squash of #311) | C5: the Forth/Factor sentence removed; FIXAPL (`lockwoodFIXAPL`), BQN Choose, SQL (« `sql`, d'après le SQL standard, sera le premier »), the K framework added. |
| `c1c00580`, `0c679385`, 2026-11-02 | Bibliography entries `kylhekuTxrReferenceManual`, `gerbilSchemeReference`, `lispFlavoredErlang`, then cited in C5 (main `C5.lean:79-82`). |
| #352 (`origin/r352`, December) | New elsewhere: Koka, Eff, Effekt (C1, C2), Erlang `receive` and links, Pony capabilities (C4 `ActorScale.lean:105-129`), Agda, Coq, Nominal Isabelle, Datalog case study. C5 adds only Lean and Nominal Isabelle. |

Today (main `4e4a401e`) C5 names: APL, BQN, Uiua, FIXAPL, Lisp, TXR Lisp, Gerbil, LFE, Clojure, Racket, Terra,
Standard ML, F#, C++, Java, JavaScript, Perl, Python, Ruby, Quorum, Obsidian, Solidity, SQL, K. None of the 33 has
been in the spec since `d84021fd` (2026-10-06), on any branch.

---

## 4. Comparison with the earlier verdicts, name by name

Earlier verdicts: [`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md), [`declared-filiations-18-33-research-2026-12-31.md`](declared-filiations-18-33-research-2026-12-31.md) (summary tables), [`identities-keys-families-research-2026-12-31.md`](identities-keys-families-research-2026-12-31.md)
(Oz). « Changes » means the history adds a trace or a trait those reports, which read only today's copies, could not
see.

1. **AWK** — earlier: CORRECTED; counterpart only in the wiki (#335). *Fact*: an earlier, now removed, spec trace
   (annex C, 2026-10-01 to 2026-10-06) relates AWK to stream combinators over R-expressions compiled to automata.
   *Interpretation*: consistent with the corrected trait (flow routed to automata); the #335 answers (2026-11-12) are
   not the first statement of the relation. Verdict kept, provenance extended; « only in the wiki » is true today.
2. **Alef** — CORRECTED; no name trace. Unchanged (Plan 9/Inferno only in K7OS R8).
3. **Analytica** — NO COUNTERPART FOUND. Unchanged.
4. **Ballerina** — CORRECTED. Unchanged.
5. **CLAIRE** — CORRECTED (partial). Unchanged.
6. **Chapel** — CORRECTED. Unchanged.
7. **Curry** — CORRECTED; « Curry » hits are Haskell Curry. Unchanged by name. *Interpretation*: `theory-sources.md:184`
   (2026-12-30) proposes Antoy–Echahed–Hanus needed narrowing as the source of K7PL's narrowing, while
   [`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md) calls the two narrowings homonyms. Two agent outputs disagree; neither is an author decision.
8. **Cypher** — CORRECTED (partial). Unchanged.
9. **Dylan** — CORRECTED (sealing, hygienic macros; dispatch as contrast). *Fact*: a deleted corpus trace exists
   (`corpus.md:6220`, `:8106`). *Interpretation*: the recorded trait is different: Dylan as the one readable-Lisp
   notation that survived « EN CHANGEANT DE LANGAGE », losing homoiconicity: a notation contrast. Changes: no longer
   « without trace »; trait to reconsider.
10. **ECL** — CORRECTED (new hypothesis). Unchanged.
11. **Eiffel** — CORRECTED; no trace. Unchanged by name; the `contract` regime (spec since `72ed0100`) and the Meyer
    1992 proposal (`theory-sources.md:181`) agree with the earlier counterpart.
12. **Elixir** — CORRECTED; counterpart only in the wiki. *Fact*: an earlier deleted trace (`corpus.md:288`): sibling
    language on the same machine as the remedy for a syntax change after adoption (QH-3). Wiki verdict unchanged; a
    second trait to record.
13. **Forsp** — CONFIRMED, « none by name ». *Fact*: name-level trace in the deleted corpus (`:6880-6882`), with the
    CBPV `thunk`/`force` reading and the minimal special forms. Changes: the confirmation gains a source in the
    author's corpus; « none by name » is corrected.
14. **Fortran** — CONFIRMED (arrays, aliasing, pure procedures), no name trace. *Fact*: deleted corpus trace
    (`:6072`, `:8230`) and arc-map keys. *Interpretation*: the trace is a notation contrast (ignored spaces), not
    the confirmed trait. Partly changes: no longer « without trace »; trait not supported by it.
15. **Gambit Scheme** — CORRECTED; indirect via Gerbil. *Fact*: deleted corpus trace (`:8106`, Gambit-C `six`). Partly
    changes: a direct trace exists, about alternative syntax, not native compilation or continuations.
16. **Janus** — CORRECTED. Unchanged.
17. **Joy** — CONFIRMED (quotations not taken). Unchanged; note the Forth/Factor sentence left C5 at `fefdab00`.
18. **Kap** — COUNTERPART ONLY IN THE WIKI. Confirmed; first in this repository at `817b6ad0` (2026-12-26), #335 only.
19. **Logo** — NO COUNTERPART FOUND. Unchanged for K7PL; the usability study (`0bb9c192`) supports the identity
    (learner's language) and the contrast (no measured learnability advantage).
20. **MultiLisp** — CORRECTED. Unchanged.
21. **Nim** — CONFIRMED. Unchanged (anchor dated `b77c1c0d`, 2026-12-28).
22. **Prolog** — CORRECTED (#335). *Fact*: deleted corpus lesson (case convention against misspelled constructors,
    `:180`), arc-map keys, platform-study filiation line (2026-12-31). *Interpretation*: K7PL answered the same trap
    with the `:` label sigil (C5 since `72ed0100:SExpressionsUniverselles.lean:108-114`, citing Appel), so Prolog's
    remedy is a contrast. Partly changes: one more trait.
23. **REXX** — COUNTERPART ONLY IN THE WIKI (template patterns, unnamed). *Fact*: deleted corpus trace (`:6345`,
    `:6607-6614`) about beginner notation rules. Partly changes: a name-level trace exists, with another trait.
24. **GCC RTL** — NO COUNTERPART FOUND. Unchanged.
25. **Red / Red/System** — COUNTERPART ONLY IN THE WIKI (second degree, via Rebol). Unchanged; the Rebol trace starts
    in the deleted corpus (`:5785`) and re-enters the wiki on 2026-10-27 (branch) and 2026-11-02 (main).
26. **SPARQL** — CORRECTED (partial). Unchanged.
27. **Scala** — CORRECTED. Unchanged.
28. **Simula** — CORRECTED (term-level). Unchanged; the term dates from `72ed0100`.
29. **Soufflé** — CONFIRMED / CORRECTED. Unchanged.
30. **TRAC** — CORRECTED (contrast). Unchanged.
31. **Tea** — NO COUNTERPART FOUND. Unchanged.
32. **Verilisp** — NO COUNTERPART FOUND. Unchanged.
33. **ed / sed** — CORRECTED (regex addresses, regex compiled to automata). *Fact*: `sed` named in the normative
    manuscript (`AnnexeC.lean:36-37`) with `stream-sed` over R-expressions and « un motif compilé en automate »;
    removed 2026-10-06. Changes: strengthens the corrected trait with a direct, now removed, spec trace; `ed`
    remains without trace.
- **Oz / Mozart** — earlier: identity only (« Oz 3 as implemented by Mozart 1.4.0 »), relation hypothesis « espaces
  de calcul et contraintes ». *Fact*: a trace survives on main (`wiki/primitives.md:89`, lambda verbosity) and the
  deleted corpus recorded explicitness as a lesson (P3) and two withdrawn rapprochements. Changes: not « without
  trace »; the recorded traits are explicitness and syntax lessons, not spaces or constraints.

---

## Summary table

| Name | First commit, date, file:line | Context | Later traces | Changes the verdict? |
|---|---|---|---|---|
| AWK | `72ed0100`, 2026-10-01, `spec/Spec/AnnexeC.lean:36` | « Les utilitaires POSIX usuels — `sed`, `awk`, `xargs` — y sont remplacés par des combinateurs de flux » | Org `K7_Sushi.org:7` (`93468086`); `L1-ANNEXES-EXTRACTION.md:42` (`3a194902`); out of spec `d84021fd` (2026-10-06); #335 `817b6ad0` (2026-12-26) `wiki/questions.md:6781-6802`, `research.md:2466`, `decisions.md:997` | Yes, refines: earlier removed spec trace, same trait |
| Alef | none before `d0563c6f` (`language.csv:124`) | — | K7OS R8 Plan 9/Inferno, Limbo (`18b69f7a`, 2026-10-23), not Alef | No |
| Analytica | none (`language.csv:125`) | « Analytical » only | — | No |
| Ballerina | none (`language.csv:127`) | — | — | No |
| CLAIRE | none (`language.csv:128`) | French « claire » only | — | No |
| Chapel | none (`language.csv:129`) | — | — | No |
| Curry | none (`language.csv:130`) | Haskell Curry, Curry–Howard only | `theory-sources.md:184` (`bc7bfa17`, 2026-12-30) proposes Antoy–Echahed–Hanus for narrowing | No by name; conflict to arbitrate |
| Cypher | none (`language.csv:131`) | key `cyphert…` only | — | No |
| Dylan | `93468086`, 2026-10-01, `docs/recherche/corpus.md:6220` | « M-expressions, IACL2, Dylan — … ni génériques ni homoiconiques » | `corpus.md:8106`; deleted `6f883465` (2026-10-25) | Yes: deleted trace, different trait (notation contrast) |
| ECL | none (`language.csv:134`) | — | — | No |
| Eiffel | none (`language.csv:135`) | — | `contract` regime since `72ed0100` (`SExpressionsUniverselles.lean:151`); Meyer 1992 proposed (`theory-sources.md:181`) | No (agrees) |
| Elixir | `93468086`, `docs/recherche/corpus.md:288` | « un langage frère sur la même machine — Elixir sur la machine d'Erlang » | deleted `6f883465`; #335 `817b6ad0` `questions.md:6583-6600`, `:6939-6944`; `research.md:2507-2510` | Partly: earlier deleted trace, second trait |
| Forsp | `93468086`, `docs/recherche/corpus.md:6880` | « FORSP — *le minimum de formes spéciales* »; `:6882` `thunk` / `force` | deleted `6f883465` | Yes: name trace found; CONFIRMED strengthened |
| Fortran | `93468086`, `arcs.json:418` and `corpus.md:6072` | « l'anecdote du Fortran, où les espaces sont ignorées » | `corpus.md:8230`, arc keys; deleted `6f883465` | Partly: trace is a notation contrast |
| Gambit Scheme | `93468086`, `docs/recherche/corpus.md:8106` | « `six` dans ***Gambit-C*** » | deleted `6f883465`; Gerbil in spec since `72ed0100` | Partly: direct trace, other trait |
| Janus | none (`language.csv:152`) | — | — | No |
| Joy | none (`language.csv:153`) | — | Forth/Factor since `72ed0100` C4:130; left C5 at `fefdab00` | No |
| Kap | `817b6ad0`, 2026-12-26, `wiki/questions.md:7596` (#335) | « CBQN, Uiua, KAP, J, FIXAPL, etc. » | `questions.md:8284`; `research.md:3095`, `:3514`; not on main | No (date fixed) |
| Logo | `0bb9c192`, 2026-12-31, `usability-framing-synthesis-2026-12-27.md:223` | « Logo naît en 1966-1967 comme langage explicitement conçu pour les enfants » (`:227`) | `:229`, `:231` | No (supports identity) |
| MultiLisp | none (`language.csv:160`) | — | — | No |
| Nim | none (`language.csv:161`) | — | « non atomique » from `b77c1c0d` (2026-12-28) | No |
| Prolog | `93468086`, `docs/recherche/corpus.md:180` (and `arcs.json:1373`) | « la convention de casse de Prolog, adoptée par Haskell » | deleted `6f883465`; #335 `questions.md:6593`, `:7760`; platform `22e175ac` `initial-framing-2026-12-28.md:106` | Partly: added lexical-lesson trait (contrast) |
| REXX | `93468086`, `docs/recherche/corpus.md:6345` | « Easing the Burden on Beginners with REXX », Winkler et Flatscher | `:6607-6614`; deleted `6f883465` | Partly: name trace, other trait |
| GCC RTL | none (`language.csv:169`) | no `RTL` anywhere | — | No |
| Red / Red/System | Red: none (`language.csv:173`); Rebol: `93468086`, `corpus.md:5785` | Rebol « minuscule mais puissant, *qui n'a pas tout à fait pris* » | deleted `6f883465`; wiki `c323765c` (2026-10-27, branch), main `fefdab00` (2026-11-02) `questions.md:1193`, `:1197`, `:2634` | No (dates added) |
| SPARQL | none (`language.csv:177`) | — | — | No |
| Scala | none (`language.csv:179`) | Scala-Steward only | Herlihy citation since `72ed0100` C5:36 | No |
| Simula | none (`language.csv:180`) | — | « semicoroutines asymétriques » since `72ed0100` C4:148 | No |
| Soufflé | none (`language.csv:181`) | — | Sahebolamri citation since `72ed0100` C4:222 | No |
| TRAC | none (`language.csv:184`) | « tracé » only | — | No |
| Tea | none (`language.csv:186`) | `tea.xyz` only | — | No |
| Verilisp | none (`language.csv:189`) | — | de Muijnck-Hughes citation since `72ed0100` C5:40 | No |
| ed / sed | sed: `72ed0100`, `spec/Spec/AnnexeC.lean:36-37`; ed: none | « (`stream-sed`, `stream-awk`, `spawn-fibrilles`) opérant directement sur les R-expressions » | as AWK; out of spec `d84021fd` | Yes, strengthens CORRECTED |
| Oz / Mozart | `93468086`, `docs/suivi/primitives.md:19`, `corpus.md:248` | « Oz a échoué en partie sur la verbosité de sa lambda » | `wiki/primitives.md:89` on main and all tips; corpus `:274-292` deleted; Mozart: none | Yes: wiki trace on main; recorded traits differ from the hypothesis |

## Remaining actions

- HUMAN ACTION REQUIRED: decide whether a trace in the deleted corpus (Dylan, Elixir, Forsp, Fortran, Gambit,
  Prolog, REXX, Rebol, Oz) or in the removed annex C (AWK, sed) counts as a « trace » for the study's « déclaré sans
  trace » status, and whether the traits recorded there should replace or join the assumed ones.
- HUMAN ACTION REQUIRED: for Curry, arbitrate between the « homonym » reading ([`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md)) and the
  « (likely) » Antoy–Echahed–Hanus source proposed in `theory-sources.md:184`.
- To recover, if it exists outside this repository: the temporary migration matrix of the 2026-10-25 closure, which
  the wiki says « survives in git history » but which no ref contains; and the November commits of PR #335.
- Recorded, not acted on: `tools/prototypes-bcd/AnnexC.lean:28` speaks of « Les combinateurs de flux mentionnés ici »
  while naming none since `d84021fd`; `wiki/research.md:281-286` says the old arc keys « no longer resolve », while
  178 of them are bibliography keys at the same commit.
