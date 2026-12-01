------------------------- MODULE KnightMovePuzzle -------------------------
EXTENDS Naturals, FiniteSets

Squares == {<<x, y>> : x \in 1..4, y \in 1..4}
VARIABLES position, visited
vars == <<position, visited>>

Init == /\ position = <<1, 1>>
        /\ visited = {<<1, 1>>}

IsKnightMove(from, destination) ==
  \/ /\ (from[1] + 1 = destination[1] \/ destination[1] + 1 = from[1])
     /\ (from[2] + 2 = destination[2] \/ destination[2] + 2 = from[2])
  \/ /\ (from[1] + 2 = destination[1] \/ destination[1] + 2 = from[1])
     /\ (from[2] + 1 = destination[2] \/ destination[2] + 1 = from[2])

Move(destination) ==
  /\ destination \in Squares \ visited
  /\ IsKnightMove(position, destination)
  /\ position' = destination
  /\ visited' = visited \cup {destination}

Next == \E destination \in Squares : Move(destination)
Spec == Init /\ [][Next]_vars

TypeOK == /\ position \in Squares
          /\ visited \subseteq Squares
CurrentSquareVisited == position \in visited
NoRepeatedSquares == Cardinality(visited) <= 16
=============================================================================
