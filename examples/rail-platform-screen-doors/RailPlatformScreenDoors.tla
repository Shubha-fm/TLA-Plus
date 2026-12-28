--------------------- MODULE RailPlatformScreenDoors ---------------------
EXTENDS Naturals

VARIABLES train, stopped, aligned, doors
vars == <<train, stopped, aligned, doors>>

Init ==
  /\ train = "absent"
  /\ stopped = FALSE
  /\ aligned = FALSE
  /\ doors = "closed"

Arrive ==
  /\ train = "absent"
  /\ doors = "closed"
  /\ train' = "present"
  /\ stopped' = TRUE
  /\ aligned' = FALSE
  /\ UNCHANGED doors

Align ==
  /\ train = "present"
  /\ stopped
  /\ ~aligned
  /\ aligned' = TRUE
  /\ UNCHANGED <<train, stopped, doors>>

OpenDoors ==
  /\ train = "present"
  /\ stopped
  /\ aligned
  /\ doors = "closed"
  /\ doors' = "open"
  /\ UNCHANGED <<train, stopped, aligned>>

CloseDoors ==
  /\ doors = "open"
  /\ doors' = "closed"
  /\ UNCHANGED <<train, stopped, aligned>>

Depart ==
  /\ train = "present"
  /\ doors = "closed"
  /\ train' = "absent"
  /\ stopped' = FALSE
  /\ aligned' = FALSE
  /\ UNCHANGED doors

Next == Arrive \/ Align \/ OpenDoors \/ CloseDoors \/ Depart
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ train \in {"absent", "present"}
  /\ stopped \in BOOLEAN
  /\ aligned \in BOOLEAN
  /\ doors \in {"open", "closed"}

OpenOnlyWhenSafe ==
  doors = "open" => train = "present" /\ stopped /\ aligned
AbsenceClosesDoors == train = "absent" => doors = "closed"
AlignmentNeedsTrain == aligned => train = "present" /\ stopped
=============================================================================
