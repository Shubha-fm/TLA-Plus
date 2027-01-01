---------------- MODULE ConveyorGuardInterlock ----------------
EXTENDS Naturals

VARIABLES guardClosed, beltMoving, emergency
vars == <<guardClosed, beltMoving, emergency>>

Init ==
  /\ guardClosed = FALSE
  /\ beltMoving = FALSE
  /\ emergency = FALSE

EnableGuard ==
  /\ ~emergency
  /\ ~guardClosed
  /\ guardClosed' = TRUE
  /\ UNCHANGED <<beltMoving, emergency>>

StartWork ==
  /\ guardClosed
  /\ ~emergency
  /\ ~beltMoving
  /\ beltMoving' = TRUE
  /\ UNCHANGED <<guardClosed, emergency>>

StopWork ==
  /\ beltMoving
  /\ beltMoving' = FALSE
  /\ UNCHANGED <<guardClosed, emergency>>

DetectHazard ==
  /\ ~emergency
  /\ emergency' = TRUE
  /\ beltMoving' = FALSE
  /\ guardClosed' = FALSE

ClearHazard ==
  /\ emergency
  /\ ~beltMoving
  /\ emergency' = FALSE
  /\ UNCHANGED <<guardClosed, beltMoving>>

DisableGuard ==
  /\ guardClosed
  /\ ~beltMoving
  /\ guardClosed' = FALSE
  /\ UNCHANGED <<beltMoving, emergency>>

Next == EnableGuard \/ StartWork \/ StopWork \/
        DetectHazard \/ ClearHazard \/ DisableGuard
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ guardClosed \in BOOLEAN
  /\ beltMoving \in BOOLEAN
  /\ emergency \in BOOLEAN

WorkRequiresGuard == beltMoving => guardClosed
HazardStopsWork == emergency => ~beltMoving /\ ~guardClosed
=============================================================================
