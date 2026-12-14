-------------------- MODULE EvacuationShelterCapacity --------------------
EXTENDS Naturals, FiniteSets

People == {"p1", "p2", "p3"}
Capacity == 2
VARIABLES waiting, sheltered, evacuated
vars == <<waiting, sheltered, evacuated>>

Init ==
  /\ waiting = People
  /\ sheltered = {}
  /\ evacuated = {}

Enter(p) ==
  /\ p \in waiting
  /\ Cardinality(sheltered) < Capacity
  /\ waiting' = waiting \ {p}
  /\ sheltered' = sheltered \cup {p}
  /\ UNCHANGED evacuated

Leave(p) ==
  /\ p \in sheltered
  /\ sheltered' = sheltered \ {p}
  /\ evacuated' = evacuated \cup {p}
  /\ UNCHANGED waiting

Next == \E p \in People : Enter(p) \/ Leave(p)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ waiting \subseteq People
  /\ sheltered \subseteq People
  /\ evacuated \subseteq People

ShelterCapacity == Cardinality(sheltered) <= Capacity
NoDuplicatePersons ==
  /\ waiting \cap sheltered = {}
  /\ waiting \cap evacuated = {}
  /\ sheltered \cap evacuated = {}
EveryoneAccounted ==
  waiting \cup sheltered \cup evacuated = People
=============================================================================
