---------------------------- MODULE LaserTagRound ----------------------------
EXTENDS Naturals

Players == {"red", "blue"}
VARIABLES ammo, hits, turn, finished
vars == <<ammo, hits, turn, finished>>

Other(p) == IF p = "red" THEN "blue" ELSE "red"

Init ==
  /\ ammo = [p \in Players |-> 2]
  /\ hits = [p \in Players |-> 0]
  /\ turn = "red"
  /\ finished = FALSE

Shoot(hit) ==
  /\ ~finished
  /\ ammo[turn] > 0
  /\ hit \in BOOLEAN
  /\ ammo' = [ammo EXCEPT ![turn] = @ - 1]
  /\ hits' = IF hit
             THEN [hits EXCEPT ![Other(turn)] = @ + 1]
             ELSE hits
  /\ finished' = hits'[Other(turn)] = 2
  /\ turn' = IF finished' THEN turn ELSE Other(turn)

Pass ==
  /\ ~finished
  /\ turn' = Other(turn)
  /\ UNCHANGED <<ammo, hits, finished>>

Next == (\E hit \in BOOLEAN : Shoot(hit)) \/ Pass
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ ammo \in [Players -> 0..2]
  /\ hits \in [Players -> 0..2]
  /\ turn \in Players
  /\ finished \in BOOLEAN

FinishedMeansTwoHits == finished => \E p \in Players : hits[p] = 2
HitBudget == \A p \in Players : hits[p] <= 2 - ammo[Other(p)]
=============================================================================
