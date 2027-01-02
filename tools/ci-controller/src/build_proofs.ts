// SPDX-FileCopyrightText: 2026 Cyprien PIERRE
//
// SPDX-License-Identifier: CECILL-2.1

/**
 * Build-proofs contract, ported from
 * scripts/ci/k7pl_semantics_build_proofs.sh — with one deliberate,
 * fail-closed strengthening: the shell script checked the build
 * log with grep on raw log text, and this port parses the log
 * structurally instead.
 *
 * The ported contract is:
 * - run `lake build K7PL2Lean KLeanArchive K7PLProofs` and capture its log (the
 *   Lean build is the proof; this module only audits its output);
 * - fail on any `sorryAx` in the log;
 * - fail if either machine-soundness theorem has no axiom record;
 * - fail if any listed bridge / native-boundary declaration has
 *   no axiom record at all.
 *
 * Structural parsing, and the cases it rejects that grep also
 * rejected (plus the one case it now rejects that grep missed):
 * - A declaration counts only when a whole `#print axioms`
 *   record for that exact quoted name appears on one log line,
 *   parsed by {@link parseAxiomRecords}. A log that merely
 *   mentions a theorem name in an unrelated line, mentions it as
 *   a prefix of a longer declaration name, or lists it inside
 *   another declaration's axiom set, does not satisfy the check.
 * - Preserved quirk from the shell script: the two
 *   machine-soundness theorems require a `depends on axioms:`
 *   record specifically. A `does not depend on any axioms` line
 *   for one of them does NOT satisfy the check, exactly as the
 *   old `grep -Fq "... depends on axioms:"` required. (The
 *   downstream axiom audit would reject a zero-axiom report for
 *   these theorems anyway, since the contract pins `propext`.)
 * - By contrast, each bridge / native-boundary declaration is
 *   satisfied by either record form, exactly as the shell loop
 *   accepted either grep pattern.
 * - `sorryAx` is checked on the ANSI-stripped log, matching the
 *   axiom report's check. The old grep checked raw text, so a
 *   `sorryAx` split by ANSI escapes would have passed this
 *   script (and then failed the downstream axiom report). This
 *   port rejects it here too: strictly stronger, never weaker.
 * - Duplicate or conflicting records are NOT rejected here: the
 *   old grep did not check for them, and the axiom audit owns
 *   that check. Presence, not uniqueness, is this module's job.
 * - Stream ordering caveat: Deno captures stdout and stderr
 *   separately, so {@link runBuildProofs} concatenates stdout
 *   then stderr, whereas the shell `2>&1 | tee` preserved
 *   interleaving. Every check here is line-set based, so log
 *   line order across streams cannot change the verdict.
 */

import { parseAxiomRecords, stripAnsi } from "./axiom_report.ts";

/** The two machine-soundness theorems (shell script order). */
export const MACHINE_SOUNDNESS_THEOREMS = [
  "K7PL.MachineSoundness.rewrites_preserve_machine_typing",
  "K7PL.MachineSoundness.end_to_end_preservation",
] as const;

/** Bridge / native-boundary declarations (shell script order). */
export const BRIDGE_NATIVE_DECLARATIONS = [
  "K7PL.Bridge.add_root_is_klean_rewrite",
  "K7PL.Bridge.less_than_root_is_klean_rewrite",
  "K7PL.Bridge.select_true_root_is_klean_rewrite",
  "K7PL.Bridge.select_false_root_is_klean_rewrite",
  "K7PL.NativeBoundary.enforcedBoundary_step_preserves_protected",
  "K7PL.NativeBoundary.enforcedBoundary_trace_preserves_protected",
  "K7PL.NativeBoundary.unconfined_native_write_counterexample",
  "K7PL.NativeBoundary.unconfined_native_write_trace_replay",
] as const;

