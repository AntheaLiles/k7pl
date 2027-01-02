<!-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE -->
<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Lean formalisation

This package is the maintained Lean proof layer for K7PL. Its source tree is
organised by theoretical domain, not by the language name:

- `Grades/`: usage intervals, specification/implementation grade correspondence,
  the implementation's structural modes, and its `ℕ∞` budget contract.
- `Structural/`: separation properties over the implementation's actual finite memory ranges, including exact coverage of a recursively partitioned arena.
- `Memory/`: linear capability-ownership invariants and generation-based entity-reference invalidation, and a candidate snapshot merge for separated writes, and its specialization to bounded C3 usages and a log of writes.
- `Metatheory/`: generic multi-step closure, invariant preservation and finite interleavings of independent branches. The [single-frame trace proofs](../wiki/calculi-l1-1-transition-system.md#59-causality-and-linear-extensions-of-a-single-fork) cover maximal frontiers, linear extensions and emission prefixes.

[Fixed points](Metatheory/Tarski.lean) transcribes [Tarski, Theorem 1, pp. 286–288](https://msp.org/pjm/1955/5-2/pjm-v5-n2-p11-s.pdf).
The proof uses the inherited order on fixed points. An arbitrary join in this order can differ from
the ambient join. No finite iteration bound or operational property follows from completeness alone.
Run `lake build Metatheory.Tarski` and `lake env leanchecker Metatheory.Tarski` here.

[Action fairness](Metatheory/ActionFairness.lean) transcribes the implication after equations (17) and (18)
in [Lamport, §5.3](https://lamport.azurewebsites.net/pubs/lamport-actions.pdf).
The definitions exclude stuttering relative to the same projection. Scheduler fairness remains open.
Run `lake build Metatheory.ActionFairness` and `lake env leanchecker Metatheory.ActionFairness` here.

[Reference correspondence](Metatheory/ReferenceCorrespondence.lean) covers the asynchronous
translation up to final congruence. [Session duality](Metatheory/SessionDuality.lean) checks a
binary fragment. See the [source ledger](../wiki/calculi-specification-evidence.md#published-results-and-lean-transcriptions)
for directions and hypotheses. [Remaining work](../wiki/calculi-foundations-execution-plan.md#review-rows-by-destination)
separates published results and final choices in #356 from kernel guarantees in #357.

The [specification comparison](../wiki/calculi-specification-evidence.md) records the value substitution, finite path, communication, sort and reachability results with their assumptions.

The root modules `Grades.lean`, `Structural.lean`, `Memory.lean` and
`Metatheory.lean` are the human-facing domain index. No `K7PL/` source
directory is used.

## Source of definitions and dependencies

The proof package imports both the root implementation library (`K7pl`) and the
C3 effective kernel (`Spec.C3.EffectiveKernel`). The usage interval module
reuses the implementation carrier; `Grades/Scaling.lean` defines explicit
record maps and proves that the two four-coordinate grade representations,
usage projection and scaling commute. No third grade representation is added.
The same local package dependency reuses `K7pl.StructuralModes`,
`K7pl.MemoryRange` and `K7pl.GradeBudget`, with the repository's pinned Lean
4.34.0, Mathlib and CSLib graph.

KLean-generated files remain staged in `K7PL2Lean/` by the existing export
pipeline. They are implementation artefacts, not maintained proof sources.

## Historical KLean proof of concept

The former `K7PL/` proof directory has been moved to `archive/KLean/` and
is built as `KLeanArchive`. This retains the original expression-level
preservation/progress, generated-rewrite preservation, one-way KLean bridges,
examples and abstract D-01 native-boundary model for auditability. These are
historical prototype results, not the foundation of the new domain library.
The public theorem namespaces are retained to avoid breaking the historical
Verso Blueprint and axiom-audit references.

In particular, the archived proofs still do **not** establish:
- equivalence between K's `typeOf` classifier and the Lean `HasType` judgement;
- a general simulation between the source/surface semantics and generated
  KLean configurations;
- a correspondence between K, Lean and TLA+ states;
- the safety of complete K7PL or of arbitrary foreign code.

## Build

From the repository root, `make proof` runs the K export/staging pipeline and
then builds `K7PL2Lean`, `KLeanArchive` and `K7PLProofs`.

All three libraries are Lake default targets. The previous package-wide
`maxHeartbeats=10000000` allowance is preserved on each library, including
the generated KLean interface and the historical archive.

The maintained domain library can be built independently of KLean export:

```sh
lake build K7PLProofs
```

After the KLean export pipeline has staged its generated sources, the
historical archive can also be checked:

```sh
lake build K7PL2Lean KLeanArchive
```

The CI axiom contract checks the exact `#print axioms` dependencies for
tracked declarations and rejects `sorryAx`. A successful build proves only
the declared Lean propositions, not their correspondence to a different
semantics or implementation.

## Proof boundary and integration with K / Lean / TLA+

The intended evidence architecture is:

```
lexicon/   K source and executable operational semantics
proofs/    Lean definitions, lemmas and general metatheory
models/    TLA+ protocol/concurrency models and bounded verification
```

The three surfaces are related only by explicit, reviewable contracts:
K rules are not Lean theorems by naming coincidence, and TLC verification is
not imported as a Lean axiom. `lexicon/` (#329, which replaced #311) and
`models/` (#319) are now on `main`; the correspondence obligations can be added
without moving this domain tree.

## Limits of this slice

The current proofs are deliberately local:
- `uLin`, `uAff`, `uRel`, `uUnr` are represented as sets over the existing
  non-negative usage carrier. Their inclusions and affine/relevant
  incomparability are set-theoretic facts; they do not prove the typing rules.
- grade correspondence is a representation theorem between the spec kernel
  and implementation records; it does not prove that K typing rules use either
  representation or that K refines the Lean semantics.
- mode morphisms reuse the implementation's Ideal-based definition. The
  relational mode remains an algebraic candidate, not a fourth normative mode;
  usage interval `U_Rel` and structural mode `M_Rel` remain distinct.
- the budget domain reuses `ℕ∞`, `Cost_Budget`, `Adm` and partial `consumeK`;
  the selected results cover conservation, residual bounds and the existing
  sequential/parallel cost contracts. Operational typing rules are not yet
  proved to invoke `consumeK` correctly.
- range disjointness reuses the implementation's interval type and proves
  elementary relation laws; no range-to-physical-region mapping or H1/H3 proof
  is supplied.
- generation-based reference invalidation assumes unbounded `Nat` generations;
  it does not cover bounded counters, concurrent reclamation, persistence or ABA
  at the concrete representation level.
- multi-step invariant preservation is generic infrastructure, not a proof of
  progress, termination, fairness or liveness for K7PL.

No proposition in this package is promoted to normative status by this PR.
