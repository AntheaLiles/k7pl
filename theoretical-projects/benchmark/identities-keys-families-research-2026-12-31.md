<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Identities, citation keys and language families

> **Provenance.** An AI assistant prepared this research on 31 December 2026, at the author's request
> (« Il y a plein de questions pour lesquelles je n'ai pas de réponse et que tu devrais rechercher
> directement »). Every recommendation is a proposal for the author to ratify; nothing here is decided.
> Local working paths were replaced by the branch and commit they denote. The *declared-only list* is the
> 33 languages of [`genealogy-data/language.csv`](genealogy-data/language.csv) whose evidence is
> « déclaration-seule », joined with their rows in `relation_k7pl.csv` and `language_origin.csv`, in
> code-point order of names; it was extracted for this research and is not committed. Helper scripts are
> not committed either; each computed figure states what it was computed from.

Research note for the benchmark and genealogy study (`theoretical-projects/benchmark/` on the benchmark branch).
Prepared on 31 December 2026 (UTC) at the author's request to research directly the questions the author could not
answer. It decides nothing. Every proposal below waits for the author.

**Reading rules.**

- Each external claim carries a status. **VERIFIED**: I read the content, or the part that matters, and say
  which part. **RECORD-ONLY**: I checked a bibliographic or catalogue record (OpenAlex, a library catalogue,
  a search-engine result), not the content. **NOT VERIFIED**: I could not reach the source, or I did not check
  it. A status marked VERIFIED\* means I read the page through the fetch tool's extract (quotes as it returned
  them), not the raw page.
- Each part separates **Observed** (facts in the repository, the data, or a source), **Interpretation** and
  **Proposal**.
- Repositories were read only: the branch of #361 (study), `main` at `4e4a401e`, and #352 at
  `ee7cc707` (and commit `915c6d6c` through `git show`).
  Nothing was edited, committed or posted.
- The data's citation rule (`genealogy-data/lisez-moi.csv`, `meta.csv`): « norme ou article/livre de
  référence, jamais dépôt ou site seul ». Wikipedia, project websites and code-hosting pages are therefore
  identity evidence at most, never the reference of a column.

## Summary

| Item | Result |
|---|---|
| A-G17, thirteen identities | Eleven identities can be stated with a reference that meets the citation rule or a versioned official manual. Two cannot be fully established: **Tea** (identity clear, no reference meeting the rule found) and **Verilisp** (two projects share the name; the 2009 one is the target, its author and any reference were not found). Five records hold a contradiction or a gap the author should know: the Janus relation still describes the reversible Janus while the identity reported as decided, and the 24 coded cells, are the concurrent-constraint one; the ECL relation still hesitates between three languages, and the study uses « ECL » for Embeddable Common Lisp elsewhere; `sed` exists twice in the data; the Analytica chapter cited as 1990 is the text of the 1998 reprint; the Red/System revision cited (63) is not the one I could read (60). For Alef, Analytica, CLAIRE, Cypher, ECL and Janus, the identity findings of [`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md) (same directory, another agent) are reused and reconciled below, not redone. |
| A-T10, 66 citation keys | All 66 keys are defined in the repository bibliography `wiki/references.json` (65 on `main`, 66 on #352; all 66 already at `915c6d6c`, the commit the notes read). 45 records carry a DOI and all 45 resolve exactly in OpenAlex. Of the 21 without DOI, 15 are online documents or specifications (not looked up), 5 are incomplete scholarly records (3 identified with OpenAlex, 2 not found: `EFFCOST`, `PCPR18AdjointLogic`), and 1 is a standard whose version is not verified (`SPIRV`). The resynthesis's « bibliographie hors du périmètre lu » is a limit of the assistant's reading, not of the repository. |
| A-T5, A-T8, families | The Wikipedia list (revision 1393671698, 28 December 2026) has 55 top-level categories and 19 subsections, mixing paradigms, data structures, syntax, execution and memory management. Ten study languages are listed nowhere (Chez Scheme, CHICKEN, Janet, TXR, Carp, Bone Lisp, Gerbil, SBCL, Koka, Granule). Proposal (ordering A, axis-first): after the current Lisp and ML frame, take memory management type, then system and concurrent languages, then array languages (with PGAS), then logic, constraint and dataflow, concatenative, and text and scripting languages. The alternative, ordering B, follows the genealogy's filiations. Axis 2 discriminates first, because every Lisp dialect the page lists except Hy is garbage-collected. Axis 1 comes next. The page has no category for durable execution, supervision or isolation, so axis 3 needs a facet defined by the study. Its companion « List of concurrent and parallel programming languages » (revision 1344242964) gives the nearest labels, Actor model, CSP-based and PGAS. |

---

## Item 1 — A-G17: identity of thirteen entries

### What the data and the records already say (observed)

- In `genealogy-data/language.csv`, nine of the thirteen rows carry a `note_identite`: « identité tranchée par
  [l'auteur] » for Analytica, CLAIRE (« version précise restante »), ECL, Janus (« la ligne source visait le Janus
  réversible »), Oz (« périmètre Mozart restant »), Red (« stratification restante »), Tea; « incarnation
  tranchée » for RTL de GCC; « graphie Cipher corrigée » for Cypher. `ref.csv` adds « identité tranchée » for
  ed and sed. TRAC, Alef and Verilisp have no decision; the pilot lists them « à confirmer »
  (`genealogy-annex-pilot-2026-12-27.md:1039-1051`).
- The README records that the author's decisions of 27 December are reported preferences, not recorded in
  `wiki/decisions.md` (README, « Repository facts rechecked »). The « tranchée » notes are therefore the notes'
  report of a choice, not a recorded decision.
- The questions the notes left open are at `genealogy-annex-proposal-2026-12-27.md:244-248` and
  `genealogy-annex-pilot-2026-12-27.md:1039-1051`.

### Reuse of [`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md) (observed, then reconciled)

The coordinator pointed to [`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md), written by
another agent on the same day, which already establishes with sources the identity of Alef, Analytica, CLAIRE,
Cypher, ECL and Janus (its sections 2, 3, 5, 8, 10 and 16, paragraph « 1. Identity »). I reuse those findings and
did not redo them. Where its status is stronger than mine, I keep its status and say that the reading was done
there, not by me. Where I found something it lacks, or where we differ, the table says so. That report was not
changed.

| Entry | What [`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md) established | What this note adds, or where it differs | Status retained |
|---|---|---|---|
| Alef | Winterbottom, « Alef Language Reference Manual », *Plan 9 Programmer's Manual* vol. 2, read from `plan9.io/sources/extra/old-doc/alef.pdf`; « the edition of that copy is not printed on its first page »; no OpenAlex record | My fetch of `doc.cat-v.org` failed, so I had the manual as RECORD-ONLY; I add the third-edition abandonment and the Newsqueak and Limbo records | Manual VERIFIED (read in that report); its edition NOT VERIFIED |
| Analytica | Morgan, Henrion 1990, chapter 10, RECORD-ONLY (chapter not read there) | I read chapter 10 in a copy published by Lumina; its footnote and citations show the text of the 1998 reprint | Chapter VERIFIED (this note) for the 1998 reprint; the 1990 printing's chapter NOT VERIFIED |
| CLAIRE | Caseau, Josset, Laburthe 2002, TPLP, VERIFIED (arXiv cs/0405091 read); version « CLAIRE 3, CLAIRE 4 » left open | Same article, same status; I add the LIENS-96-15 (version 1.0) and LIENS-98-12 (version 2.3.0) reports, VERIFIED, and propose CLAIRE 3 | VERIFIED (both) |
| Cypher | Francis et al., SIGMOD 2018, VERIFIED (text read from HAL hal-01803524); ISO/IEC 39075 NOT VERIFIED | I had only the OpenAlex record; I add the publication date of ISO/IEC 39075 from a catalogue and Deutsch et al. 2022 | Article VERIFIED (read in that report); ISO/IEC 39075 RECORD-ONLY (catalogue), text NOT VERIFIED |
| ECL | *ECL Language Reference*, HPCC Systems, 9.4.4-1 (2023), VERIFIED (462 pages); « No reference article found (OpenAlex free-text search: no match) » | **Difference.** A book chapter by HPCC engineers exists: Middleton, Bayliss, Halliday, « ECL/HPCC: A Unified Approach to Big Data », *Handbook of Data Intensive Computing*, Springer, 2011, pp. 59-107, DOI 10.1007/978-1-4614-1415-5_3 (OpenAlex W2200330886, rechecked on 31 December 2026). It meets the citation rule as a record; its content is not read | Manual VERIFIED (read in that report); chapter RECORD-ONLY |
| Janus | Concurrent-constraint Janus, reported as decided by the author; Kahn, Saraswat 1990 VERIFIED (scanned text read); NACLP 1990 RECORD-ONLY; proposes to withdraw the reversibility hypothesis (HUMAN ACTION REQUIRED) | Same identity and records; I add the ISBN of the NACLP 1990 proceedings and the records of the reversible Janus (Yokoyama, Glück); Lutz and Derby are NOT FOUND in OpenAlex. My earlier choice of three options reduces to confirming option (a) below | Kahn, Saraswat VERIFIED (read in that report); NACLP 1990 RECORD-ONLY |

### Overview (proposal, details below)

| Entry in the data | Proposed column | Homonyms to exclude | Reference proposed (level) | Identity |
|---|---|---|---|---|
| CLAIRE de Caseau | CLAIRE 3 (3.0 as described in 2002) | CLAIRE 4 as a separate entity if claimed | Caseau, Josset, Laburthe 2002, TPLP (article) | Established |
| Tea de Jorge Nunes | Tea, Nunes, PDM&FC, 1997 | Tea of Jun et al. 2019; The Elm Architecture; Tcl Extension Architecture | None meeting the rule found | Identity established, reference not |
| Cypher | Cypher as in openCypher 9 | GQL as a separate standard; Cipher; Cryptol | Francis et al. 2018, SIGMOD (article) | Established |
| ed / sed | POSIX `sed` (and POSIX `ed` as its own entity) | GNU `sed` unless an extension is invoked | IEEE Std 1003.1-2024 (standard) | Established |
| ECL de HPCC Systems | ECL, Enterprise Control Language | Embeddable Common Lisp, ECLiPSe, Wegbreit's ECL, emitter-coupled logic | Middleton, Bayliss, Halliday 2011 (book chapter) and the versioned manual | Established |
| RTL de GCC | GCC RTL, GCC Internals for a pinned version | Register-transfer level; RTL/2; Davidson-Fraser RTL kept as antecedent | *GCC Internals* (versioned official manual) | Established |
| Analytica de Lumina | Analytica (Lumina), version pinned | Analytica theorem prover (Clarke, Zhao 1992); Demos as antecedent | Morgan, Henrion, ch. 10, **1998 reprint** (book) | Established; year not |
| Janus concurrent par contraintes | Concurrent-constraint Janus (Saraswat, Kahn, Levy), as reported decided | Reversible Janus (Lutz, Derby; Yokoyama, Glück) | Saraswat, Kahn, Levy 1990, with Kahn, Saraswat 1990 (articles) | Established; the K7PL relation still describes the other Janus |
| Red, couche haute et Red/System | Two versioned entities, Red and Red/System (or one entity with two scopes) | Intermetrics' RED (DoD, 1978) | Balbaert 2018 (book); Red/System author specification as labelled exception | Established |
| Oz | Oz 3 as implemented by Mozart 1.4.0 | Mozart 2 for constraint or distribution traits | Van Roy, Haridi 2004 (book) and Van Roy, Haridi, Schulte, Smolka 2020 (article) | Established |
| Verilisp | Verilisp of 2009, Common Lisp macros emitting Verilog | Simon Dobson's Verilisp (2024–2025) | None found | Not fully established (author unknown) |
| TRAC | TRAC T-64 | T-84 unless claimed; descendants MINT, SAM76, TTM | Mooers 1966, CACM, with Mooers and Deutsch 1965 (articles) | Established |
| Alef | Alef, Plan 9 second edition (1995) | Newsqueak and Limbo as separate entities | Winterbottom, *Alef Language Reference Manual* (official manual, by edition) | Established; first-edition date not |

### 1. CLAIRE

Observed in the study. `language.csv`: « CLAIRE de Caseau », 1994, reference Caseau, Josset, Laburthe 2002,
DOI 10.1017/S1471068401001363, « version précise restante ». The pilot asks « CLAIRE3, CLAIRE4 ou XL Claire »
(`genealogy-annex-pilot-2026-12-27.md:1039`). The resynthesis lists « Introduction to the CLAIRE Programming
Language, version 3.4, 2013, manuel d'auteur étiqueté » (`benchmark-preparation-resynthesis-2026-12-27.md:859`).
21 cells: 4 partial, 15 unknown, 2 not applicable.

Observed in sources.

- Caseau, Josset, Laburthe, « CLAIRE: Combining Sets, Search and Rules to Better Express Algorithms », *Theory
  and Practice of Logic Programming* 2(6), 2002, DOI 10.1017/S1471068401001363. VERIFIED (read, arXiv
  cs/0405091): the paper describes CLAIRE 3.0 (« The novelty in CLAIRE 3.0 is the introduction of event
  logic »), compiled to C++ and also to Java, with sets, rules and a « versioning » mechanism for search; LAURE
  is named as an ancestor. OpenAlex record W2327696470.
- Laburthe, Caseau, *Introduction to the CLAIRE programming language*, LIENS-96-15, École normale supérieure,
  October 1996, « Version 1.0 ». VERIFIED (title pages read). The 2002 paper cites this report as « LIENS
  research report 96-16 »; the report itself is numbered LIENS-96-15.
- Caseau, Laburthe, *Introduction to the CLAIRE programming language*, LIENS-98-12, October 1998, « Version
  2.3.0 ». VERIFIED (title pages read).
- CLAIRE 4 is a reimplementation on Go (project site and repository `ycaseau/CLAIRE4`; « CLAIRE 4.1.14 is now
  a "beta" release », 3 January 2025). RECORD-ONLY (search results; no article found in OpenAlex).
- The 3.4 manual of 2013 and « XL Claire »: NOT VERIFIED.
- Wikipedia lists « Claire (programming language) » under Constraint programming and Rule-based languages
  (VERIFIED, page revision 1393671698).

Homonyms: none in programming languages found.

Interpretation. The traits the registers attach to CLAIRE (rules, first-class sets, backtracking by versions)
are in the 3.0 description; the reference article is the 3.0 description; nothing meeting the rule documents
CLAIRE 4.

