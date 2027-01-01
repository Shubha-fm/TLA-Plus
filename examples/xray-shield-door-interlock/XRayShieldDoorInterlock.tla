---------------- MODULE XRayShieldDoorInterlock ----------------
EXTENDS Naturals

VARIABLES shieldClosed, exposureActive, alarm
vars == <<shieldClosed, exposureActive, alarm>>

Init ==
  /\ shieldClosed = FALSE
  /\ exposureActive = FALSE
  /\ alarm = FALSE

EnableGuard ==
  /\ ~alarm
  /\ ~shieldClosed
  /\ shieldClosed' = TRUE
  /\ UNCHANGED <<exposureActive, alarm>>

StartWork ==
  /\ shieldClosed
  /\ ~alarm
  /\ ~exposureActive
  /\ exposureActive' = TRUE
  /\ UNCHANGED <<shieldClosed, alarm>>

StopWork ==
  /\ exposureActive
  /\ exposureActive' = FALSE
  /\ UNCHANGED <<shieldClosed, alarm>>

DetectHazard ==
  /\ ~alarm
  /\ alarm' = TRUE
  /\ exposureActive' = FALSE
  /\ shieldClosed' = FALSE

ClearHazard ==
  /\ alarm
  /\ ~exposureActive
  /\ alarm' = FALSE
  /\ UNCHANGED <<shieldClosed, exposureActive>>

DisableGuard ==
  /\ shieldClosed
  /\ ~exposureActive
  /\ shieldClosed' = FALSE
  /\ UNCHANGED <<exposureActive, alarm>>

Next == EnableGuard \/ StartWork \/ StopWork \/
        DetectHazard \/ ClearHazard \/ DisableGuard
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ shieldClosed \in BOOLEAN
  /\ exposureActive \in BOOLEAN
  /\ alarm \in BOOLEAN

WorkRequiresGuard == exposureActive => shieldClosed
HazardStopsWork == alarm => ~exposureActive /\ ~shieldClosed
=============================================================================
