------------------------ MODULE RescueRoverMission ------------------------
EXTENDS Naturals

VARIABLES position, rescued, returned, battery
vars == <<position, rescued, returned, battery>>

Init ==
  /\ position = 0
  /\ rescued = FALSE
  /\ returned = FALSE
  /\ battery = 4

Outward ==
  /\ ~rescued
  /\ position < 2
  /\ battery > 0
  /\ position' = position + 1
  /\ battery' = battery - 1
  /\ UNCHANGED <<rescued, returned>>

Rescue ==
  /\ position = 2
  /\ ~rescued
  /\ rescued' = TRUE
  /\ UNCHANGED <<position, returned, battery>>

Homeward ==
  /\ rescued
  /\ ~returned
  /\ position > 0
  /\ battery > 0
  /\ position' = position - 1
  /\ battery' = battery - 1
  /\ UNCHANGED <<rescued, returned>>

Finish ==
  /\ rescued
  /\ position = 0
  /\ ~returned
  /\ returned' = TRUE
  /\ UNCHANGED <<position, rescued, battery>>

Next == Outward \/ Rescue \/ Homeward \/ Finish
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ position \in 0..2
  /\ battery \in 0..4
  /\ rescued \in BOOLEAN
  /\ returned \in BOOLEAN

EnoughBatteryToReturn == rescued => battery >= position
MissionCompletedSafely == returned => (rescued /\ position = 0)
=============================================================================
