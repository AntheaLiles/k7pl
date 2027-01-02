<!--
SPDX-FileCopyrightText: 2026 Cyprien PIERRE
SPDX-License-Identifier: CC-BY-4.0
-->

# L1.1 — Candidate fork/join decomposition

**Status:** Candidate design — not normative.

The [checked fragment](calculi-l1-1-transition-system.md#57-candidate-forkjoin-decomposition-and-checked-fragment) gives the Lean and bounded results and their assumptions.

## Status and scope

This note proposes a small-step refinement of the existing `parallel` and `vmap` macro rules. It is a candidate for analysis and bounded demonstration, not an accepted semantic change, a proof, or a claim that the current memory model is sound.

The proposal is deliberately conditional on the written macro semantics: each branch is evaluated from the same initial arena and an empty branch trace; the resulting branch updates are merged, and the branch traces are combined by partial-order parallel composition. C4 gives two different signals about the branch result `mu_i`: the reduction judgement places it in the arena-state slot, suggesting a branch-local post-state; the union needs disjoint write supports, as the revised C4 commentary explains. Candidate A therefore separates the two objects: each branch returns a local post-state `mu_i` and an explicit write delta `Delta_i`, with `mu_i = apply(mu_0, Delta_i)`. The join merges the deltas, not the full post-states. This is a candidate formalization, not an established source meaning.

## Candidate A — fork-time snapshot with branch-local write overlays

### State

Reserve an administrative configuration component `Conf_admin` containing a join frame. A frame for a fork `j` records:

- the suspended parent process and its continuation;
- the operation kind (`parallel` or `vmap`) and, for `vmap`, the vector length and ordered result slots;
- the common fork-time arena snapshot `mu_0` and the pre-fork trace/frontier;
- one branch record per index, containing a fresh process identity, current computation, write overlay `Delta_i`, local trace `tau_i`, causal frontier `F_i`, and an optional terminal result.

The active process pool contains only runnable branch processes while the parent is suspended in the frame. A branch process must belong to exactly one live join frame. Nested forks create nested frames.

### Fork transition

The parent is suspended and a fresh branch process is created for each branch. Every branch starts with the same immutable base arena `mu_0`, an empty write overlay, an empty branch-local trace, and the pre-fork causal frontier `F_0`. The fork transition is administrative and receives label `int`.

For `parallel`, there are two indexed branches. For `vmap`, there are `n` branches indexed by the original vector positions. The result slots are indexed, not appended in completion order.

### Branch transitions

A branch evaluates against its private view `mu_0 ⊕ Delta_i`: reads see the fork-time base plus that branch's own writes, never another branch's unjoined writes. A primitive C4 reduction retains the action label assigned by the source-rule/action matrix. Any write is recorded in `Delta_i`; any event is added to `tau_i` with a globally fresh occurrence identifier.

This snapshot rule matches the written macro premise in which each branch is evaluated from the same initial `mu`. It is not interchangeable with shared mutable interleaving unless a separate read/write non-interference theorem proves that sibling writes cannot affect sibling reads.

### Branch completion and join

When a branch reaches a local terminal term, its result and final causal frontier are stored in its indexed slot. Completion is administrative (`int`). The parent cannot resume until every required branch slot is complete.

A join is enabled only if the branch write overlays satisfy the source memory-merge invariant. Under the candidate result-pair interpretation:

\[
\mu_i = \operatorname{apply}(\mu_0, \Delta_i), \qquad
\mu' = \operatorname{apply}(\mu_0, \biguplus_{i=1}^{n} \Delta_i),
\]

where the write supports of all `Delta_i` are pairwise disjoint. Each `Delta_i` records the locations written and their resulting values, including same-value writes; it must not be reconstructed solely as a difference between `mu_0` and `mu_i`. If disjointness is not derivable from the typing rules, the join rule is not justified; it must not silently overwrite conflicting writes.

The resulting trace is the pre-fork trace extended by the parallel composition of the branch traces. Every branch inherits `F_0`; branch events remain unordered with respect to other branches unless an explicit causal edge (for example, a message dependency) relates them. With no branches the parent retains the pre-fork frontier. Otherwise take the union of terminal frontiers as predecessors, retaining the inherited frontier for a silent branch. If a frontier must consist only of maximal events, remove dominated predecessors after union. The bounded profiles exercise the empty vector and emitting branches. The [single-frame Lean proof](calculi-l1-1-transition-system.md#59-causality-and-linear-extensions-of-a-single-fork) covers mixed silent and emitting chains for arbitrary finite lengths. This case is still absent from the bounded profiles.

The join transition is administrative (`int`). It resumes the parent with the pair of branch results for `parallel`, or the vector of results in original index order for `vmap`.

## Required invariants

1. **Frame integrity:** each live join identifier is unique; each parent is suspended exactly once; each branch belongs to exactly one frame; no parent resumes early.
2. **Process freshness:** branch process identities are fresh and cannot alias a live or previously retired process identity within the execution.
3. **Memory isolation:** each branch reads `mu_0 ⊕ Delta_i`; no sibling overlay is visible before join.
4. **Merge safety:** write domains are pairwise disjoint and the merge preserves all untouched locations from `mu_0`.
5. **Event identity:** event occurrence identifiers are globally unique across all branches; payload equality does not imply occurrence identity.
6. **Causal frontier:** all branches inherit the pre-fork frontier; the parent after join inherits the maximal elements of the terminal union, retaining the input frontier for zero branches.
7. **Result order:** `vmap` stores results by input index, independent of branch completion order.
8. **Failure policy:** the semantics must specify whether one branch failure cancels siblings, waits for them, or is impossible in the typed fragment. No policy is inferred here.

## Projection and source correspondence

The richer LTS state projects to the existing source configuration. Before join, administrative fork/branch states project to the source pre-state; the join projects to the source macro post-state. Primitive branch steps must preserve their own labels and event identities even when the source-state projection stutters.

The source macro step must be implementable by a finite LTS path. Conversely, every completed fork/join path must project to a valid source macro step. The projection must preserve the branch partial-order trace and must state which intermediate branch events are observable. This is the weak correspondence required by L1.1; it is not strict one-step erasure.

## Unresolved assumptions — do not silently promote them

- **Write-capability uniqueness:** H1 of `thm:surete_spatiale` remains open. Its proof path is incomplete: `Slice` is provisional (`T-68`), the initial arena-elimination rule is absent, `Slice` uses `⊠₁` while `Par` uses `+`, the exchange condition in `GradedSystem.lean` remains open, and `EffectiveKernel.lean` keeps context composition abstract. H2 and H3 are separate premises; none may be inferred from H1.
- **Read/write interference:** `ActorScale` does not specify a complete read-permission discipline. Snapshot isolation avoids sibling-write visibility, but its equivalence to the intended shared-arena model is not proved.
- **State/delta distinction:** the source should not overload one object for both roles. `mu_i` is the branch-local post-state needed to explain intra-branch reads; `Delta_i` is the explicit write set/delta needed for conflict checking and join. The branch result should expose both, with a defined `apply` operation and a delta union defined only for disjoint write supports. If the source intends a different representation, it must state how local reads and merge conflicts are represented.
- **`vmap` closure sharing:** the same thunked function value is applied in all branches while its context appears once in the typing rule. The `U_ε`/thunk rules must justify sharing without duplicating captured linear resources.
- **Fresh identities:** no global event allocator or branch-disjointness condition is currently specified. `s` in the send rule is a payload-shaped descriptor, not a demonstrated unique occurrence identifier.
- **Interpreter correspondence:** the target time channel linearises events; a proof must show that this sequence is a valid linear extension of the source partial order and does not add semantic causality.
- **Environment and finality:** external message arrival, branch failure/cancellation, process completion and residual-mailbox policy remain unspecified.

The [single-arena derivation](calculi-l1-1-transition-system.md#58-from-c3-usage-to-cell-level-separation) supplies the initial exclusion and local discipline for one explicit interpretation. Its counterexamples identify the assumptions that cannot be dropped.

## Required demonstrations

### Formal obligations

[#357](https://github.com/AntheaLiles/k7pl/blob/043b4ff1f571e4e77f35193ab935d7aa2c981deb/theoretical-projects/theory-transfer-obligations.md#conditions-for-discharging-shared-rows) owns these proof obligations.
[#356](https://github.com/AntheaLiles/k7pl/blob/123afc2a4ce0ab1acb5886e2450d08abe581f0dd/theoretical-projects/notation-and-theory-coverage.md#final-decisions) decides between candidate policies at its final stage.

- Connect H1/H2/H3 and the typing rules to the initial permissions and local step law required by `separation_of_fork`. In particular, account for allocation and any transfer of permissions.
- Prove that the overlay merge preserves the macro rule's arena result and all untouched locations.
- Relate the checked single-frame frontier and linear extensions to source effects. Extend the proof to message dependencies and nested forks.
- Prove a finite-path refinement from the macro `parallel`/`vmap` rules to the administrative LTS.
- Prove the `vmap` result order and the legality of sharing its function closure.

### Bounded model obligations

TLA-08 now includes a single frame with indexed results, overlays and causal frontiers. The full set of required cases follows. See the [bounded results](../models/CHAPTER-COVERAGE.md#472-tla-08-snapshotoverlay-extension) for the subset exercised.

- two branches with disjoint writes and reads from the common snapshot;
- a read/write overlap and a write/write conflict (either prove untypable or expose the missing guard);
- branches completing in either order, one branch with no events, and nested fork/join;
- `vmap` at `n = 0`, `n = 1`, and `n = 2`, with result order independent of completion order;
- message send/receive causal edges and globally fresh event identities;
- branch failure/cancellation and a blocked branch under closed versus open environment assumptions.

The current snapshot model fixes one frame. A zero-length vector has no branches.
It does not exercise a silent branch beside an emitting sibling. The bounded suite still lacks
that case, nested forks, message edges with globally fresh occurrences across frames,
failure or cancellation during the fork, and blocking under both environment policies.
[Prefix proofs](../proofs/Metatheory/ForkPrefix.lean) and [dependency histories](../proofs/Metatheory/CausalHistory.lean)
supply separate evidence. The [dossier](calculi-foundations-execution-plan.md#remaining-checks-in-352)
keeps the distinction visible.

Bounded model checking is evidence for these finite instances only. It does not prove the unbounded refinement or the general capability theorem.

## Decision gate

Do not replace the source macro rules with this candidate until the branch result exposes a distinct local post-state and write delta, and the merge operation, memory premises, event identity, `vmap` sharing and projection relation have been resolved. The candidate is a design scaffold for the required demonstrations, not a decision to adopt snapshot semantics.