Proposal. Column « CLAIRE 3 (3.0, Caseau, Josset, Laburthe 2002) », reference the 2002 article; the 1996 and 1998
LIENS reports as versioned author manuals for CLAIRE 1 and 2 if an earlier trait is claimed; CLAIRE 4 as a
separate versioned entity only if its Go runtime is claimed, labelled « site et dépôt seulement ».

### 2. Tea

Observed in the study. « Tea de Jorge Nunes », 1997, reference « Livre blanc PDM&FC, 2000, étiqueté », level
« faible »; the nine cells are all unknown. The proposal note listed four candidates: Nunes's Tea, the Elm
architecture, the Tcl extension architecture, the statistical Tea of 2019
(`genealogy-annex-proposal-2026-12-27.md:244`).

Observed in sources.

- Wikipedia's « Tea (programming language) »: Jorge Nunes, first appeared 1997, combines Scheme, Tcl and Java,
  runs on the JVM, proprietary, site `www2.pdmfc.com/tea`. RECORD-ONLY (search result). The list by type places
  it as a sub-item of Tcl in eight categories, among them « List-based languages – LISPs » (VERIFIED).
- OpenAlex: no work on Nunes's Tea (NOT FOUND). The PDM&FC white paper of 2000: not located (NOT VERIFIED).
- Homonym: Jun, Daum, Roesch, Chasins, Berger, Just, Reinecke, « Tea: A High-level Language and Runtime System
  for Automating Statistical Analysis », UIST 2019, DOI 10.1145/3332165.3347940. RECORD-ONLY. A PHP-based
  « tealang » also exists (RECORD-ONLY, search). « TEA » for The Elm Architecture and the Tcl Extension
  Architecture: NOT VERIFIED here.

Proposal. Identity: Tea, Jorge Nunes, PDM&FC, 1997. Reference: none meeting the rule could be found; the column
stays labelled « source faible » and carries no claim, as the data already says. Exclude the 2019 Tea and the
TEA acronyms.

### 3. Cypher or GQL

Observed in the study. « Cypher », 2011, reference « ISO/IEC 39075:2024, GQL, par procuration ; openCypher
version 9 en spécification communautaire »; the note says Cypher is not standardised under this name, and the
pilot found no article (`genealogy-annex-pilot-2026-12-27.md:156`).

Observed in sources.

- Francis, Green, Guagliardo, Libkin, Lindaaker, Marsault, Plantikow, Rydberg, Selmer, Taylor, « Cypher: An
  Evolving Query Language for Property Graphs », SIGMOD 2018, DOI 10.1145/3183713.3190657. VERIFIED in
  [`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md) (text read there from HAL hal-01803524; I checked only the OpenAlex record
  W2799059383). This is a reference article on Cypher itself.
- ISO/IEC 39075:2024, *Information technology — Database languages — GQL*, edition 1.0, published 12 April
  2024 according to the IEC webstore (other catalogues give 11 April). RECORD-ONLY (search; text not read).
- Deutsch et al., « Graph Pattern Matching in GQL and SQL/PGQ », SIGMOD 2022, DOI 10.1145/3514221.3526057.
  RECORD-ONLY.
- Wikipedia lists « Cypher (query language) » under Declarative languages and under Reflective languages; GQL is
  not listed (VERIFIED).

Interpretation. A reference article for Cypher exists, so the proxy through GQL is no longer needed. GQL is a
distinct, later standard.

Proposal. Column « Cypher (openCypher 9) », reference Francis et al. 2018, openCypher 9 kept as the labelled
community specification for details. GQL as its own entity only if a GQL feature is claimed. Keep « Cipher » as
the spelling alias (`alias.csv` already does); exclude Cryptol and cryptographic senses.

### 4. POSIX or GNU `sed`

Observed in the study.

- One inspiration row « ed / sed » (1969-1974, reference IEEE Std 1003.1-2024) and two empty external
  antecedents « ed pour sed » and « sed » (`language.csv`). « ed / sed » has the origins « qed » and « ed pour
  sed »; AWK, Perl 5 and JQ have « sed » as origin, which points to the antecedent row, not to the inspiration
  (`language_origin.csv`).
- The pilot asks for « périmètre POSIX contre extensions GNU à nommer quand elles sont invoquées »
  (`genealogy-annex-pilot-2026-12-27.md:1042`).

Observed in sources.

- IEEE Std 1003.1-2024, The Open Group Base Specifications Issue 8, utility `sed` (« sed — stream editor »).
  VERIFIED (page header read on `pubs.opengroup.org`).
- The GNU `sed` manual could not be reached (connection reset). NOT VERIFIED: its version and its list of
  extensions.
- McMahon, « SED — A Non-interactive Text Editor », Bell Laboratories; OpenAlex holds the 1990 Saunders reprint
  record (W182825072). RECORD-ONLY.
- QED: Deutsch, Lampson, « An online editor », *CACM*, 1967, DOI 10.1145/363848.363863. RECORD-ONLY.

Interpretation. The data holds the same `sed` twice (an inspiration and an antecedent), and joins `ed` and `sed`
in one column while giving `sed` an origin in `ed`.

Proposal. Column « POSIX sed (IEEE Std 1003.1-2024) »; if A-G7 keeps versioned entities, a separate « POSIX ed »;
GNU `sed` as its own versioned entity, referenced by the GNU manual of a pinned version, only when an extension
is invoked; merge the antecedent « sed » into the inspiration.

### 5. ECL

Observed in the study.

- « ECL de HPCC Systems », 2000, reference *ECL Language Reference*, HPCC Systems, 9.4.4-1.
- `relation_k7pl.csv` still gives the hypothesis « selon l'identité, Lisp embarquable compilé en C, flux de
  données massif, ou programmation par contraintes ».
- The same token names Embeddable Common Lisp elsewhere in the study: « Common Lisp et ses implémentations SBCL,
  ECL et CCL » (`spec-invoked-languages-register-2026-12-27.md:257`) and « ECL, implémentation Common Lisp »
  (`benchmark-preparation-resynthesis-2026-12-27.md:664`).

Observed in sources.

- Middleton, Bayliss, Halliday, « ECL/HPCC: A Unified Approach to Big Data », in *Handbook of Data Intensive
  Computing*, Springer, 2011, pp. 59-107, DOI 10.1007/978-1-4614-1415-5_3. RECORD-ONLY (OpenAlex W2200330886,
  type book-chapter, rechecked on 31 December 2026). [`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md) found no article by OpenAlex
  free-text search and read the 9.4.4-1 manual in full (VERIFIED there).
- Furht, Villanustre, *Big Data Technologies and Applications*, Springer, 2016, DOI 10.1007/978-3-319-44550-2.
  RECORD-ONLY; its ECL chapters not checked.
- The newest *ECL Language Reference* listed on the HPCC CDN is 10.6.12-1 (2026). RECORD-ONLY (search).
- Wikipedia: « ECL (data-centric programming language) » under Declarative languages (VERIFIED).
- Homonyms, RECORD-ONLY: Attardi, « The Embeddable Common Lisp », LUV '94, *Lisp Pointers*, DOI
  10.1145/224138.1379849; Schimpf, Shen, « ECLiPSe – From LP to CLP », TPLP, DOI 10.1017/S1471068411000469;
  Wegbreit, « The ECL programming system », AFIPS 1971, DOI 10.1109/afips.1971.127. Emitter-coupled logic is a
  hardware sense.

Proposal. Column « ECL (Enterprise Control Language, HPCC Systems) », reference the 2011 chapter, with the
versioned manual pinned at the claim (9.4.4-1 now, 10.6.12-1 newest). Rewrite the relation hypothesis for HPCC
alone. Write « ECL (Embeddable Common Lisp) » in the register and the resynthesis wherever the Common Lisp
implementation is meant.

### 6. GCC RTL

Observed in the study. « RTL de GCC », « 1980 (idée), 1987 (GCC) », reference *GCC Internals*, chapter « RTL
Representation », GCC 11.2.0; an external antecedent « RTL de Davidson et Fraser »; origins Lisp and Davidson,
Fraser 1980, DOI 10.1145/357094.357098 (`language_origin.csv`). The proposal note asked whether register-transfer
level was meant (`genealogy-annex-proposal-2026-12-27.md:246`).

Observed in sources.

- Davidson, Fraser, « The Design and Application of a Retargetable Peephole Optimizer », *TOPLAS* 2(2), 1980,
  DOI 10.1145/357094.357098. RECORD-ONLY (OpenAlex W2065496085). Davidson, Fraser, « Code selection through
  object code optimization », *TOPLAS*, 1984, DOI 10.1145/1780.1783. RECORD-ONLY.
- GCC's online documentation lists manuals up to GCC 16.2 (index read on 31 December 2026). VERIFIED.
- Homonyms: register-transfer level, a level of hardware description (not checked); RTL/2, the real-time language
  of J. G. P. Barnes (*RTL/2 Design and Philosophy*, Heyden, 1976), known here through a 1978 review record, DOI
  10.1002/spe.4380080115. RECORD-ONLY.

Proposal. Column « GCC RTL, *GCC Internals* for GCC N », N fixed at the claim; keep Davidson and Fraser's RTL as a
separate antecedent, as the data does; exclude register-transfer level and RTL/2.

### 7. Analytica

Observed in the study. « Analytica de Lumina », year « fin des années 1980 à 1991 », reference Morgan, Henrion,
*Uncertainty*, Cambridge University Press, 1990, chapter 10, ISBN 9780521365420; origins Demos and influence
diagrams.

Observed in sources.

- Chapter 10, « Analytica: A Software Tool for Uncertainty Analysis and Model Communication ». VERIFIED (first
  pages read in a copy published by Lumina). Its first footnote reads « Chapter 10 of Uncertainty: A Guide to
  Dealing with Uncertainty in Quantitative Risk and Policy Analysis, M. Granger Morgan and Max Henrion, Cambridge
  University Press, New York, 1990, reprinted in 1998 ». The text says that research on Demos, HyperDemos and
  Demaps « culminated in the commercial release of the Analytica software (Lumina Decision Systems, Inc; 1997;
  1998) » and cites Wiecha 1996.
- Book record, DOI 10.1017/cbo9780511840609 (OpenAlex W4246039580). RECORD-ONLY.
- Demos: Henrion, Morgan, « A Computer Aid for Risk and Other Policy Analysis », *Risk Analysis* 5(3), 1985,
  DOI 10.1111/j.1539-6924.1985.tb00170.x. RECORD-ONLY.
- Release year of Analytica: sources disagree (January 1992 in Wikipedia's infobox, 1996 elsewhere, according
  to search results; the chapter cites Lumina 1997 and 1998). NOT VERIFIED.
- Homonym: Clarke, Zhao, « Analytica — A theorem prover in Mathematica », CADE-11, 1992, DOI
  10.1007/3-540-55602-8_220. RECORD-ONLY.
- Wikipedia lists « Analytica (software) » under Array, Dataflow, Declarative, Numerical analysis and Visual
  languages (VERIFIED).

Interpretation. The chapter on Analytica cites works of 1996 to 1998, so its text is that of the 1998 reprint,
not of the 1990 printing; what chapter 10 of the 1990 printing held is not verified here. The data's year range
fits Demos rather than Analytica.

Proposal. Reference « Morgan, Henrion, *Uncertainty*, CUP, 1990, chapter 10 as reprinted in 1998 », with the
ISBN of that printing to be checked; column « Analytica (Lumina) », version pinned at the claim; Demos as an
antecedent with the 1985 article; the year left open until a primary source dates the first release.

### 8. Janus

Observed in the study.

