<!--
SPDX-FileCopyrightText: 2027 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Questions settled by sedimentation, 1 January 2027 (research record)

On 1 January 2027 the author asked that the questions choosing between theories, provenances, references and
mechanisms be researched and compared instead of being put to them:

> « Il y a de nombreuses questions me demandant de faire des choix entre des théories, des provenances, des
> références et des mécanismes => toutes ces questions doivent faire l'objet d'un travail de recherche et de
> comparaison et suivre la méthodologie de sédimentation. »

This record applies the [working protocol of #356](https://github.com/AntheaLiles/k7pl/blob/4dc3f279/theoretical-projects/sedimentation-protocol.md) to the questions of this study that it takes: F-ARB-09, F-ARB-10, F-ARB-12, F-ARB-13, F-ARB-14, F-ARB-15. An assistant did
the research on 1 January 2027, reading only. Its report is kept below as written, restricted to this study.

The outcomes are positions reached by the protocol, not decisions. Each stays a dated position until the global lot
ratifies it (VOC-2026-10-26-002), and the author can reopen it with a note. A narrowed question goes back to the author
in its narrower form. Nothing in `spec/` changes.

Commits read: `main` `4e4a401e`; #352 `ee7cc707`; #356 `4dc3f279`; #363 `340f9198`. A locator `path:line` is on `main` unless
another commit is named; study files are cited relative to their study directory.

Conventions:

- *Fact*: observed in a file or a primary source, with its locator.
- *Interpretation*: a reading of facts.
- *Hypothesis*: a claim not yet checked.

Papers were checked on Crossref (title, authors, year, venue) and their abstracts on OpenAlex where quoted. A paper
whose content is not quoted was checked for existence only. Web pages of tools only date the state of an
implementation, under the citation rule of 27 December 2026.

### F-ARB-09 — The matrix of configurations, in place of the four reports' taxonomies

- **Kind:** mechanism outside the language (study design). Constraints: the answers to F-ARB-01, F-ARB-02, F-ARB-07
  and F-ARB-11 (`theoretical-projects/usability/README.md:183-188` on #363).
- **Property (step 1):** every evaluation must name its configuration so that each conclusion can be attributed
  (the construct measured, allowed and forbidden conclusions). It must measure assisted performance and autonomous
  understanding separately, with no fused score (F-ARB-01), evaluate only complete surfaces (F-ARB-02), and use as
  controls micro-variants that differ by one trait (F-ARB-07).
- **Candidates (step 2):** adopt / amend / reject the matrix (`usability-framing-synthesis-2026-12-27.md:97-107`). The
  four reports' taxonomies cannot be compared: the reports are not available (F-P2, README:184), and the synthesis
  says their taxonomies diverge (`:51-53`).
- **Hypotheses (step 3):** seven rows, from notation alone to the full ecosystem. Row 4 is bound to the current
  surface, « périmètre actuel des sept codes » (`:104`). The REPL and LSP rows are « absente des artefacts actuels »
  (`:105-106`). No row carries the trait varied between micro-variants.
- **Author's invariants (replacing steps 4 and 5):** rejecting the matrix would lose the attribution F-ARB-01 needs
  (`:109` shows why), so it is out. Adopting it as is conflicts with F-ARB-02 (row 4 is bound to the current seven
  codes) and lacks F-ARB-07's factor, so it is out too. Amending survives.
- **Prevalence (step 6):** no postulate bears on it. The synthesis calls the matrix « une construction originale »
  (`:97`); that was not searched, and per G-24 it should not be claimed.
- **Evidence status (step 7):** argued design; no study run.
- **Outcome (step 8): Settled, amend.** Deciding step: 4-5 (author's answers). The amendment:
  1. Row 4 covers the complete surface as #335 fixes it, not the seven current codes (F-ARB-02).
  2. The micro-variant (the one trait varied) is crossed with every row (F-ARB-07).
  3. Each row is labelled as a measure of assisted performance or of autonomous understanding, never fused
     (F-ARB-01).
  4. The REPL and LSP rows stay conditional on F-ARB-08.
- **Against #352:** not relevant.

---

### F-ARB-10 — The combination of WDA, SRK, ISO 9241-210 and ISO 9241-11 as an original construction

- **Kind:** provenance and reference.
- **Property (step 1):** the frame must be cited with its precedents; an originality claim needs a sourced search
  (#352 `wiki/calculi-foundations-execution-plan.md:148-149`).
- **Candidates (step 2):** validate / reject the claim in `usability-framing-synthesis-2026-12-27.md:161` (« est une
  construction originale du volet 1, à valider comme telle »). Precedents found (Crossref; abstracts on OpenAlex):
  - Rasmussen 1983, "Skills, rules, and knowledge; signals, signs, and symbols [...]", IEEE TSMC,
    doi:10.1109/tsmc.1983.6313160.
  - Vicente and Rasmussen 1992, "Ecological interface design: theoretical foundations", IEEE TSMC,
    doi:10.1109/21.156574. Abstract: EID « is based on the skills, rules, and knowledge taxonomy of cognitive
    control ».
  - McIlroy and Stanton 2015, "Ecological Interface Design Two Decades On: Whatever Happened to the SRK Taxonomy?",
    IEEE THMS, doi:10.1109/thms.2014.2369372. Abstract: the method has « two fundamental components », is often
    « supplemented with other phases of the cognitive work analysis », and « 40% of reviewed applications do not
    cite » SRK.
  - Revell et al. 2017, "User Centered Ecological Interface Design (UCEID): A Novel Method [...]",
    doi:10.1007/978-3-319-73888-8_77, and Revell et al. 2018, "UCEID - The Best of Both Worlds: Combining Ecological
    Interface Design with User Centered Design [...]", doi:10.1007/978-3-319-93885-1_44. Titles and authors checked;
    no abstract on OpenAlex, full text not read, so whether they cite ISO 9241-210 is unchecked.
  - ISO 9241-210:2019 and ISO 9241-11:2018: not checked (ISO catalogue unreachable, see below).
- **Hypotheses (step 3):** EID and CWA were built for « complex human-machine systems » (Vicente and Rasmussen 1992,
  abstract). A study of lexicography (lexemes, syntax, sugar; the note to F-ARB-07) is another domain, so the
  transfer of WDA to a notation is an unmatched hypothesis.
- **Deposit:** the provenance working hypothesis. The WDA and SRK pair is EID's own foundation; EID combined with
  user-centred design is published as UCEID.
- **Prevalence (step 6):** the originality label fails for the WDA and SRK pair (1992) and, by title, for EID with
  user-centred design (2017, 2018). What may remain new, the application to a programming language and the set of
  ISO 9241-11 outcome measures, was not searched to exhaustion and cannot be claimed. The frame itself depends on
  F-ARB-16 (audience), which is open.
- **Evidence status (step 7):** literature, partly read (abstracts); ISO texts unchecked.
- **Outcome (step 8): Narrowed.** The "original" label is out (step 2). Residual question:
  - (a) Validate the combination as the study's frame, cited as an application of EID and user-centred design to a
    notation, not as original.
  - (b) Keep only ISO 9241-11 outcome measures for the lexicographic micro-variant comparisons; defer WDA and SRK
    until tooled surfaces exist.
  - (c) Reject the combination.
- **Against #352:** agrees with #352's rule against asserting nonexistence.

---

### F-ARB-12 — Retention delays and spacing

- **Kind:** mechanism outside the language (study design). Depends on F-ARB-03 and F-ARB-06, which are open.
- **Property (step 1):** retention must be measured at a delay declared before collection, and the spacing of
  training must be set relative to that delay.
- **Candidates (step 2):** fixed delays (one week and one month are only examples in the synthesis, `:61-63`);
  « calibrer en pilote » (`:137`); spacing as a function of the declared retention interval. Literature (Crossref;
  abstracts on OpenAlex):
  - Cepeda, Pashler, Vul, Wixted and Rohrer 2006, Psychological Bulletin, doi:10.1037/0033-2909.132.3.354:
    « the ISI producing maximal retention increased as retention interval increased ».
  - Cepeda, Vul, Rohrer, Wixted and Pashler 2008, "Spacing Effects in Learning: A Temporal Ridgeline of Optimal
    Retention", Psychological Science, doi:10.1111/j.1467-9280.2008.02209.x: « the optimal gap declined from about
    20 to 40% of a 1-week test delay to about 5 to 10% of a 1-year test delay ».
  - Arthur, Bennett, Stanush and McNelly 1998, Human Performance, doi:10.1207/s15327043hup1101_3: skill loss from
    d = -0.01 right after training to d = -1.4 after more than 365 days of non-use; « cognitive, artificial, and
    accuracy-based tasks » lose more.
  - Leppänen, Leinonen and Hellas 2016, "Pauses and spacing in learning to program", doi:10.1145/2999541.2999549
    (OpenAlex; observational, about students' own pauses).
- **Hypotheses (step 3):** Cepeda's results are on verbal recall of facts. Transfer to a programming notation is an
  unmatched hypothesis; the synthesis already says so (`:137`).
- **Author's invariants (replacing steps 4 and 5):** F-ARB-02 defers any pilot until a surface is complete. F-ARB-07
  requires the same delays across micro-variants. F-ARB-01 requires retention reported for both targets separately.
- **Prevalence (step 6):** parameterise rather than fix: set spacing as a proportion of the declared retention
  interval, calibrated in the pilot, rather than as absolute numbers.
- **Evidence status (step 7):** literature results with hypotheses unmatched (an obligation for the pilot).
- **Outcome (step 8): Narrowed.** The mechanism (spacing relative to the declared retention interval, calibrated in
  the pilot) survives. Residual question, which retention horizon the study declares:
  - (a) One short horizon (about a week).
  - (b) A short and a long horizon (a week, and a month or more).
  - (c) A long horizon only.
- **Against #352:** not relevant.

---

### F-ARB-13 — Training as four measured components (dose, content, delay, retention)

- **Kind:** mechanism outside the language (study design). Depends on F-ARB-03 (manipulated or fixed training), which
  is open.
- **Property (step 1):** training must be reproducible across cohorts and versions, and must not be confounded with
  the trait varied between micro-variants.
- **Candidates (step 2):** adopt / amend (`usability-framing-synthesis-2026-12-27.md:127-133`). Literature: Bellg et al.
  2004, "Enhancing Treatment Fidelity in Health Behavior Change Studies [...]", Health Psychology,
  doi:10.1037/0278-6133.23.5.443 (Crossref; abstract: recommendations cover « study design, provider training,
  treatment delivery, treatment receipt, and enactment of treatment skills »); Arthur et al. 1998 (above); Salas,
  Tannenbaum, Kraiger and Smith-Jentsch 2012, "The Science of Training and Development in Organizations",
  doi:10.1177/1529100612436661 (existence only).
- **Hypotheses (step 3):** dose already includes what was received (« exercices tentés et réussis et quantité de retour
  reçu », `:129`), and gate one plans « fidélité du traitement, dose reçue » (`:369`). Retention is measured by a
  deferred task (`:133`): it is an outcome, not a property of the training delivered.
- **Author's invariants (replacing steps 4 and 5):** F-ARB-07: if training content differs between micro-variants in
  more than the varied trait, training confounds the trait. F-ARB-01: retention must be reported for both targets
  separately. Adopting the four components as worded leaves both points open, so only an amendment survives.
- **Prevalence (step 6):** no postulate bears on it. The amendment follows Bellg et al.'s split between delivery and
  receipt, and parameterises the existing components rather than adding new ones.
- **Evidence status (step 7):** argued design, with a literature framework whose hypotheses (health-behaviour
  interventions) are not matched.
- **Outcome (step 8): Settled, amend.** Deciding step: 4-5 (author's answers). The amendment:
  1. Separate the treatment parameters (dose delivered and received, content, delay) from the outcome (retention at a
     declared delay).
  2. Keep training content isomorphic across micro-variants except for the varied trait.
  3. Report retention for each F-ARB-01 target.
  F-ARB-03 stays with the author; both of its options fit.
- **Against #352:** not relevant.

---

### F-ARB-14 — The three transposed propositions (BASIC, COBOL, Lisp)

- **Kind:** mechanism outside the language (study design), with provenance claims behind each proposition.
- **Property (step 1):** each proposition must be a measurement rule compatible with the author's answers. The
  historical claims behind it must be sourced.
- **Candidates (step 2):** BASIC (`usability-framing-synthesis-2026-12-27.md:199`): two proportions (a first correct
  artefact; a correct prediction and trace with no machine feedback) « rapportées sans fusion ». COBOL (`:219`):
  items of false transparency, with prediction accuracy before feedback and confidence item by item. Lisp (`:237`):
  any claim about learning time names the population, dose, environment, sub-language, help, tasks, « seuil de
  réussite arrêté avant collecte », retention and transfer, « faute de quoi elle reste un dire ». Sources behind
  them, checked for existence on Crossref (the figures quoted in the synthesis were not checked in the full texts):
  Bayman and Mayer 1983, CACM, doi:10.1145/358172.358408; Putnam, Sleeman, Baxter and Kuspa 1986, JECR,
  doi:10.2190/fgn9-dj2f-86v8-3fau; Sammet 1978, "The early history of COBOL", HOPL, doi:10.1145/800025.1198367;
  Hofmeister, Siegmund and Holt 2017, SANER, doi:10.1109/saner.2017.7884623; Sime, Green and Guest 1977, IJMMS,
  doi:10.1016/s0020-7373(77)80045-x; Pea and Kurland 1984, New Ideas in Psychology,
  doi:10.1016/0732-118x(84)90018-7.
- **Hypotheses (step 3):** BASIC needs two separate measures. COBOL needs lexical items whose ordinary meaning
  misleads. Lisp needs a threshold fixed before collection.
- **Author's invariants (replacing steps 4 and 5):** BASIC is F-ARB-01 exactly (two measures, no fusion). COBOL is
  about lexemes' ordinary meaning, the lexicography of F-ARB-07, and uses a prediction probe compatible with
  F-ARB-11. Lisp is a reporting rule compatible with F-ARB-13. Its threshold clause depends on F-ARB-06: under the
  descriptive option, with no thresholds, that clause is void. All three wait for a complete surface (F-ARB-02).
  None is excluded.
- **Prevalence (step 6):** no postulate bears on them. The propositions do not depend on the exact figures behind
  them; those figures stay unchecked.
- **Evidence status (step 7):** argued design; sources checked for existence only.
- **Outcome (step 8): Settled, adopt all three.** Deciding step: 4-5 (author's answers). Lisp's threshold clause
  follows F-ARB-06, and the timing of all three follows F-ARB-02.
- **Against #352:** not relevant.

---

### F-ARB-15 — The gated sequence and the ranking of the ten mechanisms

- **Kind:** mechanism outside the language (study design). F-ARB-01, which gates it, is answered.
- **Property (step 1):** the gates and the ranked mechanisms must respect the answers to F-ARB-01, F-ARB-02, F-ARB-07
  and F-ARB-11, and the decided diagnostic design Q-ERR-002 D (`theoretical-projects/usability/README.md:95` on
  #363).
- **Candidates (step 2):** adopt / amend (`usability-framing-synthesis-2026-12-27.md:241-285` for the ranks,
  `:365-381` for the gates, `:346-362` for the diagram).
- **Hypotheses (step 3) and author's invariants (replacing steps 4 and 5):**
  - Rank 2, « périmètre de passation limité aux surfaces réelles » (`:249-251`), evaluates the seven current codes
    now, against F-ARB-02. The study itself notes that "real" should follow #335's statuses, not P3 (README:119).
  - Rank 1's factorial plan crosses cohort and configuration (`:245-247`) but not the micro-variant, which F-ARB-07
    requires. Its « la combinaison est une construction originale » is unsearched.
  - F-ARB-11 adopts the SAGAT-type probe, whose place in the gates depends on F-ARB-05 (open); the gates do not
    yet place it.
  - The diagram's « Arrêt, aucun score global » (`:362`) matches F-ARB-01.
  - Rank 5 is « Partly against Q-ERR-002 D » (README:123).
  - Rank 6 is conditional on a test artefact (F-ARB-08, open).
  Adopting as is conflicts with F-ARB-02 and F-ARB-07, so amending survives.
- **Prevalence (step 6):** no postulate bears on it. The ranking depends on the amended items, so it must be redone
  after the amendment.
- **Evidence status (step 7):** argued design; no study run.
- **Outcome (step 8): Settled, amend.** Deciding step: 4-5 (author's answers). The amendment:
  1. Rank 2 and gate one evaluate complete surfaces as #335 fixes them.
  2. Rank 1 adds the micro-variant factor and drops the originality claim unless it is sourced.
  3. The SAGAT-type probe is inserted, at the place F-ARB-05 sets.
  4. Rank 5 becomes only a variable the author opens, given Q-ERR-002 D.
  5. Rank 6 follows F-ARB-08.
  6. The ranking is redone after these changes.
- **Against #352:** not relevant.

## Sources not checked, and limits

- ISO 9241-11:2018 and ISO 9241-210:2019: iso.org answered with a Cloudflare challenge, which was not bypassed.
- Full texts not read: UCEID 2017 and 2018 (whether they cite ISO 9241-210); Salas et al. 2012; and the usability
  history papers (Bayman and Mayer 1983, Putnam et al. 1986, Sammet 1978, Hofmeister et al. 2017, Sime et al. 1977,
  Pea and Kurland 1984), so the figures the synthesis quotes from them are unchecked.
