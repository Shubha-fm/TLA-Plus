----------------------- MODULE CheckpointRaceGame -----------------------
EXTENDS Naturals

Players == {"red", "blue"}
CONSTANT Finish
ASSUME /\ Finish \in Nat
       /\ Finish > 2

VARIABLES pos, passed, turn, winner
vars == <<pos, passed, turn, winner>>

Other(p) == IF p = "red" THEN "blue" ELSE "red"
Checkpoint == 2

Init ==
  /\ pos = [p \in Players |-> 0]
  /\ passed = [p \in Players |-> FALSE]
  /\ turn = "red"
  /\ winner = "none"

Advance ==
  /\ winner = "none"
  /\ pos[turn] < Finish
  /\ LET nextPos == pos[turn] + 1
     IN /\ pos' = [pos EXCEPT ![turn] = nextPos]
        /\ passed' = [passed EXCEPT ![turn] =
                       @ \/ (nextPos = Checkpoint)]
        /\ winner' = IF nextPos = Finish /\ passed'[turn]
                     THEN turn ELSE "none"
        /\ turn' = IF winner' = "none" THEN Other(turn) ELSE turn

Next == Advance
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ pos \in [Players -> 0..Finish]
  /\ passed \in [Players -> BOOLEAN]
  /\ turn \in Players
  /\ winner \in Players \cup {"none"}
CheckpointBeforeWin ==
  winner # "none" => (passed[winner] /\ pos[winner] = Finish)
=============================================================================
