<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Genealogy of the concatenative, process and actor languages studied by K7PL

> **Provenance.** An AI assistant prepared this research on 31 December 2026, at the author's request
> (« il faut approfondir à tous les autres langages » ; « il est tout a fait possible de tracer la
> généalogie ne serait-ce qu'au regard de la fondation des calculi »). Every recommendation is a proposal for the author to ratify; nothing here is decided.
> Local working paths were replaced by the branch and commit they denote. The *declared-only list* is the
> 33 languages of [`genealogy-data/language.csv`](genealogy-data/language.csv) whose evidence is
> « déclaration-seule », joined with their rows in `relation_k7pl.csv` and `language_origin.csv`, in
> code-point order of names; it was extracted for this research and is not committed. Helper scripts are
> not committed either; each computed figure states what it was computed from.

Provenance: read-only research, 2026-12-31. States read: main `4e4a401e`; #352 `ee7cc707`; #356 `cb8315fd`; #361 `94ecb7ee` (genealogy data v4.1); #335 `31e10576` (branch `claude/lemma-lot-1`, wiki); early deposit `93468086` (2026-10-01); notes archive; conversations EdA, Spec, TIA, PR (text extracted from the PDFs); two working digests of the notes, not committed. External primary sources were checked through OpenAlex and by fetching author-hosted copies (Hoare 1978, Hewitt et al. 1973, Clebsch et al. 2015 and 2017). Nothing was written anywhere except this file.

## 0. Scope and conventions

- *Fact.* This report covers two families. The first is the concatenative languages: Forth, Joy, Factor, Forsp, Cat, PostScript, and the small stack languages found in the history (Slap, Koneko, Cognate, colorForth). The second is the process, actor, coroutine and capability languages: CSP, occam, Newsqueak, Alef, Limbo, Go, Erlang, Elixir, Pony, Ballerina, E, AmbientTalk, Simula, Simula 67, MultiLisp, Smalltalk, Self, Lua coroutines, and others found in the history. A short §6 covers the Algol/C lineage. LFE, Uiua, jq, Rebol, Janus and PLANNER are only cross-referenced: they belong to the Lisp, array, string and logic agents.
- Each claim carries a label. *Fact* means observed at the place cited. *Interpretation* means my reading. *Proposal* means a recommendation that nobody has decided. Relation kinds are kept apart: designer-attested influence; implementation lineage; dialect membership; mechanism kinship claimed by a later analyst; homonymy. RECORD-ONLY marks a filiation that appears in the data, or in a secondary account, without a primary source that I read.
- Citation formats:
  - repository content: `<commit>:<path>:<line>`;
  - notes: `notes archive, <file>:<line>`;
  - conversations: `EdA:line` and `Spec:line`.
- Layers follow main and #352: L1 `{ }` is strict linear, L2 `( )` is affine with effects, L3 `[ ]` is pure and total; the data writes C1, C2 and C3. One point about L3 changed over time. The author's answers of 2026-10-28 settle that L3 has no effects (VOC-2026-10-28-021, quoted in §3.1). Earlier states, such as the early deposit, describe L3 blocks that carry a « effet de pile ».
- Searches run (`git log --all -S`, `git grep -w`, grep on notes and conversations): Forth, Factor, Joy, Forsp, Slap, Koneko, Cognate, colorForth, PostScript, Cat, Kitten, Mirth, Diggins, concaténatif/concatenative, pile/stack, CSP, occam, Newsqueak, Alef, Limbo, Go/goroutine, Erlang, Elixir, Pony, Ballerina, AmbientTalk, Simula, semicoroutine/coroutine, Smalltalk, Self, MultiLisp, Hewitt, Agha, Hoare, Kahn, Fournet, Milner, Dennis, Miller, acteur/actor, canal/channel, capacité/capabilité/capability, autorité ambiante.

## 1. Calculus anchors

### 1.1 Combinatory logic and the concatenative reading of composition

*Fact (primary sources).*
- Schönfinkel 1924 (DOI 10.1007/bf01448013) and Curry–Feys 1958 (OpenAlex W3083624088) exist as cited.
- von Thun, « Mathematical foundations of Joy » (undated hypercubed mirror, `j02maf.html`), states: « Joy programs denote functions which take one argument and yield one value. » and « The concatenation of two programs denotes the composition of the functions denoted by the two programs. » It names its combinators after combinatory logic and gives Curry 1958 as reference.
- Kerby, « The theory of concatenative combinators » (nsl.com copy, « Completed on June 19, 2002 »), states: « roughly speaking, a combinator is a program that duplicates, destroys, rearranges, or restructures items on the stack ». It also states: « The most obvious linear base is {i, cons, dip}; however, one interesting alternative is {take, cat, i}. »
- Backus 1978 FP (DOI 10.1145/359576.359579) is Joy's declared origin in the data.

*Fact (K7PL at main).*
- `4e4a401e:spec/Spec/C4/LocalScale.lean:175-176`: « c'est l'écriture tacite et concaténative de la couche 3, héritée de la tradition Forth/Factor, où un train à arité fixe … s'exécute de droite à gauche sur la pile ».
- The same reading appears at `4e4a401e:spec/Spec/C5/SpecialisedNotations.lean:46-48` and `4e4a401e:spec/Spec/C5/UniversalSExpressions.lean:189`.
- Main has no citation key for combinatory logic, Joy or Kerby. The trains cite FIXAPL.

*Fact (K7PL at #352).*
- `ee7cc707:spec/Spec/C6/VerificationAndTestStrategies.lean:62-65` cites Schönfinkel, Curry and the categorical abstract machine: « La logique combinatoire de Schönfinkel et Curry étudie l'élimination des variables liées … La machine abstraite catégorique interprète des combinateurs sur un environnement et une pile ».
- `:70` gives the example `PUSH CAR SWAP CDR CONS`.
- `:76` says: « K7PL ne prescrit ni cette machine ni une élimination générale des lieurs pour WebAssembly ».
- The Forth/Factor sentence is at `ee7cc707:spec/Spec/C4/LocalScale.lean:191`.

*Fact (#356).*
- `cb8315fd:theoretical-projects/theory-sources.md:84` reads: « Combinatory logic and categorical machines | 4 | C5, C6 | … cousineauCategoricalAbstractMachine1987, curryGrundlagen1930, lambekFunctionalCompleteness1974, schoenfinkelBausteine1924 ».
- `:379` covers array and tacit notation.
- #356 has no row for concatenative languages, Joy or Kerby.

*Fact (notes).* In `notes archive, k7pl-ancrage-calculi-par-calcul.md`:
- `:191-203` reads: « Pertinence : contraste utile. Compilation sans lieurs, trains concaténatifs, arènes et offsets : la question de la représentation sans variables est présente sans son calcul classique ».
- `:177-189` proposes « Nommer κ comme candidat exact du fragment premier ordre » for « trains concaténatifs de couche 3 à arité typée ».

*Interpretation.* Combinatory logic is a situated contrast at #352 and is absent from main. The concatenative calculus proper (von Thun, Kerby) is not cited anywhere in the project.

### 1.2 CBPV, for Forsp's thunk and force

*Fact.*
- Levy 1999 (DOI 10.1007/3-540-48959-2_17) is cited at `ee7cc707:spec/Spec/C1/GerminalAxiomatics.lean:733`; #356 lists it at `theory-sources.md:76`.
- The notes say of main: « Levy jamais nommé » (`notes archive, k7pl-ancrage-calculi-par-calcul.md:93-105`).
- The Forsp page (xorvoid.com, undated) states: « But Forsp is neither, it is Call-By-Push-Value (CBPV). »; « Forsp is inspired by Paul Levy's CBPV work. »; « In Forsp, parenthesis grouping is used as a thunking operator. »; « The `force` term pops a value from the stack and forces the computation. »

*Interpretation.* Forsp and K7PL meet at CBPV. This is a convergence on a shared calculus, not a lineage between them.

### 1.3 CSP (Hoare 1978, 1985)

*Fact (primary).* Hoare 1978 (DOI 10.1145/359576.359585) was read from a course copy.
- Abstract: « input and output are basic primitives of programming and that parallel composition of communicating sequential processes is a fundamental program structuring method ».
- §1: « Dijkstra's guarded commands [8] are adopted … as the sole means of introducing and controlling nondeterminism ».
- §3: « In parallel programming coroutines appear as a more fundamental program structure than subroutines ».
- §3.6 restates « Conway's Problem [4] » (Conway 1963).
- §7.7 « Functional Coroutines » compares CSP with Kahn [12]: « There, coroutines are strictly deterministic … The output commands are automatically buffered … These differences are not accidental ».
- The introduction lists « classes (SIMULA 67 [5]) » and « actors (Hewitt [1]) ».
- Hoare 1985 (W3144368627) and Brookes–Hoare–Roscoe 1984 (DOI 10.1145/828.833) exist.

*Fact (K7PL).*
- Main, `4e4a401e:spec/Spec/C4/ActorScale.lean:26-28`, gives the CSP filiation without a citation key: « Le calcul de processus communicants de Hoare complète l'intuition côté communication, un canal typé dont l'alternance stricte d'émission et de réception fonde la dualité des protocoles … ».
- #352 reverses that claim, at `ee7cc707:spec/Spec/C4/ActorScale.lean:70-74`: « Dans les processus séquentiels communicants de Hoare (CSP), entrée et sortie se synchronisent … Le sigle désigne ici un calcul de processus, à distinguer des problèmes de satisfaction de contraintes. … Le rendez-vous ne justifie donc ni la dualité des sessions ni le transport par anneaux sans verrou. »
- #352 adds FDR (`:77`, `:94`) and Brookes–Hoare–Roscoe (`:85`).
- #356 lists CSP with 3 keys at `theory-sources.md:101`. `cb8315fd:theoretical-projects/notation-and-theory-coverage.md:102` reads « CSP | useful contrast | Finite traces, refusals and divergence | Actor scheduling | L2 ».
- The notes say « contraste utile et discipline » (`notes archive, k7pl-ancrage-calculi-par-calcul.md:389-401`).
- *Homonymy.* Hoare's 1973 error criterion (`4e4a401e:spec/Spec/C1/Postulates.lean:155`) is not CSP. Neither is CSP as constraint satisfaction.

### 1.4 CCS (1980) and π-calculus (1992)

*Fact.*
- Main's equation reads `K7PL = (λ-linéaire) ⊂ (π-calcul + Join Patterns)` (`4e4a401e:spec/Spec/C1/GerminalAxiomatics.lean:697-702`).
- Main also says that π and join patterns « correspondent aux synchronisations de Δ en couche 1 … et couche 2 » (`:735-738`).
- #352 rewrites the equation as `Sed_{3,2,1}(λ^CBPV_lin,grad) ↪cible π_sessions + Join` (`ee7cc707:spec/Spec/C1/GerminalAxiomatics.lean:725`).
- #352 cites Milner–Parrow–Walker (DOI 10.1016/0890-5401(92)90008-4) at `ee7cc707:spec/Spec/C4/UnderlyingProcessCalculus.lean:57` and at `GerminalAxiomatics.lean:853`. It cites CCS (Milner 1980, DOI 10.1007/3-540-10235-3) at `UnderlyingProcessCalculus.lean:286`.
- #356 lists π with 10 keys and CCS with 4 (`theory-sources.md:99-100`). The coverage table says « CCS | direct neighbour » (`notation-and-theory-coverage.md:101`).

### 1.5 Join calculus (Fournet–Gonthier 1996)

*Fact.*
- The source is Fournet–Gonthier, POPL 1996 (DOI 10.1145/237721.237805).
- Main, `4e4a401e:spec/Spec/C4/UnderlyingProcessCalculus.lean:31-35`: « Ce métalangage n'est pas une invention de ce document … équivalent au π-calcul, à congruence barbelée faible près ».
- Main cites the key in the actor runtime: `4e4a401e:spec/Spec/C4/SystemScale.lean:541` reads « au sens du calcul de jonction ».
- #352, `ee7cc707:spec/Spec/C4/UnderlyingProcessCalculus.lean:26`: « emprunte au π-calcul la communication de noms et au calcul de jonction les motifs qui consomment plusieurs messages en un pas ».
- #352 `GerminalAxiomatics.lean:855`: « Les jonctions suivent Fournet et Gonthier ».
- The early deposit already holds the same wording at `93468086:archives/manuscrit-org/chapitres/c4-automates.org:386`. The conversation states it at EdA:10385-10388.
- #356 rates it « constitutive » (`notation-and-theory-coverage.md:96`).

### 1.6 Actor model (Hewitt 1973; Agha 1986)

*Fact (primary).* Hewitt, Bishop and Steiger 1973 (IJCAI, W2131062488) was read from the IJCAI copy.
- Acknowledgements: « This paper explores the consequences of generalizing the message mechanism of SMALL TALK and SIMULA-67; the port mechanism of Krutar, Balzer, and Mitchell; and the previous CALL statement of PLANNER-71 to a universal communications mechanism ».
- Protection section: « ACTORS are at least as powerful a protection mechanism as domains …, access control lists [MULTICS], objects [Wulf 1972], and capabilities [Dennis, Plummer, Lampson]. »
- Agha 1986 (DOI 10.7551/mitpress/1086.001.0001), Agha–Mason–Smith–Talcott 1997 (DOI 10.1017/s095679689700261x) and Clinger 1981 (W2085017141) exist. I did not read their text.

*Fact (K7PL).*
- Main, `4e4a401e:spec/Spec/C4/ActorScale.lean:24-26`: « Trois filiations se rejoignent ici. Le modèle d'acteurs de Hewitt, Bishop et Steiger donne la brique … », without a key.
- Main also says « Un processus est un acteur, coalgèbre terminale » (`GerminalAxiomatics.lean:704-708`).
- #352 cites Hewitt at `ActorScale.lean:24` and Agha et al. at `:27`. At `:41` it cites Thati–Ziaei–Agha: « Nous reprenons l'unicité du récepteur, la fraîcheur des créations et la persistance ».
- At `:115`, about Erlang and OTP: « Le profil à deux clauses exclut les liens, moniteurs, arbres, stratégies et seuils de supervision ».
- #356 lists 8 keys (`theory-sources.md:107`) and rates the model « constitutive » (`notation-and-theory-coverage.md:109`).
- The notes warn: « les promesses industrielles du mot acteur, supervision et isolation physique, viennent d'OTP et Erlang, non du modèle Hewitt et Agha. Une spécification inattaquable sépare les deux filiations » (`notes archive, k7pl-ancrage-calculi-par-calcul.md:487-499`).
- *Author choice* recorded in the pilot annex (`notes archive, k7pl-annexe-genealogie.md:13`, 27 Dec): « Acteur et parallèle ne sont pas des filiations : ce sont, selon les cas, une feature de K7PL … ou une propriété d'implémentation du langage source, BEAM pour LFE, Elixir et Erlang, canaux et goroutines pour Go ».

### 1.7 Coroutines (Conway 1963) and semicoroutines (Simula)

*Fact.*
- Conway 1963 (DOI 10.1145/366663.366704) exists; I did not read its text. Simula's « Semicoroutine » term is in Dahl–Hoare 1972, p. 186, as read by `94ecb7ee:theoretical-projects/benchmark/declared-filiations-18-33-research-2026-12-31.md` §28.
- Main, `4e4a401e:spec/Spec/C4/LocalScale.lean:183-189`:
  - the fibrille is a « coroutine sans pile propre, compilée directement en machine à états : c'est le régime par défaut des couches 2 et 3 »;
  - the fibre is a coroutine with its own stack, confined to L1.
- Main `:193`: « Les flux infinis de la couche 2 (`@:stream`) sont des semicoroutines asymétriques ».
- Main also has `AnnexA/TerminationAndProductivity.lean:46` (ERR-STK-003) and `C7/CaseStudyINativeReactiveArchitecture.lean:48`. #352 has the same text at `LocalScale.lean:198-208`.
- #356 proposes Conway 1963 and de Moura–Ierusalimschy 2009 (`theory-sources.md:250`, « proposed »).
- The conversation plan holds « fibrilles (stackless) vs fibres (stackful) ; semicoroutines et StreamContext » (Spec:161).

### 1.8 Kahn process networks (1974)

*Fact.*
- Kahn 1974 (W1597755753) and Kahn–MacQueen 1977 (W7252380246) exist.
- Main and #352 hold the conjecture `thm:sous_reseaux_kahn` (`4e4a401e:spec/Spec/C4/SystemScale.lean:205`). It cites only Lee 2006 (`:222`).
- #356 asks whether a primary source should stand (`theory-sources.md:289`, `:369`).
- The author chose to pursue the conjecture (Q-SPEC-606, VOC-2026-10-29-017, `31e10576:wiki/questions.md:4013-4028`).
- `31e10576:wiki/research.md:2069` says Kahn's paper « was read only through its abstract and opening pages ».
- Hoare 1978 §7.7 sets CSP against Kahn's deterministic coroutines (see §1.3).

### 1.9 Object capabilities (Dennis–Van Horn 1966; Miller 2006)

*Fact.*
- Dennis–Van Horn 1966 (DOI 10.1145/365230.365252) and Miller's 2006 thesis « Robust composition » (W2157514610) exist.
- Main's glossary defines « capabilité » as « Valeur de couche 1 qui autorise un accès et dont la détention est la seule voie vers cet accès » (`4e4a401e:spec/Spec/Refs/GlossList.lean:86-88`).
- `WriteCap` is strictly linear (`4e4a401e:spec/Spec/C3/GradedSystem.lean:404-415`). There is also a « capabilité transversale » (`:446`).
- Main, `4e4a401e:spec/Spec/C4/MemoryModels.lean:33-34`: « sûres du point de vue des capacités, sans accès non autorisé ni autorité ambiante », citing Choudhury and Krishnaswami.
- #352 adds « L'autorité ambiante concerne les droits disponibles sans transfert explicite » (`ee7cc707:spec/Spec/C4/ActorScale.lean:132`).
- #356 proposes Dennis–Van Horn (`theory-sources.md:214`, « proposed »).
- Miller 2006 appears nowhere in the project. Only `millerCapabilityMythsDemolished` is held in `93468086:archives/outillage-org/donnees/arcs.json`, and that file lists holdings, not readings.
- K7OS covers confused deputy and ambient authority (`4e4a401e:theoretical-projects/k7os/R1-authority-capabilities-ffi-boundaries.md:243`, `:276`). The conversation covers CHERI and seL4 (EdA:4531-4538).

### 1.10 Anchor nodes and edges (calculus → first languages)

| Calculus node | First languages, edge kind, source | K7PL anchor (state) |
|---|---|---|
| combinatory logic (1924/1930) | Joy: mechanism claimed by its designer (von Thun); Kerby 2002: formalisation by a later analyst | contrast at #352 C6:62-76; absent on main |
| CBPV (1999) | Forsp: foundation declared by its designer | regime at #352 C1:733 |
| CSP (1978) | occam, Erlang: « stem from CSP » (Go FAQ; analyst claim by later designers); Newsqueak, Limbo: « languages inspired by … CSP » (Go FAQ) | filiation on main C4:26-28; contrast at #352 C4:70-74 |
| CCS (1980) → π (1992) | none of my family's languages | neighbour at #352 C4:286 |
| join calculus (1996) | JoCaml (`fournetJoinCalculusLanguage2002`, holding only) | constitutive: main C4 :31-35, :541; #352 C4:26 |
| actor model (1973) | Erlang: kinship claimed later, not by the 1986 design (RECORD-ONLY); Pony: cites Hewitt 1973 (Orca 2017) | constitutive: main C4:24; #352 C4:24-41 |
| Conway coroutines (1963) | Simula semicoroutines; Lua asymmetric coroutines (RECORD-ONLY) | fibrille, fibre, `@:stream` on main C4:183-193 |
| Kahn networks (1974) | none in the data; contrasted in Hoare 1978 §7.7 | conjecture, main C4:205 |
| capabilities (1966) | E, Pony (« object capability … secure language », 2015) | `WriteCap`, autorité ambiante; main C3:404, C4/MemoryModels:33 |

## 2. Family tree

*Fact* for every edge whose source is marked "read". Every other edge is RECORD-ONLY.

| Edge (language → ancestor or calculus) | Date | Relation kind | Source |
|---|---|---|---|
| Forth → interpréteur personnel de Moore | 1970 | implementation lineage | data; Rather–Colburn–Moore HOPL II (DOI 10.1145/154766.155369) not read (403) |
| Forth → Lisp | 1970 | reported influence, « Lisp non prouvé » | data only |
| Joy → combinatory logic | after 2001 | designer-attested mechanism | von Thun, « Mathematical foundations » (read) |
| Joy → FP de Backus; Joy ∥ Forth | 2001 | declared influence; convergence | data (EuroForth 2001) |
| Kerby's combinators → Joy | 2002 | later-analyst formalisation | Kerby (read) |
| Factor → Forth, Joy, Lisp, Smalltalk | 2003 | attested influence | DLS 2010 (DOI 10.1145/1869631.1869637), via data |
| Forsp → Forth, Lisp; Forsp → CBPV | date not on page | hybrid and foundation declared by its designer | Forsp page (read) |
| Uiua → Forth | 2023 | influence | data (cross-reference, array agent) |
| colorForth → Forth | — | same designer (RECORD-ONLY) | none read |
| CSP → Dijkstra's guarded commands | 1978 | designer-attested | Hoare 1978 §1 (read) |
| CSP ↔ Kahn networks | 1978 | contrast set by the designer | Hoare 1978 §7.7 (read) |
| CSP → Conway coroutines | 1978 | problem reused; coroutines as primitive | Hoare 1978 §3, §3.6 (read) |
| occam → CSP | 1983 | « stem from CSP » (analyst claim by Go's designers) | Go FAQ (read); occam primary not read |
| Erlang → CSP | 1986 | same claim | Go FAQ (read); Armstrong's HOPL III view not read |
| Newsqueak → Squeak (Cardelli–Pike) | 1985 → 1988-90 | lineage by name, RECORD-ONLY | DOI 10.1145/325334.325238 and 10.1002/spe.4380200703 exist, not read |
| Alef → Newsqueak, C, CSP | 1992 | data edges; the Alef manual names no CSP or Newsqueak | `declared-filiations-1-17` §2 |
| Limbo → Alef, Newsqueak | 1996 | designer-attested branch | Pike 2012 talk, slide 9: « Go is the latest on the Newsqueak-Alef-Limbo branch, distinguished by first-class channels » (read) |
| Go → Newsqueak, Limbo (concurrency) | 2009 | designer-attested | Go FAQ (read) |
| Go → Alef | 2009 | designer-attested (Pike talk; absent from the FAQ) | talk (read) |
| Go → C; Pascal/Modula/Oberon | 2009 | designer-attested | Go FAQ (read) |
| actor model → Smalltalk, Simula 67, PLANNER-71, ports | 1973 | designer-attested | Hewitt et al. 1973 (read) |
| actor model ~ capabilities | 1973 | mechanism comparison by the designer | Hewitt et al. 1973 (read) |
| Erlang → Prolog, PLEX, Smalltalk, Lisp | 1986 | data (HOPL III) | not re-read |
| Elixir → Erlang | 2011 | implementation on BEAM | data |
| Pony → actor model | 2015-17 | attested (cites Hewitt 1973) | Orca 2017 (read) |
| Pony → object capabilities | 2015 | attested: « Pony is both an object capability and reference capability secure language » (cites Miller and Lampson) | Deny Capabilities 2015 (read) |
| Pony vs Erlang | 2015 | contrast: shared memory instead of « copy all messages between actors, as is done in languages such as Erlang » | Deny Capabilities 2015 (read) |
| Pony → E, AmbientTalk | — | not found in either cited paper | see §4.2 |
| AmbientTalk → E | 2007 | RECORD-ONLY (VUB report fetch: 503) | not read |
| E → capabilities | — | RECORD-ONLY | Miller 2006 not read |
| MultiLisp → Scheme | 1985 | dialect lineage | data (Halstead, DOI 10.1145/4472.4478) |
| Simula → ALGOL 60, SIMSCRIPT, record class | 1962-67 | extension; influence | data |
| Simula semicoroutine (call/detach) | 1972 account | designer-attested term | Dahl–Hoare 1972 p. 186, via §28 report |
| Smalltalk → Simula; Self → Smalltalk | 1972 / 1987 | RECORD-ONLY | Kay HOPL II and Ungar–Smith 1987 exist, not read |
| Lua coroutines → asymmetric coroutines | 2003 / 2009 | RECORD-ONLY | de Moura–Ierusalimschy 2009 exists, not read |
| join calculus → π-calculus, reflexive CHAM | 1996 | proved equivalence (weak barbed congruence) | main C4:31-35 (spec claim); FG 1996 not re-read |

Notes:
- *Interpretation.* Two branches of the CSP family are clear in the Go designers' own words. One is CSP → occam (and, by their claim, Erlang). The other is the channel branch, Squeak → Newsqueak → Alef → Limbo → Go. The Go FAQ explicitly separates Go from the occam/Erlang branch: « Go's concurrency primitives derive from a different part of the family tree whose main contribution is the powerful notion of channels as first class objects. »
- *Interpretation.* The actor model and the object-capability model are linked at the source. Hewitt 1973 already presents actors as a capability-grade protection mechanism, and Pony 2015 claims both lines. This matches K7PL's coupling of actors with `WriteCap` in L1.
- *Interpretation.* Coroutines connect the two families. Hoare 1978 treats coroutines as CSP's base case (§3) and puts Kahn's deterministic coroutines in contrast (§7.7). K7PL's fibrille and `@:stream` sit on the coroutine side. Its Kahn conjecture sits on the deterministic side.

## 3. What the project studied, per member

### 3.1 Concatenative

**Forth.**
- *Fact (traces).* Early deposit (2026-10-01), `93468086:archives/manuscrit-org/chapitres/c4-automates.org:48`: « c'est la notation tacite héritée de la tradition Forth/Factor, où un bloc ~[dup * +]~ décrit littéralement l'effet de pile de son exécution ». Also `c5-syntaxe.org:89`: « Les blocs concaténatifs comme ~[dup * +]~, dans la tradition de Forth et Factor, portent leur effet de pile directement dans leur type : ~[dup *]~ a l'effet ~(1 – 2)~ ».
- Q-SPEC-403 (`31e10576:wiki/questions.md:3310-3327`), author VOC-2026-10-28-020, Choice A: « la couche 3 s'execute dans la stack, toujours, point. la syntaxe pour manipuler la stack est l'écriture tacite concaténative à arité fixe de couche 3 qui se compose en train éxecutée de droite à gauche ».
- Q-SPEC-404 (`:3329-3354`) contrasts `[dup *]` with Forth 2012's DUP. Author VOC-2026-10-28-021, Choice C: « attention aux choix des mots : pas d'effets en couche 3, c'est une couche pure. »
- `31e10576:wiki/decisions.md:1210-1270` records that the blocks are withdrawn « with their « effet de pile » ».
- The register hypothesis: « Validerait l'objectif d'exécution concaténative à mémoire calculable avant exécution » (`notes archive, k7pl-langages-invoques-registre.md:95`).
- *Interpretation.* L3 takes the execution reading (right to left on the stack, fixed arity). It rejects stack-effect types as a notion, because L3 has no effects.

**Factor.**
- *Fact.* Q-SPEC-306 (`31e10576:wiki/questions.md:2902-2927`, trains longer than three words, option « By the stack, as the concatenative blocks »). Author VOC-2026-10-28-004: OPEN, « Explore comment FIXAPL aborde le sujet … colorer le graphème comme Uiua, BQN, FIXAPL, etc., mais aussi comme colorForth. »
- Q-SPEC-501 (`:3607-3623`) is about Factor's three-input `if`. Author VOC-2026-10-28-038: Choice B, BQN's Choose.
- Q-SPEC-502 (`:3625-3642`) is about Factor's `dup` with several results. Author VOC-2026-10-28-039: Choice A, one result per train.
- The early corpus quotes Uiua's documentation: « Factor a les mots `bi`, `2bi`, `3bi`, `tri`, `2tri` et `3tri`. Uiua exprime tout cela et davantage avec le seul `fork` » (`93468086:docs/recherche/corpus.md:7203`).
- Follow-up VOC-2026-10-28-033: « Couche 3 monadique ET dyadique, pas de triadique. En couche 2 c'est n-air. »
- *Interpretation.* Factor is studied mostly as a contrast. Its triadic words, multiple results and stack-effect declarations are all declined for L3.

**Joy.**
- *Fact.* Every « Joy » hit in history is « Joyal », except the 31-Dec reports. The data row is « hypothèse : composition pure et quotations pour le tacite de couche 3, sans variables », déclaration-seule. The earlier report confirmed the hypothesis, with quotations not taken (`declared-filiations-1-17` §17).
- For the member itself: « déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux disponibles ».

**Forsp.**
- *Fact.* Early deposit, `93468086:docs/recherche/corpus.md:6880-6882`, among sources « Fournies le 7 août »: FORSP has « 3 formes spéciales syntaxiques seulement ». There is no later trace before 31 Dec.
- *Interpretation.* It was read as a minimalism witness, not as a CBPV source. K7PL takes CBPV from Levy at #352.

**colorForth.**
- *Fact.* First at `6f3d091f` (2026-10-28). The author cites it for colouring by arity (VOC-2026-10-28-004, above). It also appears at `31e10576:wiki/questions.md:3113-3117` and `wiki/decisions.md:1353`.
- *Interpretation.* An author-named influence on display (glyph colouring by arity), for L3 reading. It is absent from the data.

**Slap.**
- *Fact.* `93468086:docs/recherche/corpus.md:5827-5876` holds « GRIS-Slap », a grey-literature source. It quotes « *terse* : tacite comme APL, J, K — *safe* : système de types linéaire fort comme Rust — *small* : spécification simple comme Lisp, Forth — *fast* : mémoire manuelle comme C, Zig — *easy* : effets gérés comme Elm, Roc. » and comments: « Ce sont exactement les cinq engagements de K7PL ».
- The passage also has `42 box dup -- TYPE ERROR: dup requires copyable type`, « Les langages à pile typés annotent les « effets de pile ». Slap y met le mode », and an escape hatch through `let`.
- *Interpretation.* Slap is the closest concatenative witness of K7PL's commitments: a linear, typed stack language. It has no row in the data, and no external source could be verified (one web search found nothing).

**Koneko, Cognate.**
- *Fact.* `93468086:docs/recherche/corpus.md:6066-6068` (the whitespace rule « celle de Koneko »), `:6443` and `:6486`. A web search confirms that Koneko is described by its maintainer as « a concatenative not-quite-lisp for kittens ».
- Lexical traces only. They are absent from the data.

**PostScript, Cat.**
- *Fact.* There is no trace except a Wikipedia category list in a 31-Dec report (`40ff157b`, identities report, line 924 and line 927).
- For both: « déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux disponibles ».

### 3.2 Process, actor, coroutine and capability

**CSP (Hoare).**
- *Fact.* Main gives it as a filiation without a key (§1.3). #352 turns it into a contrast with three keys.
- Hoare appears in the conversation plan « 4.2 État de l'art (Hewitt/Bishop/Steiger, Hoare, Singularity SIP, virtual actors) » (Spec:156) and in EdA:3591: « Les filiations — Hewitt, Hoare, Pony — ouvrent le §4.4 ».
- *Fact.* `git grep -w CSP` at `93468086` has no hit. The early text says « calcul de processus communicants de Hoare » without the acronym, and the register notes « sans sigle CSP » (`theoretical-projects/benchmark/spec-invoked-languages-register-2026-12-27.md:74`).
- Layer: L2 (actor scheduling, sessions). At #352 the claim that it founds duality is retracted.

**occam.**
- *Fact.* No trace except `40ff157b` (identities report), and it is absent from the data. « déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux disponibles ».

**Newsqueak, Alef, Ballerina, AmbientTalk, MultiLisp.**
- *Fact.* Each first appears in `d0563c6f` (2026-12-31). For each: « déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux disponibles ».
- The data hypotheses are:
  - Alef: « canaux typés … sessions avant la lettre », already called too strong in `declared-filiations-1-17` §2;
  - Ballerina: C2 services;
  - MultiLisp: futures, with « The default in Multilisp is sequential execution » (`declared-filiations-18-33` §20).

**Limbo.**
- *Fact.* The only trace before 31 Dec is K7OS, `4e4a401e:theoretical-projects/k7os/R8-operating-systems-comparison.md:353` and `:451` (« Inferno — Limbo, machine virtuelle portable et services distribués », from `18b69f7a`, 2026-10-23). This is an OS comparison, not a language study.

**Go.**
- *Fact.* Early arbitration, `93468086:docs/historique/2026-09-02-arbitrages.md:247-282`: « Question d'[l'auteur] : comment Go et les autres bornent-ils le flux, et avec combien de mots ? ». The table gives Go « UN MOT — `goroutine` » and Erlang « UN MOT — `process` ». It concludes: « Le bon transport n'est donc pas Go, c'est Idris ».
- In the #335 wiki:
  - raw strings (`31e10576:wiki/questions.md:1034`);
  - GC shape stenciling (`:1960`);
  - initialisation order (Q-SPEC-604, VOC-2026-10-29-015, Choice F, « top-level processes are chapter 4's virtual actors »);
  - `defer` (Q-ACT-009, VOC-2026-10-29-023 C: « Ce qui suis `:deffer` devra être typé en unité de temps ou unité de compte »);
  - channels (Q-LEM-218, `:7066-7092`, OPEN);
  - `select` against Kahn (Q-LEM-222, `:7163-7180`).
- *Homonymy.* « Go pour v11 » means "go ahead" (EdA:192).
- *Interpretation.* Go is studied for its lexicon and runtime shape. Its channel model is open and was not taken.

**Erlang.**
- *Fact.* On main only through LFE (`4e4a401e:spec/Spec/C5.lean:81`). In the #335 wiki:
  - gen_server (Q-ACT-002, `31e10576:wiki/questions.md:3796`, VOC-2026-10-29-003 C);
  - restart: « Déjà répondu, par défaut l'option B qui permet de redémarrer au dernier état connu (Erlang et compagnie) » (Q-ACT-010, VOC-2026-10-29-024);
  - `send_after` (Q-ACT-009);
  - spawn and `!` (Q-LEM-122, `:6392-6435`, VOC-2026-11-04-006 OTHER: « If the actor is self-healing … `daemon` … `summon` … `invoke` »);
  - receive order and `after` (Q-LEM-207, 210, 223, 227);
  - supervision strategies (Q-FRM-209, `:8601-8640`), for which I found no answer of the author;
  - `wiki/research.md:1930`, `:2998` and `:3070`.
- #352 excludes the OTP features from the two-clause profile (§1.6).
- *Interpretation.* Erlang is the main OTP witness for L2 resilience. Per the notes and #352, it is kept apart from the actor calculus.

**Elixir.**
- *Fact.* `93468086:docs/recherche/corpus.md:288`: « Le remède connu est un langage frère sur la même machine — Elixir sur la machine d'Erlang — et non une révision en place. Répond à QH-3. »
- Q-LEM-202 (`31e10576:wiki/questions.md:6577-6600`), VOC-2026-11-06-001 A: « Je pense que le symbole `^` n'est pas pertinent mais que l'approche d'elixir est intéressante … motifs à trous ».
- Q-LEM-214 (`with`) is OPEN. `wiki/research.md:2507` covers streams.
- Layer: L2 patterns, and evolution policy.

**Pony.**
- *Fact.*
  - Main, `4e4a401e:spec/Spec/C4/ActorScale.lean:28-31` (no key).
  - #352, `ee7cc707:spec/Spec/C4/ActorScale.lean:123-129`, with keys: « Contrôler les alias à la manière de Pony ne garantit pas le remplissage d'une destination ».
  - Conversation: Pony is proposed as « très proche de ton chapitre 4 » (Spec:859). The author answers « Je valide tout le reste » (Spec:1036-1037).
  - Wiki: « A Pony program has to have a Main actor » (`31e10576:wiki/research.md:1914`); Q-SPEC-604 option E.
  - Early corpus: Pony « prouve la sûreté des exceptions » (`93468086:docs/recherche/corpus.md:6971`).
- Layers L1 and L2: zero-copy, capabilities, actors. This is the strongest designer-to-K7PL trace in the family.

**E.**
- *Fact.* No trace outside the data and the 31-Dec reports. `git grep -w` on « E » is noise, so I searched « Miller » and « E language »: no hit. « déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux disponibles ».

**Simula, Simula 67.**
- *Fact.* No early word-level trace; the substring hits are « Simulation ».
- *Author declaration* (`notes archive, k7pl-annexe-genealogie.md:13`, 27 Dec): « filiation Simula, classes, objets, héritage, coroutines et simulation à événements discrets ».
- The spec uses Simula's term « semicoroutine » without citing it (§1.7).
- Hoare 1978 and Hewitt 1973 both cite SIMULA 67 (read).

**Smalltalk.**
- *Fact.*
  - Target list « Ada, Smalltalk, Forth, Rebol, APL » (`93468086:docs/recherche/corpus.md:8212`);
  - 9 commits by `-S`, first `72ed0100`; the main spec has 0 hits;
  - Ingalls 2020 held in `arcs.json`.
- Hewitt 1973 names Smalltalk's message mechanism as a source (read). Studied only as far as messages, through Hewitt.

**Self.**
- *Fact.* No trace except the data edge Rebol → Self. « déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux disponibles ».

**Lua coroutines.**
- *Fact.* The Lua traces are long brackets and embedding, with no coroutine trace. #356 proposes de Moura–Ierusalimschy 2009 for semicoroutines (`theory-sources.md:250`). « déclaration de l'auteur du 31 décembre 2026, sans trace dans les matériaux disponibles » for the coroutine facet.

**Other process, actor and capability names found.**
- *Fact.* Akka (Q-ACT-009), Orleans and virtual actors (Q-SPEC-604; Spec:156), Singularity SIP (Spec:156; EdA:3591), Java Loom, Kotlin/C++20 coroutines and Rust async (2 Sep arbitration table), Embassy (StreamContext), Termite (Gambit, RECORD-ONLY in `declared-filiations-1-17`), Linda (`gelernterGenerativeCommunicationLinda1985`, holding only), CHERI and seL4 (EdA:4531-4538), Zircon « objets-capacités », Capsicum and Genode (K7OS R8 and R1), Swift actors and Eiffel SCOOP (data paradigm only).
- Gleam, Salsa, Encore and Concurrent ML appear only in reports or external papers; their traces were not checked.

## 4. Against the genealogy data (#361 `94ecb7ee`)

### 4.1 Existing rows (quoted)

- `language.csv:143` « Forth,1970,"ISO/IEC 15145:1997 …",arènes; manuel; pile,…,concaténatif; impératif,Lisp; interpréteur personnel de Moore,,spec-prose,inspiration,"…Lisp non prouvé comme source" ».
- `language.csv:153` « Joy,2001,"Manfred von Thun, « Joy: Forth's Functional Cousin », EuroForth 2001, 9 octobre 2001, étiqueté",GC,…,FP de Backus; Forth; Scheme,,déclaration-seule,inspiration,… ».
- `language.csv:142` « Forsp,2024,"… billet d'auteur, 2024, étiqueté",arènes; autre précisé,…,CBPV de Levy; Forth; Lisp; Scheme,,déclaration-seule,… ».
- `language.csv:147` « Go,2009,"*The Go Programming Language Specification*, version de langage go1.27 …",GC,…,Alef; C; CSP de Hoare; Limbo; Newsqueak; Oberon,,hors-spec-seulement,inspiration, ».
- `language.csv:166` « Pony,… AmbientTalk; E; Erlang; capacités objet,,spec-prose,inspiration, ».
- `language_origin.csv:84-89`: Go edges, all sourced « The Go Programming Language Specification, version go1.27 ».
- `language_origin.csv:124-127`: Pony → Erlang « parenté de modèle d'acteurs attestée »; Pony → E and Pony → AmbientTalk « parenté de capacités attestée »; Pony → capacités objet « fondement théorique ». All four are sourced to Orca 2017 and Deny Capabilities 2015.
- `relation_k7pl.csv:16`, `:27`, `:32`, `:17`, `:28`, `:33`, `:34`, `:38`: Forth, Factor, Joy, Forsp, Go, Alef, Erlang, Pony. These are quoted in §3 and in the summary of the earlier reports.
- The calculus nodes « CSP de Hoare », « modèle d'acteurs », « capacités objet » and « CBPV de Levy » exist as `antecedent_externe` with every column blank.

### 4.2 Rows that look wrong or weak

1. *Fact.* The Go spec go1.27 states no ancestry. The Go FAQ does, and it names Newsqueak and Limbo, not Alef, together with the Pascal/Modula/Oberon family. Alef is named in Pike's 2012 talk. *Proposal:* re-source `language_origin.csv:84-89`. Both web sources fall under the rule « jamais dépôt ou site seul »; there is a precedent label, « source faible étiquetée » (Tea → Java).
2. *Fact.* Neither Clebsch et al. 2015 nor Orca 2017 (author-hosted copies, full text grepped) names E or AmbientTalk. The 2015 paper sets Pony against Erlang's message copying. *Proposal:* mark Pony → E and Pony → AmbientTalk RECORD-ONLY until a source is found. Retype Pony → Erlang as « contraste attesté, copie des messages » and add Pony → modèle d'acteurs (Orca cites Hewitt 1973). Pony → capacités objet is supported (« Pony is both an object capability and reference capability secure language »).
3. *Fact.* Alef → CSP de Hoare « fondement théorique » (`language_origin.csv:110`) is not supported by the cited manual (`declared-filiations-1-17` §2). *Proposal:* RECORD-ONLY, or « fondement indirect via Newsqueak », for the author to arbitrate.
4. *Fact.* The Joy year 2001 is the year of the EuroForth paper, not of the language. The paper date (9 October) and the conference dates (23-26 November 2001) disagree (`declared-filiations-1-17` §17). The Forsp page carries no date or author name. *Proposal:* add these to `inconnus_restants`.
5. *Fact.* `relation_k7pl.csv:16` and `:27` cite stack-effect questions as traces. The author withdrew stack effects from L3 (VOC-2026-10-28-020, -021, -036). *Proposal:* record the rejection explicitly (rows below).
6. *Fact.* `relation_k7pl.csv:34` writes the couche as « L2 », where the other rows write « C2 ». *Proposal:* align on « C2 ».
7. *Fact.* Main's claim that CSP founds session duality is reversed at #352. *Proposal:* a CSP row in `relation_k7pl` should say which state it reads.

### 4.3 Missing rows (proposed, not written)

```csv
name,year,reference,memorymng,memorymodel,runtime,datamodel,paradigm,origins,note_identite,statut_trace,type_entite,inconnus_restants
CCS de Milner,,,,,,,,,,antécédent externe,antecedent_externe,
π-calcul,,,,,,,,,,antécédent externe,antecedent_externe,
calcul de jonction,,,,,,,,,,antécédent externe,antecedent_externe,
réseaux de Kahn,,,,,,,,,,antécédent externe,antecedent_externe,
coroutines de Conway,,,,,,,,,,antécédent externe,antecedent_externe,
logique combinatoire,,,,,,,,,,antécédent externe,antecedent_externe,
combinateurs concaténatifs de Kerby,,,,,,,,,,antécédent externe,antecedent_externe,
commandes gardées de Dijkstra,,,,,,,,,,antécédent externe,antecedent_externe,
occam,1983,"référence primaire à établir",inconnu,inconnu,,,impératif,CSP de Hoare,,antécédent externe,antecedent_externe,"source primaire non lue"
Squeak de Cardelli et Pike,1985,"Luca Cardelli et Rob Pike, « Squeak: a language for communicating with mice », SIGGRAPH 1985",inconnu,inconnu,,,autre précisé,,"homonyme du Squeak Smalltalk",antécédent externe,antecedent_externe,"texte non lu"
Slap,,"littérature grise, à identifier",linéaire,stack,,stack,concaténatif,,,hors-spec-seulement,inspiration,"source externe non vérifiée"
colorForth,,"à établir",inconnu,inconnu,,stack,concaténatif,Forth,,hors-spec-seulement,inspiration,"source primaire non lue"
```

```csv
language,origine,type_relation,preuve,source
Go,Newsqueak,descendance de concurrence,"FAQ des concepteurs : idées venues de langages inspirés du CSP, Newsqueak et Limbo","Go FAQ, go.dev/doc/faq, source faible étiquetée"
Go,Pascal,influence attestée,"FAQ des concepteurs : famille Pascal/Modula/Oberon pour déclarations et paquets","Go FAQ, source faible étiquetée"
Go,CSP de Hoare,"fondement indirect, via Newsqueak et Limbo","FAQ : les primitives dérivent d'une autre partie de l'arbre que occam et Erlang","Go FAQ, source faible étiquetée"
Limbo,Alef,descendance de concurrence,"branche Newsqueak-Alef-Limbo énoncée par un concepteur","Pike, Go Concurrency Patterns, 2012, diapositive 9, source faible étiquetée"
Limbo,Newsqueak,descendance de concurrence,idem,idem
Newsqueak,Squeak de Cardelli et Pike,"descendance par le nom, à vérifier",,"Pike, SP&E 20(7), 1990, DOI 10.1002/spe.4380200703, non lu"
occam,CSP de Hoare,parenté revendiquée par un tiers,"« Occam and Erlang are two well known languages that stem from CSP »","Go FAQ, arbitrage 8 ouvert"
Erlang,CSP de Hoare,parenté revendiquée par un tiers,idem,"Go FAQ, arbitrage 8 ouvert"
CSP de Hoare,commandes gardées de Dijkstra,influence attestée,"§1 : commandes gardées adoptées comme seule source de non-déterminisme","Hoare 1978, CACM 21(8), DOI 10.1145/359576.359585"
CSP de Hoare,réseaux de Kahn,contraste attesté,"§7.7 : coroutines déterministes et tamponnées contre commande parallèle terminante","Hoare 1978, DOI 10.1145/359576.359585"
CSP de Hoare,coroutines de Conway,influence attestée,"§3 et §3.6 : coroutines comme structure fondamentale, problème de Conway repris","Hoare 1978, DOI 10.1145/359576.359585"
modèle d'acteurs,Smalltalk,influence attestée,"remerciements : généralisation du mécanisme de messages de Smalltalk et Simula 67","Hewitt, Bishop et Steiger, IJCAI 1973"
modèle d'acteurs,Simula 67,influence attestée,idem,"Hewitt, Bishop et Steiger, IJCAI 1973"
modèle d'acteurs,capacités objet,mécanisme comparé par le concepteur,"acteurs au moins aussi puissants que les capacités comme protection","Hewitt, Bishop et Steiger, IJCAI 1973"
Pony,modèle d'acteurs,fondement attesté,"cite Hewitt et al. 1973 comme origine du paradigme","Clebsch et autres, Orca, OOPSLA 2017, DOI 10.1145/3133896"
Joy,logique combinatoire,fondement déclaré par l'auteur,"concaténation dénotant la composition, combinateurs nommés d'après Curry","von Thun, Mathematical foundations of Joy, source faible étiquetée"
calcul de jonction,π-calcul,"équivalence prouvée, congruence barbelée faible","énoncé repris par la spec","Fournet et Gonthier, POPL 1996, DOI 10.1145/237721.237805"
```

```csv
language,type_relation,mecanisme,couche,preuve,origine
CSP de Hoare,contraste,"trace : filiation de canal typé sur main, inversée en contraste à #352, le rendez-vous ne justifie ni dualité ni anneaux","C2, sessions","spec-prose ; spec/Spec/C4/ActorScale.lean:26-28 (main) ; ActorScale.lean:70-74 (#352)",Comparaisons et rejets explicites
modèle d'acteurs,fondement,"trace : brique acteur, réaction à un message, unicité du récepteur et persistance reprises","C2, acteurs et jonctions","spec-prose ; spec/Spec/C4/ActorScale.lean:24 (main) ; ActorScale.lean:24-41 (#352)",Influences déclarées vers K7PL
calcul de jonction,fondement,"trace : calcul emprunté, motifs multi-messages atomiques","C2 et C1, jonctions","spec-prose ; spec/Spec/C4/UnderlyingProcessCalculus.lean:31-35 (main)",Influences déclarées vers K7PL
réseaux de Kahn,conjecture,"trace : sous-réseaux de Kahn sans journal d'entrelacement, source primaire absente","C2, déterminisme","spec-prose ; spec/Spec/C4/SystemScale.lean:205 ; wiki/questions.md:4013 (VOC-2026-10-29-017)",Influences déclarées vers K7PL
Simula,influence déclarée,"trace terminologique : semicoroutines asymétriques de @:stream, sans citation","C2, flux","spec-prose ; spec/Spec/C4/LocalScale.lean:193 ; déclaration d'auteur du 27 décembre",Influences déclarées vers K7PL
"Forth, effet de pile",rejet explicite,"effet de pile retiré de la couche 3, couche pure sans effets",C3,"wiki/questions.md:3329-3354 (VOC-2026-10-28-021, -036)",Comparaisons et rejets explicites
"Factor, if triadique et dup multiple",rejet explicite,"mots monadiques ou dyadiques seulement, un résultat par train, Choose de BQN",C3,"wiki/questions.md:3607-3642 (VOC-2026-10-28-038, -039)",Comparaisons et rejets explicites
colorForth,influence déclarée,"coloration du graphème selon l'arité",C3 lecture,"hors spec : wiki/questions.md:2902-2927 (VOC-2026-10-28-004)",Influences déclarées vers K7PL
Slap,parenté de mécanisme,"langage à pile à types linéaires, mode porté par l'effet de pile",C3 et C1,"hors spec : docs/recherche/corpus.md:5827-5876 (93468086)",Comparaisons et rejets explicites
```

*Proposal (vocabulary).* The proposed values « fondement », « conjecture », « contraste », « parenté de mécanisme », « parenté revendiquée par un tiers » and « mécanisme comparé par le concepteur » depend on open arbitration #6 (« socle fermé de sept types, ou vocabulaire étendu »). The third-party claims depend on arbitration #8 (« Parentés non revendiquées »). Both arbitrations have no decision in `arbitrage.csv`. No new value is needed for `type_entite` or `paradigm`. `memorymng` « linéaire » for Slap is an existing value.

## 5. Open questions and human actions

The items below are for the author to choose. I decide none of them.

1. Is « acteur » a lineage? The 27-Dec choice says no (`notes archive, k7pl-annexe-genealogie.md:13`), while the data codes Pony → Erlang as « parenté de modèle d'acteurs ». Should the actor model stay a calculus node only?
2. CSP: which state is normative for the benchmark? Main (a filiation) or #352 (a contrast)?
3. Kahn: should a primary source stand next to Lee 2006 (`theory-sources.md:369`)? The project has read only the abstract.
4. Trains: should κ-calculus, or Kerby's combinators, be named as the calculus of the L3 train fragment (CALC-21)?
5. Capabilities: Dennis–Van Horn (proposed by #356) and/or Miller 2006? Is K7PL's « capabilité » an object capability in Miller's sense, or a linear resource token?
6. Simula: validate the semicoroutine trait proposed in `declared-filiations-18-33` §28.
7. Data dates: Joy (2001 vs earlier), Forsp (no date on its page), Pony (2015 is the reference publication).
8. Pony → E and Pony → AmbientTalk: unsupported by the cited papers. Keep, downgrade, or source?
9. Supervision (Q-FRM-209): I found no author answer.
10. Should Slap, colorForth, occam and Squeak enter the data?

Unchecked:
- The Forth HOPL II text (403) and Moore 1974.
- An occam primary source; Pike's Newsqueak 1989 report and the 1990 SP&E text; Dorward–Pike–Winterbottom 1997; Alef → Limbo in a primary source.
- AmbientTalk → E (VUB report, 503); Miller 2006; Agha 1986; the texts of MPW 1992 and Fournet–Gonthier 1996.
- Conway 1963, Dennis–Van Horn 1966 and de Moura–Ierusalimschy 2009 texts.
- A Lua 5.0 coroutine primary source; Kay HOPL II; Ungar–Smith 1987; Armstrong's view on CSP.
- Ballerina; the existence of Cat; Gleam traces; a Slap source.

## 6. Algol/C lineage (listing only, not researched)

- *Fact (data, #361).* `antecedent_externe` rows: ALGOL, ALGOL 60, ALGOL 68, C, C++, Pascal, Object Pascal, Modula, Modula-2, Modula-3, Cyclone, Kotlin. Full rows: Ada (1980), Oberon (1987), Go (2009), Nim (2008), Zig (2016).
- Edges:
  - Ada → ALGOL 68, Pascal;
  - Oberon → Modula-2, Pascal, ALGOL;
  - Nim → Ada, Modula-3, Object Pascal;
  - Zig → C, C++, Go, Rust;
  - Go → C, Oberon;
  - Simula → ALGOL 60;
  - Alef → C;
  - Eiffel → Ada, Ruby → Ada, REXX → ALGOL and PL/I, Perl 5 → C, Tcl → C.
- *Fact (history).*
  - C appears as « tradition syntaxique » in `spec-invoked-languages-register-2026-12-27.md:70`;
  - Go, Zig and Ada appear in the #335 wiki lexical questions;
  - Inferno/Limbo and Oberon appear in K7OS R8;
  - Hoare 1978 itself writes in an ALGOL 60 and Pascal-like notation and cites Concurrent Pascal monitors (read).
- *Proposal.* The data has no node for Concurrent Pascal (Brinch Hansen 1975). It is the Algol-lineage monitor language that Hoare 1978 sets against CSP. The Go FAQ also names Pascal and Modula, which the data lacks as Go origins.
