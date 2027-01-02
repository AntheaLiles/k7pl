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

This record applies the [working protocol of #356](https://github.com/AntheaLiles/k7pl/blob/4dc3f279/theoretical-projects/sedimentation-protocol.md) to the questions of this study that it takes: E-6, E-7, E-14, E-16. An assistant did
the research on 1 January 2027, reading only. Its report is kept below as written, restricted to this study.

The outcomes are positions reached by the protocol, not decisions. Each stays a dated position until the global lot
ratifies it (VOC-2026-10-26-002), and the author can reopen it with a note. A narrowed question goes back to the author
in its narrower form. Nothing in `spec/` changes.

Commits read: `main` `4e4a401e`; #352 `ee7cc707`; #356 `4dc3f279`; #359 `79b4a38c`. A locator `path:line` is on `main` unless
another commit is named; study files are cited relative to their study directory.

Conventions:

- *Fact*: observed in a file or a primary source, with its locator.
- *Interpretation*: a reading of facts.
- *Hypothesis*: a claim not yet checked.

Papers were checked on Crossref (title, authors, year, venue) and their abstracts on OpenAlex where quoted. A paper
whose content is not quoted was checked for existence only. Web pages of tools only date the state of an
implementation, under the citation rule of 27 December 2026.

### E-6 — Form of a participation token

- **Kind:** mechanism outside the language (platform). Conditional on E-1 and E-5, which stay with the author; the
  comparison below holds in both readings of E-1 (monetary instruments excluded, or introduced by phases).
- **Property (step 1):** if a participation token exists, vote weight must not follow a balance, the issuer must
  not capture the vote, and the token must be issued against evaluated contributions.
- **Candidates (step 2):** bicameral form and sequential form, both in
  `theoretical-projects/platform/state-of-art-comparison-2026-12-28.md:50` on #359 (« Forme bicamérale : chambre du
  jeton pour le trésor et les paramètres économiques [...] chambre de la réputation contextuelle pour le domaine
  [...]. Forme séquentielle : jeton de participation émis contre contribution évaluée, cessibilité différée,
  conversion en crédits d'hébergement ou en jeton d'usage lorsque le puits existe. Les deux formes se combinent
  [...] »); the combined form (same line); and the intent note's derived right
  (`intent-note-2026-12-28.md:33`, « un droit dérivé non cessible, délégable par procuration bornée, émis par
  critères publics contre artefacts évalués »), which is the sequential form cut before transferability.
  Literature: Weyl, Ohlhaver and Buterin 2022, "Decentralized Society: Finding Web3's Soul", SSRN,
  doi:10.2139/ssrn.4105763 (Crossref; a proposal of non-transferable tokens, not an evaluation); Douceur 2002,
  "The Sybil Attack", doi:10.1007/3-540-45748-8_24 (Crossref; title only, no abstract available on OpenAlex).
- **Hypotheses (step 3):** bicameral: a chamber weighted by a transferable balance that governs the treasury.
  Sequential: issuance against evaluation; transferability deferred until a demand sink exists. Both presuppose
  E-5 ≠ "never".
- **Author's invariants (replacing steps 4 and 5):** `intent-note-2026-12-28.md:33` (« aucune vérité par le solde.
  Le vote naît de l'évaluation contestable des œuvres, jamais d'un avoir. »); `initial-framing-2026-12-28.md:202`
  (« vote par réputation contextuelle, pas par solde »); `author-notes-integration-2026-12-28.md:50` (the derived
  vote right is « non cessible, délégation bornée » and governs « gouvernance de domaine et de trésor »); under the
  exclusion reading of E-1, `intent-note-2026-12-28.md:21` (« aucun jeton cessible »); under the phases reading,
  `initial-framing-2026-12-28.md:158` (« le jeton, s'il existe, naît de ce marché, pas avant lui ») and
  `author-notes-integration-2026-12-28.md:54` (« charge de preuve à établir avant émission »). Caveat: the intent
  note calls everything not marked as an author arbitration « proposition argumentée sur sources » (`:21`); these
  principles are used as invariants because the research brief named the intent note, and because the same principle
  appears in the author's own framing (`initial-framing-2026-12-28.md:25`, « cadrage d'auteur »).
  The bicameral form fails: its token chamber weights votes by balance and governs the treasury, against `:33`,
  `:202` and `:50`, in both readings of E-1. The combined form inherits that chamber and fails too. The sequential
  form survives. Under exclusion it is cut to the non-transferable derived right; under phases its transferability
  waits for a demand sink.
