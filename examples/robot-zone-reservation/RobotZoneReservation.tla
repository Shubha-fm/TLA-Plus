------------------------- MODULE RobotZoneReservation -------------------------
EXTENDS FiniteSets

Robots == {"r1", "r2", "r3"}
VARIABLES waiting, occupant, completed
vars == <<waiting, occupant, completed>>

Init ==
  /\ waiting = Robots
  /\ occupant = "none"
  /\ completed = {}

Reserve(r) ==
  /\ r \in waiting
  /\ occupant = "none"
  /\ occupant' = r
  /\ waiting' = waiting \ {r}
  /\ UNCHANGED completed

Leave ==
  /\ occupant \in Robots
  /\ completed' = completed \cup {occupant}
  /\ occupant' = "none"
  /\ UNCHANGED waiting

Next == (\E r \in Robots : Reserve(r)) \/ Leave
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ waiting \subseteq Robots
  /\ occupant \in Robots \cup {"none"}
  /\ completed \subseteq Robots

NoDuplicateRobot ==
  /\ waiting \cap completed = {}
  /\ occupant = "none" \/
      (occupant \notin waiting /\ occupant \notin completed)
AllRobotsAccounted ==
  waiting \cup completed \cup
    (IF occupant = "none" THEN {} ELSE {occupant}) = Robots
=============================================================================
