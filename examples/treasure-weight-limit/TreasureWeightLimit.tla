------------------------- MODULE TreasureWeightLimit -------------------------
EXTENDS Naturals, FiniteSets

Items == {"gem", "coin", "crown"}
Weight(i) ==
  CASE i = "gem" -> 1
    [] i = "coin" -> 1
    [] OTHER -> 2
Capacity == 3

VARIABLES carried, deposited
vars == <<carried, deposited>>

Init ==
  /\ carried = {}
  /\ deposited = {}

CurrentWeight(s) ==
  Cardinality(s \cap {"gem", "coin"}) +
  2 * Cardinality(s \cap {"crown"})

Pick(i) ==
  /\ i \in Items \ (carried \cup deposited)
  /\ CurrentWeight(carried) + Weight(i) <= Capacity
  /\ carried' = carried \cup {i}
  /\ UNCHANGED deposited

Deposit ==
  /\ carried # {}
  /\ deposited' = deposited \cup carried
  /\ carried' = {}

Next == (\E i \in Items : Pick(i)) \/ Deposit
Spec == Init /\ [][Next]_vars

TypeOK == /\ carried \subseteq Items
          /\ deposited \subseteq Items

WithinCapacity == CurrentWeight(carried) <= Capacity
NoDuplicateOwnership == carried \cap deposited = {}
=============================================================================
