---------------------- MODULE TurnBasedHealingArena ----------------------
EXTENDS Naturals

Players == {"red", "blue"}
MaxHP == 3
VARIABLES hp, turn, winner
vars == <<hp, turn, winner>>

Other(p) == IF p = "red" THEN "blue" ELSE "red"

Init ==
  /\ hp = [p \in Players |-> MaxHP]
  /\ turn = "red"
  /\ winner = "none"

Attack ==
  /\ winner = "none"
  /\ LET opponent == Other(turn)
         newHP == IF hp[opponent] > 0 THEN hp[opponent] - 1 ELSE 0
     IN /\ hp' = [hp EXCEPT ![opponent] = newHP]
        /\ winner' = IF newHP = 0 THEN turn ELSE "none"
        /\ turn' = IF newHP = 0 THEN turn ELSE opponent

Heal ==
  /\ winner = "none"
  /\ hp[turn] < MaxHP
  /\ hp' = [hp EXCEPT ![turn] = @ + 1]
  /\ turn' = Other(turn)
  /\ UNCHANGED winner

Next == Attack \/ Heal
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ hp \in [Players -> 0..MaxHP]
  /\ turn \in Players
  /\ winner \in Players \cup {"none"}

WinnerDefeatsOpponent ==
  winner # "none" => hp[Other(winner)] = 0
NoMutualDefeat == ~(hp["red"] = 0 /\ hp["blue"] = 0)
=============================================================================
