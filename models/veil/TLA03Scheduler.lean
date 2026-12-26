-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

-- Veil defaults to trusting SMT unsat results; reconstruct all solver proofs.
set_option veil.smt.trust false

/-!
# TLA-03 scheduler: first TLA-to-Veil migration pilot

Source: models/K7PLScheduler.tla
Positive profile: models/TLA03-FairScheduler.cfg
Negative control: models/TLA03-StarvationControl.cfg

This translation intentionally preserves the source's actions and parameters.
The TLA+ TypeOK invariant is enforced by Veil's typed state fields. The
TLA+ fairness clause is represented as the antecedent of the temporal
property, as required by Veil's temporal semantics.
-/ 

veil module K7PLScheduler

type fibre

enum FibreStatus = {Ready, Waiting, Terminated}
enum ProgramCounter = {PC0, PC1}

immutable individual fairPerFibre : Bool
immutable individual allowStarvation : Bool
immutable individual allowSuspend : Bool
immutable individual allowTerminate : Bool

function fibreStatus : fibre → FibreStatus
function pc : fibre → ProgramCounter
relation served : fibre → Bool
individual stalled : Bool
function terminatedAtPc : fibre → ProgramCounter

#gen_state

after_init {
  fibreStatus F := Ready
  pc F := PC0
  served F := false
  stalled := false
  terminatedAtPc F := PC0
}

-- TLA+ RunStep(f): pc[f] := 1 - pc[f], served := served ∪ {f}.
-- The two-valued enum is an exact representation of the source's {0, 1}.
action RunStep (f : fibre) {
  require fibreStatus f = Ready
  require ¬ stalled
  pc f := if pc f = PC0 then PC1 else PC0
  served f := true
}

action Suspend (f : fibre) {
  require allowSuspend
  require fibreStatus f = Ready
  fibreStatus f := Waiting
}

action Wake (f : fibre) {
  require fibreStatus f = Waiting
  fibreStatus f := Ready
}

action Terminate (f : fibre) {
  require allowTerminate
  require fibreStatus f = Ready
  terminatedAtPc f := pc f
  fibreStatus f := Terminated
}

action StallScheduler {
  require allowStarvation
  require ¬ stalled
  stalled := true
}

invariant [NoStall] ¬ stalled

invariant [NoTerminatedFibreExecutes]
  ∀ f, fibreStatus f = Terminated → pc f = terminatedAtPc f

-- TLA+: IF FairPerFibre THEN ∀ f ∈ Fibres : WF_vars(RunStep(f)) ELSE TRUE.
-- Veil has no fairness in the specification; encode it as the antecedent.
-- The property is checked under per-fibre weak fairness, not as an invariant.
temporal (only := check) [EventuallyEachServed]
  (⌜ fairPerFibre ⌝ → ∀ f, 𝒲ℱ (RunStep f)) → ∀ f, ◇ ⌜ served f ⌝

#gen_spec
#gen_executable

-- Positive TLA03-FairScheduler.cfg: two fibres, weak fairness enabled,
-- and the three optional behaviours disabled. No maxDepth is supplied.
-- The TLA+ profile has CHECK_DEADLOCK FALSE; Veil's default (no termination
-- clause) likewise does not report deadlocks.
#model_check { fibre := Fin 2 }
  { fairPerFibre := true, allowStarvation := false,
    allowSuspend := false, allowTerminate := false }

-- Under weak fairness each RunStep remains enabled in every reachable state.
-- Thus an infinite stuttering suffix is excluded by the fairness antecedent;
-- Veil's dead-end-only stuttering does not weaken this liveness check.
#temporal_check { fibre := Fin 2 }
  { fairPerFibre := true, allowStarvation := false,
    allowSuspend := false, allowTerminate := false }

-- Negative TLA03-StarvationControl.cfg: remove fairness and enable the
-- explicit scheduler-stall action. The expected counterexample is NoStall.
set_option veil.violationIsError false in
  #model_check { fibre := Fin 2 }
    { fairPerFibre := false, allowStarvation := true,
      allowSuspend := false, allowTerminate := false }

end K7PLScheduler
