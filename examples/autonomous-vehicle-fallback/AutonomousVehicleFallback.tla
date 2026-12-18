--------------------- MODULE AutonomousVehicleFallback ---------------------
EXTENDS Naturals

VARIABLES mode, hazard, brakeEngaged
vars == <<mode, hazard, brakeEngaged>>

Init ==
  /\ mode = "manual"
  /\ hazard = FALSE
  /\ brakeEngaged = FALSE

EnableAutonomy ==
  /\ mode = "manual"
  /\ ~hazard
  /\ ~brakeEngaged
  /\ mode' = "autonomous"
  /\ UNCHANGED <<hazard, brakeEngaged>>

DetectHazard ==
  /\ ~hazard
  /\ hazard' = TRUE
  /\ brakeEngaged' = TRUE
  /\ mode' = "fallback"

ClearHazard ==
  /\ hazard
  /\ hazard' = FALSE
  /\ UNCHANGED <<mode, brakeEngaged>>

ResetFallback ==
  /\ mode = "fallback"
  /\ ~hazard
  /\ brakeEngaged
  /\ mode' = "manual"
  /\ brakeEngaged' = FALSE
  /\ UNCHANGED hazard

Next == EnableAutonomy \/ DetectHazard \/ ClearHazard \/ ResetFallback
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ mode \in {"manual", "autonomous", "fallback"}
  /\ hazard \in BOOLEAN
  /\ brakeEngaged \in BOOLEAN

HazardForcesFallback == hazard => mode = "fallback"
FallbackHasBrake == mode = "fallback" => brakeEngaged
AutonomyExcludesHazard == mode = "autonomous" => ~hazard
=============================================================================
