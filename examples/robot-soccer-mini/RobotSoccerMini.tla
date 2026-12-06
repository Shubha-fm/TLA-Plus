-------------------------- MODULE RobotSoccerMini --------------------------
EXTENDS Naturals

Teams == {"red", "blue"}
VARIABLES ball, possession, score
vars == <<ball, possession, score>>

Init ==
  /\ ball = 1
  /\ possession = "red"
  /\ score = [t \in Teams |-> 0]

Other(t) == IF t = "red" THEN "blue" ELSE "red"

Pass ==
  /\ possession \in Teams
  /\ ball \in 1..2
  /\ ball' = IF ball = 1 THEN 2 ELSE 1
  /\ UNCHANGED <<possession, score>>

Steal ==
  /\ possession \in Teams
  /\ possession' = Other(possession)
  /\ UNCHANGED <<ball, score>>

Shoot ==
  /\ possession \in Teams
  /\ ball = 2
  /\ score[possession] < 2
  /\ score' = [score EXCEPT ![possession] = @ + 1]
  /\ ball' = 1
  /\ possession' = Other(possession)

Next == Pass \/ Steal \/ Shoot
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ ball \in 1..2
  /\ possession \in Teams
  /\ score \in [Teams -> 0..2]

ScoreBound == \A t \in Teams : score[t] <= 2
=============================================================================
