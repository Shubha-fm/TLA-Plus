--------------------- MODULE RobotPayloadWeightCheck ---------------------
EXTENDS Naturals

Capacity == 3
VARIABLES payload, inspected, moving, alarm
vars == <<payload, inspected, moving, alarm>>

Init ==
  /\ payload = 0
  /\ inspected = FALSE
  /\ moving = FALSE
  /\ alarm = FALSE

LoadUnit ==
  /\ ~moving
  /\ ~inspected
  /\ payload < Capacity
  /\ payload' = payload + 1
  /\ UNCHANGED <<inspected, moving, alarm>>

Inspect ==
  /\ ~moving
  /\ ~inspected
  /\ ~alarm
  /\ inspected' = TRUE
  /\ UNCHANGED <<payload, moving, alarm>>

StartMove ==
  /\ inspected
  /\ ~moving
  /\ ~alarm
  /\ payload > 0
  /\ moving' = TRUE
  /\ UNCHANGED <<payload, inspected, alarm>>

StopMove ==
  /\ moving
  /\ moving' = FALSE
  /\ UNCHANGED <<payload, inspected, alarm>>

Unload ==
  /\ ~moving
  /\ payload > 0
  /\ payload' = 0
  /\ inspected' = FALSE
  /\ UNCHANGED <<moving, alarm>>

RaiseAlarm ==
  /\ ~alarm
  /\ alarm' = TRUE
  /\ moving' = FALSE
  /\ UNCHANGED <<payload, inspected>>

Next == LoadUnit \/ Inspect \/ StartMove \/ StopMove \/ Unload \/ RaiseAlarm
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ payload \in 0..Capacity
  /\ inspected \in BOOLEAN
  /\ moving \in BOOLEAN
  /\ alarm \in BOOLEAN

BoundedLoad == payload <= Capacity
MovementRequiresInspection == moving => inspected /\ payload > 0
AlarmStopsMovement == alarm => ~moving
=============================================================================
