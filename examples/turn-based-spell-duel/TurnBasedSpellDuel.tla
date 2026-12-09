--------------------------- MODULE TurnBasedSpellDuel ---------------------------
EXTENDS Naturals

Players == {"mage1", "mage2"}
MaxMana == 3
MaxHealth == 3
VARIABLES mana, health, turn, winner
vars == <<mana, health, turn, winner>>

Other(p) == IF p = "mage1" THEN "mage2" ELSE "mage1"

Init ==
  /\ mana = [p \in Players |-> MaxMana]
  /\ health = [p \in Players |-> MaxHealth]
  /\ turn = "mage1"
  /\ winner = "none"

Cast ==
  /\ winner = "none"
  /\ mana[turn] > 0
  /\ mana' = [mana EXCEPT ![turn] = @ - 1]
  /\ health' = [health EXCEPT ![Other(turn)] = @ - 1]
  /\ winner' = IF health'[Other(turn)] = 0 THEN turn ELSE "none"
  /\ turn' = IF winner' = "none" THEN Other(turn) ELSE turn

Recharge ==
  /\ winner = "none"
  /\ mana[turn] < MaxMana
  /\ mana' = [mana EXCEPT ![turn] = @ + 1]
  /\ turn' = Other(turn)
  /\ UNCHANGED <<health, winner>>

Next == Cast \/ Recharge
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ mana \in [Players -> 0..MaxMana]
  /\ health \in [Players -> 0..MaxHealth]
  /\ turn \in Players
  /\ winner \in Players \cup {"none"}

WinnerDefeatsOpponent ==
  winner # "none" => health[Other(winner)] = 0
NoNegativeMana == \A p \in Players : mana[p] >= 0
=============================================================================