- **Prevalence (step 6):** no postulate bears on it. Demonstrated: nothing (the literature named gives proposals and a
  threat model, not results on this form). Unmatched: Sybil resistance of the public issuance criteria (the
  intent note's fifth principle takes it as a test, not a result). Parameterise rather than add: the sequential
  form is one form with a transferability phase as its parameter; the bicameral form adds a chamber.
- **Evidence status (step 7):** argued design assertions; nothing formalised or tested.
- **Outcome (step 8): Settled, sequential form, conditional.** Deciding step: 4-5 (author's invariants, « aucune
  vérité par le solde »). It applies only if E-5 is not "never". Under E-1 exclusion it is the non-transferable
  derived right of `intent-note-2026-12-28.md:33`. E-1 and E-5 remain the author's.
- **Against #352:** not relevant.

---

### E-7 — Weight and delegation of votes

- **Kind:** mechanism outside the language (platform), conditional on E-1 and E-5 for the balance option.
- **Property (step 1):** vote weight must come from contestable evaluation of works, never from holdings. Delegation
  must not concentrate influence and must end when the delegate falls silent.
- **Candidates (step 2):** contextual reputation / reputation and seniority / share capped at the balance, with
  decay and caps per delegate (`theoretical-projects/platform/README.md:111` on #359; `initial-framing-2026-12-28.md:229`,
  « poids du vote : réputation contextuelle seule, réputation et ancienneté, ou part limitée au solde »).
  Literature, checked on Crossref, abstracts on OpenAlex: Boldi, Bonchi, Castillo and Vigna 2011, "Viscous
  democracy for social networks", CACM, doi:10.1145/1953122.1953154 (only a one-sentence abstract; its damping
  mechanism was not checked in the full text); Kahng, Mackenzie and Procaccia 2021, "Liquid Democracy: An
  Algorithmic Perspective", JAIR, doi:10.1613/jair.1.12261 (abstract: « local delegation mechanisms [...] cannot
  provide the foregoing guarantee » of outperforming direct voting; model with two alternatives, one correct);
  Gölz, Kahng, Mackenzie and Procaccia 2021, "The Fluid Mechanics of Liquid Democracy", ACM TEAC,
  doi:10.1145/3485012 (abstract: « a small subset of agents may gain massive influence »; they minimise « the maximum
  number of votes entrusted to any agent »).
- **Hypotheses (step 3):** the balance option needs a balance (a token). Seniority needs a start date. Caps per
  delegate bound the weight any one agent holds (the aim of Gölz et al., reached there by multiple delegation
  options, not caps).
- **Author's invariants (replacing steps 4 and 5):** `intent-note-2026-12-28.md:33` (no truth by balance);
  `initial-framing-2026-12-28.md:202`; `intent-note-2026-12-28.md:53` (delegation « par domaine, à un saut,
  plafonnée par délégué, révocable, expirante, motifs signés, inactivation après silence prolongé »; advancement
  « jamais une ancienneté seule ni un avoir »). The balance option fails (balance); under E-1 exclusion it also has
  nothing to count. Reputation with seniority is not excluded by the text: `:53` excludes seniority *alone*, and
  for advancement rather than vote weight (extending it to votes is an interpretation). The weighting by seniority
  is listed as open in `author-projects-integration-2026-12-28.md:59` and as an author arbitration in
  `intent-note-2026-12-28.md:107`.
- **Prevalence (step 6):** no postulate bears on it. Demonstrated: the literature documents concentration (Gölz et al.)
  and the limits of local mechanisms (Kahng et al.) in its own models; it does not show that one-hop delegation
  with caps is optimal (unmatched hypotheses). Parameterise: the delegation bounds are parameters (cap, decay rate,
  proxy duration, silence threshold) whose values `intent-note-2026-12-28.md:107` leaves to the author.
- **Evidence status (step 7):** argued design assertions; literature results with hypotheses unmatched.
- **Outcome (step 8): Narrowed.** The balance option is out (deciding step 4-5). Residual question:
  - (a) Contextual reputation alone, per domain.
  - (b) Contextual reputation plus seniority counted from evaluated artefacts, never seniority alone.
  The delegation bounds of `intent-note-2026-12-28.md:53` stay as invariants; their values are the author's.
- **Against #352:** not relevant.

---

### E-14 — First execution target: WebAssembly or verified native

