------------------------- MODULE RobotNarrowPassage -------------------------
EXTENDS FiniteSets

Robots == {"left", "right"}
VARIABLES waiting, occupant, crossed
vars == <<waiting, occupant, crossed>>

Init ==
  /\ waiting = Robots
  /\ occupant = "none"
  /\ crossed = {}

Enter(r) ==
  /\ r \in waiting
  /\ occupant = "none"
  /\ waiting' = waiting \ {r}
  /\ occupant' = r
  /\ UNCHANGED crossed

Exit ==
  /\ occupant \in Robots
  /\ crossed' = crossed \cup {occupant}
  /\ occupant' = "none"
  /\ UNCHANGED waiting

Next == (\E r \in Robots : Enter(r)) \/ Exit
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ waiting \subseteq Robots
  /\ occupant \in Robots \cup {"none"}
  /\ crossed \subseteq Robots

ExclusiveOccupancy ==
  occupant = "none" \/ occupant \notin waiting \cup crossed
NoDuplicateVisits == waiting \cap crossed = {}
EveryRobotAccounted ==
  waiting \cup crossed \cup
    (IF occupant = "none" THEN {} ELSE {occupant}) = Robots
=============================================================================
