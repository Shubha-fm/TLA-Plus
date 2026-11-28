------------------------ MODULE CoinCollectionRace ------------------------
EXTENDS Naturals, FiniteSets

Players == {"P1", "P2"}
Coins == {"a", "b", "c"}
VARIABLES remaining, scores, turn
vars == <<remaining, scores, turn>>

Init ==
  /\ remaining = Coins
  /\ scores = [p \in Players |-> 0]
  /\ turn = "P1"

Collect(c) ==
  /\ c \in remaining
  /\ remaining' = remaining \ {c}
  /\ scores' = [scores EXCEPT ![turn] = @ + 1]
  /\ turn' = IF turn = "P1" THEN "P2" ELSE "P1"

Next == \E c \in Coins : Collect(c)
Spec == Init /\ [][Next]_vars

TypeOK == /\ remaining \subseteq Coins
          /\ scores \in [Players -> 0..3]
          /\ turn \in Players
CoinConservation == scores["P1"] + scores["P2"] +
                    Cardinality(remaining) = 3
=============================================================================