/** Maintained domain-theory declarations; each must have a #print axioms record. */
export const DOMAIN_THEOREMS = [
  "K7PL.Proofs.Grades.specUsage_eq_implementationUsage",
  "K7PL.Proofs.Grades.uLin_subset_uAff",
  "K7PL.Proofs.Grades.uAff_subset_uUnr",
  "K7PL.Proofs.Grades.uLin_subset_uRel",
  "K7PL.Proofs.Grades.uRel_subset_uUnr",
  "K7PL.Proofs.Grades.uAff_uRel_incomparable",
  "K7PL.Proofs.Grades.specToImplementation_toSpecification",
  "K7PL.Proofs.Grades.implementationToSpecification_toImplementation",
  "K7PL.Proofs.Grades.specToImplementation_piU",
  "K7PL.Proofs.Grades.specToImplementation_scaleUsage",
  "K7PL.Proofs.Grades.linear_to_affine",
  "K7PL.Proofs.Grades.affine_to_unrestricted",
  "K7PL.Proofs.Grades.linear_to_unrestricted",
  "K7PL.Proofs.Grades.relational_to_unrestricted",
  "K7PL.Proofs.Grades.affine_not_to_relational",
  "K7PL.Proofs.Grades.unbounded_budget_admissible",
  "K7PL.Proofs.Grades.truncatedSub_le_budget",
  "K7PL.Proofs.Grades.consumeK_bounded_by_budget",
  "K7PL.Proofs.Grades.consumeK_conservation",
  "K7PL.Proofs.Grades.parallel_cost_characterization",
  "K7PL.Proofs.Grades.sequential_cost_upper_bound",
  "K7PL.Proofs.Structural.disjoint_symmetric",
  "K7PL.Proofs.Structural.disjoint_irreflexive",
  "K7PL.Proofs.Structural.disjoint_ranges_have_distinct_representations",
  "K7PL.Proofs.Memory.allocate_preserves_unique",
  "K7PL.Proofs.Memory.no_double_writer",
  "K7PL.Proofs.Memory.writer_count_le_one",
  "K7PL.Proofs.Memory.arena_count_le_one",
  "K7PL.Proofs.Memory.reuse_invalidates_previous_reference",
  "K7PL.Proofs.Metatheory.preservesInvariant",
  "K7PL.Proofs.Metatheory.project_branches",
  "K7PL.Proofs.Metatheory.schedule_branches",
  "K7PL.Proofs.Metatheory.join_reachable_iff",
  "K7PL.Proofs.Memory.Snapshot.fold_merged",
  "K7PL.Proofs.Memory.Snapshot.merged_eq_fold",
  "K7PL.Proofs.Memory.Snapshot.merge_perm",
  "K7PL.Proofs.Memory.Snapshot.same_value_write",
  "K7PL.Proofs.Memory.Snapshot.snapshot_join_iff",
  "K7PL.Proofs.Memory.Snapshot.write_origin",
  "K7PL.Proofs.Memory.Snapshot.separation_of_fork",
  "K7PL.Proofs.Memory.Snapshot.Witness.handoff_overlap",
  "K7PL.Proofs.Structural.Arena.covers",
  "K7PL.Proofs.Structural.Arena.disjoint_leaves",
  "K7PL.Proofs.Structural.Arena.unique_index",
  "K7PL.Proofs.Memory.Partitioned.exclusive_keys",
  "K7PL.Proofs.Memory.Partitioned.repeated_variable",
  "K7PL.Proofs.Memory.Partitioned.support",
  "K7PL.Proofs.Memory.Partitioned.discipline",
  "K7PL.Proofs.Memory.Partitioned.exclusive_cells",
  "K7PL.Proofs.Memory.Partitioned.separated_join",
  "K7PL.Proofs.Memory.Partitioned.Examples.vmap_capture_gap",
  "K7PL.Proofs.Memory.Partitioned.Examples.alias_witness",
  "K7PL.Proofs.Metatheory.ForkTrace.strict_order",
  "K7PL.Proofs.Metatheory.ForkTrace.normalize",
  "K7PL.Proofs.Metatheory.ForkTrace.frontier_iff",
  "K7PL.Proofs.Metatheory.ForkTrace.covers_live",
  "K7PL.Proofs.Metatheory.ForkTrace.mixed_witness",
  "K7PL.Proofs.Metatheory.ForkTrace.block_extension",
  "K7PL.Proofs.Metatheory.ForkTrace.two_orders",
  "K7PL.Proofs.Metatheory.ForkTrace.forced_iff",
  "K7PL.Proofs.Metatheory.ForkTrace.sibling_orders",
  "K7PL.Proofs.Metatheory.ForkTrace.advance_live",
  "K7PL.Proofs.Metatheory.ForkTrace.advance_frontier",
  "K7PL.Proofs.Metatheory.ForkTrace.prefix_step",
  "K7PL.Proofs.Metatheory.CausalHistory.child_identity",
  "K7PL.Proofs.Metatheory.CausalHistory.fresh",
  "K7PL.Proofs.Metatheory.CausalHistory.unique_ids",
  "K7PL.Proofs.Metatheory.CausalHistory.endpoints",
  "K7PL.Proofs.Metatheory.CausalHistory.stable",
  "K7PL.Proofs.Metatheory.CausalHistory.incoming",
  "K7PL.Proofs.Metatheory.CausalHistory.acyclic",
  "K7PL.Proofs.Metatheory.CausalHistory.transitive",
  "K7PL.Proofs.Metatheory.CausalHistory.receive",
  "K7PL.Proofs.Metatheory.CausalHistory.nested_witness",
  "K7PL.Proofs.Metatheory.ProcessBoundaries.role_collision",
  "K7PL.Proofs.Metatheory.ProcessBoundaries.guard_sorts",
  "K7PL.Proofs.Metatheory.ProcessBoundaries.partitioned",
  "K7PL.Proofs.Metatheory.ProcessBoundaries.competing",
  "K7PL.Proofs.Grades.ValueSubstitution.rename_subst",
  "K7PL.Proofs.Grades.ValueSubstitution.collision",
  "K7PL.Proofs.Grades.ValueSubstitution.replace_pair",
  "K7PL.Proofs.Grades.ValueSubstitution.typed_subst",
  "K7PL.Proofs.Grades.ValueSubstitution.return_beta",
  "K7PL.Proofs.Metatheory.CallGraph.monotone_step",
  "K7PL.Proofs.Metatheory.CallGraph.delta_step",
  "K7PL.Proofs.Metatheory.CallGraph.delta_round",
  "K7PL.Proofs.Metatheory.CallGraph.saturation",
  "K7PL.Proofs.Metatheory.CallGraph.exact_paths",
  "K7PL.Proofs.Metatheory.FiniteModal.fixed_iff",
  "K7PL.Proofs.Metatheory.FiniteModal.always_weak",
  "K7PL.Proofs.Metatheory.FiniteModal.eventually_strong",
  "K7PL.Proofs.Metatheory.FiniteModal.wrong_boundary",
  "K7PL.Proofs.Metatheory.ActionFairness.eventuallyAlways_infinitelyOften",
  "K7PL.Proofs.Metatheory.ActionFairness.strong_implies_weak",
  "K7PL.Proofs.Metatheory.Tarski.greatest",
  "K7PL.Proofs.Metatheory.Tarski.least",
  "K7PL.Proofs.Metatheory.Tarski.fixedJoin",
  "K7PL.Proofs.Metatheory.Tarski.complete",
  "K7PL.Proofs.Metatheory.OperationalCorrespondence.weak_iff",
  "K7PL.Proofs.Metatheory.OperationalCorrespondence.success_iff",
  "K7PL.Proofs.Metatheory.OperationalCorrespondence.success_divergence_iff",
  "K7PL.Proofs.Metatheory.DivergenceWitness.graph",
  "K7PL.Proofs.Metatheory.DivergenceWitness.no_reflecting_simulation",
  "K7PL.Proofs.Metatheory.FullAbstraction.full_iff",
  "K7PL.Proofs.Metatheory.FullAbstraction.combined_iff",
  "K7PL.Proofs.Metatheory.FullAbstraction.source_bisim",
  "K7PL.Proofs.Metatheory.FullAbstraction.FigureTwo.separates",
  "K7PL.Proofs.Metatheory.Boudol.free_iff",
  "K7PL.Proofs.Metatheory.Boudol.encode_rename",
  "K7PL.Proofs.Metatheory.Boudol.immediate_iff",
  "K7PL.Proofs.Metatheory.Boudol.may_iff_of_operational",
  "K7PL.Proofs.Metatheory.Boudol.rename_comp",
  "K7PL.Proofs.Metatheory.Boudol.encode_async",
  "K7PL.Proofs.Metatheory.Boudol.encode_congr",
  "K7PL.Proofs.Metatheory.Boudol.immediate_congr",
  "K7PL.Proofs.Metatheory.Boudol.immediate_persists",
  "K7PL.Proofs.Metatheory.Boudol.three_steps",
  "K7PL.Proofs.Metatheory.Boudol.operational_completeness",
  "K7PL.Proofs.Metatheory.Boudol.may_preserved",
  "K7PL.Proofs.Metatheory.Boudol.may_iff_of_soundness",
  "K7PL.Proofs.Metatheory.InertPaths.one",
  "K7PL.Proofs.Metatheory.InertPaths.many",
  "K7PL.Proofs.Metatheory.InertPaths.soundness",
  "K7PL.Proofs.Metatheory.InertPaths.infinite_after",
  "K7PL.Proofs.Metatheory.InertPaths.reflects",
  "K7PL.Proofs.Metatheory.STLC.rename_typed",
  "K7PL.Proofs.Metatheory.STLC.weakening",
  "K7PL.Proofs.Metatheory.STLC.simultaneous",
  "K7PL.Proofs.Metatheory.STLC.substitution",
  "K7PL.Proofs.Metatheory.STLC.preservation",
  "K7PL.Proofs.Metatheory.STLC.subjectReduction",
  "K7PL.Proofs.Metatheory.STLC.progress",
  "K7PL.Proofs.Metatheory.STLC.eval_preservation",
  "K7PL.Proofs.Metatheory.STLC.subst_identity",
  "K7PL.Proofs.Metatheory.STLC.open_lift",
  "K7PL.Proofs.Metatheory.STLC.subst_contract",
  "K7PL.Proofs.Metatheory.STLC.parallel_substitution",
  "K7PL.Proofs.Metatheory.STLC.triangle",
  "K7PL.Proofs.Metatheory.STLC.parallel_diamond",
  "K7PL.Proofs.Metatheory.STLC.parallel_steps",
  "K7PL.Proofs.Metatheory.STLC.confluence",
  "K7PL.Proofs.Metatheory.STLC.normal_unique",
  "K7PL.Proofs.Metatheory.STLC.reducibility_criteria",
  "K7PL.Proofs.Metatheory.STLC.abstraction",
  "K7PL.Proofs.Metatheory.STLC.fundamental",
  "K7PL.Proofs.Metatheory.STLC.reducible",
  "K7PL.Proofs.Metatheory.STLC.strong_normalization",
  "K7PL.Proofs.Metatheory.STLC.normal_exists",
  "K7PL.Proofs.Metatheory.ParametricSecurity.related_return",
  "K7PL.Proofs.Metatheory.ParametricSecurity.related_bind",
  "K7PL.Proofs.Metatheory.ParametricSecurity.related_up",
  "K7PL.Proofs.Metatheory.ParametricSecurity.noninterference_of_parametricity",
  "K7PL.Proofs.Metatheory.GrMini.linear_substitution",
  "K7PL.Proofs.Metatheory.GrMini.graded_substitution",
  "K7PL.Proofs.Metatheory.FireTriangle.inconsistent",
  "K7PL.Proofs.Metatheory.Handlers.handle_unique",
  "K7PL.Proofs.Metatheory.Handlers.choice_bind",
  "K7PL.Proofs.Metatheory.Handlers.once_choice",
  "K7PL.Proofs.Metatheory.Handlers.once_not_algebraic",
  "K7PL.Proofs.Metatheory.Metasubstitution.weakened_body",
  "K7PL.Proofs.Metatheory.Metasubstitution.worked_example",
  "K7PL.Proofs.Metatheory.LinearSubstitution.two_positions",
  "K7PL.Proofs.Metatheory.LinearSubstitution.self_composition",
  "K7PL.Proofs.Metatheory.PatternBranch.true_case",
  "K7PL.Proofs.Metatheory.PatternBranch.false_case",
  "K7PL.Proofs.Metatheory.PatternBranch.waiting_match",
  "K7PL.Proofs.Metatheory.ContextualCalculus.substitute",
  "K7PL.Proofs.Metatheory.ContextualCalculus.contract",
  "K7PL.Proofs.Metatheory.ContextualCalculus.lift_identity",
  "K7PL.Proofs.Metatheory.ContextualCalculus.independent",
  "K7PL.Proofs.Metatheory.ContextualCalculus.compose",
  "K7PL.Proofs.Metatheory.ContextualCalculus.compose_independent",
  "K7PL.Proofs.Metatheory.CartesianMachine.skip",
  "K7PL.Proofs.Metatheory.CartesianMachine.cdr",
  "K7PL.Proofs.Metatheory.CartesianMachine.car",
  "K7PL.Proofs.Metatheory.CartesianMachine.push",
  "K7PL.Proofs.Metatheory.CartesianMachine.swap",
  "K7PL.Proofs.Metatheory.CartesianMachine.cons",
  "K7PL.Proofs.Metatheory.LensComposition.getPut",
  "K7PL.Proofs.Metatheory.LensComposition.putGet",
  "K7PL.Proofs.Metatheory.IndexedCost.done",
  "K7PL.Proofs.Metatheory.IndexedCost.advance",
  "K7PL.Proofs.Metatheory.IndexedCost.no_uniform_bound",
  "K7PL.Proofs.Metatheory.DestinationModes.same_scope",
  "K7PL.Proofs.Metatheory.DestinationModes.distinct_scopes",
  "K7PL.Proofs.Metatheory.DestinationModes.enter_scope",
  "K7PL.Proofs.Metatheory.DestinationModes.insensitive",
  "K7PL.Proofs.Metatheory.Stratification.criterion",
  "K7PL.Proofs.Metatheory.FairRefinement.wf2",
  "K7PL.Proofs.Metatheory.StringDiagrams.scalar_exchange",
  "K7PL.Proofs.Metatheory.SortedNames.substitution",
  "K7PL.Proofs.Metatheory.BinaryCut.preservation",
  "K7PL.Proofs.Metatheory.BinaryCut.progress",
  "K7PL.Proofs.Metatheory.RoleProjection.conflicting_branches",
  "K7PL.Proofs.Metatheory.RoleProjection.equal_branches",
  "K7PL.Proofs.Metatheory.InitialRefusals.figure_two",
  "K7PL.Proofs.Metatheory.FusionCatalyst.catalyst",
  "K7PL.Proofs.Metatheory.SessionDuality.views_dual",
  "K7PL.Proofs.Metatheory.SessionDuality.Macros.fork_typed",
  "K7PL.Proofs.Metatheory.SessionDuality.Macros.send_typed",
  "K7PL.Proofs.Metatheory.SessionDuality.Macros.tellL_typed",
  "K7PL.Proofs.Metatheory.SessionDuality.Macros.tellR_typed",
  "K7PL.Proofs.Metatheory.SessionDuality.Macros.receive_typed",
  "K7PL.Proofs.Metatheory.SessionDuality.Macros.ask_typed",
  "K7PL.Proofs.Metatheory.SessionDuality.Macros.close_typed",
  "K7PL.Proofs.Metatheory.SessionDuality.encode_dual_iff",
  "K7PL.Proofs.Metatheory.HennessyMilner.greatest",
  "K7PL.Proofs.Metatheory.HennessyMilner.bounded",
  "K7PL.Proofs.Metatheory.HennessyMilner.characterization",
  "K7PL.Proofs.Metatheory.SilentChoice.silent_prefix",
  "K7PL.Proofs.Metatheory.SilentChoice.choice_separates",
  "K7PL.Proofs.Metatheory.SilentLaws.T1",
  "K7PL.Proofs.Metatheory.SilentLaws.T2",
  "K7PL.Proofs.Metatheory.SilentLaws.T3",
  "K7PL.Proofs.Metatheory.LocalNames.close_open",
  "K7PL.Proofs.Metatheory.LocalNames.open_close",
  "K7PL.Proofs.Metatheory.NameIdentification.distinct",
  "K7PL.Proofs.Metatheory.NameIdentification.identified",
  "K7PL.Proofs.Metatheory.Wilke.step_iff",
  "K7PL.Proofs.Metatheory.Wilke.accepts_iff",
  "K7PL.Proofs.Metatheory.Wilke.Basic.accepts_iff_sat",
  "K7PL.Proofs.Metatheory.Wilke.Basic.wins_iff_sat",
  "K7PL.Proofs.Metatheory.Wilke.Paths.termination_iff",
  "K7PL.Proofs.Metatheory.Wilke.Paths.eventually_iff",
  "K7PL.Proofs.Metatheory.Wilke.Paths.recurring_iff",
  "K7PL.Proofs.Metatheory.Wilke.Segments.odd_iff",
  "K7PL.Proofs.Metatheory.Wilke.Segments.even_iff",
  "K7PL.Proofs.Metatheory.Wilke.Segments.return_parity",
  "K7PL.Proofs.Metatheory.Wilke.Segments.positive",
  "K7PL.Proofs.Metatheory.Wilke.Segments.runs_iff",
  "K7PL.Proofs.Metatheory.LinearNames.residual",
  "K7PL.Proofs.Metatheory.LinearNames.uses",
  "K7PL.Proofs.Metatheory.LinearNames.in_scope",
  "K7PL.Proofs.Metatheory.LinearNames.binders",
  "K7PL.Proofs.Metatheory.LinearNames.fresh_use",
  "K7PL.Proofs.Metatheory.ExplicitLoop.typed",
  "K7PL.Proofs.Metatheory.ExplicitLoop.fails_preservation",
  "K7PL.Proofs.Metatheory.SilentProjection.edges",
  "K7PL.Proofs.Metatheory.SilentProjection.laws",
  "K7PL.Proofs.Metatheory.Boudol.sendFresh",
  "K7PL.Proofs.Metatheory.Boudol.move_iff",
  "K7PL.Proofs.Metatheory.Boudol.hidden_iff",
  "K7PL.Proofs.Metatheory.Boudol.class_completion",
  "K7PL.Proofs.Metatheory.Boudol.conditional_paths",
  "K7PL.Proofs.Metatheory.Boudol.inert_step",
  "K7PL.Proofs.Metatheory.Boudol.private_completion",
  "K7PL.Proofs.Metatheory.ScopedForwarding.scoped_seq",
  "K7PL.Proofs.Metatheory.ScopedForwarding.answers_seq",
  "K7PL.Proofs.Metatheory.ScopedForwarding.delimitation",
  "K7PL.Proofs.Metatheory.ScopedForwarding.bind_escape",
  "K7PL.Proofs.Metatheory.ScopedForwarding.forwarded",
  "K7PL.Proofs.Metatheory.GradedFork.sendVec",
  "K7PL.Proofs.Metatheory.GradedFork.addServer",
  "K7PL.Proofs.Metatheory.GradedFork.broadcaster",
  "K7PL.Proofs.Metatheory.GradedFork.aggregateRecv",
  "K7PL.Proofs.Metatheory.Wilke.Priority.legal_edge",
  "K7PL.Proofs.Metatheory.Wilke.Priority.reaches_iff",
  "K7PL.Proofs.Metatheory.Wilke.Priority.dominates",
  "K7PL.Proofs.Metatheory.Wilke.Priority.recurrent",
  "K7PL.Proofs.Metatheory.Wilke.Priority.suffix",
  "K7PL.Proofs.Metatheory.Wilke.Priority.finite_returns",
  "K7PL.Proofs.Metatheory.Wilke.run_mono",
  "K7PL.Proofs.Metatheory.Wilke.Graph.unroll",
  "K7PL.Proofs.Metatheory.Wilke.graph_iff",
  "K7PL.Proofs.Metatheory.Wilke.Composition.negative_boundary",
  "K7PL.Proofs.Metatheory.Wilke.Composition.cut",
  "K7PL.Proofs.Metatheory.Wilke.Composition.graft",
  "K7PL.Proofs.Metatheory.Wilke.Composition.substitution",
  "K7PL.Proofs.Metatheory.Wilke.Unfold.reindex",
  "K7PL.Proofs.Metatheory.Wilke.Unfold.jump_iff",
  "K7PL.Proofs.Metatheory.Wilke.Unfold.unfold_iff",
  "K7PL.Proofs.Metatheory.Wilke.Unfold.fixed",
  "K7PL.Proofs.Metatheory.Wilke.Unfold.sandwich",
  "K7PL.Proofs.Metatheory.Wilke.Extrema.least_iff",
  "K7PL.Proofs.Metatheory.Wilke.Extrema.greatest_iff",
  "K7PL.Proofs.Metatheory.Wilke.Compiler.recurrence_iff",
  "K7PL.Proofs.Metatheory.Wilke.Compiler.identity_boundary",
  "K7PL.Proofs.Metatheory.Wilke.Compiler.at_step",
  "K7PL.Proofs.Metatheory.Wilke.Compiler.negative_origin",
  "K7PL.Proofs.Metatheory.Wilke.Compiler.correct",
  "K7PL.Proofs.Metatheory.Wilke.Compiler.accepts_iff_sat",
  "K7PL.Proofs.Metatheory.Wilke.Compiler.accepts_iff_segments",
  "K7PL.Proofs.Metatheory.Wilke.Compiler.wins_iff_sat",
  "K7PL.Proofs.Metatheory.Diagonal.exists_projection",
  "K7PL.Proofs.Metatheory.Diagonal.forall_projection",
  "K7PL.Proofs.Metatheory.Diagonal.codes",
  "K7PL.Proofs.Metatheory.Diagonal.diagonal",
  "K7PL.Proofs.Metatheory.Diagonal.test_both",
  "K7PL.Proofs.Metatheory.Diagonal.marked_both",
  "K7PL.Proofs.Metatheory.Diagonal.recurrence_diagonal",
  "K7PL.Proofs.Metatheory.Diagonal.upward",
  "K7PL.Proofs.Metatheory.Diagonal.downward",
  "K7PL.Proofs.Metatheory.Diagonal.least_stages",
  "K7PL.Proofs.Metatheory.Diagonal.greatest_stages",
  "K7PL.Proofs.Metatheory.Diagonal.both_sat",
  "K7PL.Proofs.Metatheory.Diagonal.separation",
  "K7PL.Proofs.Metatheory.Diagonal.no_uniform_recurrence",
  "K7PL.Proofs.Metatheory.Carreiro.recurrence_iff",
  "K7PL.Proofs.Metatheory.Carreiro.visits_iff",
  "K7PL.Proofs.Metatheory.Boudol.class_path_iff",
  "K7PL.Proofs.Metatheory.Boudol.class_infinite_iff",
  "K7PL.Proofs.Metatheory.Boudol.conditional_sound",
  "K7PL.Proofs.Metatheory.Boudol.conditional_divergence",
  "K7PL.Proofs.Metatheory.Boudol.conditional_success",
  "K7PL.Proofs.Metatheory.Boudol.expose_step",
  "K7PL.Proofs.Metatheory.Boudol.expose_inert",
  "K7PL.Proofs.Metatheory.Boudol.separate_square",
  "K7PL.Proofs.Metatheory.Boudol.commutes_of_alignment",
  "K7PL.Proofs.Metatheory.Boudol.first_of_recovery",
  "K7PL.Proofs.Metatheory.Boudol.Contexts.same_holes",
  "K7PL.Proofs.Metatheory.Boudol.Contexts.fill_translation",
  "K7PL.Proofs.Metatheory.Boudol.Contexts.compositional",
  "K7PL.Proofs.Metatheory.Boudol.Frame.collect",
  "K7PL.Proofs.Metatheory.Boudol.collected_step",
  "K7PL.Proofs.Metatheory.Boudol.collected_inert",
  "K7PL.Proofs.Metatheory.Boudol.async_congr",
  "K7PL.Proofs.Metatheory.Boudol.async_step",
  "K7PL.Proofs.Metatheory.Boudol.plain_form",
  "K7PL.Proofs.Metatheory.Boudol.factor_names",
  "K7PL.Proofs.Metatheory.Boudol.Restrictions.trim",
  "K7PL.Proofs.Metatheory.Boudol.rename_after",
  "K7PL.Proofs.Metatheory.Boudol.invert_before",
  "K7PL.Proofs.Metatheory.Boudol.normal_step",
  "K7PL.Proofs.Metatheory.Boudol.unmap_expansion",
  "K7PL.Proofs.Metatheory.Boudol.reflect_expansion",
  "K7PL.Proofs.Metatheory.Boudol.reflect_expansions",
  "K7PL.Proofs.Metatheory.Boudol.lower_neighbour",
  "K7PL.Proofs.Metatheory.Boudol.private_fresh",
  "K7PL.Proofs.Metatheory.Boudol.free_congr",
  "K7PL.Proofs.Metatheory.Boudol.free_step",
  "K7PL.Proofs.Metatheory.Boudol.Pick.compare",
  "K7PL.Proofs.Metatheory.Boudol.Select.same",
  "K7PL.Proofs.Metatheory.Boudol.Select.distinct",
  "K7PL.Proofs.Metatheory.Boudol.shared_peak",
  "K7PL.Proofs.Metatheory.Boudol.shared_outcome",
  "K7PL.Proofs.Metatheory.Boudol.commute_shared",
  "K7PL.Proofs.Metatheory.Boudol.Literal.chosen_endpoint",
  "K7PL.Proofs.Metatheory.Boudol.Literal.representative",
  "K7PL.Proofs.Metatheory.Boudol.Literal.reachable",
  "K7PL.Proofs.Metatheory.Boudol.Literal.terminal",
  "K7PL.Proofs.Metatheory.Boudol.Literal.outside",
  "K7PL.Proofs.Metatheory.Boudol.Literal.literal_fails",
  "K7PL.Proofs.Metatheory.Boudol.private_pair_at",
  "K7PL.Proofs.Metatheory.Boudol.recognise_pair",
  "K7PL.Proofs.Metatheory.Boudol.finish_recognised",
  "K7PL.Proofs.Metatheory.Boudol.recover_first",
  "K7PL.Proofs.Metatheory.Boudol.first_on_classes",
  "K7PL.Proofs.Metatheory.Boudol.expansion_join",
  "K7PL.Proofs.Metatheory.Boudol.rigid_replay",
  "K7PL.Proofs.Metatheory.Boudol.replay_many",
  "K7PL.Proofs.Metatheory.Boudol.factor_congruence",
  "K7PL.Proofs.Metatheory.Boudol.Rigid.congr",
  "K7PL.Proofs.Metatheory.Boudol.Rigid.outside",
  "K7PL.Proofs.Metatheory.Boudol.rigid_plain",
  "K7PL.Proofs.Metatheory.Boudol.Restrictions.rigid_trim",
  "K7PL.Proofs.Metatheory.Boudol.postpone_folds",
  "K7PL.Proofs.Metatheory.Boudol.rigid_normal",
  "K7PL.Proofs.Metatheory.Boudol.preparation",
  "K7PL.Proofs.Metatheory.Boudol.first_of_recognition",
  "K7PL.Proofs.Metatheory.Boudol.count_rigid",
  "K7PL.Proofs.Metatheory.Boudol.bound_payload",
  "K7PL.Proofs.Metatheory.Boudol.roles_rigid",
  "K7PL.Proofs.Metatheory.Boudol.roles_encode",
  "K7PL.Proofs.Metatheory.Boudol.open_roles",
  "K7PL.Proofs.Metatheory.Boudol.Pick.rigid",
  "K7PL.Proofs.Metatheory.Boudol.prefix_origins",
  "K7PL.Proofs.Metatheory.Boudol.rebind_private",
  "K7PL.Proofs.Metatheory.Boudol.first_private",
  "K7PL.Proofs.Metatheory.Boudol.expand_private",
  "K7PL.Proofs.Metatheory.Boudol.expands_async_congr",
  "K7PL.Proofs.Metatheory.Boudol.rigid_peak",
  "K7PL.Proofs.Metatheory.Boudol.private_normal",
  "K7PL.Proofs.Metatheory.Boudol.plain_peak",
  "K7PL.Proofs.Metatheory.Boudol.Match.rigid",
  "K7PL.Proofs.Metatheory.Boudol.Match.select",
  "K7PL.Proofs.Metatheory.Boudol.select_before",
  "K7PL.Proofs.Metatheory.Boudol.Match.project",
  "K7PL.Proofs.Metatheory.Boudol.shared_of_matching",
  "K7PL.Proofs.Metatheory.Boudol.outcome_of_matching",
  "K7PL.Proofs.Metatheory.Boudol.lift_completion",
  "K7PL.Proofs.Metatheory.Boudol.lift_success",
  "K7PL.Proofs.Metatheory.Boudol.asynchronous_move",
  "K7PL.Proofs.Metatheory.Boudol.reachable_async",
  "K7PL.Proofs.Metatheory.Boudol.restrict_private",
  "K7PL.Proofs.Metatheory.Boudol.first_async",
  "K7PL.Proofs.Metatheory.Boudol.commute_async",
  "K7PL.Proofs.Metatheory.Boudol.paths_of_matching",
  "K7PL.Proofs.Metatheory.Boudol.sound_of_matching",
  "K7PL.Proofs.Metatheory.Boudol.divergence_of_matching",
  "K7PL.Proofs.Metatheory.Boudol.success_of_matching",
  "K7PL.Proofs.Metatheory.Boudol.Restrictions.embed_injective",
  "K7PL.Proofs.Metatheory.Boudol.Restrictions.transport",
  "K7PL.Proofs.Metatheory.Boudol.Rigid.map",
  "K7PL.Proofs.Metatheory.Boudol.Opening.plain_iff",
  "K7PL.Proofs.Metatheory.Boudol.Opening.mapped",
  "K7PL.Proofs.Metatheory.Boudol.Opening.tracks",
  "K7PL.Proofs.Metatheory.Boudol.free_image",
  "K7PL.Proofs.Metatheory.Boudol.Opening.canonical",
  "K7PL.Proofs.Metatheory.Boudol.Opening.read_scope",
  "K7PL.Proofs.Metatheory.Boudol.Opening.live_injection",
  "K7PL.Proofs.Metatheory.Boudol.vacuous_scope",
  "K7PL.Proofs.Metatheory.Boudol.rename_injective",
  "K7PL.Proofs.Metatheory.Boudol.Match.reflect_some",
  "K7PL.Proofs.Metatheory.Boudol.scope_bijection",
  "K7PL.Proofs.Metatheory.Boudol.scope_matching",
  "K7PL.Proofs.Metatheory.Boudol.private_square",
  "K7PL.Proofs.Metatheory.Boudol.private_commutes",
  "K7PL.Proofs.Metatheory.Boudol.one_private",
  "K7PL.Proofs.Metatheory.Boudol.many_private",
  "K7PL.Proofs.Metatheory.Boudol.infinite_private",
  "K7PL.Proofs.Metatheory.Boudol.infinite_private_step",
  "K7PL.Proofs.Metatheory.Boudol.consequences_of_recognition",
  "K7PL.Proofs.Metatheory.Boudol.self_payload_boundary",
  "K7PL.Proofs.Metatheory.Boudol.Opening.peel",
  "K7PL.Proofs.Metatheory.Boudol.Rigid.source",
  "K7PL.Proofs.Metatheory.Boudol.Rigid.encoded",
  "K7PL.Proofs.Metatheory.Boudol.Restrictions.encode_wrap",
  "K7PL.Proofs.Metatheory.Boudol.Opening.free",
  "K7PL.Proofs.Metatheory.Boudol.source_allocation",
  "K7PL.Proofs.Metatheory.Boudol.encode_offer",
  "K7PL.Proofs.Metatheory.Boudol.encode_reply",
  "K7PL.Proofs.Metatheory.Boudol.expose_offer",
  "K7PL.Proofs.Metatheory.Boudol.layout_of_opening",
  "K7PL.Proofs.Metatheory.Boudol.Layout.avoid",
  "K7PL.Proofs.Metatheory.Boudol.Layout.reclose",
  "K7PL.Proofs.Metatheory.Boudol.Layout.restore",
  "K7PL.Proofs.Metatheory.Boudol.select_output",
  "K7PL.Proofs.Metatheory.Boudol.select_input",
  "K7PL.Proofs.Metatheory.Boudol.select_source_pair",
  "K7PL.Proofs.Metatheory.Boudol.regroup",
  "K7PL.Proofs.Metatheory.Boudol.map_pending",
  "K7PL.Proofs.Metatheory.Boudol.source_context",
  "K7PL.Proofs.Metatheory.Boudol.recognition",
  "K7PL.Proofs.Metatheory.Boudol.first_reaction",
  "K7PL.Proofs.Metatheory.Boudol.complete_paths",
  "K7PL.Proofs.Metatheory.Boudol.sound_classes",
  "K7PL.Proofs.Metatheory.Boudol.finish_or_congruent",
  "K7PL.Proofs.Metatheory.Boudol.sound_modulo",
  "K7PL.Proofs.Metatheory.Boudol.reflect_divergence",
  "K7PL.Proofs.Metatheory.Boudol.reachable_success",
  "K7PL.Proofs.Metatheory.Boudol.weak_representatives",
  "K7PL.Proofs.Metatheory.Boudol.weak_classes",
  "K7PL.Proofs.Metatheory.Boudol.target_correspondence",
  "K7PL.Proofs.Metatheory.Boudol.target_observations",
  "K7PL.Proofs.Metatheory.Boudol.reference_witness",
  "K7PL.Proofs.Metatheory.InertPaths.private_tail",
  "K7PL.Proofs.Metatheory.Boudol.self_payload_boundary_at",
  "K7PL.Proofs.Metatheory.Boudol.zero_no_inert",
  "K7PL.Proofs.Metatheory.Boudol.complete_privately",
  "K7PL.Proofs.Metatheory.Boudol.after_stationary",
  "K7PL.Proofs.Metatheory.Boudol.self_payload_unreachable",
  "K7PL.Proofs.Metatheory.Boudol.no_self_endpoint",
  "K7PL.Proofs.Metatheory.Boudol.Handshake.sorted_map",
  "K7PL.Proofs.Metatheory.Boudol.Handshake.sorted_encode",
  "K7PL.Proofs.Metatheory.Boudol.Handshake.sorted_congr",
  "K7PL.Proofs.Metatheory.Boudol.Handshake.sorted_step",
  "K7PL.Proofs.Metatheory.Boudol.Handshake.no_self_subterm",
  "K7PL.Proofs.Metatheory.ExplicitLoop.step_scoped",
  "K7PL.Proofs.Metatheory.ExplicitLoop.source_closed",
  "K7PL.Proofs.Metatheory.ExplicitLoop.closed_failure",
  "K7PL.Proofs.Metatheory.LabelledFairness.taken_record",
  "K7PL.Proofs.Metatheory.LabelledFairness.disabled_record",
  "K7PL.Proofs.Metatheory.LabelledFairness.weak_record",
  "K7PL.Proofs.Metatheory.LabelledFairness.strong_record",
  "K7PL.Proofs.Metatheory.LabelledFairness.erase_iff",
  "K7PL.Proofs.Metatheory.LabelledFairness.disabled_endpoints",
  "K7PL.Proofs.Metatheory.Leftovers.framing",
  "K7PL.Proofs.Metatheory.Leftovers.swap",
  "K7PL.Proofs.Metatheory.Leftovers.two_clients",
  "K7PL.Proofs.Metatheory.StreamProcessors.discrete",
  "K7PL.Proofs.Metatheory.StreamProcessors.continuous_run",
  "K7PL.Proofs.Metatheory.StreamProcessors.skipped_symbol",
  "K7PL.Proofs.Metatheory.StreamProcessors.fast_forward",
  "K7PL.Proofs.Metatheory.StreamProcessors.complete",
  "K7PL.Proofs.Metatheory.NominalModal.Frame.sound",
  "K7PL.Proofs.Metatheory.NominalModal.Frame.distinguish",
  "K7PL.Proofs.Metatheory.NominalModal.Frame.complete",
  "K7PL.Proofs.Metatheory.NominalModal.support_control",
  "K7PL.Proofs.Metatheory.NominalModal.Control.empty_image",
] as const;

