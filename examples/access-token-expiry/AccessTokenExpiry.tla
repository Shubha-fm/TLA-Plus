------------------------- MODULE AccessTokenExpiry -------------------------
EXTENDS Naturals

MaxClock == 4
VARIABLES clock, expiry, active, accesses
vars == <<clock, expiry, active, accesses>>

Init ==
  /\ clock = 0
  /\ expiry = 0
  /\ active = FALSE
  /\ accesses = 0

Issue ==
  /\ ~active
  /\ clock <= MaxClock - 2
  /\ expiry' = clock + 2
  /\ active' = TRUE
  /\ UNCHANGED <<clock, accesses>>

Tick ==
  /\ clock < MaxClock
  /\ clock' = clock + 1
  /\ active' = active /\ (clock' < expiry)
  /\ UNCHANGED <<expiry, accesses>>

Use ==
  /\ active
  /\ clock < expiry
  /\ accesses < 3
  /\ accesses' = accesses + 1
  /\ UNCHANGED <<clock, expiry, active>>

Revoke ==
  /\ active
  /\ active' = FALSE
  /\ UNCHANGED <<clock, expiry, accesses>>

Next == Issue \/ Tick \/ Use \/ Revoke
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ clock \in 0..MaxClock
  /\ expiry \in 0..MaxClock
  /\ active \in BOOLEAN
  /\ accesses \in 0..3
ActiveTokenNotExpired == active => clock < expiry
BoundedAccesses == accesses <= 3
=============================================================================
