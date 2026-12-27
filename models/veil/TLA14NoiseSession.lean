-- SPDX-FileCopyrightText: 2026 Cyprien PIERRE
--
-- SPDX-License-Identifier: CECILL-2.1

module

public import Veil.DSL

set_option veil.smt.trust false

/-!
This models only the order of the four abstract messages. Each role's
phase is the length of its prefix of send and accept events. The profile
does not inspect message contents or provide any cryptographic guarantees.
-/

veil module K7PLNoiseSession

immutable individual skipMessage : Bool

individual sentCH : Bool
individual acceptedCH : Bool
individual sentSH : Bool
individual acceptedSH : Bool
individual sentCF : Bool
individual acceptedCF : Bool
individual sentSF : Bool
individual acceptedSF : Bool
individual closed : Bool
individual failed : Bool

#gen_state

after_init {
  sentCH := false
  acceptedCH := false
  sentSH := false
  acceptedSH := false
  sentCF := false
  acceptedCF := false
  sentSF := false
  acceptedSF := false
  closed := false
  failed := false
}

action SendClientHello {
  require ¬ failed ∧ ¬ sentCH ∧ ¬ closed
  sentCH := true
}

action AcceptClientHello {
  require ¬ failed ∧ ¬ acceptedCH ∧ sentCH
  acceptedCH := true
}

action SendServerHello {
  require ¬ failed ∧ acceptedCH ∧ ¬ sentSH
  sentSH := true
}

action AcceptServerHello {
  require ¬ failed ∧ sentCH ∧ ¬ acceptedSH ∧ sentSH
  acceptedSH := true
}

action SendClientFinish {
  require ¬ failed ∧ acceptedSH ∧ ¬ sentCF
  sentCF := true
}

action AcceptClientFinish {
  require ¬ failed ∧ sentSH ∧ ¬ acceptedCF ∧ sentCF
  acceptedCF := true
}

action SendServerFinish {
  require ¬ failed ∧ acceptedCF ∧ ¬ sentSF
  sentSF := true
}

action AcceptServerFinish {
  require ¬ failed ∧ sentCF ∧ ¬ acceptedSF ∧ sentSF
  acceptedSF := true
  closed := true
}

action UnsafeSkipAccept {
  require ¬ failed ∧ skipMessage ∧ sentSH ∧ ¬ acceptedCF
  acceptedCF := true
}

action FailSession {
  require ¬ closed ∧ ¬ failed
  failed := true
}

invariant [NoPhaseSkip]
  ¬ skipMessage → ((acceptedSH → acceptedCH) ∧ (acceptedCF → acceptedSH) ∧
    (acceptedSF → acceptedCF))

invariant [MessagesAcceptedWereSent]
  (acceptedCH → sentCH) ∧ (acceptedSH → sentSH) ∧ (acceptedCF → sentCF) ∧ (acceptedSF → sentSF)

invariant [ClosedHandshakeComplete] ¬ skipMessage → closed → acceptedSF ∧ sentSF

action Stutter { pure () }

#gen_spec
#gen_executable

#model_check interpreted {} { skipMessage := false }

set_option veil.violationIsError false in
  #model_check interpreted {} { skipMessage := true }

end K7PLNoiseSession
