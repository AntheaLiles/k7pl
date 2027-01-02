<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# K7PL — Evidence audit for the calculi work plan

Comparison base: [cc2898ac](https://github.com/AntheaLiles/k7pl/commit/cc2898acf6fb0fb32cf34cd67bbdf67138f95880),
the parent of the first PR commit (321d43a). Reproduce with `git rev-parse 321d43a^`.
The audit at `05576c9` and the comparison at `28642b0` are intermediate observations on this branch.
The independent review examined `915c6d6c`. Keep these snapshots separate from subsequent corrections.

Scope: Verso sources under `spec/`, `wiki/references.json`, bibliography decisions and generated `tools/SpecBib.lean`.

## 1. Method and evidential limits

This audit compares claims actually made in the specification with primary publications that can support their historical or theoretical background. Findings are classified as present, partial, absent, scope tension, or requiring full-text verification.

A publication establishes a result for the model and assumptions it studies. It does not, by itself, prove the corresponding result for K7PL.

## 2. Findings that materially change the work plan

### 2.1 The initial equation and the later triad

[Base C1](https://github.com/AntheaLiles/k7pl/blob/cc2898acf6fb0fb32cf34cd67bbdf67138f95880/spec/Spec/C1/GerminalAxiomatics.lean#L697-L738)
states the linear λ inclusion in π with join patterns. Line 793 describes three restrictions of one calculus.
[Base C4](https://github.com/AntheaLiles/k7pl/blob/cc2898acf6fb0fb32cf34cd67bbdf67138f95880/spec/Spec/C4/UnderlyingProcessCalculus.lean#L175-L183)
calls CPS an embedding. The simulation and fidelity notes at lines 309 and 416 already qualify the argument.
Commit 9548fa7 added the explicit triad. Commit 915c6d6 removed the equation and its CPS reading.
The revised [C1](../spec/Spec/C1/GerminalAxiomatics.lean) restores the embedding target and adds a modal
transport target. Neither follows from the historical citations. Trace the removal with
`git log -S"équation fondamentale" -- spec/Spec/C1/GerminalAxiomatics.lean`.

### 2.2 Temporal origins

[Base C3](https://github.com/AntheaLiles/k7pl/blob/cc2898acf6fb0fb32cf34cd67bbdf67138f95880/spec/Spec/C3/TypingRules.lean#L60-L62)
denied a logical antecedent twice (lines 60–62 and 494–496). The first triad pass fixed the latter only.
The [revised rules](../spec/Spec/C3/TypingRules.lean) distinguish logical antecedents and type availability.
The model remains discrete. The finite-path result depends on the final-state convention.
[C6](../spec/Spec/C6/VerificationAndTestStrategies.lean) gives modal and path formulas.
The observation map and correspondence with type availability remain open.

### 2.3 The current operational semantics has an LTS contract, not a completed LTS

At the audit baseline, [C4/OperationalSemantics.lean](https://github.com/AntheaLiles/k7pl/blob/cc2898acf6fb0fb32cf34cd67bbdf67138f95880/spec/Spec/C4/OperationalSemantics.lean) defined sequential configurations `⟨c | μ | τ⟩` and concurrent configurations `⟨P | μ | M | τ⟩`, with an unlabelled reduction relation. PR #352 adds `def:lts-k7pl`: a typed action alphabet, a reserved `Conf_admin` component, an event-occurrence/payload distinction, and explicit distinctions between local terminality, quiescence, deadlock, global finality and divergence.

This remains an interface contract, not a completed LTS. The action-to-rule matrix is audited, but event allocation, the observation map, environment closure, process completion and global finality remain open. The existing `parallel` and `vmap` rules still use multi-step premises and collapse branch completion into fork/join macros.

The erasure contract is now two-tiered: primitive rules require one-step correspondence; decomposed macros require a finite-path correspondence through administrative states under a projection that is not yet defined. The exact one-step equation initially proposed would be incompatible with adding intermediate fork/join states.

**Consequence:** L1.1 must define the administrative state and projection, prove primitive rule erasure, and establish weak macro correspondence before claiming an elementary LTS suitable for interleaving, fairness or divergence analysis.

### 2.4 Published CHAM/Join results do not prove the K7PL translation

[C4/UnderlyingProcessCalculus.lean, lines 27–50](https://github.com/AntheaLiles/k7pl/blob/cc2898acf6fb0fb32cf34cd67bbdf67138f95880/spec/Spec/C4/UnderlyingProcessCalculus.lean#L27-L50) cites the reflexive CHAM/Join-calculus literature and its relationship with π-calculus. The K7PL translation is a separate claim: its theorem remains under review, and its proof sketch leaves the complete configuration contract and effect channels unresolved. C6 also records open type-preservation and simulation obligations.

**Consequence:** L2 must assess the K7PL encoding itself. No CHAM/Join theorem transfers by analogy.

### 2.5 Sessions

[Base C3](https://github.com/AntheaLiles/k7pl/blob/cc2898acf6fb0fb32cf34cd67bbdf67138f95880/spec/Spec/C3/ValueConstraints.lean#L160-L174)
already referred to Jacobs and the self-dual presentation. PR #352 introduced the Honda,
Caires–Pfenning and Wadler citations. Preservation of types and duality remains open.

The deadlock-freedom theorem depends on a simulation (Sim) between the static dependency graph and dynamic wait-for graph. Its obligations include Guard, emission, consumption, residual session types and Timeout.

**Consequence:** L3 should focus on Sim and type preservation, not repeat the foundations of session types. Deadlock freedom, progress, starvation freedom and termination under fairness must remain distinct.

### 2.6 Datalog at the base and after the case study

[C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean, lines 22–65](https://github.com/AntheaLiles/k7pl/blob/cc2898acf6fb0fb32cf34cd67bbdf67138f95880/spec/Spec/C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean#L22-L65) describes transitive closure, monotone fixed points and semi-naïve evaluation. It explicitly says that no measurements have been taken. Stratified negation is presented as an extension whose termination corollary is proposed, not proved.

[C4/SystemScale.lean, lines 700–719](https://github.com/AntheaLiles/k7pl/blob/cc2898acf6fb0fb32cf34cd67bbdf67138f95880/spec/Spec/C4/SystemScale.lean#L700-L719) classifies Datalog extension as out of scope.

The [comparison](calculi-specification-evidence.md#strata-and-provenance) now includes negative dependencies and path counts.
Syntax, compiler extraction of dependencies, grade transport and native performance remain open.

### 2.7 Layer-3 parallel safety is a design target, not an established result

`thm:determinisme_parallele` is marked `under-review` with `proofsketch`. Its note leaves the derivation of branch independence from the layer-3 rules open. The prose following that note previously said that layer-3 parallelism did not need verification and was safe by structure. PR #352 qualifies this as a design intent: no dynamic compiler analysis should be needed if the static fragment proves independence, but that guarantee is not yet established.

The memory-safety dependency is also open. `thm:surete_spatiale` assumes H1 (unique introduction of `WriteCap`), H2 (disjoint range interpretation) and H3 (no Cartesian capture); its note explicitly leaves H1 open. The proposed `Slice` rule is provisional (`T-68`), the initial arena-elimination rule is absent, `Slice` composes contexts with `⊠₁` while `Par` uses `+`, the exchange condition in `GradedSystem.lean` remains open, and `EffectiveKernel.lean` retains context composition as an abstract `ContextComposition`. `ActorScale.lean` also states that its partition figure does not represent a complete read-permission discipline.

**Consequence:** do not treat disjoint write regions or the absence of algebraic effects as a proof of read/write independence. The fork/join design must discharge H1/H2/H3 and the context-composition obligations, or explicitly preserve branch-local snapshots until an equivalence is proved.

### 2.8 Reading the revised passages

These are editorial choices for K7PL. The statements and their limits belong to the cited passages.
The initial equation in §2.1 now combines a proposed embedding with a separate property transport target.
[C1](../spec/Spec/C1/GerminalAxiomatics.lean) uses Church (1936) for effective definability.
The 1932 postulates added on the branch concerned a different question and have been withdrawn from that argument.

| Passage | Reason for the disposition of the initial anchoring proposal |
| --- | --- |
| [C1, functional and concurrent foundations](../spec/Spec/C1/GerminalAxiomatics.lean) | Keep the founders with the three roles. Place technical citations where the relevant construction is introduced, so a historical citation cannot stand in for its hypotheses. |
| [C6, property logic](../spec/Spec/C6/VerificationAndTestStrategies.lean) | Name the propositional modal μ-calculus and state safety, liveness and starvation formulas. Selection of runtime observations remains open. |
| C6, automata | Use Wilke's two steps to distinguish acceptance and parity winning. Transfer from the pointed model to K7PL is outstanding. |
| [C3, temporal typing](../spec/Spec/C3/TypingRules.lean) | Connect permanence and eventuality to ν and μ on paths. A type describing availability still needs an interpretation as a state predicate. |
| C3, delay | Keep next discrete in the bounded schedules of layers 1 and 2. This does not decide the interpretation of a future continuous clock. |
| C1, linearity note | Keep the quantum boundary local. Control of copying supplies no quantum dynamics. |
| [C2, operations and handlers](../spec/Spec/C2/AlgebrasCoalgebrasAndFixedPoints.lean) | Cite Plotkin and Power (2003) for generic effects, distinguishing the [earlier account](https://homepages.inf.ed.ac.uk/gdp/publications/sem_alg_ops.pdf) from the result used. Cite Plotkin and Pretnar (2009) separately for handlers. |
| C1 and C3, CBPV | Cite Levy (1999) for the value/computation split. No result specific to the later book is being imported here. |
| [C4, translation](../spec/Spec/C4/UnderlyingProcessCalculus.lean) and C1 | Use Gorla where each criterion can be assessed. Keep Janin and Walukiewicz for expressive completeness. No separate Walukiewicz result is invoked for this comparison. |
| C1, notation | Distinguish Π from π and disambiguate μ at its uses. The protocol binder still needs a representation and a guard. |

## 3. Lot-by-lot actual work

This section preserves the initial gap analysis. “Still required” describes that review.
For current ownership use the [handoff](calculi-foundations-execution-plan.md#review-rows-by-destination).
The [chapter matrix](calculi-specification-evidence.md#chapter-and-source-matrix) records later evidence.
The remaining local source check concerns the fit of each citation to the actual statement.

### L1 — Transition semantics and property logic

Base: sequential and concurrent configuration forms in C4. The explicit triad and temporal changes are branch work.

Still required: define the tagged sequential/concurrent state space and model-specific initial configurations; typed action labels and erasure; elementary concurrent transitions; local terminality, global finality, quiescence, deadlock and divergence; observations and equivalences; the property-logic fragment; fairness and decidability assumptions; witness models and counterexamples.

Primary sources introduced by #352 in C1 include Kozen (1983), Hennessy–Milner (1985), Janin–Walukiewicz (1996) and Dam (2003). Their exact hypotheses must be checked before using their results to justify K7PL claims.

### L2 — Equivalences and λ-to-π translation

C4 defines the process metalanguage and cites CHAM/Join. The K7PL translation remains a proof sketch.

Still required: fix source and target fragments; define adequacy on complete configurations; separate simulations from equivalences; assess all five Gorla criteria independently; provide constructor-level proofs/counterexamples; limit Böhm/Lévy–Longo/Lassen comparisons to a declared observation and evaluation strategy.

At baseline the missing notice was Gorla (2010), *Towards a Unified Approach to Encodability and Separation Results for Process Calculi*, DOI [10.1016/j.ic.2010.05.002](https://doi.org/10.1016/j.ic.2010.05.002).

### L3 — Sessions and process calculi

The branch adds the foundational citations. The central open obligations are type preservation for the K7PL session encoding, the static/dynamic graph simulation, a checked psi-calculus instance, join-pattern coverage/determinism, and explicit distinctions between progress, deadlock freedom and termination.

Potential additional source if its lineage is retained: Honda, Vasconcelos and Kubo (1998), DOI [10.1007/BFb0053567](https://doi.org/10.1007/BFb0053567).

### L4 — Functional substrate, grades, effects and control

C2 explicitly treats its six metatheory schemas as conditional templates, not K7PL theorems. Each selected instance needs its own judgments, rules and side conditions. Instantiate only mechanisms actually used, verify their laws, and exclude neighbouring calculi where no K7PL claim depends on them.

### L5 — Concurrent, temporal and neighbouring semantics

At the parent, C4/ActorScale named Hewitt, Hoare and Pony without the corresponding citations.
[Actor scale](../spec/Spec/C4/ActorScale.lean) now cites the original actor account, Agha et al. (1997)
for open configurations, Hoare for rendezvous, and the Pony papers for reference capabilities and Orca.
The 1997 operational account addresses the interface used here. The earlier Agha monograph is not used
as a substitute for that result. The production Orca paper directly refutes the original GC-free analogy.
The OTP comparison leaves the fault profile and policy choices open. Scheduler fairness, memory propagation,
delivery and environmental inputs still need distinct assumptions.

### L6 — Neighbouring calculi and case studies

The original C7 discussed monotone recursion. The new positive Datalog case has a restricted
reachability result. General evaluation, stratification and measurements on native arenas remain open.

Sources to distinguish (the second is now cited):
- Apt, Blair and Walker (1988), *Towards a Theory of Declarative Knowledge*, DOI [10.1016/B978-0-934613-40-8.50006-3](https://doi.org/10.1016/B978-0-934613-40-8.50006-3).
- Bancilhon and Ramakrishnan (1986), *An Amateur's Introduction to Recursive Query Processing Strategies*, DOI [10.1145/16894.16859](https://doi.org/10.1145/16894.16859).

### L7 — Boundaries and consolidation

PR #352 distinguishes the uses of μ, Π/π and classical versus quantum linearity.
C4 uses μ for arena state and τ for effect trace. Use separate notation for silent actions.

Still required: resolve residual notation collisions, reconcile bibliography decisions, add only primary references used by a specific passage, regenerate SpecBib with the repository generator, and produce the calculus × chapter × status × evidence matrix.

## 4. Initial bibliography and CI correction

The branch's C3/GradedSystem source contains a three-line citation to Girard's 1987 linear-logic paper, explicitly caveated as historical context rather than a direct genealogy for every graded system. The Stage C audit test's historical pin was refreshed while retaining its independent interface assertions.

The branch's `TypingRules.lean` adds Levy (1999) and Moggi (1991) anchors for the CBPV/effects distinction and a bounded Kozen (1983) μ-calculus context. Its concluding `Par` prose is now qualified: static independence is the design target, while the derivation from the typing rules and the spatial-capability premises remain open. No typing rule or selected interface signature changed; the source pin was refreshed.

The statement inventory includes `def:lts-k7pl` as a companion definition. The branch retired the stale
Wadler deferral when C3 cited that paper.

The base prose said 254 notices while its JSON held 265. The intermediate JSON held 283 at 05576c9 and
285 at 915c6d6. These are historical observations. The live count comes only from the JSON.
At 05576c9 the roadmap had 8 checked and 93 open items. At 915c6d6 it had 16 checked and 85 open.
The eight changed marks concern the pure comparison, Gorla assessment, protocol μ, two quantum boundaries,
the psi checklist and two reporting rules. They do not certify eight new theorems.
The plan groups dependencies differently. Never add its actions to roadmap entries.

The diagnostic below counts result roles separately from evidence annotations across all roles.
It adds legacy `thm` headers to the result count without assigning evidence to them.
It scans single-line headers with four or more colons, not the rendered Verso tree.
Compare the output with `python3 scripts/check_spec.py`. The readers in
[manuscript metrics](../scripts/manuscript_metrics.py) and
[statement ontology](../scripts/spec_checks/statement_ontology.py) match exactly four colons.
They miss the five-colon proposition `thm:echange_contraction` in
[graded typing](../spec/Spec/C3/GradedSystem.lean), including its nested four-colon slots.
The discrepancy is tracked in [#350](https://github.com/AntheaLiles/k7pl/pull/350). This diagnostic changes neither the pinned inventory nor the proposition's
`under-review` state and `none` evidence.

To reproduce from the repository root, count live sources once and check the generated bibliography.

```sh
deno eval '
const read = (file) => Deno.readTextFileSync("wiki/" + file);
const map = read("calculi-foundations-roadmap.md");
const plan = read("calculi-foundations-execution-plan.md");
const marks = [...map.matchAll(/^- \[([ x])\] /gm)];
const checked = marks.filter(m => m[1] === "x").length;
const declarations = [];
const legacy = [];
const deeper = [];
function visit(dir) {
  for (const file of Deno.readDirSync(dir)) {
    const path = dir + "/" + file.name;
    if (file.isDirectory) visit(path);
    else if (file.isFile && path.endsWith(".lean")) {
      const text = Deno.readTextFileSync(path);
      for (const [,fence,kind,attrs] of text.matchAll(/^(:{4,})([a-zA-Z]+) (.*)$/gm)) {
        const label = attrs.match(/\(label := "([^"]+)"\)/)?.[1];
        const evidence = attrs.match(/\(evidence := "([^"]+)"\)/)?.[1];
        if (kind === "thm") legacy.push(label);
        if (!evidence) continue;
        if (fence.length > 4) deeper.push(label);
        declarations.push({kind,evidence});
      }
    }
  }
}
visit("spec/Spec");
const roles = new Set(["theorem","lemma","corollary","proposition"]);
console.log({legacy, deeper, resultsIncludingLegacy:
  declarations.filter(d => roles.has(d.kind)).length + legacy.length});
for (const field of ["kind","evidence"]) {
  const counts = Object.groupBy(declarations, d => d[field]);
  console.log(field, Object.fromEntries(Object.keys(counts).sort().map(k => [k, counts[k].length])));
}
console.log({calculi: [...map.matchAll(/^### /gm)].length, entries: marks.length,
  checked, open: marks.length - checked,
  transferred: [...map.matchAll(/^- \[Review \d+, transferred/gm)].length, actions: [...plan.matchAll(/^\d+\. /gm)].length,
  references: Object.keys(JSON.parse(read("references.json")).entries).length});
'
python3 -m unittest scripts.ci.test_specbib_fresh
```

## 5. Evidence rule

Every claim must identify its exact source passage, the primary publication result it uses, the difference between that published model and K7PL, its formal or experimental artefact, acceptance criterion and limits. Documentation is not proof; a citation is not a transferred theorem; a bounded model check is not an unbounded proof.

## 6. Follow-up against the specification

The [claim matrix](calculi-specification-evidence.md) supersedes the baseline for the passages revised in C1, C2, C3, C4, C6 and C7. Gorla (2010) and Bancilhon and Ramakrishnan (1986) are now cited and the generated bibliography follows the canonical JSON. The positive call-graph case has synthetic operation counts, without runtime claims for K7PL. C6 retains interpreter fidelity as a target. Its conditional forward argument does not establish that target.

### Attribution checks retained in #352

Review 22 concerns the statements already made in this branch. Start with the
[edition questions recorded in #356](https://github.com/AntheaLiles/k7pl/blob/123afc2a4ce0ab1acb5886e2450d08abe581f0dd/theoretical-projects/calculi-foundations/README.md#questions-settled-by-sedimentation-1-january-2027).
These are leads for checking the [catalogue](references.json). A metadata difference alone
does not establish an error.

- [C4](../spec/Spec/C4/UnderlyingProcessCalculus.lean) cites `selingerGraphical2011`.
  Distinguish the volume year from online publication and check Theorem 3.1 and Caveat 3.2
  in the edition used.
- The same passage cites `delpeuchVicaryPlanar2022` as an arXiv version. Check the scalar
  example against the LMCS version before adding its DOI or switching editions.
- [C2](../spec/Spec/C2/AlgebrasCoalgebrasAndFixedPoints.lean) cites `plotkinAdequacyLecture2001`.
  Check the claim against the cited lecture and distinguish the FoSSaCS paper.

The independent check of the review package's 17 notices stays in #356. Attach findings
to the affected entries and record any remaining gap at the passage. Regenerate SpecBib
through the repository generator if the catalogue changes.
