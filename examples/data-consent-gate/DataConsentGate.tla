--------------------------- MODULE DataConsentGate ---------------------------
EXTENDS Naturals

VARIABLES consent, session, accesses
vars == <<consent, session, accesses>>

Init ==
  /\ consent = FALSE
  /\ session = FALSE
  /\ accesses = 0

GrantConsent ==
  /\ ~consent
  /\ consent' = TRUE
  /\ UNCHANGED <<session, accesses>>

OpenSession ==
  /\ consent
  /\ ~session
  /\ session' = TRUE
  /\ UNCHANGED <<consent, accesses>>

ReadData ==
  /\ consent
  /\ session
  /\ accesses < 3
  /\ accesses' = accesses + 1
  /\ UNCHANGED <<consent, session>>

RevokeConsent ==
  /\ consent
  /\ consent' = FALSE
  /\ session' = FALSE
  /\ UNCHANGED accesses

CloseSession ==
  /\ session
  /\ session' = FALSE
  /\ UNCHANGED <<consent, accesses>>

Next == GrantConsent \/ OpenSession \/ ReadData \/
        RevokeConsent \/ CloseSession
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ consent \in BOOLEAN
  /\ session \in BOOLEAN
  /\ accesses \in 0..3

SessionRequiresConsent == session => consent
BoundedReadCount == accesses <= 3
=============================================================================
