<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Genealogy method questions A-G4 to A-G16

> **Provenance.** An AI assistant prepared this research on 31 December 2026, at the author's request
> (« Il y a plein de questions pour lesquelles je n'ai pas de réponse et que tu devrais rechercher
> directement »). Every recommendation is a proposal for the author to ratify; nothing here is decided.
> Local working paths were replaced by the branch and commit they denote. The *declared-only list* is the
> 33 languages of [`genealogy-data/language.csv`](genealogy-data/language.csv) whose evidence is
> « déclaration-seule », joined with their rows in `relation_k7pl.csv` and `language_origin.csv`, in
> code-point order of names; it was extracted for this research and is not committed. Helper scripts are
> not committed either; each computed figure states what it was computed from.

Prepared on 31 December 2026 for the author's ratification. It decides nothing. Every recommendation below is the
assistant's, and each one says whether research can settle the question or whether the answer belongs to the author.

## Scope, inputs and status labels

- **Questions**: A-G4 to A-G16 of the arbitration questionnaire. The author's earlier answers are taken into account:
  A-P2 (data under Etalab Open Licence 2.0), A-P3 ("The file format don't matter to me … as long as the goal is
  reached"), A-G1 ("Find the missing filiations"), A-G2 (benchmarks prepared in `bench/` and attached to their
  statements of the specification over time), A-T4 (the 31 assertions without a discriminant are withdrawn from the
  claims), A-T5 (missing comparators coded under the citation rule, and the benchmark framed as "lisp languages",
  "array languages" and so on), A-T8 (the benchmark extended over time to further languages, ordered by type "like how
  wikipedia sort programming language by type"). A-G3 and A-T10 are set aside and not treated.
- **Records read** (French, in this directory): `README.md`,
  `genealogy-annex-proposal-2026-12-27.md` (below *proposal*), `genealogy-annex-structure-2026-12-27.md`
  (*structure*), `genealogy-annex-pilot-2026-12-27.md` (*pilot*), `benchmark-preparation-resynthesis-2026-12-27.md`
  (*resynthesis*), and parts of `benchmark-protocol-2026-12-27.md` (*protocol*). Line numbers are those of the files
  on branch `claude/benchmark-notes-17987166196173` at `6f502610`.
- **Data read**: `genealogy-data/*.csv`, in particular `lisez-moi.csv`, `meta.csv`, `arbitrage.csv`,
  `constituant.csv`, `language.csv`, `language_constituant.csv`, `language_origin.csv`, `relation_k7pl.csv`.
- **Nothing was changed** in any repository. Apart from this report, two helper scripts, not committed,
  computed the figures quoted below from the CSV files.

Status of each claim about a source:

- **VERIFIED**: read in the source itself. The extent is given: full text, abstract only, or named sections.
- **RECORD-ONLY**: the bibliographic record was checked (OpenAlex or the publisher), the content was not read.
- **NOT VERIFIED**: neither, or only through secondary sources (said each time).

In each section, **Observed** is what the records, data or sources say; **Interpretation** is the assistant's reading;
**Recommendation** is the assistant's proposal.

## Summary

| Id | Question | Recommended option | Whose decision |
|---|---|---|---|
| A-G4 | Grain of the rows | 80 constituents, plus a separate constituent-to-statement link table; axis kept as an attribute | Method, but the constituent list itself is the author's to ratify |
| A-G5 | Depth of coding | Tiered ("full on discriminating families and conjunctions"), with "discriminating" defined by an attached benchmark, not by a family label | Cost trade-off: the author's |
| A-G6 | Vocabulary of relations | A closed core vocabulary with the original free text kept in a separate column; claimant and evidence strength in their own columns | Method; each mapping of the author's own testimony needs the author |
| A-G7 | Unit of a column | The whole language, version pinned per cell; a versioned entity only where a guarantee changes, linked by "specialisation of" | Method |
| A-G8 | Parentages the author does not claim | Coded, with an explicit claim status | Status values: method. Whether a given line is "claimed": only the author |
| A-G9 | Reliability | Declare single coding now; prepare double coding on a sample with Krippendorff's alpha | The author's: research cannot supply a second coder |
| A-G10 | Form of the data | Versioned table register, with dated frozen releases; no OWL ontology now | Method; releases and any deposit are human actions |
| A-G11 | A discriminant that does not hold | Reopen automatically; "keep with a revised justification" only as one dated, labelled outcome of the reopened decision | Rule: method. Each resolution: the author |
| A-G12 | Lines resting on external proofs | Neither as worded: code them with a distinct value "external proof" for where the mechanism lives, and allow calculi as entities | Method |
| A-G13 | Who signs the annex | Both, signed separately: the narrative by the author; the register attributed line by line | The author's |
| A-G14 | Update rule | Blocking mechanical check on the register and `bench/`; on spec changes, a report and a periodic review until anchors are labels | Blocking spec edits: the author's |
| A-G15 | Binarisation for the lattice | "Other": an ordinal scale (two attributes per constituent), unknown kept as unknown, not applicable excluded | Method |
| A-G16 | Reading, text and logic languages | Into the register (they already are); into the benchmark only where a statement with a discriminant exists | Normative status of those claims: the author's |

## Facts observed in the data, used by several answers

These were computed on the CSV files at `6f502610`.

- **D1. Coverage of the matrix.** `language_constituant.csv` holds 1,655 cells, that is 1,653 distinct
  (language, constituent) pairs (two pairs are coded in two scopes) out of 77 × 80 = 6,160 possible pairs, or 26.8 %.
  The scopes are "campagne lots 1 à 8" (1,463), "prototype mémoire" (96) and "vue APL" (96). Eight languages have 40
  cells or more; 28 have 12 or fewer. The matrix is therefore already tiered in practice.
- **D2. The cell-level relation column** holds only five values plus blanks: "influence déclarée" 1,281,
  "comparaison" 144, blank 99, "contraste" 98, "parenté de mécanisme" 24, "rejet explicite" 9. Of the 1,281 cells
  marked "influence déclarée", 555 are coded "absent vérifié" (230), "inconnu" (197) or "non applicable" (128).
- **D3. The 123 free-text relation types** are all in `language_origin.csv` (relations between languages, 254 rows),
  not in the cells. `relation_k7pl.csv` (83 rows) uses 13 further strings.
- **D4. Constituents.** `constituant.csv` keeps lemma, description, discriminant, falsification, anchor and note. The
  family, layer and axis were removed in version 4 (`lisez-moi.csv` line 4, `meta.csv` journal). The falsification
  column is empty for all 80 rows (at `6f502610`; a later commit of this branch fills it from the
  protocol, after A-T3). Nine constituents have a discriminant that begins with "aucun".
- **D5. Anchors.** The 80 anchors are `file:line`. The README (lines 90–91) reports that only 57 of the lines still hold
  the same text on `main` and 19 on #352. A rough proximity test by the assistant (a Verso `label :=` or `tag :=` within
  15 lines of the anchor) finds 43 of 80. This is a heuristic, not a mapping.
- **D6. Labels in the specification.** On this branch, `spec/Spec` holds 191 `label :=` (80 `thm:`, 52 `eq:`, 33 `tab:`,
  14 `fig:`, 8 `lst:`, 3 `req:`, 1 `def:`) and 126 `tag :=`.
