---------------- MODULE SolarStormDownlinkGate ----------------
EXTENDS Naturals

VARIABLES stage, cancelled
vars == <<stage, cancelled>>

Init == /\ stage = 0 /\ cancelled = FALSE

ForecastChecked ==
  /\ stage = 0
  /\ ~cancelled
  /\ stage' = 1
  /\ UNCHANGED cancelled

AntennaSafe ==
  /\ stage = 1
  /\ ~cancelled
  /\ stage' = 2
  /\ UNCHANGED cancelled

WindowApproved ==
  /\ stage = 2
  /\ ~cancelled
  /\ stage' = 3
  /\ UNCHANGED cancelled

Transmit ==
  /\ stage = 3
  /\ ~cancelled
  /\ stage' = 4
  /\ UNCHANGED cancelled

Cancel ==
  /\ stage < 4
  /\ ~cancelled
  /\ cancelled' = TRUE
  /\ UNCHANGED stage

Next == ForecastChecked \/ AntennaSafe \/ WindowApproved \/ Transmit \/ Cancel
Spec == Init /\ [][Next]_vars

TypeOK == /\ stage \in 0..4 /\ cancelled \in BOOLEAN
CompletedOnlyAfterAllStages == stage = 4 => ~cancelled
CancellationPreventsCompletion == cancelled => stage < 4
=============================================================================
