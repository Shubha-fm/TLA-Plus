--------------------------- MODULE AtomicItemTrade ---------------------------
EXTENDS FiniteSets

Items == {"sword", "shield"}
Players == {"A", "B"}
VARIABLES owns, offered, traded
vars == <<owns, offered, traded>>

Init ==
  /\ owns = [p \in Players |-> IF p = "A" THEN {"sword"}
             ELSE {"shield"}]
  /\ offered = {}
  /\ traded = FALSE

Offer(p) ==
  /\ p \in Players
  /\ ~traded
  /\ p \notin offered
  /\ offered' = offered \cup {p}
  /\ UNCHANGED <<owns, traded>>

Swap ==
  /\ offered = Players
  /\ ~traded
  /\ owns' = [p \in Players |-> IF p = "A" THEN {"shield"}
              ELSE {"sword"}]
  /\ traded' = TRUE
  /\ UNCHANGED offered

Next == (\E p \in Players : Offer(p)) \/ Swap
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ owns \in [Players -> SUBSET Items]
  /\ offered \subseteq Players
  /\ traded \in BOOLEAN

ItemConservation == owns["A"] \cup owns["B"] = Items
ExclusiveOwnership == owns["A"] \cap owns["B"] = {}
TradeRequiresBothOffers == traded => offered = Players
=============================================================================
