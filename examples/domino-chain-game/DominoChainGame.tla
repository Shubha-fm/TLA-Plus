------------------------ MODULE DominoChainGame ------------------------
EXTENDS Naturals, FiniteSets

Tiles == {"t01","t12","t20"}
LeftValue(t) ==
  CASE t = "t01" -> 0
    [] t = "t12" -> 1
    [] OTHER -> 2

RightValue(t) ==
  CASE t = "t01" -> 1
    [] t = "t12" -> 2
    [] OTHER -> 0

VARIABLES used, endpoint
vars == <<used, endpoint>>

Init ==
  /\ used = {}
  /\ endpoint = 0

Play(t) ==
  /\ t \in Tiles \ used
  /\ LeftValue(t) = endpoint
  /\ used' = used \cup {t}
  /\ endpoint' = RightValue(t)

Next == \E t \in Tiles : Play(t)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ used \subseteq Tiles
  /\ endpoint \in 0..2
NoRepeatedTile == Cardinality(used) <= Cardinality(Tiles)
Complete == used = Tiles
=============================================================================
