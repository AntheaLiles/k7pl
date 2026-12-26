-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

set_option veil.smt.trust false

/-!
The two registered K7PLReplicaConvergence profiles fix InitialA and InitialB
to disjoint singletons. Each pair of bits encodes membership of UpdateA and
UpdateB respectively. All four sets are thus subsets of Updates by construction.
The two delivery assignments read the old outgoing message before clearing it.
-/

veil module K7PLReplicaConvergence

immutable individual connected : Bool
immutable individual fairDelivery : Bool
immutable individual overwrite : Bool

individual aa : Bool
individual ab : Bool
individual ba : Bool
individual bb : Bool
individual outABA : Bool
individual outABB : Bool
individual outBAA : Bool
individual outBAB : Bool

#gen_state

after_init {
  aa := true
  ab := false
  ba := false
  bb := true
  outABA := false
  outABB := false
  outBAA := false
  outBAB := false
}

action GossipAB {
  require ¬ outABA ∧ ¬ outABB
  require (aa ∧ ¬ ba) ∨ (ab ∧ ¬ bb)
  outABA := aa
  outABB := ab
}

action DeliverAB {
  require connected
  require outABA ∨ outABB
  ba := if overwrite then outABA else (ba || outABA)
  bb := if overwrite then outABB else (bb || outABB)
  outABA := false
  outABB := false
}

action GossipBA {
  require ¬ outBAA ∧ ¬ outBAB
  require (ba ∧ ¬ aa) ∨ (bb ∧ ¬ ab)
  outBAA := ba
  outBAB := bb
}

action DeliverBA {
  require connected
  require outBAA ∨ outBAB
  aa := if overwrite then outBAA else (aa || outBAA)
  ab := if overwrite then outBAB else (ab || outBAB)
  outBAA := false
  outBAB := false
}

-- [][Next]_vars permits stuttering even with an enabled non-stuttering step.
action Stutter { pure () }

invariant [AllIssuedUpdatesRetained]
  (aa ∨ ba ∨ outABA ∨ outBAA) ∧ (ab ∨ bb ∨ outABB ∨ outBAB)

temporal (only := check) [EventuallyConverged]
  (⌜ fairDelivery ⌝ → (𝒲ℱ GossipAB ∧ 𝒲ℱ DeliverAB ∧ 𝒲ℱ GossipBA ∧ 𝒲ℱ DeliverBA)) →
    ◇ ⌜ aa = ba ∧ ab = bb ∧ ¬ outABA ∧ ¬ outABB ∧ ¬ outBAA ∧ ¬ outBAB ⌝

#gen_spec
#gen_executable

#model_check interpreted {} { connected := true, fairDelivery := true, overwrite := false }
#temporal_check interpreted {} { connected := true, fairDelivery := true, overwrite := false }

set_option veil.violationIsError false in
  #model_check interpreted {} { connected := true, fairDelivery := false, overwrite := true }

end K7PLReplicaConvergence
