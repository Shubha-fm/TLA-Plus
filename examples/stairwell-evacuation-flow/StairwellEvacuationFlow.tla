--------------------- MODULE StairwellEvacuationFlow ---------------------
EXTENDS Naturals, FiniteSets

People == {"a", "b", "c"}
Capacity == 2
VARIABLES waiting, inside, exited
vars == <<waiting, inside, exited>>

Init ==
  /\ waiting = People
  /\ inside = {}
  /\ exited = {}

Enter(p) ==
  /\ p \in waiting
  /\ Cardinality(inside) < Capacity
  /\ waiting' = waiting \ {p}
  /\ inside' = inside \cup {p}
  /\ UNCHANGED exited

Exit(p) ==
  /\ p \in inside
  /\ inside' = inside \ {p}
  /\ exited' = exited \cup {p}
  /\ UNCHANGED waiting

Next == \E p \in People : Enter(p) \/ Exit(p)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ waiting \subseteq People
  /\ inside \subseteq People
  /\ exited \subseteq People

StairwellCapacity == Cardinality(inside) <= Capacity
DisjointPositions ==
  /\ waiting \cap inside = {}
  /\ waiting \cap exited = {}
  /\ inside \cap exited = {}
PeopleAccounted == waiting \cup inside \cup exited = People
=============================================================================
