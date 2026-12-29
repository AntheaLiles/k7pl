<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# K7PL work beyond the four active programmes

## First objective. Recover fully parenthesised notation

- [ ] Study replacing L1 braces with parentheses. Keep L3 square brackets and preserve the distinction
  between strict linear L1, productive affine L2 and pure terminating L3.
- [ ] Enforce the author's L3 constraint in every candidate. Only atoms and bracketed forms may occur
  inside brackets. Reject syntactic parentheses even for pure calls. Allow parenthesis characters only
  as escaped text data, for example in a regular expression. An escape never opens a layer.
- [ ] Check [chapter 5](../spec/Spec/C5/UniversalSExpressions.lean), the [layer grammar](../lexicon/syntax/layers.k),
  [string tokens](../lexicon/syntax/tokens.k) and [reading errors](../spec/Spec/AnnexA/ReadingAndDelimiters.lean).
  Test escaped and unescaped text separately from the rejected nesting. Keep diagnostics distinct.
- [ ] Compare an explicit layer marker in every L1 form with a layer inherited from the enclosing
  context. Test a marker only at layer changes as a third case. Specify how a standalone form starts.
- [ ] Try the same empty, nested, quoted, generated and train forms under each reading. Cover all nine
  parent/child layer pairs, including rejection of parentheses inside brackets.
  Distinguish grouping from a change of layer outside L3.
- [ ] Compare ambiguity, error location, round-trip printing, readability and migration of existing sources.
  Return competing grammars, counterexamples and lost guarantees to the author before changing any reader.

## Establish the residual scope

- [ ] Reconcile [the specification](../spec/Spec/Conclusion.lean), its annex, [open questions](../wiki/questions.md),
  [roadmap](../wiki/roadmap.md) and [adversarial cases](k7os/SPEC-DELTA-REGISTER.md) against the four PRs.
  Count open commitments in those PRs as covered. Record outstanding questions by statement and model.
- [ ] Keep lexical dossiers and trains in [#335](https://github.com/AntheaLiles/k7pl/pull/335),
  the Lean and Veil migration in [#350](https://github.com/AntheaLiles/k7pl/pull/350),
  the calculi and their demonstrations in [#352](https://github.com/AntheaLiles/k7pl/pull/352)
  and Datalog integration in [#353](https://github.com/AntheaLiles/k7pl/pull/353).
  Recheck scope at each revision. Retain only distinct residual questions below.

## Complete the theoretical coverage and its models

- [ ] Inventory every remaining theory, including implicit assumptions and unnamed intermediate constructions.
  For each, locate the primary statement, hypotheses, model, proof and limits. Identify independent alternatives.
- [ ] Examine categorical models of inclusion, conservativity and erasure. Separate faithful embeddings,
  full embeddings and adjunctions. Check which direction of each map the source result supports.
- [ ] Study graded distributive laws and value-indexed grading as identified in the conclusion.
  Compare branch joins and index-sensitive models on the same pair of branches.
- [ ] Cover induction, coinduction, well-founded descent, guarded productivity and the conditions
  for composing initial algebras with final coalgebras.
- [ ] Cover recognisers and transducers beyond the calculi inventory. Compare automata on words, trees
  and nested structures, ambiguity, expressiveness and resource bounds.
- [ ] Examine the remaining foundations of value constraints, abstract interpretation, decision procedures,
  certificates and the meaning of an inconclusive answer.
- [ ] Model native parallel cost, locality, cache and communication effects. Separate work, span,
  throughput, worst-case execution time and schedulability.
- [ ] Compare weak memory and hardware consistency models, provenance, separation, borrowing and
  reclamation without garbage collection or reference counting. Include foreign and unsafe boundaries.
- [ ] Study information flow, integrity, declassification, authority, confinement and side channels.
  State the observer and threat assumptions of each model.
- [ ] Compare failure and persistence models for crash recovery, partial writes, partitions, external effects
  and isolation. Distinguish durability, availability, consistency and recovery guarantees.
- [ ] Examine the foundations of developer intent, contracts and application-level validation.
  Compare formal and partially formal requirements, a common core and domain-specific interpretations.
- [ ] For each missing theorem or link, search primary literature in both directions. Record unresolved
  searches as “à surveiller dans la littérature” with terms, sources, date and a reason to revisit.
- [ ] Map published results to Lean 4 transcriptions of their own models. Keep a direct theorem-to-source
  reference. Distinguish executable examples, bounded checks and proofs.

## Connect the theories before any transfer

- [ ] For each connection, identify the shared objects, maps, direction, domains and observations.
  Check identities, composition, associativity and coherence where applicable.
- [ ] Test the connections between indexed resources and erasure, productivity and scheduling,
  memory order and persistence, confidentiality and replay, and abstract cost and machine time.
- [ ] Compare competing models on shared examples and separating counterexamples. Record assumptions,
  cost and excluded behaviours for each option. Seek an explicit decision where alternatives diverge.
- [ ] Reconcile the resulting coverage against all chapters and the three original project goals.
  Defer language transfers, new K7PL proofs and normative changes to separately reviewed work.

## Record remaining work for later projects

- [ ] Inventory gaps beyond the migration in the complete executable language, type checker, native backend,
  runtime, standard library and foreign interfaces. Separate existing commitments from missing deliverables.
- [ ] Specify future measurements for native scaling, memory retention, isolation and recovery under failure,
  including reproducibility criteria and cases that would refute a claim.
- [ ] Identify remaining work on diagnostics, source navigation, interactive explanations of obligations
  and validation with developers. Keep implementation and user studies outside this inventory.
