-------------------------- MODULE SharedChargingQueue --------------------------
EXTENDS Naturals, FiniteSets

Vehicles == {"v1", "v2", "v3"}
VARIABLES waiting, charging, completed
vars == <<waiting, charging, completed>>

Init ==
  /\ waiting = Vehicles
  /\ charging = "none"
  /\ completed = {}

Start(v) ==
  /\ v \in waiting
  /\ charging = "none"
  /\ waiting' = waiting \ {v}
  /\ charging' = v
  /\ UNCHANGED completed

Finish ==
  /\ charging \in Vehicles
  /\ completed' = completed \cup {charging}
  /\ charging' = "none"
  /\ UNCHANGED waiting

Next == (\E v \in Vehicles : Start(v)) \/ Finish
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ waiting \subseteq Vehicles
  /\ charging \in Vehicles \cup {"none"}
  /\ completed \subseteq Vehicles

NoDuplicateVehicle ==
  /\ waiting \cap completed = {}
  /\ charging = "none" \/
     (charging \notin waiting /\ charging \notin completed)
VehicleAccounting ==
  Cardinality(waiting) + Cardinality(completed) +
  (IF charging = "none" THEN 0 ELSE 1) = Cardinality(Vehicles)
=============================================================================
