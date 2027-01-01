---------------- MODULE LaserEnclosureInterlock ----------------
EXTENDS Naturals

VARIABLES enclosureClosed, laserActive, hazard
vars == <<enclosureClosed, laserActive, hazard>>

Init ==
  /\ enclosureClosed = FALSE
  /\ laserActive = FALSE
  /\ hazard = FALSE

EnableGuard ==
  /\ ~hazard
  /\ ~enclosureClosed
  /\ enclosureClosed' = TRUE
  /\ UNCHANGED <<laserActive, hazard>>

StartWork ==
  /\ enclosureClosed
  /\ ~hazard
  /\ ~laserActive
  /\ laserActive' = TRUE
  /\ UNCHANGED <<enclosureClosed, hazard>>

StopWork ==
  /\ laserActive
  /\ laserActive' = FALSE
  /\ UNCHANGED <<enclosureClosed, hazard>>

DetectHazard ==
  /\ ~hazard
  /\ hazard' = TRUE
  /\ laserActive' = FALSE
  /\ enclosureClosed' = FALSE

ClearHazard ==
  /\ hazard
  /\ ~laserActive
  /\ hazard' = FALSE
  /\ UNCHANGED <<enclosureClosed, laserActive>>

DisableGuard ==
  /\ enclosureClosed
  /\ ~laserActive
  /\ enclosureClosed' = FALSE
  /\ UNCHANGED <<laserActive, hazard>>

Next == EnableGuard \/ StartWork \/ StopWork \/
        DetectHazard \/ ClearHazard \/ DisableGuard
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ enclosureClosed \in BOOLEAN
  /\ laserActive \in BOOLEAN
  /\ hazard \in BOOLEAN

WorkRequiresGuard == laserActive => enclosureClosed
HazardStopsWork == hazard => ~laserActive /\ ~enclosureClosed
=============================================================================
