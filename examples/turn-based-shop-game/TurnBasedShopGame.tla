------------------------- MODULE TurnBasedShopGame -------------------------
EXTENDS Naturals

Players == {"P1", "P2"}
VARIABLES coins, items, stock, turn
vars == <<coins, items, stock, turn>>

Other(p) == IF p = "P1" THEN "P2" ELSE "P1"

Init ==
  /\ coins = [p \in Players |-> 3]
  /\ items = [p \in Players |-> 0]
  /\ stock = 2
  /\ turn = "P1"

Buy ==
  /\ stock > 0
  /\ coins[turn] >= 2
  /\ coins' = [coins EXCEPT ![turn] = @ - 2]
  /\ items' = [items EXCEPT ![turn] = @ + 1]
  /\ stock' = stock - 1
  /\ turn' = Other(turn)

Pass ==
  /\ turn' = Other(turn)
  /\ UNCHANGED <<coins, items, stock>>

Next == Buy \/ Pass
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ coins \in [Players -> 0..3]
  /\ items \in [Players -> 0..2]
  /\ stock \in 0..2
  /\ turn \in Players

ItemConservation == items["P1"] + items["P2"] + stock = 2
NoNegativeCoins == \A p \in Players : coins[p] >= 0
=============================================================================
