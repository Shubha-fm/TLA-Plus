-------------------------- MODULE CardDraftGame --------------------------
EXTENDS Naturals, FiniteSets

Players == {"P1", "P2"}
Cards == {"ace", "king", "queen"}
VARIABLES deck, hands, turn
vars == <<deck, hands, turn>>

Init ==
  /\ deck = Cards
  /\ hands = [p \in Players |-> {}]
  /\ turn = "P1"

Draft(c) ==
  /\ c \in deck
  /\ deck' = deck \ {c}
  /\ hands' = [hands EXCEPT ![turn] = @ \cup {c}]
  /\ turn' = IF turn = "P1" THEN "P2" ELSE "P1"

Next == \E c \in Cards : Draft(c)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ deck \subseteq Cards
  /\ hands \in [Players -> SUBSET Cards]
  /\ turn \in Players

CardConservation ==
  deck \cup hands["P1"] \cup hands["P2"] = Cards

NoDuplicateOwnership ==
  /\ deck \cap hands["P1"] = {}
  /\ deck \cap hands["P2"] = {}
  /\ hands["P1"] \cap hands["P2"] = {}
=============================================================================
