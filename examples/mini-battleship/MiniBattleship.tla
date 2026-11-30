-------------------------- MODULE MiniBattleship --------------------------
EXTENDS Naturals, FiniteSets

Cells == 1..4
VARIABLES ships, shots, hits
vars == <<ships, shots, hits>>

Init ==
  /\ ships \in {{1,2}, {2,3}, {3,4}}
  /\ shots = {}
  /\ hits = {}

Fire(c) ==
  /\ c \in Cells \ shots
  /\ shots' = shots \cup {c}
  /\ hits' = IF c \in ships THEN hits \cup {c} ELSE hits
  /\ UNCHANGED ships

Next == \E c \in Cells : Fire(c)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ ships \subseteq Cells
  /\ shots \subseteq Cells
  /\ hits \subseteq Cells
HitsExactlyShotShips == hits = shots \cap ships
NoDuplicateShots == Cardinality(shots) <= 4
Won == hits = ships
=============================================================================