- `language.csv` notes « identité tranchée par [l'auteur] » and « la ligne source visait le Janus réversible ».
- `language.csv`: « Janus concurrent par contraintes », 1989-1990, references Saraswat, Kahn, Levy, NACLP 1990,
  and Kahn, Saraswat, DOI 10.1145/97945.97955; origins FGHC, Parlog, the actor model, Saraswat's concurrent
  constraint programming. Its 24 cells are coded against these two papers (`language_constituant.csv`).
- But the K7PL relation describes the other Janus: « hypothèse : réversibilité et inversion locale pour rejeu,
  journal et exécution durable » (`relation_k7pl.csv`; `genealogy-annex-pilot-2026-12-27.md:233`), and the
  pilot's identity line reads « Langage impératif réversible, assertions locales rendant chaque pas inversible »
  (`genealogy-annex-pilot-2026-12-27.md:323`).

Observed in sources.

- Saraswat, Kahn, Levy, « Janus: A Step Towards Distributed Constraint Programming », NACLP 1990 (pages 431-446
  according to the notes). RECORD-ONLY (OpenAlex W1583167984, no DOI). The proceedings, Debray, Hermenegildo
  (eds.), *Logic Programming: Proceedings of the 1990 North American Conference*, MIT Press: ISBN 0-262-54058-4
  in library catalogues and DBLP (RECORD-ONLY), which confirms the ISBN the notes had not checked.
- Kahn, Saraswat, « Actors as a special case of concurrent constraint (logic) programming », DOI
  10.1145/97945.97955. VERIFIED in [`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md) (scanned text read there; I checked only the record);
  OpenAlex places it in the ACM SIGPLAN Workshop on Object-Based Concurrent Programming.
- Reversible Janus: Lutz and Derby's original of 1982 is not in OpenAlex (NOT FOUND). Yokoyama, Glück, « A
  reversible programming language and its invertible self-interpreter », PEPM 2007, DOI 10.1145/1244381.1244404;
  Yokoyama, Axelsen, Glück, « Principles of a reversible programming language », Computing Frontiers 2008, DOI
  10.1145/1366230.1366239. RECORD-ONLY.
- Wikipedia lists « Janus (concurrent constraint programming language) » under Logic-based languages (VERIFIED).

Interpretation. The decision reported in the data and the coded cells target the concurrent-constraint Janus;
the trait the notes still attach to K7PL (replay, durable execution) belongs to the reversible Janus. The two
cannot both stand on one column. The relation is the pilot's inherited hypothesis, and the note itself says the
source line aimed at the reversible Janus, so the reported decision supersedes it.

Proposal: (a) keep the concurrent-constraint Janus and rewrite the K7PL relation. [`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md)
(section 16) proposes the replacement trait: ask and tell rights per variable, point-to-point channels,
compile-time consistency of the store, actors as a special case. Options (b), retargeting to the reversible
Janus with Yokoyama and Glück 2007 as reference and recoding the 24 cells, or (c), two columns, would reopen a
reported decision; they belong to the author only if the replay trait is wanted as a filiation.

### 9. Red

Observed in the study. « Red, couche haute et Red/System », 2011, reference Balbaert 2018 with the Red/System
author specification « rév. 63 » as a labelled exception; the conjunction is coded partial for « Red avec sa
couche système » (`benchmark-protocol-2026-12-27.md:542`).

Observed in sources.

- Balbaert, *Learn Red – Fundamentals of Red*, Packt, 2018. RECORD-ONLY (OpenAlex W2890788538; the ISBN in the
  data not checked).
- *Red/System Language Specification*, Nenad Rakocevic, « Revision 60 », dated « 08/09/2022 », on
  `static.red-lang.org`. VERIFIED\* (header). The revision 63 the notes cite was not located.
- Homonym: Intermetrics' « Red », one of the four colour-coded candidates (Red, Green, Blue, Yellow) of the US
  Department of Defense language competition; Red and Green passed to the second phase in 1978 and Green became
  Ada in 1979. RECORD-ONLY (search). Relevant because Ada is a comparator.
- Wikipedia lists Red (not Red/System) in nine categories, among them Object-oriented prototype-based and
  Scripting languages (VERIFIED).

Proposal. Two versioned entities, « Red » (version pinned, Balbaert 2018) and « Red/System » (specification
revision pinned, labelled author specification), because the memory regimes differ by layer and the conjunction
cell rests on the pair; or one column with two scopes, which `language_constituant.csv` already supports through
`perimetre`. Correct the revision to the one actually read. Exclude Intermetrics' RED.

### 10. Oz or Mozart

Observed in the study. « Oz », 1991, reference Van Roy, Haridi 2004, « périmètre Mozart restant »; the relation
hypothesis is « espaces de calcul et contraintes pour isolation et recherche »; `language_origin.csv` already
mentions « article historique HOPL pour le GC de Mozart ».

Observed in sources.

- Van Roy, Haridi, Schulte, Smolka, « A History of the Oz Multiparadigm Language », *Proc. ACM Program. Lang.*
  4, HOPL, article 83, June 2020, DOI 10.1145/3386333. VERIFIED (read: abstract, section 2 timeline, Mozart 2
  paragraph). Oz « started in 1991 as a collaborative effort by the DFKI (Germany) and SICS (Sweden) »; DFKI Oz
  1.0 released 23 January 1995 (Oz 1); DFKI Oz 2.0 in September 1996 (Oz 2); Mozart 1.0 on 25 January 1999
  (Oz 3); Mozart 1.4.0 in 2008, the last major Mozart 1 release; Mozart 2, a 64-bit reimplementation released in
  2012, with Mozart 2.0.1 in September 2018, « lacks the constraint and distribution support ».
- Van Roy, Haridi, *Concepts, Techniques, and Models of Computer Programming*, MIT Press, 2004. RECORD-ONLY
  (OpenAlex W1518369453); the HOPL paper calls Oz « the main language » of this textbook.
- Smolka, « The Oz Programming Model », 1995. RECORD-ONLY; OpenAlex attaches the DOI 10.1007/BFb0015252 to its
  JELIA '96 record (DOI 10.1007/3-540-61630-6_17), so the two printings should not be cited from OpenAlex alone.

Proposal. Column « Oz 3 as implemented by Mozart 1.4.0 » when the claimed traits are computation spaces,
constraints or distribution; references the 2004 book and the 2020 HOPL article; Mozart 2 excluded for those
traits; the year 1991 kept as the start of the project, 1995 as the first public release.

### 11. Verilisp

Observed in the study. « Verilisp », « 2009, trace publique seulement », reference « à établir »; 14 of its
15 cells are unknown; the pilot asks to confirm « générateur Verilog depuis Common Lisp » and to find the
original author (`genealogy-annex-pilot-2026-12-27.md:1049`).

Observed in sources.

- Hacker News story 775354, 20 August 2009, « VeriLisp: turns Common Lisp into a frontend to Verilog », linking
  to a personal page on `home.comcast.net`. VERIFIED (record read through the Hacker News search API).
- The repository `ryos36/verilisp` describes « a Common Lisp macro system that generates Verilog HDL code »,
  « Originally based on code from Google Code (no longer maintained) », MIT licence. VERIFIED\*. It names neither
  the original author nor a date.
- A distinct project of the same name: Simon Dobson, « Verilisp: a very Lisp approach to hardware synthesis »
  (documentation `cl-vhdsl`, « ©2024--2025 »). VERIFIED\*. It does not mention the older project.
- OpenAlex: no work (NOT FOUND). The 2009 page could not be read in the web archive (NOT VERIFIED). Wikipedia does
  not list Verilisp; Verilog is under « HDLs for digital circuit design » (VERIFIED).

Statement. The identity can be narrowed to the 2009 Common Lisp macros emitting Verilog, but its original author
cannot be established from what I could read, nor the link between the 2009 page and the Google Code project.

Proposal. Column « Verilisp (2009) » kept as a declared inspiration without a reference meeting the rule, hence
without a claim; exclude Dobson's Verilisp. If the author wants a referenced column on this line, Verilog itself
(an IEEE standard, not checked here) is the reachable entity.

### 12. TRAC

Observed in the study. « TRAC », 1959-1964, references Mooers, Deutsch 1965 (DOI 10.1145/800197.806048) and
Mooers 1966 (DOI 10.1145/365230.365270); the pilot asks « T64 ou T84 » (`genealogy-annex-pilot-2026-12-27.md:1050`).

Observed in sources.

- Mooers, Deutsch, « TRAC, a text handling language », in « Programming languages for non-numeric
  processing—1 », *Proceedings of the 1965 20th National Conference*, ACM. RECORD-ONLY (OpenAlex W1972868898).
- Mooers, « TRAC, a procedure-describing language for the reactive typewriter », *CACM*, 1966. RECORD-ONLY
  (OpenAlex W2081569660).
- TRAC T64 was used until 1984 and then updated to T84; the first implementation was on the PDP-1 in 1964 by L.
  Peter Deutsch (one source says PDP-10); the trademark was held by Rockford Research Institute (filed 1968).
  RECORD-ONLY (search; Wikipedia mirrors and a trademark register).
- No reference article for T84 was found (NOT FOUND).
- Wikipedia lists TRAC under « List-based languages – LISPs » (VERIFIED); TTM, a descendant, is under « Textual
  substitution macro languages ».

Proposal. Column « TRAC T-64 », reference Mooers 1966 for the definition with Mooers and Deutsch 1965; T-84 only if
the author claims a T-84 trait, then as its own entity without a reference meeting the rule.

### 13. Alef

Observed in the study. « Alef », 1992, reference Winterbottom, « Alef Language Reference Manual », *Plan 9
Programmer's Manual: Volume Two*, 1995, no ISBN; origins C, CSP, Newsqueak; manual memory management.

Observed in sources.

- The manual appears among the papers of Plan 9's second edition (`doc.cat-v.org`); the page refused my fetch.
  [`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md) read a copy of the manual (`plan9.io/sources/extra/old-doc/alef.pdf`): VERIFIED
  there; the edition of that copy is not printed on its first page. The second-edition preface describes « a CSP-like concurrent language, Alef ». RECORD-ONLY
  (search).
- Alef was in the first and second editions of Plan 9 and abandoned during the third (preface dated June 2000);
  Rob Pike cited the lack of garbage collection, and the C thread library replaced it. RECORD-ONLY (search,
  Wikipedia).
- Pike, « The implementation of Newsqueak », *Software: Practice and Experience*, 1990, DOI
  10.1002/spe.4380200703; Dorward, Pike, Winterbottom, « Programming in Limbo », COMPCON 1997, DOI
  10.1109/cmpcon.1997.584719. RECORD-ONLY.
- OpenAlex has no record of the manual; no ISBN for the 1995 volume was found (NOT FOUND).

Proposal. Column « Alef (Plan 9, second edition, 1995) », reference the official manual by edition, once the
copy read in [`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md) is matched to an edition; Newsqueak and
Limbo as separate entities, as `language_origin.csv` already has them. The 1992 date of a first-edition manual is
not established.

### Remaining actions for A-G17

- HUMAN ACTION REQUIRED: confirm the reported Janus decision (option a) and withdraw the reversibility
  hypothesis from `relation_k7pl.csv` and the pilot, as [`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md) also asks; or reopen it (b or c).
- HUMAN ACTION REQUIRED: confirm each proposed column, then let a later change correct the data (rename the
  Common Lisp « ECL », merge the two `sed`, fix the Red/System revision and the Analytica printing, rewrite the
  ECL and Janus relations). This note changes nothing.
- NOT VERIFIED, to check if retained: the ISBN of the 1998 reprint of *Uncertainty*; the GNU `sed` manual
  version; the first-edition Alef manual; Analytica's first release year.

---

## Item 2 — A-T10: the 66 entries known only by a citation key

### Observed

- The resynthesis lists 66 items « Clé de citation signalée pour la traçabilité » at entries 459 to 524
  (`benchmark-preparation-resynthesis-2026-12-27.md:1509-1631`) and says the specification's real bibliography
  « vit hors du périmètre lu ».
- The repository's bibliography is `wiki/references.json`; `tools/SpecBib.lean` is generated from it
  (« Generated by scripts/biblio/biblio.py from wiki/references.json: do not edit »). There is no `.bib` file.
  `main` holds 265 entries, #352 holds 391, `915c6d6c` held 285.
- All 66 keys are defined there: 65 on `main`, 66 on #352. `bancilhonRamakrishnan1986` is only on #352. All 66
  were present at `915c6d6c`, and the 66 records are identical at `915c6d6c`, `main` (65) and #352.
- 45 records carry a DOI. The 45 DOIs resolve exactly in OpenAlex, with matching titles, authors and years
  (RECORD-ONLY: records checked, papers not read).
- 21 records carry no DOI: 15 are online documents or specifications (not looked up), 5 are incomplete
  scholarly records, 1 is a standard (`SPIRV`). Of the 5, OpenAlex identified 3 (`fordPackratParsingSimple`,
  `nowackiTrackingBorrowsRegular`, `CASTELLAN-PI`), and found none for `EFFCOST` and `PCPR18AdjointLogic`;
  the version of `SPIRV` was not checked against the Khronos registry, which refused the request.

### Interpretation

A-T10 is resolved for identification: none of the 66 keys is unknown to the repository. What remains is record
quality: five scholarly records lack year, venue or identifier, one standard lacks a checked version, and a few have small inconsistencies (column « Check »).

### Proposal

Replace each « Clé de citation signalée » entry of the resynthesis by the record of `wiki/references.json`, or
mark A-T10 closed with a pointer to it. Completing the incomplete records is a separate change to
`wiki/references.json` and its generated `tools/SpecBib.lean`, for the author to authorise; this note makes none.

### The 66 records

Columns: the resynthesis entry number; the key; the record as found in #352's `wiki/references.json` (identical on
`main`); where it is defined; the check made. Lines are those of the `"key": {` line.


| # | Key | Record found (authors; title; year; venue; DOI or URL) | Defined at | Check |
|---|---|---|---|---|
| 459 | `agdadevelopersAgdaSizedTypes2026` | Agda Developers; « Agda - Sized Types Allow a Type Which Is Both Inductive and Coinductive in an Inconsistent Way »; 2026-09-08; version 2.9.0; https://github.com/agda/agda/issues/1946 | main `wiki/references.json:808`, `tools/SpecBib.lean:44`; #352 `wiki/references.json:896`, `tools/SpecBib.lean:46` | No DOI in record; not checked in OpenAlex (online document or standard). An issue on a code-hosting site, typed `software`. |
| 460 | `appelCritiqueStandardML1993` | Appel, Andrew W.; « A Critique of Standard ML »; 1993-10-01; Journal of Functional Programming 3(4), p. 391-429; DOI 10.1017/S0956796800000836 | main `wiki/references.json:1036`, `tools/SpecBib.lean:51`; #352 `wiki/references.json:1191`, `tools/SpecBib.lean:55` | DOI resolved exactly in OpenAlex (W2086179639), RECORD-ONLY |
| 461 | `appelShrinkingLambdaExpressions1997` | Appel, Andrew W.; Jim, Trevor; « Shrinking Lambda Expressions in Linear Time »; 1997-09-01; Journal of Functional Programming 7(5), p. 515-540; DOI 10.1017/S0956796897002839 | main `wiki/references.json:1059`, `tools/SpecBib.lean:52`; #352 `wiki/references.json:1214`, `tools/SpecBib.lean:56` | DOI resolved exactly in OpenAlex (W2065748025), RECORD-ONLY |
| 462 | `bachpoulsenHeftyAlgebrasModular2023` | Bach Poulsen, Casper; Van Der Rest, Cas; « Hefty Algebras: Modular Elaboration of Higher-Order Algebraic Effects »; 2023-01-09; Proceedings of the ACM on Programming Languages 7(POPL), p. 1801-1831; DOI 10.1145/3571255 | main `wiki/references.json:1135`, `tools/SpecBib.lean:55`; #352 `wiki/references.json:1319`, `tools/SpecBib.lean:60` | DOI resolved exactly in OpenAlex (W4315630755), RECORD-ONLY |
| 463 | `bancilhonRamakrishnan1986` | Bancilhon, François; Ramakrishnan, Raghu; « An Amateur's Introduction to Recursive Query Processing Strategies »; 1986; Proceedings of the 1986 ACM SIGMOD International Conference on Management of Data, p. 16-52; DOI 10.1145/16894.16859 | main: absent; #352 `wiki/references.json:1419`, `tools/SpecBib.lean:64` | DOI resolved exactly in OpenAlex (W4255993952), RECORD-ONLY. Only on #352 (absent from `main`); present at `915c6d6c`. |
| 464 | `beckerCompilerErrorMessages2019` | Becker, Brett A.; Denny, Paul; Pettit, Raymond; Bouchard, Durell; Bouvier, Dennis J.; Harrington, Brian; Kamil, Amir; Karkare, Amey; McDonald, Chris; Osera, Peter-Michael; Pearce, Janice L.; Prather, James; « Compiler Error Messages Considered Unhelpful: The Landscape of Text-Based Programming Error Message Research »; 2019-12-18; Proceedings of the Working Group Reports on Innovation and Technology in Computer Science Education, p. 177-210; DOI 10.1145/3344429.3372508 | main `wiki/references.json:1190`, `tools/SpecBib.lean:57`; #352 `wiki/references.json:1526`, `tools/SpecBib.lean:68` | DOI resolved exactly in OpenAlex (W3000240292), RECORD-ONLY |
| 465 | `berryChemicalAbstractMachine1992` | Berry, Gérard; Boudol, Gérard; « The Chemical Abstract Machine »; 1992-04; Theoretical Computer Science 96(1), p. 217-248; DOI 10.1016/0304-3975(92)90185-I | main `wiki/references.json:1392`, `tools/SpecBib.lean:61`; #352 `wiki/references.json:1728`, `tools/SpecBib.lean:72` | DOI resolved exactly in OpenAlex (W2055378322), RECORD-ONLY |
| 466 | `borgstromSortedSemanticFramework2016` | Borgström, Johannes; Gutkovas, Ramūnas; Parrow, Joachim; Victor, Björn; Pohjola, Johannes Åman; « A Sorted Semantic Framework for Applied Process Calculi »; 2016-03-31; Logical Methods in Computer Science Volume 12, Issue 1, p. 1631; DOI 10.2168/LMCS-12(1:8)2016 | main `wiki/references.json:1720`, `tools/SpecBib.lean:71`; #352 `wiki/references.json:2087`, `tools/SpecBib.lean:83` | DOI resolved exactly in OpenAlex (W2128143365), RECORD-ONLY. `pages=1631` is the LMCS article number. |
| 467 | `brandonBetterDefunctionalizationLambda2023` | Brandon, William; Driscoll, Benjamin; Dai, Frank; Berkow, Wilson; Milano, Mae; « Better Defunctionalization through Lambda Set Specialization »; 2023-06-06; Proceedings of the ACM on Programming Languages 7, p. 977-1000; DOI 10.1145/3591260 | main `wiki/references.json:1853`, `tools/SpecBib.lean:75`; #352 `wiki/references.json:2274`, `tools/SpecBib.lean:89` | DOI resolved exactly in OpenAlex (W4379512394), RECORD-ONLY |
| 468 | `cairesLinearSessionAbstract2026` | Caires, Luís; Toninho, Bernardo; « The Linear Session Abstract Machine »; 2026-05-29; ACM Transactions on Programming Languages and Systems 48(3), p. 1-66; DOI 10.1145/3819583 | main `wiki/references.json:1992`, `tools/SpecBib.lean:79`; #352 `wiki/references.json:2469`, `tools/SpecBib.lean:95` | DOI resolved exactly in OpenAlex (W7162798926), RECORD-ONLY. Record gives « Univ. de Lisboa » as howpublished and publisher for a TOPLAS article. |
| 469 | `coblenzCanAdvancedType2020` | Coblenz, Michael; Aldrich, Jonathan; Myers, Brad A.; Sunshine, Joshua; « Can Advanced Type Systems Be Usable? An Empirical Study of Ownership, Assets, and Typestate in Obsidian »; 2020-11-13; Proceedings of the ACM on Programming Languages 4, p. 1-28; DOI 10.1145/3428200 | main `wiki/references.json:2421`, `tools/SpecBib.lean:94`; #352 `wiki/references.json:3163`, `tools/SpecBib.lean:119` | DOI resolved exactly in OpenAlex (W3092724436), RECORD-ONLY |
| 470 | `deamorimReallyNaturalLinear2014` | De Amorim, Arthur Azevedo; Gaboardi, Marco; Gallego Arias, Emilio Jesús; Hsu, Justin; « Really Natural Linear Indexed Type Checking »; 2014-10-01; Proceedings of the 26nd 2014 International Symposium on Implementation and Application of Functional Languages, p. 1-12; DOI 10.1145/2746325.2746335 | main `wiki/references.json:2722`, `tools/SpecBib.lean:103`; #352 `wiki/references.json:3621`, `tools/SpecBib.lean:135` | DOI resolved exactly in OpenAlex (W2007273498), RECORD-ONLY |
| 471 | `dennyDesigningProgrammingError2021` | Denny, Paul; Prather, James; Becker, Brett A.; Mooney, Catherine; Homer, John; Albrecht, Zachary C; Powell, Garrett B.; « On Designing Programming Error Messages for Novices: Readability and Its Constituent Factors »; 2021-05-06; Proceedings of the 2021 CHI Conference on Human Factors in Computing Systems, p. 1-15; DOI 10.1145/3411764.3445696 | main `wiki/references.json:2828`, `tools/SpecBib.lean:106`; #352 `wiki/references.json:3751`, `tools/SpecBib.lean:142` | DOI resolved exactly in OpenAlex (W3163358064), RECORD-ONLY |
| 472 | `dennyErrorMessageReadability2020` | Denny, Paul; Prather, James; Becker, Brett A.; « Error Message Readability and Novice Debugging Performance »; 2020-06-15; Proceedings of the 2020 ACM Conference on Innovation and Technology in Computer Science Education, p. 480-486; DOI 10.1145/3341525.3387384 | main `wiki/references.json:2882`, `tools/SpecBib.lean:107`; #352 `wiki/references.json:3805`, `tools/SpecBib.lean:143` | DOI resolved exactly in OpenAlex (W3033595121), RECORD-ONLY |
| 473 | `falkoffEvolutionAPL1978` | Falkoff, Adin D.; Iverson, Kenneth E.; « The Evolution of APL »; 1978-08; ACM SIGPLAN Notices 13(8), p. 47-57; DOI 10.1145/960118.808372 | main `wiki/references.json:3159`, `tools/SpecBib.lean:117`; #352 `wiki/references.json:4245`, `tools/SpecBib.lean:161` | DOI resolved exactly in OpenAlex (W4233199415), RECORD-ONLY |
| 474 | `fitzgibbonsRichWasmBringingSafe2024` | Fitzgibbons, Michael; Paraskevopoulou, Zoe; Mushtak, Noble; Thalakottur, Michelle; Sulaiman Manzur, Jose; Ahmed, Amal; « RichWasm: Bringing Safe, Fine-Grained, Shared-Memory Interoperability down to WebAssembly »; 2024-06-20; Proceedings of the ACM on Programming Languages 8, p. 1656-1679; DOI 10.1145/3656444 | main `wiki/references.json:3275`, `tools/SpecBib.lean:120`; #352 `wiki/references.json:4384`, `tools/SpecBib.lean:165` | DOI resolved exactly in OpenAlex (W4399850936), RECORD-ONLY |
| 475 | `fixTradingCommunitySBE2020` | Fix Trading Community; « Simple Binary Encoding (SBE) Technical Specification, Version 1.0 with Errata »; 2020; https://www.fixtrading.org/standards/sbe/ | main `wiki/references.json:3322`, `tools/SpecBib.lean:121`; #352 `wiki/references.json:4431`, `tools/SpecBib.lean:166` | No DOI in record; not checked in OpenAlex (online document or standard) |
| 476 | `fournetReflexiveCHAMJoincalculus1996` | Fournet, Cédric; Gonthier, Georges; « The Reflexive CHAM and the Join-Calculus »; 1996; ACM Press, p. 372-385; DOI 10.1145/237721.237805 | main `wiki/references.json:3396`, `tools/SpecBib.lean:125`; #352 `wiki/references.json:4543`, `tools/SpecBib.lean:171` | DOI resolved exactly in OpenAlex (W2050942832), RECORD-ONLY. Record typed `article`; OpenAlex: POPL '96 conference paper. |
| 477 | `hasegawaGirardTranslationLogical2000` | Hasegawa, Masahito; « Girard Translation and Logical Predicates »; 2000-01; Journal of Functional Programming 10(1), p. 77-89; DOI 10.1017/S0956796899003615 | main `wiki/references.json:3954`, `tools/SpecBib.lean:146`; #352 `wiki/references.json:5254`, `tools/SpecBib.lean:198` | DOI resolved exactly in OpenAlex (W2171556610), RECORD-ONLY |
| 478 | `hickeyHistoryClojure2020` | Hickey, Rich; « A History of Clojure »; 2020-06-14; Proceedings of the ACM on Programming Languages 4, p. 1-46; DOI 10.1145/3386321 | main `wiki/references.json:4127`, `tools/SpecBib.lean:151`; #352 `wiki/references.json:5504`, `tools/SpecBib.lean:206` | DOI resolved exactly in OpenAlex (W3034719145), RECORD-ONLY |
| 479 | `hudakHistoryHaskellBeing2007` | Hudak, Paul; Hughes, John; Peyton Jones, Simon; Wadler, Philip; « A History of Haskell: Being Lazy with Class »; 2007-06-09; Proceedings of the Third ACM SIGPLAN Conference on History of Programming Languages; DOI 10.1145/1238844.1238856 | main `wiki/references.json:4280`, `tools/SpecBib.lean:157`; #352 `wiki/references.json:5786`, `tools/SpecBib.lean:217` | DOI resolved exactly in OpenAlex (W2112774031), RECORD-ONLY |
| 480 | `huiAPL19782020` | Hui, Roger K. W.; Kromberg, Morten J.; « APL since 1978 »; 2020-06-14; Proceedings of the ACM on Programming Languages 4, p. 1-108; DOI 10.1145/3386319 | main `wiki/references.json:4391`, `tools/SpecBib.lean:160`; #352 `wiki/references.json:5897`, `tools/SpecBib.lean:220` | DOI resolved exactly in OpenAlex (W3038547509), RECORD-ONLY |
| 481 | `jiaDerivativebasedParserGenerator2021` | Jia, Xiaodong; Kumar, Ashish; Tan, Gang; « A Derivative-Based Parser Generator for Visibly Pushdown Grammars »; 2021-10-20; Proceedings of the ACM on Programming Languages 5, p. 1-24; DOI 10.1145/3485528 | main `wiki/references.json:4535`, `tools/SpecBib.lean:166`; #352 `wiki/references.json:6151`, `tools/SpecBib.lean:230` | DOI resolved exactly in OpenAlex (W3206648851), RECORD-ONLY |
| 482 | `kellisonBeanLanguageBackward2025` | Kellison, Ariel E.; Zielinski, Laura; Bindel, David; Hsu, Justin; « Bean: A Language for Backward Error Analysis »; 2025-06-10; Proceedings of the ACM on Programming Languages 9(PLDI), p. 1838-1862; DOI 10.1145/3729324 | main `wiki/references.json:4788`, `tools/SpecBib.lean:173`; #352 `wiki/references.json:6430`, `tools/SpecBib.lean:238` | DOI resolved exactly in OpenAlex (W4411267087), RECORD-ONLY |
| 483 | `knothLiquidResourceTypes2020` | Knoth, Tristan; Wang, Di; Reynolds, Adam; Hoffmann, Jan; Polikarpova, Nadia; « Liquid Resource Types »; 2020-08-02; Proceedings of the ACM on Programming Languages 4(ICFP), p. 1-29; DOI 10.1145/3408988 | main `wiki/references.json:4919`, `tools/SpecBib.lean:177`; #352 `wiki/references.json:6607`, `tools/SpecBib.lean:244` | DOI resolved exactly in OpenAlex (W3038090598), RECORD-ONLY |
| 484 | `leissaMimIRExtensibleTypeSafe2025` | Leißa, Roland; Ullrich, Marcel; Meyer, Joachim; Hack, Sebastian; « MimIR: An Extensible and Type-Safe Intermediate Representation for the DSL Age »; 2024-11-11; Proc. ACM Program. Lang. 9, p. 95-125; DOI 10.1145/3704840 | main `wiki/references.json:5208`, `tools/SpecBib.lean:186`; #352 `wiki/references.json:7068`, `tools/SpecBib.lean:261` | DOI resolved exactly in OpenAlex (W4404403133), RECORD-ONLY. Key says 2025; record date 2024-11-11 (PACMPL 9, POPL 2025 issue). |
| 485 | `lopesDejaVuMapCode2017` | Lopes, Cristina V.; Maj, Petr; Martins, Pedro; Saini, Vaibhav; Yang, Di; Zitny, Jakub; Sajnani, Hitesh; Vitek, Jan; « DéjàVu: A Map of Code Duplicates on GitHub »; 2017-10-12; Proceedings of the ACM on Programming Languages 1, p. 1-28; DOI 10.1145/3133908 | main `wiki/references.json:5563`, `tools/SpecBib.lean:198`; #352 `wiki/references.json:7504`, `tools/SpecBib.lean:280` | DOI resolved exactly in OpenAlex (W2762844179), RECORD-ONLY |
| 486 | `lorenzenOxidizingOCamlModal2024` | Lorenzen, Anton; White, Leo; Dolan, Stephen; Eisenberg, Richard A.; Lindley, Sam; « Oxidizing OCaml with Modal Memory Management »; 2024-08-15; Proceedings of the ACM on Programming Languages 8(ICFP), p. 485-514; DOI 10.1145/3674642 | main `wiki/references.json:5656`, `tools/SpecBib.lean:200`; #352 `wiki/references.json:7597`, `tools/SpecBib.lean:282` | DOI resolved exactly in OpenAlex (W4401596829), RECORD-ONLY |
| 487 | `macqueenHistoryStandardML2020` | MacQueen, David; Harper, Robert; Reppy, John; « The History of Standard ML »; 2020-06-14; Proceedings of the ACM on Programming Languages 4, p. 1-100; DOI 10.1145/3386336 | main `wiki/references.json:5726`, `tools/SpecBib.lean:202`; #352 `wiki/references.json:7668`, `tools/SpecBib.lean:284` | DOI resolved exactly in OpenAlex (W3038650562), RECORD-ONLY |
| 488 | `moonGradedModalDependent2021` | Moon, Benjamin; Eades Iii, Harley; Orchard, Dominic; « Graded Modal Dependent Type Theory »; 2021; Programming Languages and Systems 12648, p. 462-490; DOI 10.1007/978-3-030-72019-3_17 | main `wiki/references.json:6071`, `tools/SpecBib.lean:212`; #352 `wiki/references.json:8312`, `tools/SpecBib.lean:307` | DOI resolved exactly in OpenAlex (W3110513392), RECORD-ONLY. Record typed `article`; OpenAlex: ESOP 2021, LNCS 12648. |
| 489 | `oconnorCogentUniquenessTypes2021` | O’Connor, Liam; Chen, Zilin; Rizkallah, Christine; Jackson, Vincent; Amani, Sidney; Klein, Gerwin; Murray, Toby; Sewell, Thomas; Keller, Gabriele; « Cogent: Uniqueness Types and Certifying Compilation »; 2021; Journal of Functional Programming 31, p. e25; DOI 10.1017/S095679682100023X | main `wiki/references.json:6208`, `tools/SpecBib.lean:216`; #352 `wiki/references.json:8572`, `tools/SpecBib.lean:316` | DOI resolved exactly in OpenAlex (W3210291382), RECORD-ONLY |
| 490 | `orchardQuantitativeProgramReasoning2019` | Orchard, Dominic; Liepelt, Vilem-Benjamin; Eades Iii, Harley; « Quantitative Program Reasoning with Graded Modal Types »; 2019-07-26; Proceedings of the ACM on Programming Languages 3(ICFP), p. 1-30; DOI 10.1145/3341714 | main `wiki/references.json:6461`, `tools/SpecBib.lean:223`; #352 `wiki/references.json:8825`, `tools/SpecBib.lean:323` | DOI resolved exactly in OpenAlex (W2964755768), RECORD-ONLY |
| 491 | `phipps-costinContinuingWebAssemblyEffect2023` | Phipps-Costin, Luna; Rossberg, Andreas; Guha, Arjun; Leijen, Daan; Hillerström, Daniel; Sivaramakrishnan, Kc; Pretnar, Matija; Lindley, Sam; « Continuing WebAssembly with Effect Handlers »; 2023-10-16; Proceedings of the ACM on Programming Languages 7, p. 460-485; DOI 10.1145/3622814 | main `wiki/references.json:6547`, `tools/SpecBib.lean:226`; #352 `wiki/references.json:9086`, `tools/SpecBib.lean:334` | DOI resolved exactly in OpenAlex (W4387667212), RECORD-ONLY |
| 492 | `rasmussenSkillsRulesKnowledge1983` | Rasmussen, Jens; « Skills, Rules, and Knowledge; Signals, Signs, and Symbols, and Other Distinctions in Human Performance Models »; 1983-05-01; IEEE Transactions on Systems, Man, and Cybernetics SMC-13(3), p. 257-266; DOI 10.1109/TSMC.1983.6313160 | main `wiki/references.json:6867`, `tools/SpecBib.lean:236`; #352 `wiki/references.json:9562`, `tools/SpecBib.lean:349` | DOI resolved exactly in OpenAlex (W1983186110), RECORD-ONLY |
| 493 | `reinkingPerceusGarbageFree2021` | Reinking, Alex; Xie, Ningning; De Moura, Leonardo; Leijen, Daan; « Perceus: Garbage Free Reference Counting with Reuse »; 2021-06-19; Proceedings of the 42nd ACM SIGPLAN International Conference on Programming Language Design and Implementation, p. 96-111; DOI 10.1145/3453483.3454032 | main `wiki/references.json:6931`, `tools/SpecBib.lean:238`; #352 `wiki/references.json:9626`, `tools/SpecBib.lean:351` | DOI resolved exactly in OpenAlex (W3112414036), RECORD-ONLY |
| 494 | `reynoldsGEDANKENSimpleTypeless1970` | Reynolds, John C.; « GEDANKEN - a Simple Typeless Language Based on the Principle of Completeness and the Reference Concept »; 1970-05; Communications of the ACM 13(5), p. 308-319; DOI 10.1145/362349.362364 | main `wiki/references.json:6970`, `tools/SpecBib.lean:239`; #352 `wiki/references.json:9665`, `tools/SpecBib.lean:352` | DOI resolved exactly in OpenAlex (W2109798037), RECORD-ONLY |
| 495 | `sarkarEDUCATIONALPEARLNanopass2005` | Sarkar, Dipanwita; Waddell, Oscar; Dybvig, R. Kent; « EDUCATIONAL PEARL: A Nanopass Framework for Compiler Education »; 2005-06-08; Journal of Functional Programming 15(5), p. 653; DOI 10.1017/S0956796805005605 | main `wiki/references.json:7242`, `tools/SpecBib.lean:247`; #352 `wiki/references.json:9989`, `tools/SpecBib.lean:362` | DOI resolved exactly in OpenAlex (W1981104503), RECORD-ONLY |
| 496 | `stefikEmpiricalInvestigationProgramming2013` | Stefik, Andreas; Siebert, Susanna; « An Empirical Investigation into Programming Language Syntax »; 2013-11; ACM Transactions on Computing Education 13(4), p. 1-40; DOI 10.1145/2534973 | main `wiki/references.json:7513`, `tools/SpecBib.lean:255`; #352 `wiki/references.json:10328`, `tools/SpecBib.lean:373` | DOI resolved exactly in OpenAlex (W2157148654), RECORD-ONLY. OpenAlex lists the second author as Susanna Kiwala; the record has Siebert. |
| 497 | `stroustrupThrivingCrowdedChanging2020` | Stroustrup, Bjarne; « Thriving in a Crowded and Changing World: C++ 2006–2020 »; 2020-06-14; Proceedings of the ACM on Programming Languages 4, p. 1-168; DOI 10.1145/3386320 | main `wiki/references.json:7541`, `tools/SpecBib.lean:256`; #352 `wiki/references.json:10356`, `tools/SpecBib.lean:374` | DOI resolved exactly in OpenAlex (W3034382028), RECORD-ONLY |
| 498 | `symeEarlyHistory2020` | Syme, Don; « The Early History of F\# »; 2020-06-14; Proceedings of the ACM on Programming Languages 4, p. 1-58; DOI 10.1145/3386325 | main `wiki/references.json:7563`, `tools/SpecBib.lean:257`; #352 `wiki/references.json:10378`, `tools/SpecBib.lean:375` | DOI resolved exactly in OpenAlex (W3035158397), RECORD-ONLY |
| 499 | `torczonEffectsCoeffectsCallbypushvalue2024` | Torczon, Cassia; Suárez Acevedo, Emmanuel; Agrawal, Shubh; Velez-Ginorio, Joey; Weirich, Stephanie; « Effects and Coeffects in Call-by-Push-Value »; 2024-10-08; Proceedings of the ACM on Programming Languages 8(OOPSLA2), p. 1108-1134; DOI 10.1145/3689750 | main `wiki/references.json:7701`, `tools/SpecBib.lean:262`; #352 `wiki/references.json:10602`, `tools/SpecBib.lean:383` | DOI resolved exactly in OpenAlex (W4403223291), RECORD-ONLY |
| 500 | `wangCompCertELFVerifiedSeparate2020` | Wang, Yuting; Xu, Xiangzhe; Wilke, Pierre; Shao, Zhong; « CompCertELF: Verified Separate Compilation of C Programs into ELF Object Files »; 2020-11-13; Proceedings of the ACM on Programming Languages 4, p. 1-28; DOI 10.1145/3428265 | main `wiki/references.json:7907`, `tools/SpecBib.lean:269`; #352 `wiki/references.json:10935`, `tools/SpecBib.lean:396` | DOI resolved exactly in OpenAlex (W3109493439), RECORD-ONLY |
| 501 | `wattWasmRefisabelleVerifiedMonadic2023` | Watt, Conrad; Trela, Maja; Lammich, Peter; Märkl, Florian; « WasmRef-isabelle: A Verified Monadic Interpreter and Industrial Fuzzing Oracle for WebAssembly »; 2023-06-06; Proceedings of the ACM on Programming Languages 7, p. 100-123; DOI 10.1145/3591224 | main `wiki/references.json:7944`, `tools/SpecBib.lean:270`; #352 `wiki/references.json:10972`, `tools/SpecBib.lean:397` | DOI resolved exactly in OpenAlex (W4379512473), RECORD-ONLY |
| 502 | `zhaoEvaluatingDatalogSemirings2024` | Zhao, Hangdong; Deep, Shaleen; Koutris, Paraschos; Roy, Sudeepa; Tannen, Val; « Evaluating Datalog over Semirings: A Grounding-Based Approach »; 2024-05-10; Proceedings of the ACM on Management of Data 2(2), p. 1-26; DOI 10.1145/3651591 | main `wiki/references.json:8130`, `tools/SpecBib.lean:276`; #352 `wiki/references.json:11251`, `tools/SpecBib.lean:410` | DOI resolved exactly in OpenAlex (W4396892635), RECORD-ONLY |
| 503 | `bourMerlinLanguageServer` | Bour, Frédéric; Refis, Thomas; Scherer, Gabriel; « Merlin: A Language Server for OCaml (Experience Report) »; 2018-07-30; Proceedings of the ACM on Programming Languages 2, p. 1-15; DOI 10.1145/3236798 | main `wiki/references.json:1762`, `tools/SpecBib.lean:72`; #352 `wiki/references.json:2183`, `tools/SpecBib.lean:86` | DOI resolved exactly in OpenAlex (W3104645646), RECORD-ONLY |
| 504 | `CAPNPROTO-SPEC` | no author; « Cap'n Proto: Encoding Spec »; n.d.; https://capnproto.org/encoding.html | main `wiki/references.json:123`, `tools/SpecBib.lean:17`; #352 `wiki/references.json:123`, `tools/SpecBib.lean:16` | No DOI in record; not checked in OpenAlex (online document or standard) |
| 505 | `CASTELLAN-PI` | Castellan, S.; Stefanesco, L.; Yoshida, N.; « Game Semantics: Easy as Pi — Introducing Programming Game Semantics »; n.d.; Imperial College London et IRIF; no identifier | main `wiki/references.json:131`, `tools/SpecBib.lean:18`; #352 `wiki/references.json:131`, `tools/SpecBib.lean:17` | No DOI in record. Record has no year or venue. IDENTIFIED: arXiv preprint 2011.05248, 2020, DOI 10.48550/arxiv.2011.05248 (OpenAlex W3106075330). |
| 506 | `chassaingDecider` | Chassaing, J.; « Functional Event Sourcing Decider »; 2021-12-17; https://thinkbeforecoding.com/post/2021/12/17/functional-event-sourcing-decider | main `wiki/references.json:2185`, `tools/SpecBib.lean:86`; #352 `wiki/references.json:2771`, `tools/SpecBib.lean:106` | No DOI in record; not checked in OpenAlex (online document or standard) |
| 507 | `clingerHygienicMacroTechnology` | Clinger, William D; Wand, Mitchell; « Hygienic Macro Technology »; 2020-06-14; Proceedings of the ACM on Programming Languages 4, p. 1-110; DOI 10.1145/3386330 | main `wiki/references.json:2395`, `tools/SpecBib.lean:93`; #352 `wiki/references.json:3137`, `tools/SpecBib.lean:118` | DOI resolved exactly in OpenAlex (W3034514283), RECORD-ONLY |
| 508 | `EFFCOST` | Azevedo de Amorim, P. H.; « The Compositional Essence of Effectful Cost Analyses: Categorical Foundations and Fibered Logical Relations »; n.d.; Univ. of Bath; no identifier | main `wiki/references.json:238`, `tools/SpecBib.lean:23`; #352 `wiki/references.json:238`, `tools/SpecBib.lean:22` | No DOI in record. Record has no year, venue or DOI. NOT FOUND in OpenAlex by title. |
| 509 | `fordPackratParsingSimple` | Ford, Bryan; « Packrat Parsing: Simple, Powerful, Lazy, Linear Time »; n.d.; no identifier | main `wiki/references.json:3367`, `tools/SpecBib.lean:123`; #352 `wiki/references.json:4476`, `tools/SpecBib.lean:168` | No DOI in record. Record has no year, venue or DOI. IDENTIFIED: Ford, « Packrat parsing: simple, powerful, lazy, linear time, functional pearl », ICFP 2002, DOI 10.1145/581478.581483 (OpenAlex W1971135355). |
| 510 | `fordParsingExpressionGrammars` | Ford, Bryan; « Parsing Expression Grammars: A Recognition-Based Syntactic Foundation »; n.d.; DOI 10.1145/964001.964011 | main `wiki/references.json:3381`, `tools/SpecBib.lean:124`; #352 `wiki/references.json:4490`, `tools/SpecBib.lean:169` | DOI resolved exactly in OpenAlex (W2018045485), RECORD-ONLY. Record has DOI but no year or venue; OpenAlex gives POPL 2004. |
| 511 | `fstarUnderstandingZ3` | no author; « Proof-Oriented Programming in F*: Understanding how F* uses Z3 »; n.d.; https://fstar-lang.org/tutorial/book/under_the_hood/uth_smt.html | main `wiki/references.json:3423`, `tools/SpecBib.lean:126`; #352 `wiki/references.json:4570`, `tools/SpecBib.lean:172` | No DOI in record; not checked in OpenAlex (online document or standard) |
| 512 | `gerbilSchemeReference` | no author; « Gerbil Scheme »; n.d.; https://cons.io/reference/ | main `wiki/references.json:3619`, `tools/SpecBib.lean:132`; #352 `wiki/references.json:4766`, `tools/SpecBib.lean:178` | No DOI in record; not checked in OpenAlex (online document or standard) |
| 513 | `groupWebAssemblyCodeMetadata` | ed. Iozzelli, Yuri; « WebAssembly Code Metadata Specification »; 2026-09-01; W3C; no identifier | main `wiki/references.json:3845`, `tools/SpecBib.lean:141`; #352 `wiki/references.json:5123`, `tools/SpecBib.lean:192` | No DOI in record; not checked in OpenAlex (online document or standard) |
| 514 | `groupWebAssemblySpecAddendum` | ed. Rossberg, Andreas; « WebAssembly Spec Addendum: Legacy Exception Handling »; 2026-09-01; W3C; no identifier | main `wiki/references.json:3861`, `tools/SpecBib.lean:142`; #352 `wiki/references.json:5139`, `tools/SpecBib.lean:193` | No DOI in record; not checked in OpenAlex (online document or standard) |
| 515 | `groupWebAssemblySpecification` | ed. Rossberg, Andreas; « WebAssembly Specification »; 2026-09-01; W3C, version 3.0; no identifier | main `wiki/references.json:3877`, `tools/SpecBib.lean:143`; #352 `wiki/references.json:5155`, `tools/SpecBib.lean:194` | No DOI in record; not checked in OpenAlex (online document or standard) |
| 516 | `kylhekuTxrReferenceManual` | Kylheku, Kaz; « TXR Reference Manual »; n.d.; http://www.nongnu.org/txr/txr-manpage.html | main `wiki/references.json:5103`, `tools/SpecBib.lean:182`; #352 `wiki/references.json:6811`, `tools/SpecBib.lean:250` | No DOI in record; not checked in OpenAlex (online document or standard) |
| 517 | `lispFlavoredErlang` | no author; « Lisp Flavored Erlang »; n.d.; https://docs.lfe.io/v0.9/index.html | main `wiki/references.json:5490`, `tools/SpecBib.lean:194`; #352 `wiki/references.json:7413`, `tools/SpecBib.lean:275` | No DOI in record; not checked in OpenAlex (online document or standard) |
| 518 | `lochbaumBQNChoose` | Lochbaum, M.; « BQN: Choose »; n.d.; https://mlochbaum.github.io/BQN/doc/choose.html | main `wiki/references.json:5531`, `tools/SpecBib.lean:196`; #352 `wiki/references.json:7472`, `tools/SpecBib.lean:278` | No DOI in record; not checked in OpenAlex (online document or standard) |
| 519 | `lockwoodFIXAPL` | Lockwood, J.; « FIXAPL: APL Reimagined from the Ground up with Fixed-Arity Functions »; n.d.; https://github.com/Jacob-Lockwood/fixapl | main `wiki/references.json:5547`, `tools/SpecBib.lean:197`; #352 `wiki/references.json:7488`, `tools/SpecBib.lean:279` | No DOI in record; not checked in OpenAlex (online document or standard) |
| 520 | `nowackiTrackingBorrowsRegular` | Nowacki, Todd; Blackshear, Sam; Mitchell, John; Qadeer, Shaz; Sergey, Ilya; « Tracking Borrows with Regular Expressions »; n.d.; 10, p. 1-27; no identifier | main `wiki/references.json:6172`, `tools/SpecBib.lean:215`; #352 `wiki/references.json:8536`, `tools/SpecBib.lean:315` | No DOI in record. Record has no venue, year or DOI, pages « 1--27 ». IDENTIFIED: PACMPL 10 (OOPSLA2), 2026-10-01, p. 2077-2103, DOI 10.1145/3839521 (OpenAlex W7215085940); the page range differs from the record. |
| 521 | `PCPR18AdjointLogic` | Pruiksma, Klaas; Chargin, William; Pfenning, Frank; Reed, Jason; « Adjoint Logic »; n.d.; https://ncatlab.org/nlab/files/PCPR18-AdjointLogic.pdf | main `wiki/references.json:322`, `tools/SpecBib.lean:27`; #352 `wiki/references.json:322`, `tools/SpecBib.lean:26` | No DOI in record. Record has no year; URL only (nLab PDF). NOT FOUND in OpenAlex by title. |
| 522 | `SpecificationsApacheArrow` | no author; « Specifications — Apache Arrow V25.0.1 »; n.d.; https://arrow.apache.org/docs/format/index.html#format | main `wiki/references.json:491`, `tools/SpecBib.lean:33`; #352 `wiki/references.json:491`, `tools/SpecBib.lean:32` | No DOI in record; not checked in OpenAlex (online document or standard) |
| 523 | `SPIRV` | Kessenich, John; Ouriel, Boaz; « SPIR-V Specification »; 2018-01-16; Khronos Group, version 1.12; no identifier | main `wiki/references.json:469`, `tools/SpecBib.lean:32`; #352 `wiki/references.json:469`, `tools/SpecBib.lean:31` | No DOI in record. « Version 1.12 » dated 2018-01-16 NOT VERIFIED against the Khronos registry (fetch refused). |
| 524 | `VIRTIO` | OASIS; « Virtual I/O Device (VIRTIO) Specification »; 2023-10-06; OASIS Open, version virtio-v1.3-csd01; no identifier | main `wiki/references.json:578`, `tools/SpecBib.lean:37`; #352 `wiki/references.json:578`, `tools/SpecBib.lean:36` | No DOI in record; not checked in OpenAlex (online document or standard) |

---

## Item 3 — A-T5 and A-T8: families by type of language

### What the author answered (observed)

- A-T2, « A comparator outside the Lisp and ML frame? »: « All of them. ». Ada, Chapel, Nim, Red, Rust and Zig
  therefore join as comparators (the arbitration questionnaire).
- A-T5, comparators absent from the data: « code them under the citation rule », with the note « J'aimerais frame
  les benchmark en faisant "lisp languages", "array languages" etc. ».
- A-T8, weight of the genealogy's comparators: « Benchmark shall be progressivelly extended to further languages
  ordered by type of languages (ie like how wikipedia sort programming language by type) ».
- The resynthesis already replaces a single family per entity with facets (« aucune entité forcée dans une
  famille unique », `benchmark-preparation-resynthesis-2026-12-27.md:229`). Its table of « grandes filiations »
  has five rows, List processing, Array processing, Simula, Text processing and Autres descendances (line 215).
  It also says an actor or parallel lineage is a trait of the implementation, not a filiation (line 223).

### The page (observed)

- English Wikipedia, « List of programming languages by type », page id 144144, revision **1393671698** of
  **2026-12-28T10:05:39Z**, licence CC BY-SA 4.0. I read the whole wikitext through the REST endpoint
  `/w/rest.php/v1/page/List_of_programming_languages_by_type` and through `action=raw`, and the two texts are
  identical. VERIFIED.
- The page carries a cleanup banner: « {{Cleanup|date=April 2026|reason=Descriptions of languages are not needed
  in this list…}} ». Its lead says: « As a language can have multiple attributes, the same language can appear in
  multiple groupings. »
- It has **55 top-level categories and 19 subsections**. They appear in alphabetical order, except that « Shading
  languages » comes after « Synchronous languages ». Three categories hold no list, only a pointer or prose:
  Assembly languages, Application macro languages and Query languages.
- How I counted. A member is the first link of a list item, or the first cell of a table row. I ignored the
  descriptions and the « Influenced by » columns. Sub-items count in their section: Tea is a sub-item of Tcl, and
  LFE a sub-item of Erlang. I dropped the qualifiers. For example, C is listed as garbage-collected « through
  unofficial garbage collectors such as Boehm ». C++ is listed with garbage collection « supported in the standard
  library from C++11 until C++23 ». The counts are therefore counts of page entries, not of verified memberships.
- The « Concurrent languages » section points to a main list, « List of concurrent and parallel programming
  languages » (revision 1344242964 of 2026-03-19T06:06:27Z, CC BY-SA 4.0; wikitext read, VERIFIED). That list
  splits concurrent languages by « defining paradigm », and notes that its categories « are not necessarily
  orthogonal ». Its sections are: Coordination languages, Dataflow programming, Distributed computing,
  Event-driven and hardware description, Functional programming, Logic programming, Monitor-based,
  Multi-threaded, Object-oriented programming, Partitioned global address space (PGAS), and Message passing with
  two subsections, Actor model and CSP-based. It ends with APIs/frameworks.

The categories, in the page's order, with the number of entries counted as above:

1. Agent-oriented programming languages (4)
2. Array languages (27)
3. Aspect-oriented programming languages (5)
4. Assembly languages (no list: a main-article link or prose only)
5. Authoring languages (4)
6. Command-line interface languages (23)
7. Compiled languages (88)
8. Concatenative programming languages (6)
9. Concurrent languages (49)
10. Constraint programming languages (7)
11. Contract languages (18)
12. Curly bracket languages (64)
13. Dataflow languages (18)
14. Data-oriented languages (13)
15. Decision table languages (1)
16. Declarative languages (28)
17. Embeddable languages
   - In source code
      - Server side (3)
      - Client side (3)
   - In object code (12)
18. Educational programming languages (19)
19. Esoteric languages (11)
20. Extension languages (22)
21. Fourth-generation languages (23)
22. Functional languages
   - Pure (22)
   - Impure (71)
23. Hardware description languages
   - HDLs for analog circuit design (2)
   - HDLs for digital circuit design (15)
24. Imperative languages (59)
25. Interactive mode languages (56)
26. Interpreted languages (49)
27. Iterative languages (19)
28. Languages by memory management type
   - Garbage collected languages (49)
   - Languages with manual memory management (15)
   - Languages with optional manual memory management (12)
   - Languages with deterministic memory management (11)
   - Languages with automatic reference counting (ARC) (6)
29. List-based languages – LISPs (17)
30. Little languages (4)
31. Logic-based languages (13)
32. Machine languages (58)
33. Macro languages
   - Textual substitution macro languages (4)
   - Application macro languages (no list: a main-article link or prose only)
34. Metaprogramming languages (32)
35. Modular languages (51)
36. Multiparadigm languages (64)
37. Numerical analysis (29)
38. Non-English-based languages (5)
39. Object-oriented class-based languages
   - Multiple dispatch (5)
   - Single dispatch (73)
40. Object-oriented prototype-based languages (20)
41. Off-side rule languages (15)
42. Procedural languages (81)
43. Query languages (no list: a main-article link or prose only)
44. Reflective languages (66)
45. Rule-based languages (12)
46. Scripting languages (63)
47. Stack-based languages (10)
48. Synchronous languages (6)
49. Shading languages
   - Real-time rendering (7)
   - Offline rendering (3)
50. Syntax-handling languages (16)
51. System languages (20)
52. Transformation languages (6)
53. Visual languages (23)
54. Wirth languages (11)
55. XML-based languages (9)

### Where the study's languages fall (observed)

The tables list, for each language, the categories whose member list names it at revision 1393671698.
« Functional: Impure » is the « Impure » subsection of « Functional languages ». « Memory: » marks the
subsections of « Languages by memory management type ». « OO class-based: » marks those of
« Object-oriented class-based languages ».


**Ensemble candidates (protocol §5)**

| Language | Categories on the page (revision 1393671698) |
|---|---|
| Racket | Contract languages; Educational programming languages; Functional: Impure; Memory: Garbage collected languages; List-based languages – LISPs; Multiparadigm languages |
| LFE | Compiled languages; Concurrent languages; Functional: Impure; Interactive mode languages; Memory: Garbage collected languages; Metaprogramming languages; Modular languages; Reflective languages |
| Common Lisp | Compiled languages; Functional: Impure; Interactive mode languages; Memory: Garbage collected languages; List-based languages – LISPs; Modular languages; Multiparadigm languages; OO class-based: Multiple dispatch; Reflective languages |
| SBCL | (none: not listed under any category) |
| Clojure | Agent-oriented programming languages; Compiled languages; Concurrent languages; Contract languages; Functional: Impure; Interactive mode languages; Memory: Garbage collected languages; List-based languages – LISPs; Modular languages; Reflective languages |
| OCaml | Compiled languages; Concurrent languages; Functional: Impure; Imperative languages; Interactive mode languages; Interpreted languages; Memory: Garbage collected languages; Metaprogramming languages; Modular languages; Multiparadigm languages; OO class-based: Single dispatch; Procedural languages |
| Haskell | Compiled languages; Concurrent languages; Functional: Pure; Interactive mode languages; Memory: Garbage collected languages; Metaprogramming languages; Modular languages; Off-side rule languages |

**Local candidates (protocol §5)**

| Language | Categories on the page (revision 1393671698) |
|---|---|
| Chez Scheme | (none: not listed under any category) |
| Gambit | Concurrent languages |
| CHICKEN | (none: not listed under any category) |
| Guile | Extension languages; Functional: Impure; Interactive mode languages; Memory: Garbage collected languages; List-based languages – LISPs |
| Janet | (none: not listed under any category) |
| TXR | (none: not listed under any category) |
| Carp | (none: not listed under any category) |
| Bone Lisp | (none: not listed under any category) |

**Set aside or bounded (protocol §5)**

| Language | Categories on the page (revision 1393671698) |
|---|---|
| Emacs Lisp | Compiled languages; Extension languages; Functional: Impure; Interpreted languages; Memory: Garbage collected languages; List-based languages – LISPs; Metaprogramming languages; Reflective languages; Scripting languages; Syntax-handling languages |
| Gerbil | (none: not listed under any category) |
| MultiLisp | Concurrent languages |
| Erlang | Compiled languages; Concurrent languages; Functional: Impure; Interactive mode languages; Memory: Garbage collected languages; Modular languages |
| Elixir | Compiled languages; Concurrent languages; Functional: Impure; Interactive mode languages; Memory: Garbage collected languages; Metaprogramming languages; Modular languages; Reflective languages |
| Granule | (none: not listed under any category) |

**Outside the frame, added by A-T2 « All of them. »**

| Language | Categories on the page (revision 1393671698) |
|---|---|
| Ada | Array languages; Aspect-oriented programming languages; Compiled languages; Concurrent languages; Contract languages; Imperative languages; Memory: Languages with optional manual memory management; Memory: Languages with deterministic memory management; Modular languages; Multiparadigm languages; OO class-based: Single dispatch; Procedural languages; System languages |
| Chapel | Array languages; Concurrent languages; Curly bracket languages |
| Nim | Compiled languages; Functional: Impure; Imperative languages; Interactive mode languages; Iterative languages; Memory: Languages with optional manual memory management; Memory: Languages with deterministic memory management; Memory: Languages with automatic reference counting (ARC); Metaprogramming languages; Off-side rule languages; Procedural languages; System languages |
| Red | Compiled languages; Functional: Impure; Interactive mode languages; Interpreted languages; Metaprogramming languages; Multiparadigm languages; Object-oriented prototype-based languages; Reflective languages; Scripting languages |
| Rust | Compiled languages; Concurrent languages; Curly bracket languages; Functional: Impure; Imperative languages; Memory: Languages with optional manual memory management; Memory: Languages with deterministic memory management; Metaprogramming languages; Modular languages; Multiparadigm languages; Procedural languages; Reflective languages; System languages |
| Zig | Compiled languages; Curly bracket languages; Memory: Languages with manual memory management; Memory: Languages with deterministic memory management; Metaprogramming languages; System languages |

**Candidates of other notes (card, register, structure)**

| Language | Categories on the page (revision 1393671698) |
|---|---|
| Pony | Compiled languages; Concurrent languages |
| Koka | (none: not listed under any category) |
| Standard ML | Compiled languages; Functional: Impure; Interpreted languages; Memory: Garbage collected languages |
| C | Compiled languages; Curly bracket languages; Imperative languages; Memory: Garbage collected languages; Memory: Languages with manual memory management; Memory: Languages with deterministic memory management; Modular languages; Procedural languages; Scripting languages; System languages |
| C++ | Compiled languages; Concurrent languages; Contract languages; Curly bracket languages; Functional: Impure; Imperative languages; Iterative languages; Memory: Garbage collected languages; Memory: Languages with manual memory management; Memory: Languages with deterministic memory management; Metaprogramming languages; Modular languages; Multiparadigm languages; OO class-based: Single dispatch; Procedural languages; Reflective languages; System languages |
| Go | Compiled languages; Concurrent languages; Curly bracket languages; Imperative languages; Memory: Garbage collected languages; Modular languages; Multiparadigm languages; Procedural languages |
| Scheme | Compiled languages; Educational programming languages; Functional: Impure; Interactive mode languages; Memory: Garbage collected languages; List-based languages – LISPs; Metaprogramming languages; Reflective languages; Syntax-handling languages |
| Lisp | Functional: Impure; Interpreted languages; Memory: Garbage collected languages; List-based languages – LISPs; Metaprogramming languages; Reflective languages; Syntax-handling languages |
| Rebol | Functional: Impure; Interactive mode languages; Interpreted languages; Multiparadigm languages; Object-oriented prototype-based languages; Reflective languages; Scripting languages |

**The thirteen A-G17 entries and their named neighbours**

| Entry | Categories on the page (revision 1393671698) |
|---|---|
| Claire | Constraint programming languages; Rule-based languages |
| Tea | Curly bracket languages; Functional: Impure; Interpreted languages; List-based languages – LISPs; Multiparadigm languages; OO class-based: Single dispatch; Procedural languages; Scripting languages |
| Cypher | Declarative languages; Reflective languages |
| GQL | (none: not listed under any category) |
| sed | Curly bracket languages; Little languages; Scripting languages |
| ed | (none: not listed under any category) |
| ECL (HPCC) | Declarative languages |
| Embeddable Common Lisp | (none: not listed under any category) |
| RTL | (none: not listed under any category) |
| Analytica | Array languages; Dataflow languages; Declarative languages; Numerical analysis; Visual languages |
| Janus | Logic-based languages |
| Red | Compiled languages; Functional: Impure; Interactive mode languages; Interpreted languages; Metaprogramming languages; Multiparadigm languages; Object-oriented prototype-based languages; Reflective languages; Scripting languages |
| Oz | Concurrent languages; Constraint programming languages; Dataflow languages; Declarative languages; Logic-based languages; Multiparadigm languages; OO class-based: Single dispatch |
| Verilisp | (none: not listed under any category) |
| Verilog | HDL: HDLs for digital circuit design |
| TRAC | List-based languages – LISPs |
| Alef | Concurrent languages; Curly bracket languages |
| Newsqueak | (none: not listed under any category) |
| Limbo | Concurrent languages; Curly bracket languages |

**Other declared inspirations checked**

| Entry | Categories on the page (revision 1393671698) |
|---|---|
| APL | Array languages; Functional: Impure; Interactive mode languages; Interpreted languages; Memory: Garbage collected languages; Multiparadigm languages; OO class-based: Single dispatch |
| J | Array languages; Functional: Impure; Interactive mode languages; Interpreted languages; Multiparadigm languages; Numerical analysis; OO class-based: Single dispatch |
| K | Array languages |
| BQN | (none: not listed under any category) |
| Uiua | (none: not listed under any category) |
| Fortran | Array languages; Compiled languages; Imperative languages; Memory: Languages with manual memory management; Memory: Languages with deterministic memory management; Modular languages; Numerical analysis; Procedural languages |
| Julia | Array languages; Compiled languages; Concurrent languages; Embeddable: In object code; Functional: Impure; Imperative languages; Interactive mode languages; Interpreted languages; Iterative languages; Memory: Garbage collected languages; Metaprogramming languages; Modular languages; Multiparadigm languages; Numerical analysis; OO class-based: Multiple dispatch; Procedural languages; Reflective languages; Scripting languages |
| SNOBOL | Reflective languages |
| Icon | Imperative languages; Iterative languages |
| Unicon | (none: not listed under any category) |
| Tcl | Curly bracket languages; Embeddable: In source code > Server side; Embeddable: In object code; Extension languages; Functional: Impure; Imperative languages; Interactive mode languages; Interpreted languages; List-based languages – LISPs; Multiparadigm languages; Reflective languages; Scripting languages |
| Perl | Curly bracket languages; Extension languages; Functional: Impure; Imperative languages; Interactive mode languages; Interpreted languages; Memory: Garbage collected languages; Memory: Languages with automatic reference counting (ARC); Metaprogramming languages; Modular languages; Multiparadigm languages; OO class-based: Single dispatch; Procedural languages; Reflective languages; Scripting languages |
| Raku | Array languages; Aspect-oriented programming languages; Concatenative programming languages; Concurrent languages; Constraint programming languages; Curly bracket languages; Functional: Impure; Imperative languages; Interactive mode languages; Interpreted languages; Iterative languages; Metaprogramming languages; Multiparadigm languages; OO class-based: Multiple dispatch; Procedural languages; Reflective languages; Scripting languages; Syntax-handling languages; Transformation languages |
| REXX | Command-line interface languages; Extension languages; Imperative languages; Interactive mode languages; Interpreted languages; Scripting languages |
| AWK | Curly bracket languages; Little languages; Rule-based languages; Scripting languages; Transformation languages |
| Prolog | Declarative languages; Interactive mode languages; Logic-based languages; Reflective languages; Rule-based languages; Syntax-handling languages |
| Datalog | Declarative languages; Logic-based languages |
| SQL | Data-oriented languages; Declarative languages; Extension languages; Fourth-generation languages; Little languages |
| SPARQL | Data-oriented languages; Declarative languages |
| Curry | Concurrent languages; Declarative languages; Functional: Pure; Logic-based languages; Multiparadigm languages; Off-side rule languages |
| Soufflé | Declarative languages; Logic-based languages |
| Simula | Compiled languages; OO class-based: Single dispatch |
| Smalltalk | Compiled languages; Interactive mode languages; Memory: Garbage collected languages; Metaprogramming languages; OO class-based: Single dispatch; Reflective languages; Scripting languages |
| Forth | Concatenative programming languages; Memory: Languages with manual memory management; Procedural languages; Stack-based languages |
| Factor | Compiled languages; Concatenative programming languages; Stack-based languages |
| Joy | Concatenative programming languages; Functional: Pure; List-based languages – LISPs; Stack-based languages |
| Logo | Educational programming languages; Functional: Impure; Memory: Garbage collected languages; List-based languages – LISPs; Reflective languages |
| Dylan | Compiled languages; Functional: Impure; Memory: Garbage collected languages; List-based languages – LISPs; Multiparadigm languages; OO class-based: Multiple dispatch; Reflective languages |
| Eiffel | Compiled languages; Concurrent languages; Contract languages; Interpreted languages; Iterative languages; Multiparadigm languages; OO class-based: Single dispatch; Procedural languages; Reflective languages |
| Idris | Functional: Pure |
| Agda | Functional: Pure |
| Lua | Embeddable: In object code; Extension languages; Imperative languages; Interactive mode languages; Interpreted languages; Iterative languages; Memory: Garbage collected languages; Metaprogramming languages; Multiparadigm languages; OO class-based: Single dispatch; Object-oriented prototype-based languages; Reflective languages; Scripting languages |
| Swift | Compiled languages; Curly bracket languages; Functional: Impure; Imperative languages; Interactive mode languages; Memory: Languages with automatic reference counting (ARC); Multiparadigm languages; System languages |
| Scala | Compiled languages; Concurrent languages; Contract languages; Curly bracket languages; Functional: Impure; Interactive mode languages; Multiparadigm languages; OO class-based: Single dispatch; Off-side rule languages |
| F# | Agent-oriented programming languages; Compiled languages; Functional: Impure; Interactive mode languages; Metaprogramming languages; Modular languages; Multiparadigm languages; Off-side rule languages |
| Ballerina | Compiled languages; Concurrent languages; Curly bracket languages; Dataflow languages |
| jq | Concatenative programming languages; Embeddable: In object code; Functional: Pure; Interpreted languages; Iterative languages |
| Ruby | Embeddable: In object code; Extension languages; Functional: Impure; Imperative languages; Interactive mode languages; Interpreted languages; Memory: Garbage collected languages; Metaprogramming languages; Modular languages; Multiparadigm languages; OO class-based: Single dispatch; Reflective languages; Scripting languages |
| Oberon | Imperative languages; Memory: Languages with manual memory management; Modular languages; Numerical analysis; Procedural languages; Wirth languages |
| WebAssembly | (none: not listed under any category) |

Facts drawn from these tables and from the page:

- **Listed nowhere.** Ten comparators or candidates of the study appear in no category: SBCL, Chez Scheme,
  CHICKEN, Gerbil, Janet, TXR, Carp, Bone Lisp, Granule and Koka. Several declared inspirations are also absent:
  GQL, `ed`, Embeddable Common Lisp, GCC RTL, Verilisp, Newsqueak, BQN, Uiua, Unicon and WebAssembly. A search
  of the wikitext also finds no link for Kap or FIXAPL. Newsqueak, however, is on the concurrent list, under
  CSP-based.
- **The LISPs list.** « List-based languages – LISPs » has 17 entries. Lisp heads ten sub-items: Arc, Clojure,
  Common Lisp, Dylan, Emacs Lisp, Guile, Racket, Scheme, Logo and Hy. The other top-level entries are Joy, R,
  Source, Tcl (with the sub-item Tea) and TRAC. LFE is not in the list; it appears only as a sub-item of Erlang
  in other categories. Gambit is not in the list either; it appears under Concurrent languages, « using the
  Termite library ».
- **Lisp and memory.** Every LISPs entry except Hy, Joy, R, Tcl, Tea and TRAC is also in « Garbage collected
  languages ». None is in the manual, optional-manual, deterministic or ARC lists.
- **Lisp and concurrency.** Only Clojure is both a LISPs entry and a Concurrent languages entry. On the
  concurrent list, the functional section holds Clojure, Elixir, Erlang, Gleam, Haskell and MultiLisp, among
  others.
- **Memory management type.** The subsections have 49 entries (garbage collected), 15 (manual), 12 (optional
  manual), 11 (deterministic) and 6 (ARC). No category is called « memory safe », and none separates safety from
  the way memory is reclaimed.
- **Intersections.**
  - System ∩ Deterministic ∩ Concurrent: Ada, C++, D and Rust.
  - System ∩ Deterministic: those four, plus C, Nim and Zig.
  - Array ∩ Concurrent: Ada, Chapel, Julia, Raku, SequenceL and X10.
  - The PGAS section of the concurrent list holds Chapel, Coarray Fortran, Fortress, High Performance Fortran,
    Titanium, Unified Parallel C, X10 and ZPL.
- **The six outside comparators.**
  - Ada, Nim, Rust and Zig are each in System languages and in the deterministic memory list. Nim is also in
    ARC; Zig is in manual memory management; Ada, Nim and Rust are in optional manual memory management.
  - Chapel is only in Array, Concurrent and Curly bracket languages, and in PGAS on the concurrent list.
  - Red is in nine categories, none of them a memory or System category. Red/System is not listed. On the
    concurrent list, Red is under Actor model.
- **Axis 3 vocabulary.** The wikitext of the main page has no occurrence of « durable », « supervis… »,
  « resilien… », « isolat… » or « fault » (the only « fault » is inside « default »). The concurrent list's
  « Actor model » section names Axum, Dart, Elixir, Erlang, Pony, Janus (the concurrent-constraint one), Red,
  SALSA, Scala, Smalltalk, Akka.NET and LabVIEW. On the main page, Erlang's entry under Concurrent languages
  carries the qualifier « through asynchronous message passing with nothing shared ».
- **The study's filiations against the page.**
  - List processing matches « List-based languages – LISPs », except LFE.
  - Array processing matches « Array languages » for APL, J and K, but not for BQN, Uiua, Kap or FIXAPL.
  - Simula is only under Compiled languages and OO class-based: Single dispatch.
  - Text processing has no matching category. Its members are spread over several categories:
    - Scripting languages: Tcl, Perl, Raku, REXX, AWK and sed;
    - Little languages: AWK and sed;
    - List-based languages: Tcl, Tea and TRAC;
    - Rule-based languages: AWK;
    - Reflective languages: SNOBOL;
    - Imperative and Iterative languages: Icon.
    The descendant TTM is in Textual substitution macro languages.
  - The thirteen A-G17 entries are not concentrated in one category either. CLAIRE is in Constraint
    programming and Rule-based languages; Janus and Oz are in Logic-based languages; Analytica is in Array, Dataflow
    and Declarative languages, among others; Cypher and ECL are in Declarative languages; Alef is in Concurrent languages; TRAC and
    Tea are in the LISPs list.

### Interpretation

- The page is a set of overlapping labels, not a tree. Among the study's languages, the number of categories
  ranges from none to 19, for Raku. Ordering languages « by type » therefore means choosing which categories frame a benchmark. The
  page itself does not place any language in a single frame. This agrees with the study's faceted
  classification.
- The categories mix criteria of different kinds:
  - paradigm: functional, logic, object-oriented, concatenative, declarative;
  - data structure: array, list;
  - syntax: curly bracket, off-side rule, XML-based;
  - execution: compiled, interpreted, interactive;
  - purpose: system, scripting, shading, hardware description, query;
  - memory management;
  - lineage: Wirth languages.
  Only the memory-management category uses a dimension of one of K7PL's axes as its criterion.
- Wikipedia does not meet the data's citation rule. It can supply the name of a frame and a list of candidate
  languages. It cannot prove that a language belongs to a category or has a trait. The cleanup banner, the
  qualifiers dropped by my count and the absence of SBCL, Chez Scheme and similar implementations confirm that
  limit. Implementations such as SBCL, Chez Scheme, CHICKEN and Gerbil would take the frame of their language
  (Common Lisp or Scheme). That is a reading on my part, which the study would have to record as its own.
- The page changes over time. A frame taken from it is reproducible only if the revision is pinned: 1393671698
  for the main page and 1344242964 for the concurrent list.

### Proposal (for the author; nothing here is decided)

**What K7PL's three axes can and cannot pick out on the page.**

- **Axis 2, memory safety without garbage collection or reference counting.** « Languages by memory management
  type » is the only category whose criterion is a dimension of an axis. Its five subsections separate the
  regimes the axis names: garbage collection, reference counting (ARC), manual, optional manual and
  deterministic. They do not separate safe from unsafe, since C and Zig sit beside Rust and Ada. The category
  can therefore order the candidates, but each safety claim has to be coded from a source.
- **Axis 1, parallel low-level performance.** No single category covers it. The closest intersection is System
  languages ∩ Concurrent languages ∩ Array languages, refined by the PGAS section of the concurrent list.
- **Axis 3, resilience through durable execution and isolation.** No category covers it, and the page has no
  vocabulary for it. Concurrent languages (49 entries) mixes shared-memory threads with isolated processes. The
  concurrent list's « Actor model » section is the nearest label, but it holds no durability criterion. Axis 3
  therefore needs a facet defined by the study with its own sources, for example « isolation par processus » or
  « exécution durable ». It should be labelled as the study's facet, not presented as a Wikipedia type.

**Ordering A, axis-first.** I recommend this one for A-T8. Each phase names its frame with a category label at
revision 1393671698. Each language that enters a phase is coded under the citation rule, as A-T5 asks.

| Phase | Frame (Wikipedia label) | Candidates from the study and the page | Axis that discriminates first |
|---|---|---|---|
| 0 | List-based languages – LISPs, with Functional languages for ML | Racket, Common Lisp (SBCL), Clojure, Scheme (Chez, CHICKEN, Gambit, Guile), Emacs Lisp; LFE (a Lisp for the study, not for the page); OCaml, Haskell, Standard ML; Carp and Bone Lisp coded from their own sources | Axis 2. Every Lisp dialect the page lists, except Hy, is in the garbage-collected list, so K7PL's claim of no garbage collection is the first contrast. The Lisps without garbage collection are absent from the page. |
| 1 | Languages by memory management type: manual, optional manual, deterministic, ARC | Rust, Ada, Zig, Nim (from A-T2); C, C++, D, Swift as page neighbours | Axis 2. Rust and Ada are the strongest witnesses for safety without garbage collection. Nim and Swift (ARC) are contrasts for the « without reference counting » part. |
| 2 | System languages ∩ Concurrent languages, with Actor model and CSP-based from the concurrent list | Ada, C++, D, Rust; Erlang, Elixir, LFE, Pony, Gleam, Alef, Limbo, occam, Go | Axis 1, then axis 3, but only through the study's own isolation facet |
| 3 | Array languages, with PGAS | APL, J, K (BQN and Uiua from the study, not listed); Fortran, Julia, Chapel, X10, SequenceL | Axis 1 (data parallelism). This matches A-T5's « array languages » and the study's Array processing filiation. |
| 4 | Logic-based, Constraint programming, Rule-based and Dataflow languages | Prolog, Datalog, Soufflé, Curry, Janus, Oz (Mozart 1.4.0), CLAIRE, Analytica, Ballerina; Cypher and ECL under Declarative languages | Weak on all three axes, since most of these run on a garbage-collected runtime. Driven by the genealogy (deductive saturation, constraints), not by the axes. |
| 5 | Concatenative and Stack-based languages | Forth, Factor, Joy, PostScript, jq | Axis 2 for Forth (manual memory management); otherwise driven by the genealogy |
| 6 | Scripting languages, Little languages, Textual substitution macro languages | SNOBOL, Icon, Tcl, Tea, Perl 5, Raku, REXX, AWK, sed, TRAC (then TTM) | Weak. This is where the study's Text processing filiation lands, spread over several labels. |
| 7 | The rest: Object-oriented, HDL, Synchronous, Shading, and others | Simula, Smalltalk, Eiffel; Verilog (for Verilisp); Esterel, Lustre | Case by case |

**Ordering B, filiation-first.** This is the alternative. It follows the order in which the author named their
examples (« "lisp languages", "array languages" etc. »), mapped onto Wikipedia labels: LISPs, then Array
languages, then the labels of the Text processing filiation, then OO class-based for Simula, then the rest. It
keeps the benchmark close to the genealogy. Its cost is that axis 2 is tested again in every phase, and axis 1
only from phase 1 on.

**Answer to « which families the axes discriminate first ».** Under either ordering:

- Axis 2 discriminates first. It applies from phase 0, because on the page the Lisp frame is uniformly
  garbage-collected, and the memory-management category spells the regimes out.
- Axis 1 discriminates next, in the System, Concurrent, Array and PGAS frames.
- Axis 3 picks out no Wikipedia family. It can be benchmarked only through a facet the study defines.

### Remaining actions for A-T5 and A-T8

- HUMAN ACTION REQUIRED: choose ordering A or B, or another one, and the frame labels.
- HUMAN ACTION REQUIRED: accept or reject a study-defined facet for axis 3 alongside the Wikipedia labels.
- HUMAN ACTION REQUIRED: decide whether LFE is framed as a Lisp (the study's choice) although the page lists it
  under Erlang.
- PREPARED, not done: pin revisions 1393671698 and 1344242964 in the protocol. Record that the labels come from
  Wikipedia and that membership comes from coded sources. This note does not change the protocol.
- NOT VERIFIED: no category membership above was checked against a primary source.

---

## Sources

Statuses:

- **VERIFIED**: content read.
- **VERIFIED\***: read through the fetch tool's extract.
- **VERIFIED (R-F1)**: read in [`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md), not by me.
- **RECORD-ONLY**: record checked, content not read.
- **NOT VERIFIED**: not reached or not checked.
- **NOT FOUND**: searched, no record.

| # | Source | Used for | Status |
|---|---|---|---|
| 1 | Caseau, Josset, Laburthe, « CLAIRE: Combining Sets, Search and Rules to Better Express Algorithms », TPLP 2(6), 2002, DOI 10.1017/S1471068401001363 (arXiv cs/0405091) | CLAIRE | VERIFIED |
| 2 | Laburthe, Caseau, *Introduction to the CLAIRE programming language*, LIENS-96-15, 1996, version 1.0 | CLAIRE | VERIFIED (title pages) |
| 3 | Caseau, Laburthe, same title, LIENS-98-12, 1998, version 2.3.0 | CLAIRE | VERIFIED (title pages) |
| 4 | CLAIRE 4 site and repository (`ycaseau/CLAIRE4`) | CLAIRE | RECORD-ONLY |
| 5 | CLAIRE 3.4 manual (2013); XL Claire | CLAIRE | NOT VERIFIED |
| 6 | Wikipedia, « Tea (programming language) » | Tea | RECORD-ONLY |
| 7 | PDM&FC white paper, 2000 | Tea | NOT VERIFIED |
| 8 | Jun et al., « Tea: A High-level Language and Runtime System for Automating Statistical Analysis », UIST 2019, DOI 10.1145/3332165.3347940 | Tea, homonym | RECORD-ONLY |
| 9 | Francis et al., « Cypher: An Evolving Query Language for Property Graphs », SIGMOD 2018, DOI 10.1145/3183713.3190657 | Cypher | VERIFIED (R-F1); record checked by me |
| 10 | ISO/IEC 39075:2024, GQL | Cypher | RECORD-ONLY (catalogue); text NOT VERIFIED |
| 11 | Deutsch et al., « Graph Pattern Matching in GQL and SQL/PGQ », SIGMOD 2022, DOI 10.1145/3514221.3526057 | Cypher | RECORD-ONLY |
| 12 | IEEE Std 1003.1-2024 / Open Group Base Specifications Issue 8, utility `sed` | sed | VERIFIED (page header) |
| 13 | GNU `sed` manual | sed | NOT VERIFIED |
| 14 | McMahon, « SED — A Non-interactive Text Editor » (1990 reprint, OpenAlex W182825072) | sed | RECORD-ONLY |
| 15 | Deutsch, Lampson, « An online editor », CACM 1967, DOI 10.1145/363848.363863 | sed (QED) | RECORD-ONLY |
| 16 | Middleton, Bayliss, Halliday, « ECL/HPCC: A Unified Approach to Big Data », *Handbook of Data Intensive Computing*, Springer, 2011, pp. 59-107, DOI 10.1007/978-1-4614-1415-5_3 | ECL | RECORD-ONLY |
| 17 | *ECL Language Reference*, HPCC Systems, 9.4.4-1 (2023) | ECL | VERIFIED (R-F1) |
| 18 | *ECL Language Reference* 10.6.12-1 (listing on the HPCC CDN) | ECL | RECORD-ONLY |
| 19 | Furht, Villanustre, *Big Data Technologies and Applications*, Springer, 2016, DOI 10.1007/978-3-319-44550-2 | ECL | RECORD-ONLY |
| 20 | Attardi, DOI 10.1145/224138.1379849; Schimpf, Shen, DOI 10.1017/S1471068411000469; Wegbreit, DOI 10.1109/afips.1971.127 | ECL, homonyms | RECORD-ONLY |
| 21 | Davidson, Fraser, TOPLAS 1980, DOI 10.1145/357094.357098; TOPLAS 1984, DOI 10.1145/1780.1783 | GCC RTL | RECORD-ONLY |
| 22 | GCC online documentation index (up to GCC 16.2) | GCC RTL | VERIFIED |
| 23 | Review of Barnes, *RTL/2 Design and Philosophy*, DOI 10.1002/spe.4380080115 | GCC RTL, homonym | RECORD-ONLY |
| 24 | Morgan, Henrion, *Uncertainty*, CUP, chapter 10 (copy published by Lumina, 1998 reprint) | Analytica | VERIFIED (first pages) |
| 25 | Same book, record DOI 10.1017/cbo9780511840609 | Analytica | RECORD-ONLY |
| 26 | Henrion, Morgan, « A Computer Aid for Risk and Other Policy Analysis », Risk Analysis 1985, DOI 10.1111/j.1539-6924.1985.tb00170.x | Analytica (Demos) | RECORD-ONLY |
| 27 | Clarke, Zhao, « Analytica — A theorem prover in Mathematica », CADE-11, 1992, DOI 10.1007/3-540-55602-8_220 | Analytica, homonym | RECORD-ONLY |
| 28 | Analytica's first release year | Analytica | NOT VERIFIED |
| 29 | Saraswat, Kahn, Levy, « Janus: A Step Towards Distributed Constraint Programming », NACLP 1990 (OpenAlex W1583167984; proceedings ISBN 0-262-54058-4) | Janus | RECORD-ONLY |
| 30 | Kahn, Saraswat, « Actors as a special case of concurrent constraint (logic) programming », 1990, DOI 10.1145/97945.97955 | Janus | VERIFIED (R-F1); record checked by me |
| 31 | Yokoyama, Glück, PEPM 2007, DOI 10.1145/1244381.1244404; Yokoyama, Axelsen, Glück, CF 2008, DOI 10.1145/1366230.1366239 | Janus, homonym | RECORD-ONLY |
| 32 | Lutz, Derby, reversible Janus, 1982 | Janus, homonym | NOT FOUND |
| 33 | Balbaert, *Learn Red – Fundamentals of Red*, Packt, 2018 (OpenAlex W2890788538) | Red | RECORD-ONLY |
| 34 | Rakocevic, *Red/System Language Specification*, revision 60 | Red | VERIFIED\* (header) |
| 35 | Intermetrics' RED in the DoD language competition | Red, homonym | RECORD-ONLY |
| 36 | Van Roy, Haridi, Schulte, Smolka, « A History of the Oz Multiparadigm Language », PACMPL 4 (HOPL), 2020, DOI 10.1145/3386333 | Oz | VERIFIED |
| 37 | Van Roy, Haridi, *Concepts, Techniques, and Models of Computer Programming*, MIT Press, 2004 (OpenAlex W1518369453) | Oz | RECORD-ONLY |
| 38 | Smolka, « The Oz Programming Model », 1995 (DOI ambiguity in OpenAlex) | Oz | RECORD-ONLY |
| 39 | Hacker News story 775354, 2009-08-20 | Verilisp | VERIFIED (API record) |
| 40 | Repository `ryos36/verilisp` | Verilisp | VERIFIED\* |
| 41 | Dobson, Verilisp documentation (`cl-vhdsl`) | Verilisp, homonym | VERIFIED\* |
| 42 | Original Verilisp page (2009) and its author | Verilisp | NOT VERIFIED |
| 43 | Mooers, Deutsch, « TRAC, a text handling language », 1965, DOI 10.1145/800197.806048; Mooers, CACM 1966, DOI 10.1145/365230.365270 | TRAC | RECORD-ONLY |
| 44 | TRAC T64/T84 history, PDP-1 implementation, trademark | TRAC | RECORD-ONLY |
| 45 | Winterbottom, « Alef Language Reference Manual », *Plan 9 Programmer's Manual* vol. 2 | Alef | VERIFIED (R-F1); edition NOT VERIFIED |
| 46 | Plan 9 second-edition preface; abandonment of Alef in the third edition | Alef | RECORD-ONLY |
| 47 | Pike, « The implementation of Newsqueak », SP&E 1990, DOI 10.1002/spe.4380200703; Dorward, Pike, Winterbottom, « Programming in Limbo », COMPCON 1997, DOI 10.1109/cmpcon.1997.584719 | Alef | RECORD-ONLY |
| 48 | [`declared-filiations-1-17-research-2026-12-31.md`](declared-filiations-1-17-research-2026-12-31.md) (same directory), sections 2, 3, 5, 8, 10, 16, summary table and remaining actions | Item 1, reuse | VERIFIED (read) |
| 49 | `wiki/references.json` at `main` `4e4a401e`, #352 `ee7cc707` and `915c6d6c`; `tools/SpecBib.lean` | Item 2 | VERIFIED (read) |
| 50 | OpenAlex resolution of the 45 DOIs of the 66 records | Item 2 | RECORD-ONLY |
| 51 | Ford, « Packrat parsing… », ICFP 2002, DOI 10.1145/581478.581483; Nowacki et al., PACMPL 10 (OOPSLA2), 2026, DOI 10.1145/3839521; arXiv 2011.05248 | Item 2, identified | RECORD-ONLY |
| 52 | `EFFCOST`, `PCPR18AdjointLogic` | Item 2 | NOT FOUND |
| 53 | SPIR-V specification, « Version 1.12 » | Item 2 | NOT VERIFIED |
| 54 | Wikipedia, « List of programming languages by type », revision 1393671698, 2026-12-28T10:05:39Z, CC BY-SA 4.0 | Item 3 | VERIFIED (full wikitext) |
| 55 | Wikipedia, « List of concurrent and parallel programming languages », revision 1344242964, 2026-03-19T06:06:27Z, CC BY-SA 4.0 | Item 3 | VERIFIED (full wikitext) |
| 56 | the arbitration questionnaire (answers to A-T2, A-T5, A-T8, A-T10, A-G17) | Items 1-3 | VERIFIED (read) |
| 57 | Study files: `genealogy-data/*.csv`, pilot, proposal and structure annexes, protocol §5, resynthesis, register | Items 1-3 | VERIFIED (read, lines cited) |

Wikipedia entries (rows 6, 54 and 55) are identity or labelling evidence only. Under the data's citation rule,
none of them is a reference for a column.
