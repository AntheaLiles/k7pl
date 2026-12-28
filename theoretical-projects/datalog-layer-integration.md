<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# Datalog across the three K7PL layers

This study asks how one query can retain its meaning across the three restrictions of K7PL.
The language interface, accepted fragment and implementation are under study.
[PR #352](https://github.com/AntheaLiles/k7pl/pull/352) retains its own demonstrations, including
stratified negation and provenance. Those comparisons do not decide adoption.

## Starting point

- [C2](../spec/Spec/C2/AdjunctionsAndEnrichment.lean) proposes stratified termination in
  `thm:terminaison_strates`. Its evidence is a proof sketch. The dependency analysis and the universe
  of negation are open. The [author's October decision](../wiki/questions.md#negation) favours
  compiler stratification, extending the earlier restriction to previously fixed inputs.
- [Annex A](../spec/Spec/AnnexA/TerminationAndProductivity.lean) specifies `ERR-TER-002`.
  A published diagnostic does not establish an implemented check.
- [C4](../spec/Spec/C4/SystemScale.lean) discusses an extension and its arithmetic limits.
  [Case III](../spec/Spec/C7/CaseStudyIIIDeductiveEngineOnColumnarArenas.lean) exercises positive
  reachability. Reconcile both scopes with C2 before introducing syntax or changing a claim.
- [C2 on grades](../spec/Spec/C2/ExponentialComonadAndFragments.lean) distinguishes the annotation
  domain from resource grades. A count of derivations cannot serve as a cost certificate by itself.

## One discriminating example

Use a finite declared vertex set {a,b,c,d,e} and edges a→b, a→c, b→d, c→d.
Compute nonempty paths by closure, then compute missing destinations from a within the vertex set.
The expected reachable destinations are {b,c,d}. There are two derivations for d and one Boolean fact.
The expected complement is {a,e}. Restricting the universe to edge endpoints silently drops e.

Insert d→e in a second input version. The complement must lose e. Delete b→d and check that d remains
reachable through c. Test a retry of the same version and an interruption before publication.
For a rejection case, use a rule deriving bad(x) from vertex(x) and the negation of bad(x).
These are proposed controls. No execution or proof is claimed here.

## Sedimentation tests

The following decomposition is a K7PL research hypothesis. Test each boundary against the same facts.

1. **L3, pure terminating query.** Specify finite carriers, safe variables, set equality, signed
   dependencies, strata and the least fixed point for each stratum. Distinguish monotone recursion
   within a stratum from monotonicity under input updates. Require a witness cycle for rejection.
   Compare the declared vertex relation with the active domain of all input relations.
2. **L2, productive service.** Identify a complete input version, effects and cancellation points.
   Compare recomputation with incremental maintenance including retractions. State when a version
   is complete, what progress requires of the environment and what a replay may expose.
   Termination of each closed query leaves fairness and publication on an open stream to establish.
3. **L1, linear implementation.** Compare indexed columnar storage with partitioned joins.
   Track read capabilities, exclusive writes, delta boundaries, duplicate elimination, reclamation
   and capacity exhaustion without garbage collection or reference counting. Measure bytes, probes,
   synchronisation and native parallel time separately from the number of logical rounds.

For each committed version, compare decoded L1 results and L2 observations with the L3 answer.
Specify the order and multiplicity of observations before testing equality. Include partial writes,
late input and duplicate delivery. Record the first separating trace if the proposed relation fails.

## Interface choices for author review

- A typed library reuses existing terms. It must expose dependencies sufficiently for the compiler
  to reject negative cycles. Opaque functions can hide the information required by that decision.
- An embedded rule fragment gives the compiler a closed dependency graph. It adds syntax, typing,
  diagnostics and an elaboration whose preservation must be justified.
- A common intermediate representation could support both. It requires two validated translations
  and a shared account of effects, ownership and failure. It does not settle the surface language.

## Literature and evidence to collect

[Arntzenius and Krishnaswami, Datafun, Lemma 4](https://www.cst.cam.ac.uk/~nk480/datafun.pdf)
requires a monotone endomap on a finite-height poset with bottom. Check those hypotheses per stratum.
[Datalog with Negation and Monotonicity](https://doi.org/10.4230/LIPIcs.ICDT.2020.19) separates positive,
semipositive and stratified expressiveness. Test the input change above before assuming monotonicity.

- [ ] Locate primary results for stratification, semi-naïve evaluation, provenance and incremental deletion.
- [ ] Transcribe applicable published proofs in Lean 4 with source, theorem, assumptions and kernel audit.
- [ ] Search for transport results covering durable updates, linear ownership and native join execution.
      Record unmatched hypotheses at the affected boundary for continued literature review.
- [ ] Publish fixtures, commands, observations, costs and counterexamples for all three layers.
- [ ] Return the alternatives and their costs to the author before changing the affected clauses.
