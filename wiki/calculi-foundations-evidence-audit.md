<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# K7PL — Evidence audit for the calculi work plan

Baseline inspected: `AntheaLiles/k7pl@05576c925d0ac6dd2ff12ba81da72aaa18267df3`  
Scope: Verso sources under `spec/`, `wiki/references.json`, bibliography decisions and generated `tools/SpecBib.lean`.

## 1. Method and evidential limits

This audit compares claims actually made in the specification with primary publications that can support their historical or theoretical background. Findings are classified as present, partial, absent, scope tension, or requiring full-text verification.

A publication establishes a result for the model and assumptions it studies. It does not, by itself, prove the corresponding result for K7PL.

## 2. Findings that materially change the work plan

### 2.1 The λ/π/μ anchor is already present

[C1/GerminalAxiomatics.lean, lines 726–755](https://github.com/AntheaLiles/k7pl/blob/05576c925d0ac6dd2ff12ba81da72aaa18267df3/spec/Spec/C1/GerminalAxiomatics.lean#L726-L755) already distinguishes λ as the functional substrate, π as the process calculus, and μ as the fixed-point property logic. It cites Church, Milner–Parrow–Walker and Kozen, and distinguishes algebraic μ, modal μ and λμ. It also distinguishes dependent Π from process π, and classical linear logic from quantum linearity.

**Consequence:** do not add another introductory paragraph. Check consistency across chapters and resolve only remaining collisions.

### 2.2 The temporal paragraph in C3 is already cautious and bounded

[C3/TypingRules.lean, lines 497–505](https://github.com/AntheaLiles/k7pl/blob/05576c925d0ac6dd2ff12ba81da72aaa18267df3/spec/Spec/C3/TypingRules.lean#L497-L505) relates permanence ν and eventuality μ to Box/Diamond-shaped modalities while explicitly withholding a theorem of correspondence. It restricts `next` to discrete calendars in layers 1 and 2 and does not introduce continuous time. The observation and type of environmental waiting latency remain open.

**Consequence:** L1 must define the transition model and selected property fragment; it must not rewrite this paragraph or silently introduce dense time.

### 2.3 The current operational semantics has an LTS contract, not a completed LTS

At the audit baseline, [C4/OperationalSemantics.lean](https://github.com/AntheaLiles/k7pl/blob/05576c925d0ac6dd2ff12ba81da72aaa18267df3/spec/Spec/C4/OperationalSemantics.lean) defined sequential configurations `⟨c | μ | τ⟩` and concurrent configurations `⟨P | μ | M | τ⟩`, with an unlabelled reduction relation. PR #352 adds `def:lts-k7pl`: a typed action alphabet, a reserved `Conf_admin` component, an event-occurrence/payload distinction, and explicit distinctions between local terminality, quiescence, deadlock, global finality and divergence.

This remains an interface contract, not a completed LTS. The action-to-rule matrix is audited, but event allocation, the observation map, environment closure, process completion and global finality remain open. The existing `parallel` and `vmap` rules still use multi-step premises and collapse branch completion into fork/join macros.

The erasure contract is now two-tiered: primitive rules require one-step correspondence; decomposed macros require a finite-path correspondence through administrative states under a projection that is not yet defined. The exact one-step equation initially proposed would be incompatible with adding intermediate fork/join states.

**Consequence:** L1.1 must define the administrative state and projection, prove primitive rule erasure, and establish weak macro correspondence before claiming an elementary LTS suitable for interleaving, fairness or divergence analysis.

### 2.4 Published CHAM/Join results do not prove the K7PL translation

[C4/UnderlyingProcessCalculus.lean, lines 27–50](https://github.com/AntheaLiles/k7pl/blob/05576c925d0ac6dd2ff12ba81da72aaa18267df3/spec/Spec/C4/UnderlyingProcessCalculus.lean#L27-L50) cites the reflexive CHAM/Join-calculus literature and its relationship with π-calculus. The K7PL translation is a separate claim: its theorem remains under review, and its proof sketch leaves the complete configuration contract and effect channels unresolved. C6 also records open type-preservation and simulation obligations.

**Consequence:** L2 must assess the K7PL encoding itself. No CHAM/Join theorem transfers by analogy.

### 2.5 Session references are present; the K7PL simulation is not proved

[C3/ValueConstraints.lean, lines 160–174](https://github.com/AntheaLiles/k7pl/blob/05576c925d0ac6dd2ff12ba81da72aaa18267df3/spec/Spec/C3/ValueConstraints.lean#L160-L174) already cites Honda (1993), Caires–Pfenning (2010) and Wadler (2012). The K7PL encoding's type preservation remains open.

The deadlock-freedom theorem depends on a simulation (Sim) between the static dependency graph and dynamic wait-for graph. Its obligations include Guard, emission, consumption, residual session types and Timeout.

**Consequence:** L3 should focus on Sim and type preservation, not repeat the foundations of session types. Deadlock freedom, progress, starvation freedom and termination under fairness must remain distinct.

### 2.6 Datalog has a scope tension and no empirical measurements yet

[C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean, lines 22–65](https://github.com/AntheaLiles/k7pl/blob/05576c925d0ac6dd2ff12ba81da72aaa18267df3/spec/Spec/C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean#L22-L65) describes transitive closure, monotone fixed points and semi-naïve evaluation. It explicitly says that no measurements have been taken. Stratified negation is presented as an extension whose termination corollary is proposed, not proved.

[C4/SystemScale.lean, lines 700–719](https://github.com/AntheaLiles/k7pl/blob/05576c925d0ac6dd2ff12ba81da72aaa18267df3/spec/Spec/C4/SystemScale.lean#L700-L719) classifies Datalog extension as out of scope.

**Consequence:** before L6 implementation, decide whether Datalog is an out-of-scope language extension with a descriptive case study, or a normative extension demonstrated by C7. Do not claim performance before measurement.

### 2.7 Layer-3 parallel safety is a design target, not an established result

`thm:determinisme_parallele` is marked `under-review` with `proofsketch`. Its note leaves the derivation of branch independence from the layer-3 rules open. The prose following that note previously said that layer-3 parallelism did not need verification and was safe by structure. PR #352 qualifies this as a design intent: no dynamic compiler analysis should be needed if the static fragment proves independence, but that guarantee is not yet established.

The memory-safety dependency is also open. `thm:surete_spatiale` assumes H1 (unique introduction of `WriteCap`), H2 (disjoint range interpretation) and H3 (no Cartesian capture); its note explicitly leaves H1 open. The proposed `Slice` rule is provisional (`T-68`), the initial arena-elimination rule is absent, `Slice` composes contexts with `⊠₁` while `Par` uses `+`, the exchange condition in `GradedSystem.lean` remains open, and `EffectiveKernel.lean` retains context composition as an abstract `ContextComposition`. `ActorScale.lean` also states that its partition figure does not represent a complete read-permission discipline.

**Consequence:** do not treat disjoint write regions or the absence of algebraic effects as a proof of read/write independence. The fork/join design must discharge H1/H2/H3 and the context-composition obligations, or explicitly preserve branch-local snapshots until an equivalence is proved.

## 3. Lot-by-lot actual work

### L1 — Transition semantics and property logic

Already present: λ/π/μ anchor in C1; bounded temporal paragraph in C3; sequential and concurrent configuration forms in C4.

Still required: define the tagged sequential/concurrent state space and model-specific initial configurations; typed action labels and erasure; elementary concurrent transitions; local terminality, global finality, quiescence, deadlock and divergence; observations and equivalences; the property-logic fragment; fairness and decidability assumptions; witness models and counterexamples.

Primary sources already cited in C1 include Kozen (1983), Hennessy–Milner (1985), Janin–Walukiewicz (1996) and Dam (2003). Their exact hypotheses must be checked before using their results to justify K7PL claims.

### L2 — Equivalences and λ-to-π translation

C4 defines the process metalanguage and cites CHAM/Join. The K7PL translation remains a proof sketch.

Still required: fix source and target fragments; define adequacy on complete configurations; separate simulations from equivalences; assess all five Gorla criteria independently; provide constructor-level proofs/counterexamples; limit Böhm/Lévy–Longo/Lassen comparisons to a declared observation and evaluation strategy.

At baseline the missing notice was Gorla (2010), *Towards a Unified Approach to Encodability and Separation Results for Process Calculi*, DOI [10.1016/j.ic.2010.05.002](https://doi.org/10.1016/j.ic.2010.05.002).

### L3 — Sessions and process calculi

The foundations are already cited. The central open obligations are type preservation for the K7PL session encoding, the static/dynamic graph simulation, a checked psi-calculus instance, join-pattern coverage/determinism, and explicit distinctions between progress, deadlock freedom and termination.

Potential additional source if its lineage is retained: Honda, Vasconcelos and Kubo (1998), DOI [10.1007/BFb0053567](https://doi.org/10.1007/BFb0053567).

### L4 — Functional substrate, grades, effects and control

C2 explicitly treats its six metatheory schemas as conditional templates, not K7PL theorems. Each selected instance needs its own judgments, rules and side conditions. Instantiate only mechanisms actually used, verify their laws, and exclude neighbouring calculi where no K7PL claim depends on them.

### L5 — Concurrent, temporal and neighbouring semantics

C4/ActorScale states actor, CSP/Hoare and Pony lineages without direct primary citations at the opening paragraph. C4/SystemScale already cites PEPA and memory/session work. Source the retained lineage and separate scheduler fairness, memory propagation, message delivery, environment assumptions, deterministic delay, continuous time and stochastic rates.

Potential primary sources include Hewitt–Bishop–Steiger (IJCAI 1973) and Agha (MIT Press, 1986). Add them only if the corresponding claims remain.

### L6 — Neighbouring calculi and case studies

C7 describes a Datalog case study; C4 discusses monotone fixed points and semi-naïve evaluation. No empirical measurements exist. Decide scope first, then prove termination under the actual finite-height/monotonicity assumptions, build a reproducible engine and measure declared workloads. Stratified negation and semiring provenance are separate extensions, not existing results.

Potential missing sources:
- Apt, Blair and Walker (1988), *Towards a Theory of Declarative Knowledge*, DOI [10.1016/B978-0-934613-40-8.50006-3](https://doi.org/10.1016/B978-0-934613-40-8.50006-3).
- Bancilhon and Ramakrishnan (1986), *An Amateur's Introduction to Recursive Query Processing Strategies*, DOI [10.1145/16894.16859](https://doi.org/10.1145/16894.16859).

### L7 — Boundaries and consolidation

C1 already resolves the principal μ, Π/π and classical/quantum-linear-logic distinctions. C4 uses μ for arena state and τ for effect trace; future LTS notation must avoid overloading τ as a silent action. The initial bibliography had 283 entries in both `references.json` and generated `SpecBib.lean`; the prose index had incorrectly stated 254. Wadler 2012 is cited in C3 and must not remain classified as uncited.

Still required: resolve residual notation collisions, reconcile bibliography decisions, add only primary references used by a specific passage, regenerate SpecBib with the repository generator, and produce the calculus × chapter × status × evidence matrix.

## 4. Initial bibliography and CI correction

The branch's C3/GradedSystem source contains a three-line citation to Girard's 1987 linear-logic paper, explicitly caveated as historical context rather than a direct genealogy for every graded system. The Stage C audit test's historical pin was refreshed while retaining its independent interface assertions.

The branch's `TypingRules.lean` adds Levy (1999) and Moggi (1991) anchors for the CBPV/effects distinction and a bounded Kozen (1983) μ-calculus context. Its concluding `Par` prose is now qualified: static independence is the design target, while the derivation from the typing rules and the spatial-capability premises remain open. No typing rule or selected interface signature changed; the source pin was refreshed.

The statement inventory now includes `def:lts-k7pl` as a companion definition, not a theorem; the expected inventory counts and classification table were updated. The bibliography prose count is corrected from 254 to 283. The stale decision classifying Wadler 2012 as uncited is removed because C3/ValueConstraints cites it. That initial pass did not change bibliography entries.

## 5. Evidence rule

Every claim must identify its exact source passage, the primary publication result it uses, the difference between that published model and K7PL, its formal or experimental artefact, acceptance criterion and limits. Documentation is not proof; a citation is not a transferred theorem; a bounded model check is not an unbounded proof.

## 5. Follow-up against the specification

The [claim matrix](calculi-specification-evidence.md) supersedes the baseline for the passages revised in C1, C3, C4, C6 and C7. Gorla (2010) and Bancilhon and Ramakrishnan (1986) are now cited and the generated bibliography contains 285 entries. The positive call-graph case has synthetic operation counts, without runtime claims for K7PL. The interpreter statement now specifies the direction of the conditional implication. Its proof remains under review.