/**
 * Structural audit of a captured build log. Returns error
 * strings in check order (sorryAx, then machine-soundness
 * theorems, then bridge / native-boundary declarations); an
 * empty array means the log satisfies the contract.
 */
export function checkBuildLog(text: string): string[] {
  const errors: string[] = [];
  if (stripAnsi(text).includes("sorryAx")) {
    errors.push("Lean axiom audit found sorryAx in the build output.");
  }
  const records = parseAxiomRecords(text);
  const hasDependsRecord = (name: string): boolean =>
    records.some((record) => record.name === name && record.kind === "depends");
  const hasAnyRecord = (name: string): boolean =>
    records.some((record) => record.name === name);
  for (const theorem of MACHINE_SOUNDNESS_THEOREMS) {
    if (!hasDependsRecord(theorem)) {
      errors.push(`Missing axiom audit for ${theorem}.`);
    }
  }
  for (const declaration of BRIDGE_NATIVE_DECLARATIONS) {
    if (!hasAnyRecord(declaration)) {
      errors.push(`Missing axiom audit for ${declaration}.`);
    }
  }
  for (const declaration of DOMAIN_THEOREMS) {
    if (!hasAnyRecord(declaration)) {
      errors.push(`Missing axiom audit for ${declaration}.`);
    }
  }
  return errors;
}

