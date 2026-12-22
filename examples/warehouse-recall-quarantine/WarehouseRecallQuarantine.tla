--------------------- MODULE WarehouseRecallQuarantine ---------------------
EXTENDS FiniteSets

Batches == {"lotA", "lotB", "lotC"}
VARIABLES stocked, recalled, shipped
vars == <<stocked, recalled, shipped>>

Init ==
  /\ stocked = Batches
  /\ recalled = {}
  /\ shipped = {}

Recall(b) ==
  /\ b \in stocked
  /\ b \notin recalled
  /\ recalled' = recalled \cup {b}
  /\ UNCHANGED <<stocked, shipped>>

Ship(b) ==
  /\ b \in stocked \ (recalled \cup shipped)
  /\ shipped' = shipped \cup {b}
  /\ stocked' = stocked \ {b}
  /\ UNCHANGED recalled

Dispose(b) ==
  /\ b \in stocked \cap recalled
  /\ stocked' = stocked \ {b}
  /\ UNCHANGED <<recalled, shipped>>

Next ==
  \/ \E b \in Batches : Recall(b)
  \/ \E b \in Batches : Ship(b)
  \/ \E b \in Batches : Dispose(b)

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ stocked \subseteq Batches
  /\ recalled \subseteq Batches
  /\ shipped \subseteq Batches

NoRecalledShipments == recalled \cap shipped = {}
NoStockedShipments == stocked \cap shipped = {}
=============================================================================