- **Kind:** mechanism, partly in the language. Taken: the deposit by layer and the comparison. Left to the author:
  any choice written into `spec/`, which currently imposes none (`spec/Spec/C4/SystemScale.lean:358-364`, « Aucune
  n'est imposée ici. »).
- **Property (step 1):** the first target must carry each layer's guarantees: layer 3 deterministic by construction,
  layer 2 replay modulo the journal, layer 1 linear capabilities and fibres for asynchronous FFI. It must hide no
  execution cost (P3). Bit-level replay is conformance to a profile Π that includes « la chaîne de compilation,
  l'architecture, le modèle mémoire et le mode d'arrondi » (`spec/Spec/C1/Postulates.lean:175-180`). Axes:
  **concurrency** (fibrilles and fibres) and **resources** (layer 1 linearity).
- **Candidates (step 2):**
  - WebAssembly. WebAssembly Core Specification "WebAssembly 3.0 (2026-12-11)", editor Andreas Rossberg
    (webassembly.github.io/spec/core, read 2027-01-01). Its Profiles appendix defines a deterministic profile:
    « All NaN values generated by floating-point instructions are canonical and positive. All relaxed vector
    instructions have a fixed behaviour that does not depend on the implementation. »; memory.grow and table.grow
    « technically remain non-deterministic, in order to be able to indicate resource exhaustion ». W3C TR: "WebAssembly
    Core Specification" 1.0 is a W3C Recommendation of 5 December 2019; the wasm-core-2 document is a Candidate
    Recommendation Draft of 11 December 2026 that carries the 3.0 change history. The Stack Switching proposal is in
    Phase 3 (WebAssembly/proposals README, read 2027-01-01). Papers (Crossref): Haas et al. 2017, PLDI,
    doi:10.1145/3062341.3062363; Watt 2018, "Mechanising and verifying the WebAssembly specification", CPP,
    doi:10.1145/3167082; Watt et al. 2021, "Two Mechanisations of WebAssembly 1.0", FM,
    doi:10.1007/978-3-030-90870-6_4; Fitzgibbons et al. 2024, RichWasm, doi:10.1145/3656444; Phipps-Costin et al.
    2023, WasmFX, doi:10.1145/3622814.
  - Verified native. Leroy 2009, "Formal verification of a realistic compiler", CACM, doi:10.1145/1538788.1538814;
    Kumar et al. 2014, CakeML, POPL, doi:10.1145/2535838.2535841 (both Crossref). CompCertELF is cited by the
    specification (`spec/Spec/C6/WhatTheSolverReturns.lean:446-447`); not rechecked here.
  - Repository facts: no K7PL compiler or interpreter exists (`theoretical-projects/platform/README.md:83` on #359).
    The specification says nothing establishes that lowering to MLIR preserves what chapter 1 posits
    (`spec/Spec/C6/WhatTheSolverReturns.lean:440-444`), and that the document « ne paie pas ce coût et doit le dire »
    (`:449-450`).
- **Hypotheses (step 3):** Wasm: linear memory, structured control, no stack switching in the 3.0 core, deterministic
  profile available, engine costs (bounds checks, tiered compilation) outside the K7PL compiler's accounting.
  Verified native: a verified K7PL compiler and a preservation theorem for lowering, neither of which exists; one Π
  per architecture.
- **Deposit and ascent (steps 4 and 5), axes: concurrency and resources.** Layers 3 and 2 run as fibrilles, stackless
  state machines, « le régime par défaut des couches 2 et 3, compatible WebAssembly »
  (`spec/Spec/C4/LocalScale.lean:183-184`, an argued assertion). So Wasm covers them, and the deterministic profile
  supports cross-architecture bit-level replay of floating point under P4. Interpretation: the non-determinism
  left in memory.grow is resource exhaustion, a failure, which P4 journals in layer 1. Layer 1 fibres have their
  own stack, allocated with `mmap`, for asynchronous FFI (`LocalScale.lean:185-187`). They have no counterpart in
  the Wasm 3.0 core; stack switching is in Phase 3. The specification argues that layer 1 discipline could reach
  a Wasm-family target through RichWasm and WasmFX (`WhatTheSolverReturns.lean:421-430`), but those are research
  extensions, not the standard: an unmatched hypothesis. Ascent: a first target split by layer (Wasm for layers 2
  and 3, native for the layer 1 boundary) is consistent with the inclusion on the concurrency axis. A Wasm-only
  target would have to emulate layer 1 fibres (hypothesis, unchecked).
- **Prevalence (step 6):** no postulate excludes either target. P3 on Wasm: engine costs are not carried by the K7PL
  compiler, an unmatched hypothesis. P4: both targets fit as instances of Π. Demonstrated: Wasm has mechanised
  semantics (Watt 2018; Watt et al. 2021) and a normative 3.0 specification; verified native compilers exist for
  C and ML, but nothing exists for K7PL, and the lowering theorem is missing. Parameterise: the target is a
  parameter of Π, as `SystemScale.lean:358-364` already leaves it.
- **Evidence status (step 7):** argued assertions (`LocalScale.lean:183-184`); no compiler; no formalised property.
- **Outcome (step 8): Narrowed.** Residual question for the author (any choice written into `spec/` is theirs):
  - (a) WebAssembly first, for layers 2 and 3 only; layer 1 (fibres, FFI) deferred to a native target.
  - (b) Verified native first, for all layers, after a preservation theorem for lowering.
  - (c) No first target named in `spec/` until a K7PL compiler exists (the current text).
- **Against #352:** agrees. #352 keeps « Aucune n'est imposée ici » (`spec/Spec/C4/SystemScale.lean:407-409` on #352)
  and « compatible WebAssembly » (`spec/Spec/C4/LocalScale.lean:199` on #352).

---

### E-16 — Anchoring or settlement layer

- **Kind:** mechanism outside the language (platform). The settlement part depends on E-1 (the author's).
- **Property (step 1):** periodic anchoring of proof roots must give third parties a verifiable order and time, with
  portable proofs, a measurable cost and a bounded exit cost, and no chain of its own.
- **Candidates (step 2):** (1) trusted time-stamping by several RFC 3161 authorities (Adams, Cain, Pinkas and
  Zuccherato 2001, RFC 3161, doi:10.17487/rfc3161); (2) publication of hash roots in a widely witnessed medium
  (Haber and Stornetta 1991, "How to time-stamp a digital document", Journal of Cryptology,
  doi:10.1007/bf00196791); (3) an append-only transparency log with monitors (Laurie, Messeri and Stradling 2021,
  RFC 9162, doi:10.17487/rfc9162; Laurie 2014, "Certificate transparency", CACM, doi:10.1145/2659897); Sigstore
  (Newman, Meyers and Torres-Arias 2022, CCS, doi:10.1145/3548606.3560596), which the repository already uses for
  the specification PDF (`theoretical-projects/platform/README.md:87` on #359); (4) anchoring the log root in an
  established public chain, not one of its own; (5) settlement of escrows and credits on the best-rated layer
  (`initial-framing-2026-12-28.md:182`). All DOIs checked on Crossref.
- **Hypotheses (step 3):** (1) trust in the authorities' keys, reduced by using several; (2) a widely witnessed
  publication; (3) honest monitors, or gossip between them; (4) fees, finality, data availability, exit;
  (5) payments, hence a monetary instrument.
- **Author's invariants (replacing steps 4 and 5):** `intent-note-2026-12-28.md:47` (no « chaîne propre »);
  `:63` (anchoring chosen « comme service aux critères mesurables, coût, finalité, disponibilité des données,
  portabilité des preuves, coût de sortie, sans idéologie de Layer 1 et sans chaîne propre »; the attestation is the
  base primitive); `:103` (the pilot tests the whole chain « avant tout choix de couche d'ancrage »);
  `initial-framing-2026-12-28.md:182` (« Chaque temps conserve la possibilité de changer de couche sans perdre
  l'historique »). Candidate (5) needs payments: under E-1 exclusion (`intent-note-2026-12-28.md:21`, no credit, no
  market) it is vacuous; under phases it is a monetary question for E-1 (the MiCA statement in
  `initial-framing-2026-12-28.md:176` was not checked on EUR-Lex).
- **Prevalence (step 6):** no postulate bears on it. Demonstrated: the literature results on time-stamping and
  transparency logs, under their own trust hypotheses. Nothing exists on the platform to test them. Parameterise: an
  anchoring interface with interchangeable backends satisfies the portability invariant (`:182`) without adding
  a chosen layer.
- **Evidence status (step 7):** literature results with hypotheses partly matched; design assertions.
- **Outcome (step 8): Narrowed; the choice waits for the pilot gate** (`intent-note-2026-12-28.md:103`). Residual
  question, to be asked after the pilot:
  - (a) Several independent RFC 3161 authorities, plus the transparency log.
  - (b) Periodic anchoring of the log root in one established public chain.
  - (c) Both, behind one anchoring interface with swappable backends.
  Settlement goes to E-1.
- **Against #352:** not relevant.

## Sources not checked, and limits

- EUR-Lex for MiCA (`initial-framing-2026-12-28.md:176`).
- Platform claims from 2026 that the notes link to websites only: the Optimism citizens' house pause
  (`intent-note-2026-12-28.md:33`), the Aave and Cardano delegation failures (`:53`), the DAO concentration figure
  « dix-sept systèmes sur vingt et un » (`state-of-art-comparison-2026-12-28.md:46`), Solana Alpenglow, Mina, Radicle.
- Full texts not read: Boldi et al. 2011 (damping mechanism); Douceur 2002 (no abstract).
- Not rechecked: CompCertELF and WasmRef-Isabelle, both cited by `spec/`.
