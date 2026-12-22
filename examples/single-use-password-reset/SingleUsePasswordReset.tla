---------------------- MODULE SingleUsePasswordReset ----------------------
EXTENDS Naturals

MaxClock == 4
VARIABLES clock, issuedAt, valid, used, passwordChanged
vars == <<clock, issuedAt, valid, used, passwordChanged>>

Init ==
  /\ clock = 0
  /\ issuedAt = 0
  /\ valid = FALSE
  /\ used = FALSE
  /\ passwordChanged = FALSE

Issue ==
  /\ ~valid
  /\ ~used
  /\ clock <= 2
  /\ valid' = TRUE
  /\ issuedAt' = clock
  /\ UNCHANGED <<clock, used, passwordChanged>>

Tick ==
  /\ clock < MaxClock
  /\ clock' = clock + 1
  /\ valid' = valid /\ (clock' < issuedAt + 2)
  /\ UNCHANGED <<issuedAt, used, passwordChanged>>

Consume ==
  /\ valid
  /\ ~used
  /\ clock < issuedAt + 2
  /\ used' = TRUE
  /\ valid' = FALSE
  /\ passwordChanged' = TRUE
  /\ UNCHANGED <<clock, issuedAt>>

Next == Issue \/ Tick \/ Consume
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ clock \in 0..MaxClock
  /\ issuedAt \in 0..MaxClock
  /\ valid \in BOOLEAN
  /\ used \in BOOLEAN
  /\ passwordChanged \in BOOLEAN

ValidNotExpired == valid => clock < issuedAt + 2
UsedCannotBeValid == used => ~valid
ChangeRequiresUse == passwordChanged => used
=============================================================================
