---------------------- MODULE WarehouseCrossingArbiter ----------------------
EXTENDS FiniteSets

Robots == {"north", "east", "south"}
VARIABLES requesting, granted, crossed
vars == <<requesting, granted, crossed>>

Init ==
  /\ requesting = {}
  /\ granted = "none"
  /\ crossed = {}

Request(r) ==
  /\ r \in Robots \ (requesting \cup crossed)
  /\ requesting' = requesting \cup {r}
  /\ UNCHANGED <<granted, crossed>>

Grant(r) ==
  /\ r \in requesting
  /\ granted = "none"
  /\ granted' = r
  /\ UNCHANGED <<requesting, crossed>>

Complete ==
  /\ granted \in Robots
  /\ crossed' = crossed \cup {granted}
  /\ requesting' = requesting \ {granted}
  /\ granted' = "none"

Next ==
  \/ \E r \in Robots : Request(r)
  \/ \E r \in Robots : Grant(r)
  \/ Complete

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ requesting \subseteq Robots
  /\ granted \in Robots \cup {"none"}
  /\ crossed \subseteq Robots

GrantRequiresRequest ==
  granted = "none" \/ granted \in requesting
NoCompletedRequest == crossed \cap requesting = {}
AllGrantedRobotsKnown ==
  granted = "none" \/ granted \in Robots
=============================================================================
