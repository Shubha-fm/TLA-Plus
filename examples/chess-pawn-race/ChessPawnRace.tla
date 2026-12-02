--------------------------- MODULE ChessPawnRace ---------------------------
EXTENDS Naturals

Players == {"white", "black"}
VARIABLES pos, turn, winner
vars == <<pos, turn, winner>>

Init ==
  /\ pos = [p \in Players |-> IF p = "white" THEN 1 ELSE 4]
  /\ turn = "white"
  /\ winner = "none"

Advance ==
  /\ winner = "none"
  /\ IF turn = "white" THEN pos["white"] < 4 ELSE pos["black"] > 1
  /\ LET nextPos == IF turn = "white" THEN pos["white"] + 1
                     ELSE pos["black"] - 1
     IN /\ pos' = [pos EXCEPT ![turn] = nextPos]
        /\ winner' = IF (turn = "white" /\ nextPos = 4) \/
                         (turn = "black" /\ nextPos = 1)
                     THEN turn ELSE "none"
        /\ turn' = IF winner' # "none" THEN turn
                   ELSE IF turn = "white" THEN "black" ELSE "white"

Next == Advance
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ pos \in [Players -> 1..4]
  /\ turn \in Players
  /\ winner \in Players \cup {"none"}

WinnerAtPromotion ==
  winner # "none" =>
    pos[winner] = IF winner = "white" THEN 4 ELSE 1
=============================================================================