export interface BuildProofsResult {
  /** Lake's exit code when it failed, else 1 on audit failure, else 0. */
  exitCode: number;
  log: string;
  errors: string[];
}

export interface RunBuildProofsOptions {
  /** When set, the captured log is written to this path (tee). */
  logPath?: string;
  /** Working directory for `lake build` (the proofs directory). */
  workingDir?: string;
}

/**
 * Run `lake build K7PL2Lean KLeanArchive K7PLProofs`, capture the log, and audit it
 * with {@link checkBuildLog}. A non-zero lake exit is itself a
 * failure, mirroring `set -euo pipefail` in the shell script:
 * the audit verdict never overrides a failed build.
 */
export async function runBuildProofs(
  options: RunBuildProofsOptions = {},
): Promise<BuildProofsResult> {
  const command = new Deno.Command("lake", {
    args: ["build", "K7PL2Lean", "KLeanArchive", "K7PLProofs"],
    stdout: "piped",
    stderr: "piped",
    cwd: options.workingDir,
  });
  const { code, stdout, stderr } = await command.output();
  const decoder = new TextDecoder();
  const log = decoder.decode(stdout) + decoder.decode(stderr);
  if (options.logPath !== undefined) {
    await Deno.writeTextFile(options.logPath, log);
  }
  const errors: string[] = [];
  if (code !== 0) {
    errors.push(
      `lake build K7PL2Lean KLeanArchive K7PLProofs exited with code ${code}`,
    );
  }
  errors.push(...checkBuildLog(log));
  return {
    exitCode: code !== 0 ? code : (errors.length > 0 ? 1 : 0),
    log,
    errors,
  };
}

