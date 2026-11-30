------------------------- MODULE TurnBasedArena -------------------------
EXTENDS Naturals

Players == {"red", "blue"}
CONSTANT MaxHealth
ASSUME /\ MaxHealth \in Nat
       /\ MaxHealth > 0

VARIABLES hp, turn, winner
vars == <<hp, turn, winner>>

Other(p) == IF p = "red" THEN "blue" ELSE "red"

Init ==
  /\ hp = [p \in Players |-> MaxHealth]
  /\ turn = "red"
  /\ winner = "none"

Attack ==
  /\ winner = "none"
  /\ LET opponent == Other(turn)
         newHp == hp[opponent] - 1
     IN /\ hp' = [hp EXCEPT ![opponent] = newHp]
        /\ winner' = IF newHp = 0 THEN turn ELSE "none"
        /\ turn' = IF newHp = 0 THEN turn ELSE opponent

Next == Attack
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ hp \in [Players -> 0..MaxHealth]
  /\ turn \in Players
  /\ winner \in Players \cup {"none"}
WinnerDefeatedOpponent ==
  winner # "none" => hp[Other(winner)] = 0
NoDoubleKnockout == ~(hp["red"] = 0 /\ hp["blue"] = 0)
=============================================================================
