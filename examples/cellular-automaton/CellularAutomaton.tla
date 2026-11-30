------------------------ MODULE CellularAutomaton ------------------------
EXTENDS Naturals, FiniteSets

Cells == 1..5
VARIABLES alive, generation
vars == <<alive, generation>>

Init ==
  /\ alive \in SUBSET Cells
  /\ generation = 0

NeighborCount(s, c) ==
  Cardinality({n \in s : (n + 1 = c) \/ (c + 1 = n)})

NextAlive(s) ==
  {c \in Cells : NeighborCount(s, c) = 1}

Step ==
  /\ generation < 4
  /\ alive' = NextAlive(alive)
  /\ generation' = generation + 1

Next == Step
Spec == Init /\ [][Next]_vars

TypeOK == /\ alive \subseteq Cells
          /\ generation \in 0..4
BoundedGeneration == generation <= 4
=============================================================================
