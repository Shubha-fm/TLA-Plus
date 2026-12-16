---------------------- MODULE InfusionPumpInterlock ----------------------
EXTENDS Naturals

MaxDose == 3
VARIABLES prescribed, doorClosed, running, delivered, alarm
vars == <<prescribed, doorClosed, running, delivered, alarm>>

Init ==
  /\ prescribed = FALSE
  /\ doorClosed = FALSE
  /\ running = FALSE
  /\ delivered = 0
  /\ alarm = FALSE

Prescribe ==
  /\ ~prescribed
  /\ prescribed' = TRUE
  /\ UNCHANGED <<doorClosed, running, delivered, alarm>>

CloseDoor ==
  /\ ~doorClosed
  /\ doorClosed' = TRUE
  /\ UNCHANGED <<prescribed, running, delivered, alarm>>

Start ==
  /\ prescribed
  /\ doorClosed
  /\ ~running
  /\ ~alarm
  /\ delivered < MaxDose
  /\ running' = TRUE
  /\ UNCHANGED <<prescribed, doorClosed, delivered, alarm>>

DeliverUnit ==
  /\ running
  /\ delivered < MaxDose
  /\ delivered' = delivered + 1
  /\ running' = delivered' < MaxDose
  /\ UNCHANGED <<prescribed, doorClosed, alarm>>

OpenDoor ==
  /\ doorClosed
  /\ doorClosed' = FALSE
  /\ running' = FALSE
  /\ UNCHANGED <<prescribed, delivered, alarm>>

RaiseAlarm ==
  /\ ~alarm
  /\ alarm' = TRUE
  /\ running' = FALSE
  /\ UNCHANGED <<prescribed, doorClosed, delivered>>

Next == Prescribe \/ CloseDoor \/ Start \/ DeliverUnit \/
        OpenDoor \/ RaiseAlarm
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ prescribed \in BOOLEAN
  /\ doorClosed \in BOOLEAN
  /\ running \in BOOLEAN
  /\ delivered \in 0..MaxDose
  /\ alarm \in BOOLEAN

RunNeedsInterlocks ==
  running => prescribed /\ doorClosed /\ ~alarm
DoseBound == delivered <= MaxDose
=============================================================================
