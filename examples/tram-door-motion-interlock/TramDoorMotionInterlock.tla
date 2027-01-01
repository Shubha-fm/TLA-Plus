---------------- MODULE TramDoorMotionInterlock ----------------
EXTENDS Naturals

VARIABLES doorsClosed, tramMoving, obstacle
vars == <<doorsClosed, tramMoving, obstacle>>

Init ==
  /\ doorsClosed = FALSE
  /\ tramMoving = FALSE
  /\ obstacle = FALSE

EnableGuard ==
  /\ ~obstacle
  /\ ~doorsClosed
  /\ doorsClosed' = TRUE
  /\ UNCHANGED <<tramMoving, obstacle>>

StartWork ==
  /\ doorsClosed
  /\ ~obstacle
  /\ ~tramMoving
  /\ tramMoving' = TRUE
  /\ UNCHANGED <<doorsClosed, obstacle>>

StopWork ==
  /\ tramMoving
  /\ tramMoving' = FALSE
  /\ UNCHANGED <<doorsClosed, obstacle>>

DetectHazard ==
  /\ ~obstacle
  /\ obstacle' = TRUE
  /\ tramMoving' = FALSE
  /\ doorsClosed' = FALSE

ClearHazard ==
  /\ obstacle
  /\ ~tramMoving
  /\ obstacle' = FALSE
  /\ UNCHANGED <<doorsClosed, tramMoving>>

DisableGuard ==
  /\ doorsClosed
  /\ ~tramMoving
  /\ doorsClosed' = FALSE
  /\ UNCHANGED <<tramMoving, obstacle>>

Next == EnableGuard \/ StartWork \/ StopWork \/
        DetectHazard \/ ClearHazard \/ DisableGuard
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ doorsClosed \in BOOLEAN
  /\ tramMoving \in BOOLEAN
  /\ obstacle \in BOOLEAN

WorkRequiresGuard == tramMoving => doorsClosed
HazardStopsWork == obstacle => ~tramMoving /\ ~doorsClosed
=============================================================================
