---------------------- MODULE RailwayObstacleInterlock ----------------------
EXTENDS Naturals

VARIABLES detected, movement, brake
vars == <<detected, movement, brake>>

Init ==
  /\ detected = FALSE
  /\ movement = "stopped"
  /\ brake = TRUE

ClearBrake ==
  /\ ~detected
  /\ movement = "stopped"
  /\ brake
  /\ brake' = FALSE
  /\ UNCHANGED <<detected, movement>>

Depart ==
  /\ ~detected
  /\ ~brake
  /\ movement = "stopped"
  /\ movement' = "moving"
  /\ UNCHANGED <<detected, brake>>

DetectObstacle ==
  /\ ~detected
  /\ detected' = TRUE
  /\ movement' = "stopped"
  /\ brake' = TRUE

ClearObstacle ==
  /\ detected
  /\ detected' = FALSE
  /\ UNCHANGED <<movement, brake>>

Stop ==
  /\ movement = "moving"
  /\ movement' = "stopped"
  /\ brake' = TRUE
  /\ UNCHANGED detected

Next == ClearBrake \/ Depart \/ DetectObstacle \/ ClearObstacle \/ Stop
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ detected \in BOOLEAN
  /\ movement \in {"stopped", "moving"}
  /\ brake \in BOOLEAN

ObstacleStopsMovement == detected => movement = "stopped"
ObstacleEngagesBrake == detected => brake
NoMovementWithBrake == movement = "moving" => ~brake
=============================================================================
