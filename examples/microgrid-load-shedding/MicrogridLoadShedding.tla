----------------------- MODULE MicrogridLoadShedding -----------------------
EXTENDS Naturals

Loads == {"critical", "optional"}
Capacity == 3
Demand(l) == IF l = "critical" THEN 2 ELSE 2

VARIABLES enabled, supplyAvailable
vars == <<enabled, supplyAvailable>>

TotalDemand(s) ==
  (IF "critical" \in s THEN 2 ELSE 0) +
  (IF "optional" \in s THEN 2 ELSE 0)

Init ==
  /\ enabled = {"critical"}
  /\ supplyAvailable = TRUE

EnableOptional ==
  /\ "optional" \notin enabled
  /\ supplyAvailable
  /\ TotalDemand(enabled \cup {"optional"}) <= Capacity
  /\ enabled' = enabled \cup {"optional"}
  /\ UNCHANGED supplyAvailable

ShedOptional ==
  /\ "optional" \in enabled
  /\ enabled' = enabled \ {"optional"}
  /\ UNCHANGED supplyAvailable

LoseSupply ==
  /\ supplyAvailable
  /\ supplyAvailable' = FALSE
  /\ enabled' = {}

RestoreSupply ==
  /\ ~supplyAvailable
  /\ supplyAvailable' = TRUE
  /\ enabled' = {"critical"}

Next == EnableOptional \/ ShedOptional \/ LoseSupply \/ RestoreSupply
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ enabled \subseteq Loads
  /\ supplyAvailable \in BOOLEAN
WithinCapacity == TotalDemand(enabled) <= Capacity
NoLoadWithoutSupply == ~supplyAvailable => enabled = {}
CriticalPriority == supplyAvailable => "critical" \in enabled
=============================================================================
