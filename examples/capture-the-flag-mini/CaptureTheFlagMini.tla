------------------------ MODULE CaptureTheFlagMini ------------------------
EXTENDS Naturals

Players == {"red", "blue"}
VARIABLES location, carrier, winner
vars == <<location, carrier, winner>>

Init ==
  /\ location = [p \in Players |-> IF p = "red" THEN 0 ELSE 3]
  /\ carrier = "none"
  /\ winner = "none"

Advance(p) ==
  /\ p \in Players
  /\ winner = "none"
  /\ IF p = "red"
     THEN location[p] < 3
     ELSE location[p] > 0
  /\ location' = [location EXCEPT
       ![p] = IF p = "red" THEN @ + 1 ELSE @ - 1]
  /\ UNCHANGED <<carrier, winner>>

PickFlag(p) ==
  /\ p \in Players
  /\ winner = "none"
  /\ carrier = "none"
  /\ location[p] = IF p = "red" THEN 3 ELSE 0
  /\ carrier' = p
  /\ UNCHANGED <<location, winner>>

ReturnToBase(p) ==
  /\ p \in Players
  /\ winner = "none"
  /\ carrier = p
  /\ location[p] = IF p = "red" THEN 0 ELSE 3
  /\ winner' = p
  /\ UNCHANGED <<location, carrier>>

Retreat(p) ==
  /\ p \in Players
  /\ winner = "none"
  /\ IF p = "red"
     THEN location[p] > 0
     ELSE location[p] < 3
  /\ location' = [location EXCEPT
       ![p] = IF p = "red" THEN @ - 1 ELSE @ + 1]
  /\ UNCHANGED <<carrier, winner>>

Next == \E p \in Players :
        Advance(p) \/ Retreat(p) \/ PickFlag(p) \/ ReturnToBase(p)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ location \in [Players -> 0..3]
  /\ carrier \in Players \cup {"none"}
  /\ winner \in Players \cup {"none"}
WinnerCarriedFlag == winner # "none" => carrier = winner
WinnerAtHome == winner # "none" =>
  location[winner] = IF winner = "red" THEN 0 ELSE 3
=============================================================================
