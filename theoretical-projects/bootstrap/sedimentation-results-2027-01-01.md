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

This record applies the [working protocol of #356](https://github.com/AntheaLiles/k7pl/blob/4dc3f279/theoretical-projects/sedimentation-protocol.md) to the questions of this study that it takes: B-1. An assistant did
the research on 1 January 2027, reading only. Its report is kept below as written, restricted to this study.

The outcomes are positions reached by the protocol, not decisions. Each stays a dated position until the global lot
ratifies it (VOC-2026-10-26-002), and the author can reopen it with a note. A narrowed question goes back to the author
in its narrower form. Nothing in `spec/` changes.

Commits read: `main` `4e4a401e`; #352 `ee7cc707`; #356 `4dc3f279`; #358 `18f0863b`; #350 branch at `dcd78272` (read, not changed). A locator `path:line` is on `main` unless
another commit is named; study files are cited relative to their study directory.

Conventions:

- *Fact*: observed in a file or a primary source, with its locator.
- *Interpretation*: a reading of facts.
- *Hypothesis*: a claim not yet checked.

Papers were checked on Crossref (title, authors, year, venue) and their abstracts on OpenAlex where quoted. A paper
whose content is not quoted was checked for existence only. Web pages of tools only date the state of an
implementation, under the citation rule of 27 December 2026.

### B-1 — Is the confinement of macro expansion a requirement of K7PL, and is the declared-reads profile kept?

- **Kind:** theory and mechanism, in the language (a language question, deposited by layer). Split: the
  deposit and the comparison are taken; making confinement a requirement for every expansion would change the
  chapter 3 passage (on `main` and on #352), so that word stays with the author.
- **Property (step 1):** an expansion (Phase 1) must give a program reproducible from its declared inputs, and the
  binding (hygiene) guarantees must hold whatever effect the expansion has. Layers: Phase 1 is a compile-time
  computation, not an execution of the K7PL program; it is compared with layer 3 (E = ∅) and layer 2 (effects,
  replay modulo the journal). Axis: **effects**, on which the inclusion of the layers inverts
  (`spec/Spec/C1/ReadingGuide.lean:178-183`).
- **Candidates (step 2):**
  1. *Confinement required for every expansion.* Fact: `main` still reads this way in two places:
     `spec/Spec/C6/CompilationProcess.lean:63-66` (macros run « dans le bac à sable du chapitre 3 » with
     « aucun effet sur le monde extérieur ») and `spec/Spec/C5/WhatAMacroDeclares.lean:85` (« $\varepsilon_{\mathrm{exp}}
     = \mathbf{1}$, est un lemme du bac à sable »).
  2. *Confinement as one profile among several.* Fact: `main` already says so in chapter 3,
     `spec/Spec/C3/OpenStructuresEffectsAndMetatheory.lean:139-141` (« Le confinement des macros, la signature des
     paquets et la vérification dynamique des contrats sont des stratégies possibles, non des mécanismes imposés par
     ce passage. »), and in chapter 5, `spec/Spec/C5/SpecialisedNotations.lean:304-306` (« Un profil peut retenir un
     confinement où $\mathcal{E} = \emptyset$ [...] Ce profil n'est toutefois pas imposé ici. »). On #352:
     `spec/Spec/C6/CompilationProcess.lean:78-81` (« Le confinement visé limite les lectures aux définitions en
     portée et les écritures à l'arbre construit. ») and `spec/Spec/C5/WhatAMacroDeclares.lean:94`
     (« La cible $\varepsilon_{\mathrm{exp}} = \mathbf{1}$ demande un lemme sur le confinement et la projection
     observée. »).
  3. *Declared reads.* Fact, #352 only: `spec/Spec/C5/WhatAMacroDeclares.lean:65` (« L'autre profil étudié autorise
     des lectures déclarées. Il doit les enregistrer et les rejouer. »), `:95` (« Ce profil demande un jugement
     séparé. »), `spec/Spec/C6/CompilationProcess.lean:81`, `spec/Spec/C5/SpecialisedNotations.lean:378`.
  - Literature, checked on Crossref and OpenAlex: Flatt 2002, "Composable and compilable macros: you want it
    when?", ICFP, doi:10.1145/581478.581486 (abstract: mingling compile-time and run-time values « breaks programming
    tools that must parse code without executing it »); Sheard and Peyton Jones 2002, "Template meta-programming for
    Haskell", doi:10.1145/581690.581691 (existence and abstract only; whether its splices may perform I/O was not
    checked in the full text); Mokhov, Mitchell and Peyton Jones 2018, "Build systems à la carte",
    doi:10.1145/3236774 (cited by #352 for the cache key); DeVito et al. 2013, Terra, doi:10.1145/2491956.2462166;
    Choudhury and Krishnaswami 2020, doi:10.1145/3408993 (the direction K7PL refuses).
  - Implementation evidence (dates a tool, proves nothing about K7PL): Lean 4 v4.34.0, the toolchain pinned on
    `main`, has `include_str`, which reads a file while elaborating (`src/lean/Init/Notation.lean:739-744`,
    `src/lean/Lean/Elab/BuiltinTerm.lean:437-445`, `IO.FS.readFile`). So a declared-read facility exists in the tool
    the specification is built with.
- **Hypotheses (step 3):** confinement: no effect; reads only the definitions in scope; writes only the tree;
  deterministic by construction; needs the confinement lemma and an observed projection, neither of which is proved.
  Declared reads: reads of files, network or clock, hence effects; needs the inputs identified, their provenance
  controlled, their replay (#352 `CompilationProcess.lean:81`), a cache key covering them (Mokhov et al. 2018), and
  the preservation of promised bindings (#352 `SpecialisedNotations.lean:378`).
- **Deposit and ascent (steps 4 and 5), axis: effects.** Interpretation (an analogy, because layers classify program
  fragments, not the compiler's work): the confined profile has E = ∅, so it matches the layer 3 instance. Declared
  reads need effects, which layer 3 refuses. By the recourse reading (`spec/Spec/C1/GerminalAxiomatics.lean:864-868`,
  « Ce qui n'entre par aucune des trois portes de terminaison [...] descend en couche 2 comme effet ou comme
  processus »), they sit in layer 2, with replay modulo the journal. That is the mode P4 gives layer 2, where
  non-determinism sources « sont des ressources injectées [...] et doivent être journalisées lorsqu'elles
  conditionnent le rejeu » (`spec/Spec/C1/Postulates.lean:166-172`). P4 speaks of « les exécutions de K7PL » (`:162`),
  so extending it to expansion is an interpretation. Ascent test on the effects axis: the declared-reads *process*
  cannot go up to layer 3; that would mean recovering purity by capture, which the axiomatics refuses
  (`GerminalAxiomatics.lean:810-825`). Its *product* can: a tree whose inputs are journaled and fixed at compile
  time, which P2's closure condition admits (`Postulates.lean:99`, « un indice _clos à la compilation_ est admis »).
  Both profiles pass in their own layer.
- **Prevalence (step 6):** no postulate excludes either profile. P3 does not require confinement, because it does
  not govern the cost of compilation (`Postulates.lean:231-233`). P4 is compatible with declared reads if they are
  journaled. No conflict with the layer axioms was found. Demonstrated: nothing. The confinement lemma is a target
  (#352 `WhatAMacroDeclares.lean:94`); the judgement for declared reads does not exist (#352 `:95`). Unmatched
  hypotheses: the confinement lemma and projection (profile 2); a separate judgement, replay and cache keys
  (profile 3). Parameterise rather than add: #352 writes declared reads as a *separate* judgement. One expansion
  judgement with ε_exp as a profile parameter (ε_exp = 1 for the confined instance, journaled reads for the other)
  would be a parameterisation. That is a hypothesis; it is not in `spec/`. Candidate 1 (required) changes `spec/`.
- **Evidence status (step 7):** argued assertions in `spec/`; nothing formalised or proved. The layer deposit is an
  interpretation.
- **Outcome (step 8): Narrowed.** Residual question for the author:
  - (a) Confinement is required for every expansion, and the declared-reads profile is dropped (changes chapters 3,
    5 and 6).
  - (b) Confinement is the default profile, like layer 3; declared reads are kept as a profile like layer 2, with a
    journal and replay; both are instances of one expansion judgement parameterised by ε_exp.
  - (c) Keep #352's text: both are strategies, and declared reads have a separate judgement.
- **Against #352:** agrees. #352 keeps both profiles and leaves the mechanism open; this adds a layer reading and a
  proposal to parameterise, and proposes no change to #352. One factual point for the bootstrap study: the
  « stratégies possibles » sentence is already on `main` (`C3/OpenStructuresEffectsAndMetatheory.lean:139-141`), so on
  `main` the inconsistency is between chapter 3 and `C5/SpecialisedNotations.lean:304-306` on one side and
  `C6/CompilationProcess.lean:63-66` and `C5/WhatAMacroDeclares.lean:85` on the other
  (`theoretical-projects/bootstrap/README.md:97-109` on #358 places the sentence under "On #352").

## Sources not checked, and limits

- Full text not read: Sheard and Peyton Jones 2002, so whether Template Haskell splices may perform I/O was not
  checked there.