- **D7. Who coded.** The README (line 87) says all 1,655 codes are "the judgement of a single coder". The resynthesis
  (line 69) says the spreadsheet was "repris à la main par Cyprien". The data does not record, cell by cell, who coded.
- **D8.** No `bench/` directory exists yet on the branch of #361 or on the branch of #335.

---

## A-G4. Grain of the rows

Options: 80 constituents / assertions / axes.

**What the records propose.**
- *structure* line 33: 80 constituents in 14 families sit between the 414 projected assertions, "trop fines et
  pleines de recouvrements pour une matrice lisible", and the three axes, "trop grossiers pour distinguer un emprunt
  d'un mécanisme voisin"; the grain was tried on the memory family (8 × 12 = 96 cells).
- *structure* line 283 (arbitrage 4) and *pilot* line 1027 restate the three options.
- *resynthesis* line 298: the final base keeps the constituents "sans clé vers les langages et sans famille, couche,
  nature ni dépendances".
- README lines 25–29: the register of the 414 assertions is not in the archive.

**What the sources say.**
- Hayes and Krippendorff (2007), VERIFIED (full text): reliability data require that "the units of analysis whose
  properties are to be recorded or described must be independent of each other", coded by observers "working
  independently of each other" under common instructions, on a random sample of units.
- Gotel and Finkelstein (1994), VERIFIED (full text): requirements traceability is "the ability to describe and follow
  the life of a requirement, in both a forwards and backwards direction", split into pre-RS traceability (a
  requirement's life before it enters the specification) and post-RS traceability (its life after it enters).
- Kang et al. (1990), FODA, and Czarnecki and Eisenecker (2000), which the records cite for the granularity and the
  meaning of "partial": RECORD-ONLY. Their content as the records report it was not checked.

**Interpretation.**
- Assertions overlap, by the records' own account, so cells coded at assertion grain would not be independent units.
  That weakens any later reliability measure (A-G9). Axes are too coarse for the question the genealogy answers,
  which is where a mechanism comes from.
- The genealogy is pre-RS traceability (where a statement comes from); the benchmark is post-RS (whether it holds).
  They do not need the same unit, but they need a link.
- The author's A-G2 answer attaches benchmarks to *statements*, not to constituents. The missing piece is therefore a
  link between constituents and statements, not a change of grain.

**Recommendation.** Keep the 80 constituents as rows. Add a separate many-to-many link table from constituent to
specification statement (by Verso label when one exists, see A-G14), with a status per link: claim in force, claim
withdrawn (the 31 assertions of A-T4), or no discriminant. Restore the axis (and, if the author keeps them, the
family) as attributes of each constituent, because A-G5, the per-axis views and the A-T5 frames all need them.

- *Fit*: A-G2 (a benchmark in `bench/` points to a statement, and the statement points back to its constituents); A-T4
  (withdrawn assertions stay visible as links with a status, not as rows); A-P3 (any tabular format).
- *Cost*: the link table needs the assertions, and their register is not in the repository; it has to be re-extracted
  at a stable head (README line 232, FUTURE). Restoring axis or family is 80 values.

**Whose decision.** The grain is a method question that research supports. The list of 80 constituents is not: the
structure calls them "constituants candidats non arbitrés" (line 305), and the families are the assistant's
proposal. The author ratifies the list.

## A-G5. Depth of coding

Options: full on discriminating families and conjunctions / uniform / core only.

**What the records propose.**
- *proposal* line 81: tiers (deep core, light periphery, mention register, control witnesses), because "le produit de
  centaines d'entités par plusieurs dizaines de mécanismes produit des milliers de cellules sourcées"; line 230
  (arbitrage 7).
- *structure* line 247: 80 × 65 = 5,200 cells, more than 14,000 against the 177 invoked entities; line 249: full
  four-field coding on the discriminating families (actors and joins, memory, deductive, resilience, compilation) and
  the cross-cutting conjunctions, light coding on families that no benchmark validates, mention only for the
  untraced periphery; line 285 (arbitrage 5); *pilot* line 1028.

**What the data shows.** D1: 26.8 % of the pairs are coded, unevenly. D4: the families are not in the data.

**What the sources say.**
- Petersen et al. (2008), VERIFIED (abstract): systematic maps and systematic reviews "are different in terms of goals,
  breadth, validity issues and implications", and "should be used complementarily and require different methods".
- Kitchenham and Charters (2007), EBSE-2007-01: RECORD-ONLY (a copy labelled version 2.3 was located; not read).

**Interpretation.** The records' tiers are the mapping-versus-review distinction applied to cells: broad and shallow
at the periphery, narrow and deep where a decision depends on it. Uniform coding grows with every language added. The
A-T8 extension by type would multiply it: 80 cells for each new language.

**Recommendation.** The first option, tiered, with one change: define "discriminating" operationally. A constituent
is coded in depth for a language when the constituent has a discriminant linked to a statement that a benchmark in
`bench/` targets, or when the language is a comparator in one of the A-T5 frames. Otherwise it gets the light tier
(identity, relations, and the cells of the discriminating rows only).

- *Fit*: A-G2 (depth follows attachment, so it grows as benchmarks are attached); A-T5 and A-T8 (a new frame first
  enters at the light tier, and only its comparators get full depth); A-T4 (rows whose claims are withdrawn stay at the
  light tier).