export function parseCliArgs(argv: string[]): Map<string, string | boolean> {
  const flags = new Map<string, string | boolean>();
  for (let i = 0; i < argv.length; i++) {
    const arg = argv[i];
    if (!arg.startsWith("--")) continue;
    const key = arg.slice(2);
    const eq = key.indexOf("=");
    if (eq >= 0) {
      flags.set(key.slice(0, eq), key.slice(eq + 1));
    } else if (key === "build") {
      flags.set(key, true);
    } else if (i + 1 < argv.length && !argv[i + 1].startsWith("--")) {
      flags.set(key, argv[++i]);
    } else {
      flags.set(key, true);
    }
  }
  return flags;
}

/**
 * CLI: `--log <file>` audits an existing log without running
 * lake; `--build [--log-output <file>] [--workdir <dir>]` runs
 * lake, tees the log to stdout and to --log-output when given,
 * then audits it. Returns a process exit code. The parent
 * controller (main.ts) is intentionally not wired to this command
 * in this slice; run this file directly.
 */
export async function runBuildProofsCli(argv: string[]): Promise<number> {
  const args = parseCliArgs(argv);
  const logPath = args.get("log");
  const build = args.get("build") === true;
  if (typeof logPath !== "string" && !build) {
    console.error(
      "usage: deno run --allow-read --allow-run --allow-write src/build_proofs.ts --log <log> | --build [--log-output <log>] [--workdir <dir>]",
    );
    return 2;
  }
  try {
    let result: BuildProofsResult;
    if (typeof logPath === "string") {
      const log = await Deno.readTextFile(logPath);
      const errors = checkBuildLog(log);
      result = { exitCode: errors.length > 0 ? 1 : 0, log, errors };
    } else {
      result = await runBuildProofs({
        logPath: typeof args.get("log-output") === "string"
          ? String(args.get("log-output"))
          : undefined,
        workingDir: typeof args.get("workdir") === "string"
          ? String(args.get("workdir"))
          : undefined,
      });
      if (result.log !== "") {
        Deno.stdout.writeSync(new TextEncoder().encode(result.log));
      }
    }
    if (result.errors.length > 0) {
      for (const error of result.errors) console.error(`::error::${error}`);
      return result.exitCode;
    }
    console.log("build proofs audit passed");
    return 0;
  } catch (error) {
    console.error(
      `build proofs audit failed: ${
        error instanceof Error ? error.message : String(error)
      }`,
    );
    return 1;
  }
}

if (import.meta.main) {
  Deno.exit(await runBuildProofsCli(Deno.args));
}
