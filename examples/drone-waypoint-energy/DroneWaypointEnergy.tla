-------------------------- MODULE DroneWaypointEnergy --------------------------
EXTENDS Naturals

MaxEnergy == 5
Reserve == 1
VARIABLES waypoint, energy, returned
vars == <<waypoint, energy, returned>>

Init ==
  /\ waypoint = 0
  /\ energy = MaxEnergy
  /\ returned = FALSE

Advance ==
  /\ ~returned
  /\ waypoint < 2
  /\ energy > Reserve + 2
  /\ waypoint' = waypoint + 1
  /\ energy' = energy - 1
  /\ UNCHANGED returned

ReturnHome ==
  /\ ~returned
  /\ energy >= Reserve + 1
  /\ energy' = energy - 1
  /\ returned' = TRUE
  /\ UNCHANGED waypoint

Next == Advance \/ ReturnHome
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ waypoint \in 0..2
  /\ energy \in 0..MaxEnergy
  /\ returned \in BOOLEAN

EnergyReserveMaintained == energy >= Reserve
ReturnNeedsEnergy == returned => energy >= Reserve
=============================================================================