- *Cost*: by the structure's own family counts (line 75: actors and joins 7, memory 8, deductive 4, resilience 5,
  compilation 6, conjunctions 3), full depth is 33 rows per language, against 80 for uniform coding. For the six
  comparators of A-T5 not yet in the data (Chez, CHICKEN, Guile, Janet, TXR, Bone Lisp), that is about 198 cells
  instead of 480 (simple arithmetic on the records' counts). It also requires restoring the family or axis attribute
  (A-G4).

**Whose decision.** Research supports tiering over uniform coding, but which tier is affordable is a cost and
priority choice for the author.

## A-G6. Vocabulary of relations

Options: a closed set of seven types / extended (the data hold 123 free-text types).

**What the records propose.**
- *proposal* line 87: a minimal vocabulary (attested descent, documented material filiation, influence declared by
  the author, claimed filiation without code continuity, mechanism kinship, resemblance without proof of transmission,
  contemporaneity, explicit rejection, contrast); line 226 (arbitrage 5).
- *structure* line 67: a closed set of seven types (descendance historique attestée, influence déclarée par l'auteur,
  parenté de mécanisme sans filiation revendiquée, comparaison, rejet explicite, contraste, contemporanéité), with
  convergence coded as kinship plus contemporaneity; line 167: each relation carries provenance, date and claim
  status; line 287 (arbitrage 6); *pilot* line 67.
- *resynthesis* line 213: the origins keep their types "en clair au grain de la source".

**What the data shows** (D2, D3). The 123 free-text types are relations *between languages* (`language_origin`); the
cells use five of the seven types. A keyword grouping of the 123 strings by the assistant (`reltypes.py`;
an interpretation to be reviewed) gives: influence, 126 rows (47 strings); historical descent, 76 rows (41 strings);
mechanism kinship, 16 rows (11); theoretical foundation, 16 rows (7); implementation or platform, 11 rows (11); design
context or exposure, 5 rows (4); contrast, 4 rows (2). Strength words are mixed into the type strings: "attest…" in
81 rows, "déclar…" or "visé" in 59, "rapport…" or "source faible" in 16, none in 98. Claimants are also mixed in
("déclarée par Hoare", "déclarée par Lattner", "déclarée par l'auteur").

**What the sources say.**
- W3C PROV-DM (2013), VERIFIED (§5.2.1, §5.3.5, §5.5): Influence is "the capacity of an entity, activity, or agent to
  have an effect on the character, development, or behavior" of another, and "It is RECOMMENDED to adopt these more
  specific relations when writing provenance descriptions". Specialisation and alternate are "not … also an
  influence".
- W3C PROV-O (2013), VERIFIED (§3.2): `prov:wasInfluencedBy` is "a superproperty" relating any influenced entity to an
  influencing one; the qualification pattern "restates an unqualified influence relation by using an intermediate
  class", so a relation can carry its own attributes.
- Wikidata, VERIFIED (property pages, accessed 31 December 2026): P737 "influenced by", with the related properties
  P144 "based on" and P941 "inspired by", and a citation-needed constraint.
- Hickey (2020), VERIFIED (abstract): "Clojure is a dialect of Lisp, but is not a direct descendant of any prior
  Lisp."
- Valverde and Solé (2015), VERIFIED (full text): the authors "make a distinction between influence and usage", and
  take influence links from Wikipedia's lists.

**Interpretation.**
- The free-text types mix three things the records themselves keep separate: the type of relation, the force of the
  evidence, and who asserts it (*structure* line 167).
- Once those are separated, the 123 strings fall into a small number of types. Two of those types are not in the
  closed seven: "theoretical foundation" and "implementation or platform" (for example LFE on BEAM). The seven were
  designed for relations *to K7PL*, not for relations between source languages.
- The Clojure case shows a third distinction the seven lack: membership in a family without descent.
- D2 suggests that the cell relation "influence déclarée" is a language-level relation copied into every cell,
  including the 555 cells where the trait is absent, unknown or not applicable. This is an interpretation; the
  author should confirm it.

**Recommendation.** Neither option as worded: a closed core with the free text preserved.
1. A closed list of types: the seven for edges to K7PL, plus, for edges between languages, "implementation or
   platform", "theoretical foundation" and "family membership without descent".
2. Two closed qualifier columns: evidence strength (attested, declared, reported, weak), and claimant (the
   language's designer, a third-party source, the K7PL author).
3. The original string kept, unchanged, in a note column, so the 123 strings lose nothing.
4. Language-level relations to K7PL stored once (`relation_k7pl`); a relation is written in a cell only where it
   differs from the language-level one.

- *Fit*: A-G1 (newly found filiations need a closed type to be comparable); A-T8 (more frames means more edges, and a
  closed core keeps coding consistent across them); A-P3 (format-neutral).
- *Cost*: one mapping pass over 123 plus 13 strings, which the author reviews; one more rule in
  `scripts/check_genealogy_data.py` (types must belong to the closed list).

**Whose decision.** The shape of the vocabulary is a method choice that the sources support. But every relation
whose evidence is "déclarée par l'auteur" rests on the author's testimony, so the author reviews those mappings.

## A-G7. Unit of a column

Options: a versioned entity / the whole language, with the version as an attribute.

**What the records propose.**
- *proposal* line 77: one row per versioned entity; line 228 (arbitrage 6): versioned entities are "plus exacte
  pour les garanties" but "plus inflationniste pour les comptes".
- *structure* line 289 (arbitrage 7).
- *pilot* line 48: the entity is versioned "quand la garantie change selon la version, le dialecte, la bibliothèque ou
  le runtime"; 23 of the 96 prototype cells depend on a version or a regime.
- *protocol* line 566 (seventh criterion): a measurement comparator must be an implementation "identifiable par
  version".

**What the data shows.** `language.csv` names whole languages with identity notes ("Red, couche haute et
Red/System", "Janus concurrent par contraintes", "CLAIRE de Caseau", "ed / sed") and one year each. Versions live in
the evidence: 1,127 of 1,655 cells have a version-like token in `source_citee` and 125 in `ecart` (a rough regex,
indicative only). Scheme, Lisp, Common Lisp and Clojure are external antecedents without cells; Gambit Scheme and
Gerbil are inspirations.

**What the sources say.**
- Valverde and Solé (2015), VERIFIED (full text): "influences are indicated using the generic PL name. In order to
  maintain consistency … versions are not included."
- PROV-DM (2013), VERIFIED (§5.5): "An entity that is a specialization of another shares all aspects of the latter";
  "Two alternate entities present aspects of the same thing."
- Wikidata P348, VERIFIED: "software version identifier" is a statement on the software item, with qualifiers such as
  publication date and version type.

**Interpretation.** Influence evidence names whole languages; guarantees attach to versions or implementations; the
benchmark measures an implementation at a version. The three units differ. A specialisation link joins them without
inflating the counts.

**Recommendation.** The whole language as the column, with:
- the version or edition pinned in each cell's evidence, as it mostly is already;
- a separate entity (version, dialect or implementation) created only when a guarantee differs between versions — the
  pilot's own rule (line 48) — and linked to its language by "specialisation of";
- the benchmark's unit (implementation and version, A-T6) as such a specialisation entity.

For the Lisp frame of A-T5, this means for example "Scheme" as the language, with Chez Scheme, CHICKEN, Guile and
Gambit as implementations wherever their collector or runtime changes a guarantee.

- *Fit*: A-T8 (Wikipedia's lists group whole languages); A-T5 (implementations of one language stay comparable inside
  a frame); A-T6 (versions are fixed at measurement time, on the specialisation entity, not on the genealogy column).
- *Cost*: one column (`specialisation_of`) and one rule. Coding an implementation entity only when it is needed.

**Whose decision.** A method question; research supports the hybrid. The author ratifies.

## A-G8. Parentages the author does not claim

Options: coded with an explicit status / only the claimed ones.

**What the records propose.**
- *proposal* line 204 (risk of uncited borrowings): the remedy is the column of presence by internal source, the gap
  view, and a claim status "revendiquée, non revendiquée mais reconnue, et revendiquée puis écartée"; line 232
  (arbitrage 8), with the Erlang case as the example of a designer's silence.
- *structure* lines 167 and 291; *pilot* line 1031.

**What the data shows.** No claim-status column exists. The cells code some relations that are not claimed
influences ("parenté de mécanisme" 24, "comparaison" 144, "contraste" 98), without saying who asserted them.

**What the sources say.**
- PROV-DM (2013), VERIFIED (§5.3.5, example 39): attribution to an agent (`wasAttributedTo`) is recommended over the
  generic influence relation.
- Valverde and Solé (2015), VERIFIED: "only in some cases a hand-curated tree-like structure can be inferred using
  human expertise and available historical records".
- Wikidata P737, VERIFIED: "influenced by" carries a citation-needed constraint (a lead, not a source under the
  citation rule).
- Armstrong, *A history of Erlang*, HOPL III (2007): RECORD-ONLY. The records' reading of Erlang's silence was not
  checked here.

**Interpretation.** The author's A-G1 answer ("Find the missing filiations") asks research to add filiations that the
author did not declare. Those additions need a status that keeps them apart from the author's declarations. If they
lack one, a researcher's reading turns into an "influence déclarée", which the project rules forbid ("Agents must not
turn a design hypothesis into a fact from the literature without a source").

**Recommendation.** The first option: code them, with a closed claim-status column ("claimed by the author", "not
claimed, recognised by a source", "claimed, then set aside"). Add the asserting agent (A-G6). Every filiation that
the A-G1 search finds enters as "not claimed, recognised by …", with its source, until the author says otherwise.

- *Fit*: A-G1 (required by it); A-T5 (a comparator coded under the citation rule may have no claimed relation at all).
- *Cost*: one column. The existing 24 "parenté de mécanisme" cells and the comparisons need the author's status.

**Whose decision.** The status values are method. Whether a given parentage is "claimed" is the author's testimony
alone, and research cannot settle it for any line.

## A-G9. Reliability

Options: double coding with a published weighted kappa / single coding, declared (the first needs a second coder).

**What the records propose.**
- *structure* line 255: Cohen's kappa (1960), weighted kappa (1968), Krippendorff's alpha. Line 257: independent
  double coding on a sample covering families and evidence levels, a published weighted kappa with its confusion
  matrix, and definitions revised where disagreements concentrate. Line 259: without it, the annex honestly declares a
  single author's coding, "recevable pour une généalogie déclarée et insuffisant pour une revendication de couverture
  comparative". Line 293 (arbitrage 9).
- *resynthesis* line 447: "Le double codage est absent : aucun second codeur indépendant n'a recodé la matrice".

**What the data shows.** D7. The codes are skewed: partial 855, absent 409, unknown 209, not applicable 151, covered
31.

**What the sources say.**
- Cohen (1968), VERIFIED (abstract): weighted kappa "provides for the incorporation of ratio-scaled degrees of
  disagreement (or agreement)" to the cells of the agreement table.
- Hayes and Krippendorff (2007), VERIFIED (full text):
  - the conditions for reliability data (independent units; observers working independently under common
    instructions; a random sample of units);
  - Cohen's kappa violates their criteria, is "limited to two observers and nominal data", and punishes observers "for
    agreeing on the frequency distribution of categories";
  - alpha "measures agreements for nominal, ordinal, interval, and ratio data" and "allows for reliability data with
    missing categories or scale points";
  - their worked example uses α_min = 0.800 and 0.700 only as illustrations, with bootstrapped intervals.
- Krippendorff (2011), *Computing Krippendorff's Alpha-Reliability*, VERIFIED (full text): alpha applies to "Any
  number of observers", "Any metric or level of measurement", "Incomplete or missing data", and "Large and small
  sample sizes alike, not requiring a minimum".
- Landis and Koch (1977): RECORD-ONLY. Their bands (0.21–0.40 fair, 0.41–0.60 moderate, 0.61–0.80 substantial,
  0.81–1.00 almost perfect) are VERIFIED only in secondary sources: the MRC CBU statistics wiki, and McHugh (2012),
  who attributes them to Cohen.
- McHugh (2012), VERIFIED (full text): such an interpretation "may be too lenient … because it implies that a score as
  low as 0.41 might be acceptable".
- Krippendorff (2004), and the thresholds α ≥ .800 or ≥ .667 often attributed to it: NOT VERIFIED (the text could not
  be retrieved).
- Feinstein and Cicchetti (1990), on high agreement with low kappa: RECORD-ONLY.

**Interpretation.**
- With five codes, two of them outside the ordinal scale (unknown, not applicable; *structure* line 163), and the
  prospect of more coders as frames are added (A-T5, A-T8), alpha fits better than weighted kappa. It accepts missing
  values and more than two coders.
- The skew of the codes (1.9 % covered) is the situation in which kappa-type indices behave badly.
- A second coding by an AI assistant would not be an independent observer in Hayes and Krippendorff's sense, least of
  all if the first coding was itself prepared with an assistant. It could be reported as a "machine recoding", never
  as inter-coder reliability.

**Recommendation.**
- **Now**: the second option. Declare the matrix single-coded, name the coder (D7: not recorded) and the date.
- **Prepared, not run**: a double-coding protocol, written before any second coding.
  - An independent second coder recodes a stratified random sample of cells (by code, axis or family, evidence
    level and scope), blind to the first codes, with the written definitions (*structure* lines 151–159).
  - Report Krippendorff's alpha with the ordinal metric on covered, partial and verified absent, with unknown and
    not applicable treated as missing. Report separately the agreement on whether a cell is codable at all (nominal).
    Publish the coincidence matrix and a bootstrap interval.
  - Weighted kappa can be added for a two-coder sample.
  - Fix the acceptance minimum before the recoding, not from Landis and Koch's labels.
- *Fit*: A-T1 (same logic: thresholds fixed before any result is claimed); A-T5 and A-T8 (alpha absorbs more coders and
  incomplete overlap).
- *Cost*: the second coder's time. The sample size is the author's choice; around 150–200 cells (about 10 %) is the
  assistant's suggestion, from no source. Scripts are cheap.

**Whose decision.** Plainly the author's. Research cannot provide a second coder, and the repository rules forbid
inventing a reviewer or a contributor. Whether an independent human coder exists, who that is, and who the first
coder was are facts that only the author can supply.

## A-G10. Form of the data

Options: a versioned table register / an OWL ontology / a document frozen per edition.

**What the records propose.**
- *proposal* line 238 (arbitrage 11): a register in the repository, "copiable et reconstructible à la manière de
  PLDB", or a document frozen per edition, "à la manière d'un Rationale Ada"; "un gel daté du registre pouvant
  combiner les deux".
- *structure* line 139: OWL "devient pertinent si l'annexe doit être interrogée par des tiers ou fusionnée avec
  d'autres graphes"; line 295 (arbitrage 10).
- *resynthesis* lines 310–314 and 449: the spreadsheet failed as a working support.
- README lines 95–98 and 224: CSV is the data of record, under `etalab-2.0`; A-P3 recorded.

**What the sources say.**
- Wilkinson et al. (2016), FAIR, VERIFIED (full text):
  - the principles "precede implementation choices, and do not suggest any specific technology, standard, or
    implementation-solution; moreover, the Principles are not, themselves, a standard";
  - F1 "globally unique and persistent identifier"; I3 "qualified references to other (meta)data"; R1.1 "a clear and
    accessible data usage license"; R1.2 "detailed provenance".
- W3C CSVW, *Metadata Vocabulary for Tabular Data*, W3C Recommendation 17 December 2015, VERIFIED (status, abstract,
  §5.5): a schema can declare `primaryKey` and `foreignKeys`.
- PROV-O (2013), VERIFIED (abstract): "expresses the PROV Data Model using the OWL2 Web Ontology Language".
- Licence Ouverte / Open Licence 2.0, VERIFIED (text in `LICENSES/etalab-2.0.txt`, lines 27–28): reuse must mention
  the source "et la date de dernière mise à jour de l'« Information »".

**Interpretation.**
- FAIR is format-neutral, as is the author's A-P3. What matters is stable identifiers, keys, provenance, a licence and
  dated states.
- The Etalab licence makes the date of last update part of correct attribution, so every published state needs one.
- No need for third-party queries or graph merging is on record, so OWL would cost machinery for no stated benefit.

**Recommendation.** The first option, the versioned table register (the current CSV files, checked by
`scripts/check_genealogy_data.py`), combined with dated frozen releases. That keeps the citation benefit of the third
option without its drift between editions. Optionally, add a CSVW metadata file that declares the keys and joins
already checked by the script. A PROV or OWL export can be added later if a third party needs it.

- *Fit*: A-P3 (no format imposed); A-P2 (the release date carries the licence's "date de dernière mise à jour";
  `meta.csv` already has a `date` key); A-G2 (`bench/` can reference a release of the register).
- *Cost*: low. A release (tag, archived deposit, any identifier) is a HUMAN ACTION REQUIRED. No DOI or deposit exists
  for this data, and none should be described as existing.

**Whose decision.** Mostly method, and the sources settle the format question. The release policy and any public
deposit are the author's.

## A-G11. A discriminant that does not hold

Options: reopen automatically / keep it with a revised justification.

**What the records propose.**
- *proposal* line 113: "Un discriminant non conforme rouvre la décision attachée au mécanisme sans effacer la relation
  historique, qui reste un fait distinct"; line 236 (arbitrage 10).
- *structure* line 273: reopening leads to "reprise révisée, objectif reformulé ou écart assumé"; line 297
  (arbitrage 11); *pilot* line 1034.

**What the data shows.** D4: the falsification column is empty for all 80 constituents (also `lisez-moi.csv`,
"Limites"). Nothing can yet trigger a reopening.

**What the sources say.**
- Nosek et al. (2018), VERIFIED (full text):
  - "Deviations from data collection and analysis plans are common";
  - "With transparent reporting, observers can assess the deviations and their rationale";
  - "Mistaking generation of postdictions with testing of predictions reduces the credibility of research findings";
  - preregistration "does not eliminate the possibility of poor statistical practices, but it does make them
    detectable".
- Lakatos (1970): RECORD-ONLY.

**Interpretation.** "Keep with a revised justification", chosen *after* a failed measurement, is a postdiction. It is
legitimate only if it is labelled as such, dated, and does not replace the original prediction.

**Recommendation.** Reopen automatically, and make the reopening mechanical: when a discriminant's state becomes
"measured non-conforming" or "refuted", a check sets the attached decision to "reopened". The author then chooses
between three outcomes:
- revise the mechanism;
- reformulate the objective (a new, dated version, labelled post hoc);
- keep the decision with a revised justification, labelled post hoc, the failed result staying visible.

The second option thus survives as one outcome of a reopened decision, never as a silent default. The historical
relation is unchanged, as all three records say.

- *Fit*: A-T1 (thresholds fixed before any claiming campaign); A-T3 (falsifications as drafted must first be entered in
  the data); A-T4 (a reformulated objective is specification text, frozen for now).
- *Cost*: one state column and one check rule, after the falsifications are entered.

**Whose decision.** The rule is method, and the sources support it. Each resolution changes a design decision or an
objective of the specification, so it is the author's.

## A-G12. Lines that rest on external proofs (amortised analysis, preservation, observational equivalence)

Options: coded as mechanisms when a verified library carries them / described outside the coverage.

**What the records propose.**
- *structure* line 201: families that no benchmark validates stay "description sourcée marquée descriptive".
- Line 241: the amortised-analysis line "ressort presque toujours absente car elle relève d'une preuve externe plutôt
  que d'un mécanisme du langage, ce qui demande une décision sur le niveau visé, langage, bibliothèque vérifiée ou
  discipline de preuve".
- Line 153: "partial" already codes where the mechanism lives (native, library, external tool, experimental).
- Line 299 (arbitrage 12); *pilot* line 1035.

**What the data shows.**
- "Analyse amortie, potentiel, bornes": 17 of 19 cells absent, 1 partial (Granule), 1 unknown (Carp).
- "Équivalences observationnelles, relation logique": 10 unknown and 8 partial, discriminant "aucun, généalogie
  descriptive".
- "Préservation, progrès, correction de ressource": 7 partial, 7 not applicable, 4 unknown.
- The specification cites type theories for amortised analysis, not languages (`spec/Spec/C4/OperationalSemantics.lean`
  around lines 553–557: `chuHandlingExceptionsEffects`, `walchAutomatedAmortisedAnalysis`, `grodinAbstractionFunctionsTypes`).
- No such calculus or resource-analysis language is an entity of `language.csv`.

**What the sources say.**
- Jung et al. (2018), RustBelt, VERIFIED (abstract): "none of Rust's safety claims have been formally proven"; the
  paper gives a machine-checked proof "for a language representing a realistic subset of Rust", with verification
  conditions for libraries that use unsafe features, carried out "for some of the most important libraries".
- Hoffmann, Aehlig and Hofmann (2012), VERIFIED (abstract): a multivariate amortised resource analysis presented "in
  form of a type system for a simple first-order functional language", with a soundness proof and automatic
  inference.

**Interpretation.** The sources show three loci for such a line:
- a type system of a language (amortised analysis can be one);
- an external, machine-checked proof that covers a subset of a language and some of its libraries (RustBelt);
- a calculus with no language at all.

Neither option keeps all three apart. The first inflates "mechanism of the language". The second cuts the link
between genealogy and proof, which these lines exist to carry.

**Recommendation.** Code these lines in the matrix, with a closed value for where the mechanism lives: "type system of
the language", "verified library", "external proof covering a subset", "calculus only". Allow calculi and type
theories as entities (the proposal's entity types already include "calcul", line 77). Then the cell does not have to
be forced onto a language. Mark these lines descriptive: no benchmark discriminant, consistent with A-T4 and A-G2.
This also keeps the project's rule that "formally expressed" is not "proved".

- *Cost*: one closed value list; about 55 cells to review on the three lines; a few calculus entities, each with a
  reference under the citation rule.
- *Note for A-G1*: the absence of any resource-analysis language or calculus among the entities is a possible missing
  filiation. Whether it is one is the author's to say.

**Whose decision.** A method question that the sources support. Which calculi count as genealogical sources is the
author's testimony.

## A-G13. Who signs the annex

Options: the author's narrative, trait by trait / a verifiable register.

**What the records propose.**
- *proposal* line 15 (record preface): the record is kept precisely for two questions, "who signs the annex, and how it
  is updated".
- Line 224 (arbitrage 4): a narrative "à la manière de Clojure, lisible et engageant mais exposé à la
  rationalisation", against a register "où chaque ligne renvoie à une source primaire datée"; the three-layer device
  "permettant un récit court en préface et un registre en annexe si les deux statuts restent déclarés".
- Line 212: retrospective rationalisation, "Clojure treize ans après la première publication".
- Each record's preface (line 11): prepared by a third-party assistant, "its author is not recorded here".

**What the sources say.**
- Hickey (2020), VERIFIED (abstract): a designer's history that "recounts the motivation … and the rationale for
  various design decisions", for a language "initially designed in 2005 and released in 2007". It is a signed,
  retrospective narrative.
- Rust RFC template, VERIFIED: a "Prior art" section ("Discuss prior art, both the good and the bad, in relation to
  this proposal") and "Rationale and alternatives". The genealogy is written at entry time, not after the fact.
- Gotel and Finkelstein (1994), VERIFIED: pre-RS traceability (where a requirement comes from) is the less supported
  kind.
- CRediT, VERIFIED (home page): "a community-owned taxonomy of 14 contributor roles", approved in 2022 as ANSI/NISO
  Z39.104-2022 (roles include Data curation, Investigation, Validation).
- COPE position on authorship and AI tools (2023): NOT VERIFIED. The primary page refused access; secondary sources
  report that AI tools cannot be listed as authors and that their use must be disclosed. This bears on #360 more than
  on this question.

**Interpretation.**
- Only the author can sign testimony of the form "I read X and took Y": no register can make it verifiable.
- A register can be verified line by line through its sources, but nobody signs it as a whole. Each line is
  attributed to whoever asserted it.
- The records' three-layer device already separates the two. What is missing is the attribution of the coding (D7).

**Recommendation.** Both, signed separately.
- A short narrative preface, signed by the author.
- A register whose lines carry their own attribution: the asserting agent (author's declaration, cited source,
  assistant's coding) and a date.
- A contributor statement in CRediT style that says who did the data curation and the coding.
- Never attribute the assistant's coding to the author, nor the author's testimony to a source.

**Whose decision.** The author's, entirely. Research can only say what each form can support. It touches the open
A-P1 (copyright line, set aside) and the study in #360.

## A-G14. Update rule

Options: a blocking link check at each change of a statement / a periodic review.

**What the records propose.**
- *proposal* line 35: the verdict turns negative "si les renvois entre corps et annexe ne sont pas contrôlés
  automatiquement à chaque version".
- Line 67: the link check "fait partie de la définition de terminé d'une modification d'énoncé".
- Line 198: the check runs in each batch, and Verso transposability "reste une condition à démontrer sur le dépôt".
- Line 234 (arbitrage 9).
- README lines 90–91 (only 57 of 80 anchored lines unchanged on `main`), line 232 (FUTURE: re-extract anchors "by
  label rather than by line") and line 235 (FUTURE: a check that each anchor still points at its statement).

**What the repository shows.** D5, D6. The specification has labels for theorems, equations, tables and figures, but
only 1 `def:` and 3 `req:`. About half the anchors have a label nearby (heuristic). `spec/` is frozen until every
dossier is done (README lines 11–13).

**What the sources say.**
- Gotel and Finkelstein (1994), VERIFIED (Table, row "Longevity of RT support"): traceability "can degrade with
  quantities of information and time, as not usually integrated with lifecycle-wide tools, and poor at handling
  changes and evolution".
- ISO/IEC/IEEE 29148:2018, which the records cite: NOT VERIFIED (not read).

**Interpretation.**
- Periodic review alone is the failure mode the source describes.
- A blocking check on spec edits with `file:line` anchors would fire on edits that do not change the statement, which
  pushes towards weakening the check, and the project forbids that.
- Label anchors require labels on about half the anchored statements. Adding them edits `spec/`.

**Recommendation.** Two tiers.
1. **Blocking now, on the data side.** Every change to the register or to `bench/` must pass a mechanical check:
   anchors resolve (by label where one exists), no orphan link in either direction, no empty cell where a value is
   required, types in the closed lists. This extends `scripts/check_genealogy_data.py`.
2. **On spec changes, for now: a report, not a block.** The same check lists the register rows that point at changed
   statements. The semantic question (does the statement still say the same thing?) goes to a review at each release
   of the register. Making spec edits block comes later, once the anchors are labels and the author accepts the
   friction.

- *Fit*: A-G2 (each benchmark attached in `bench/` passes the blocking check when it is attached); A-P3 (neutral).
- *Cost*: script work (low). Any CI workflow change must be reported (project rule). Adding labels in `spec/` is a
  normative-file edit and needs the author's explicit consent.

**Whose decision.** The data-side block is method. Blocking edits of the specification changes how the author
writes, so it is the author's decision.

## A-G15. Binarisation for the trait lattice (covered and partial as present, unknown as absent)

Options: as drafted / other.

**What the records propose.**
- *pilot* line 958: the lattice is computed on the prototype binarised with covered and partial as present, absent and
  unknown as not present, "choix de binarisation à arbitrer car il écrase la distinction couvert contre partiel et
  traite l'inconnu comme une absence"; 33 concepts.
- *structure* line 125: many-valued contexts reduce to binary "par mise à l'échelle conceptuelle … par exemple au moins
  partiel, exactement couvert, absent vérifié".
- Line 163: unknown and not applicable "sont hors échelle et sortent de toute agrégation de couverture"; line 129: each
  view publishes its context, scale and filter.

**What the sources say.**
- Ganter and Wille (1999), and Ganter and Wille (1989), "Conceptual scaling": RECORD-ONLY.
- Kaytoue et al. (2011), VERIFIED (full text):
  - "the only way to apply FCA is to binarize the data, thanks to a so-called scaling procedure. This may either
    involve loss of information, or produce large and dense binary data";
  - "The choice of a scale depends on data and research goals, and affects the size and interpretation of the
    resulting concept lattice";
  - a single-threshold scaling is described, and interordinal scaling (from Ganter and Wille 1999, p. 42, as cited
    there) represents "all possible value intervals".
- Felde and Stumme (2022), VERIFIED (arXiv full text), building on Burmeister and Holzer (2000; RECORD-ONLY):
  - an incomplete context has values {×, o, ?}, where "?" means "it is not known whether g has m";
  - two derivation operators: "one for the relations that are known and one for the relations that are possible";
  - they report that Obiedkov (2002; RECORD-ONLY) used "a three-valued modal logic with a 'nonsense' value".
- Stevens (1946), VERIFIED (full text, course-site copy): for an ordinal scale the permissible statistics are the
  median and percentiles; means and standard deviations "ought not to be used" in "the strictest propriety".

**Computed by the assistant** on the memory prototype (96 cells, 12 languages × 8 constituents; `lattice.py`).

| Scaling | Initial codes | Final codes |
|---|---:|---:|
| Drafted: covered and partial present, the rest absent | 33 (reproduces the pilot) | 30 |
| Covered only | 6 | 6 |
| Possible reading (unknown read as present) | 30 | 30 |
| Ordinal: two attributes per constituent, "at least partial" and "covered" | 37 | 35 |

**Interpretation.** The drafted binarisation is a single-threshold cut. Under Burmeister and Holzer's frame, reading
"unknown" as "not present" is the *certain* reading; it is legitimate if it is named as such and paired with the
*possible* reading. The counts change with the scale and with the code version (33 against 30), so a published
lattice that does not state both is not reproducible.

**Recommendation.** "Other":
- an ordinal scale with two attributes per constituent ("at least partial", "covered"), so covered is not merged into
  partial;
- unknown kept as "?": publish the certain lattice (the drafted reading, renamed) and the possible lattice, or at
  least list the implications that differ;
- not applicable treated as a "nonsense" value, out of the implication counts for that constituent, never as absent;
- every lattice names its scale, filter, scope and code version.

- *Fit*: A-G3 is set aside, so the lattice is only an analysis view for now. A-T5 frames make natural sub-contexts that
  keep each lattice small.
- *Cost*: low (script).

**Whose decision.** A method question that the sources largely settle: unknown should not be silently equated with
absent. The author ratifies.

## A-G16. Does the genealogy of reading, text and logic languages enter through the annex?

Options: the annex / the declaration and the wiki, as external witnesses.

**What the records propose.**
- *proposal* line 49: the text, pattern and reading family counts 11 declared names, none in spec prose; line 266: the
  question is left open and "précède tout lot de migration".
- *structure* line 313 and *pilot* line 1056: the same open question.
- *pilot* lines 24 and 32: "text processing" is among the great filiations the author named on 27 December 2026.

**What the data shows.**
- The 11 text languages are already coded: 125 cells, against the nine macros-and-reading constituents.
- The 8 logic and query languages are coded too: 119 cells, against deductive and semantic constituents.
- Several of those constituents have measurable discriminants: "R-expressions et automates de motifs gradués"
  (announced cost against measured cost per pattern), "Saturation déductive semi-naïve" (closure rounds),
  "Provenance des dérivations" (provenance cost), "Lecteur S-expressions" (linear analysis).
- Others have none: graded hygiene, small-step reduction, observational equivalences.

**What the sources say.**
- Wikipedia, *List of programming languages by type*, VERIFIED (table of contents and part of the body, accessed
  31 December 2026):
  - 55 type headings, among them "Array languages", "List-based languages – LISPs", "Logic-based languages", "Query
    languages", "Concatenative programming languages", "Stack-based languages", "Syntax-handling languages", "Scripting
    languages" and "Transformation languages";
  - no heading for text or string processing;
  - "As a language can have multiple attributes, the same language can appear in multiple groupings";
  - in the part read: AWK under Rule-based, Scripting and Transformation; SNOBOL under Reflective; Prolog under
    Rule-based, Reflective and Syntax-handling;
  - the page carries a disputed-accuracy notice on one section.

**Interpretation.**
- After A-G2, the annex no longer sits inside `spec/`. "Entering through the annex" now means rows in the register
  linked to statements. "External witnesses" means a mention in the wiki only.
- The data already took the first path.
- Under A-T8's Wikipedia ordering, logic languages have a type of their own; text-processing languages do not, and
  would be scattered across several headings.

**Recommendation.** They enter the register, as they already do, with their links to statements. They enter the
*benchmark* only where a statement with a discriminant exists:
- pattern-automaton cost against SNOBOL, Icon or Raku engines;
- deductive saturation and provenance cost against Soufflé or Datalog engines (the C7 case study III anchors);
- for the notation lines (trains, readability), only through the usability protocol the author left open under A-T9
  ("Both ?").

Where no discriminant exists, they stay descriptive. Frame them, after A-T5, as "logic languages" (a Wikipedia type)
and "text-processing languages" (the author's own filiation, *pilot* line 32), with the Wikipedia types kept as a
secondary facet, since Wikipedia has no such heading.

- *Fit*: A-G1 (inclusion); A-G2 (attachment to statements); A-T4 (no benchmark for withdrawn or discriminant-less
  claims); A-T5 and A-T8 (frames by type).
- *Cost*: the cells exist (244). The new cost is the statement links and the local benchmarks.

**Whose decision.** The register side is low-risk and fits the author's answers. Whether reading, text and logic
claims are normative claims of the specification, with discriminants, is specification text, frozen for now (the
A-T4 precedent). That part is the author's.

---

## Points in the records that this research could not confirm

- HOPL.info's typed relation vocabulary (*proposal* line 91; *resynthesis* reference 343): NOT VERIFIED. The site's TLS
  certificate had expired and was not bypassed.
- Lévénez's chart "en pause depuis 2022" (*proposal* line 208): the page says "Last update : January 18, 2022" (VERIFIED),
  but contains no statement of a pause.
- The Erlang silence, Acher's prototype and the memory-model zoo as precedents (*proposal* line 91): NOT VERIFIED here.
- Krippendorff's thresholds of .800 and .667: NOT VERIFIED (see A-G9).

## Sources

| # | Reference | DOI or URL | Status |
|---:|---|---|---|
| 1 | Stevens, S. S. (1946). On the theory of scales of measurement. *Science* 103(2684), 677–680. | 10.1126/science.103.2684.677 (copy read: courses.ie.bilkent.edu.tr) | VERIFIED (full text) |
| 2 | Cohen, J. (1960). A coefficient of agreement for nominal scales. *Educational and Psychological Measurement*. | 10.1177/001316446002000104 | RECORD-ONLY |
| 3 | Cohen, J. (1968). Weighted kappa: Nominal scale agreement provision for scaled disagreement or partial credit. *Psychological Bulletin* 70(4), 213–220. | 10.1037/h0026256 | VERIFIED (abstract) |
| 4 | Landis, J. R., Koch, G. G. (1977). The measurement of observer agreement for categorical data. *Biometrics* 33(1), 159–174. | 10.2307/2529310 | RECORD-ONLY (bands verified in secondary sources only: #6, #7) |
| 5 | Hayes, A. F., Krippendorff, K. (2007). Answering the call for a standard reliability measure for coding data. *Communication Methods and Measures* 1(1), 77–89. | 10.1080/19312450709336664 (copy read: asc.upenn.edu) | VERIFIED (full text) |
| 6 | McHugh, M. L. (2012). Interrater reliability: the kappa statistic. *Biochemia Medica*. | 10.11613/bm.2012.031 | VERIFIED (full text) |
| 7 | MRC Cognition and Brain Sciences Unit, statistics wiki, "FAQ/kappa/magnitude". | https://imaging.mrc-cbu.cam.ac.uk/statswiki/FAQ/kappa/magnitude | VERIFIED (secondary source) |
| 8 | Krippendorff, K. (2011). *Computing Krippendorff's Alpha-Reliability*. Annenberg School for Communication, University of Pennsylvania. | https://www.asc.upenn.edu/sites/default/files/2021-03/Computing%20Krippendorff%27s%20Alpha-Reliability.pdf | VERIFIED (full text) |
| 9 | Krippendorff, K. (2004). Reliability in content analysis: Some common misconceptions and recommendations. *Human Communication Research* 30(3). | 10.1111/j.1468-2958.2004.tb00738.x | RECORD-ONLY; the thresholds attributed to it NOT VERIFIED |
| 10 | Feinstein, A. R., Cicchetti, D. V. (1990). High agreement but low kappa: I. The problems of two paradoxes. *Journal of Clinical Epidemiology* 43(6), 543–549. | 10.1016/0895-4356(90)90158-l | RECORD-ONLY |
| 11 | Ganter, B., Wille, R. (1999). *Formal Concept Analysis: Mathematical Foundations*. Springer. | 10.1007/978-3-642-59830-2 | RECORD-ONLY |
| 12 | Ganter, B., Wille, R. (1989). Conceptual scaling. In *Applications of Combinatorics and Graph Theory to the Biological and Social Sciences*, IMA Volumes in Mathematics and its Applications, 139–167. | 10.1007/978-1-4684-6381-1_6 | RECORD-ONLY |
| 13 | Wille, R. (1982). Restructuring lattice theory: an approach based on hierarchies of concepts. In *Ordered Sets*. Springer. | 10.1007/978-94-009-7798-3_15 | RECORD-ONLY |
| 14 | Kaytoue, M., Kuznetsov, S. O., Napoli, A., Duplessis, S. Mining gene expression data with pattern structures in formal concept analysis. *Information Sciences* (OpenAlex dates it 2010). | 10.1016/j.ins.2010.07.007 (copy read: hal-00541100) | VERIFIED (full text) |
| 15 | Burmeister, P., Holzer, R. (2000). On the treatment of incomplete knowledge in formal concept analysis. LNCS, 385–398. | 10.1007/10722280_27 | RECORD-ONLY (content via #17) |
| 16 | Obiedkov, S. (2002). Modal logic for evaluating formulas in incomplete contexts. LNCS, 314–325. | 10.1007/3-540-45483-7_24 | RECORD-ONLY (content via #17) |
| 17 | Felde, M., Stumme, G. (2022). Interactive collaborative exploration using incomplete contexts. *Data & Knowledge Engineering* 143, 102104. | 10.1016/j.datak.2022.102104; arXiv:1908.08740 | VERIFIED (arXiv full text) |
| 18 | W3C. *PROV-O: The PROV Ontology*. Lebo, T., Sahoo, S., McGuinness, D. (eds.). W3C Recommendation 30 April 2013. | https://www.w3.org/TR/prov-o/ | VERIFIED (status, abstract, §3.2) |
| 19 | W3C. *PROV-DM: The PROV Data Model*. W3C Recommendation 30 April 2013. | https://www.w3.org/TR/prov-dm/ | VERIFIED (§5.2.1, §5.3.5, §5.5) |
| 20 | W3C. *Metadata Vocabulary for Tabular Data* (CSVW). W3C Recommendation 17 December 2015. | https://www.w3.org/TR/tabular-metadata/ | VERIFIED (status, abstract, §5.5) |
| 21 | Wilkinson, M. D., et al. (2016). The FAIR Guiding Principles for scientific data management and stewardship. *Scientific Data*. | 10.1038/sdata.2016.18 | VERIFIED (full text) |
| 22 | Valverde, S., Solé, R. V. (2015). Punctuated equilibrium in the large-scale evolution of programming languages. *Journal of the Royal Society Interface*. | 10.1098/rsif.2015.0249 (PMC4590513) | VERIFIED (full text) |
| 23 | Greenhill, S. J., Currie, T. E., Gray, R. D. (2009). Does horizontal transmission invalidate cultural phylogenies? *Proceedings of the Royal Society B* 276(1665), 2299–2306. | 10.1098/rspb.2008.1944 | VERIFIED (abstract). Not used for any answer: it finds Bayesian tree topologies "robust to realistic levels of borrowing" for human languages. It nuances the structure's line 207, that a single tree is "structurellement faux", which concerns A-G3 (set aside) |
| 24 | Hickey, R. (2020). A history of Clojure. *Proceedings of the ACM on Programming Languages* 4(HOPL). | 10.1145/3386321 | VERIFIED (abstract) |
| 25 | Steele, G. L., Gabriel, R. P. (1993). The evolution of Lisp. *ACM SIGPLAN Notices* (HOPL II). | 10.1145/155360.155373 | RECORD-ONLY |
| 26 | Armstrong, J. (2007). A history of Erlang. HOPL III. | 10.1145/1238844.1238850 | RECORD-ONLY |
| 27 | Bergin, T. J. (2007). A history of the history of programming languages. *Communications of the ACM*. | 10.1145/1230819.1230841 | RECORD-ONLY |
| 28 | Gotel, O. C. Z., Finkelstein, A. C. W. (1994). An analysis of the requirements traceability problem. IEEE International Conference on Requirements Engineering. | 10.1109/icre.1994.292398 (copy read: discovery.ucl.ac.uk) | VERIFIED (full text) |
| 29 | ISO/IEC/IEEE 29148:2018, Requirements engineering. | none | NOT VERIFIED |
| 30 | Nosek, B. A., Ebersole, C. R., DeHaven, A. C., Mellor, D. T. (2018). The preregistration revolution. *PNAS*. | 10.1073/pnas.1708274114 (PMC5856500) | VERIFIED (full text) |
| 31 | Lakatos, I. (1970). Falsification and the methodology of scientific research programmes. In *Criticism and the Growth of Knowledge*. | 10.1017/cbo9781139171434.009 | RECORD-ONLY |
| 32 | Jung, R., Jourdan, J.-H., Krebbers, R., Dreyer, D. RustBelt: securing the foundations of the Rust programming language. *PACMPL* 2(POPL) (OpenAlex dates it 27 December 2017). | 10.1145/3158154 | VERIFIED (abstract) |
| 33 | Hoffmann, J., Aehlig, K., Hofmann, M. (2012). Multivariate amortized resource analysis. *ACM TOPLAS* 34(3). | 10.1145/2362389.2362393 | VERIFIED (abstract) |
| 34 | Petersen, K., Feldt, R., Mujtaba, S., Mattsson, M. (2008). Systematic mapping studies in software engineering. EASE 2008. | 10.14236/ewic/ease2008.8 | VERIFIED (abstract) |
| 35 | Kitchenham, B., Charters, S. (2007). Guidelines for performing Systematic Literature Reviews in Software Engineering, EBSE-2007-01, version 2.3. | none (not in OpenAlex) | RECORD-ONLY (located by web search) |
| 36 | Kang, K. C., Cohen, S. G., Hess, J. A., Novak, W. E., Peterson, A. S. (1990). *Feature-Oriented Domain Analysis (FODA) Feasibility Study*. CMU/SEI. | 10.21236/ada235785 | RECORD-ONLY |
| 37 | Czarnecki, K., Eisenecker, U. W. (2000). *Generative Programming: Methods, Tools, and Applications*. Addison-Wesley. | none | RECORD-ONLY |
| 38 | Wikipedia. *List of programming languages by type*. Accessed 31 December 2026. | https://en.wikipedia.org/wiki/List_of_programming_languages_by_type | VERIFIED (table of contents, part of the body) |
| 39 | Wikidata. Property P737 "influenced by"; property P348 "software version identifier". Accessed 31 December 2026. | https://www.wikidata.org/wiki/Property:P737 ; https://www.wikidata.org/wiki/Property:P348 | VERIFIED |
| 40 | Rust RFC template, `0000-template.md`. | https://github.com/rust-lang/rfcs/blob/master/0000-template.md | VERIFIED |
| 41 | NISO. CRediT, Contributor Roles Taxonomy, ANSI/NISO Z39.104-2022. | https://credit.niso.org/ | VERIFIED (home page) |
| 42 | COPE. Position statement "Authorship and AI tools" (2023). | https://publicationethics.org/guidance/cope-position/authorship-and-ai-tools | NOT VERIFIED (403; secondary sources only) |
| 43 | Licence Ouverte / Open Licence 2.0 (Etalab). | `LICENSES/etalab-2.0.txt` in the repository | VERIFIED (local text) |
| 44 | Lévénez, É. *Computer Languages History*. | https://www.levenez.com/lang/ | VERIFIED (last-update line only) |
| 45 | Pigott, D. et al. HOPL.info, "taxandgenie". | https://hopl.info/taxandgenie.html | NOT VERIFIED (expired TLS certificate) |
