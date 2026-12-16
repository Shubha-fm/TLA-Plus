--------------------- MODULE ElevatorOverloadInterlock ---------------------
EXTENDS Naturals

Capacity == 2
VARIABLES passengers, door, motion, floor
vars == <<passengers, door, motion, floor>>

Init ==
  /\ passengers = 0
  /\ door = "open"
  /\ motion = "stopped"
  /\ floor = 0

Board ==
  /\ motion = "stopped"
  /\ door = "open"
  /\ passengers < Capacity
  /\ passengers' = passengers + 1
  /\ UNCHANGED <<door, motion, floor>>

Exit ==
  /\ motion = "stopped"
  /\ door = "open"
  /\ passengers > 0
  /\ passengers' = passengers - 1
  /\ UNCHANGED <<door, motion, floor>>

CloseDoor ==
  /\ motion = "stopped"
  /\ door = "open"
  /\ door' = "closed"
  /\ UNCHANGED <<passengers, motion, floor>>

Start ==
  /\ door = "closed"
  /\ motion = "stopped"
  /\ passengers <= Capacity
  /\ motion' = "moving"
  /\ UNCHANGED <<passengers, door, floor>>

Arrive ==
  /\ motion = "moving"
  /\ motion' = "stopped"
  /\ floor' = IF floor = 0 THEN 1 ELSE 0
  /\ UNCHANGED <<passengers, door>>

OpenDoor ==
  /\ motion = "stopped"
  /\ door = "closed"
  /\ door' = "open"
  /\ UNCHANGED <<passengers, motion, floor>>

Next == Board \/ Exit \/ CloseDoor \/ Start \/ Arrive \/ OpenDoor
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ passengers \in 0..Capacity
  /\ door \in {"open", "closed"}
  /\ motion \in {"stopped", "moving"}
  /\ floor \in {0, 1}

SafeCapacity == passengers <= Capacity
DoorClosedWhileMoving == motion = "moving" => door = "closed"
=============================================================================
