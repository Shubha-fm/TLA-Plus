------------------------- MODULE QuantumKeyLifecycle -------------------------
EXTENDS Naturals

VARIABLES generated, authenticated, consumed, revoked
vars == <<generated, authenticated, consumed, revoked>>

Init ==
  /\ generated = FALSE
  /\ authenticated = FALSE
  /\ consumed = FALSE
  /\ revoked = FALSE

Generate ==
  /\ ~generated
  /\ generated' = TRUE
  /\ UNCHANGED <<authenticated, consumed, revoked>>

Authenticate ==
  /\ generated
  /\ ~authenticated
  /\ ~revoked
  /\ authenticated' = TRUE
  /\ UNCHANGED <<generated, consumed, revoked>>

Consume ==
  /\ authenticated
  /\ ~consumed
  /\ ~revoked
  /\ consumed' = TRUE
  /\ UNCHANGED <<generated, authenticated, revoked>>

Revoke ==
  /\ generated
  /\ ~revoked
  /\ revoked' = TRUE
  /\ UNCHANGED <<generated, authenticated, consumed>>

Next == Generate \/ Authenticate \/ Consume \/ Revoke
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ generated \in BOOLEAN
  /\ authenticated \in BOOLEAN
  /\ consumed \in BOOLEAN
  /\ revoked \in BOOLEAN

AuthenticatedOnlyIfGenerated == authenticated => generated
ConsumedOnlyIfAuthenticated == consumed => authenticated
RevocationRequiresGeneration == revoked => generated
=============================================================================
