------------------------- MODULE TrainDoorDeparture -------------------------
EXTENDS Naturals

VARIABLES doors, motion, platformClear
vars == <<doors, motion, platformClear>>

Init ==
  /\ doors = "open"
  /\ motion = "stopped"
  /\ platformClear = FALSE

CloseDoors ==
  /\ motion = "stopped"
  /\ doors = "open"
  /\ doors' = "closed"
  /\ UNCHANGED <<motion, platformClear>>

OpenDoors ==
  /\ motion = "stopped"
  /\ doors = "closed"
  /\ doors' = "open"
  /\ UNCHANGED <<motion, platformClear>>

ClearPlatform ==
  /\ motion = "stopped"
  /\ ~platformClear
  /\ platformClear' = TRUE
  /\ UNCHANGED <<doors, motion>>

RevokeClearance ==
  /\ motion = "stopped"
  /\ platformClear
  /\ platformClear' = FALSE
  /\ UNCHANGED <<doors, motion>>

Depart ==
  /\ motion = "stopped"
  /\ doors = "closed"
  /\ platformClear
  /\ motion' = "moving"
  /\ UNCHANGED <<doors, platformClear>>

Arrive ==
  /\ motion = "moving"
  /\ motion' = "stopped"
  /\ platformClear' = FALSE
  /\ UNCHANGED doors

Next == CloseDoors \/ OpenDoors \/ ClearPlatform \/
        RevokeClearance \/ Depart \/ Arrive
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ doors \in {"open", "closed"}
  /\ motion \in {"stopped", "moving"}
  /\ platformClear \in BOOLEAN

DoorsClosedInMotion == motion = "moving" => doors = "closed"
ClearanceInMotion == motion = "moving" => platformClear
=============================================================================
