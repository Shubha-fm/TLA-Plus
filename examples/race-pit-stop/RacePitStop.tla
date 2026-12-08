--------------------------- MODULE RacePitStop ---------------------------
EXTENDS Naturals

Laps == 0..4
VARIABLES lap, tireWear, stopped, finished
vars == <<lap, tireWear, stopped, finished>>

Init ==
  /\ lap = 0
  /\ tireWear = 0
  /\ stopped = FALSE
  /\ finished = FALSE

Drive ==
  /\ ~finished
  /\ lap < 4
  /\ tireWear < 2
  /\ lap' = lap + 1
  /\ tireWear' = tireWear + 1
  /\ finished' = (lap' = 4)
  /\ UNCHANGED stopped

PitStop ==
  /\ ~finished
  /\ lap > 0
  /\ tireWear > 0
  /\ tireWear' = 0
  /\ stopped' = TRUE
  /\ UNCHANGED <<lap, finished>>

Next == Drive \/ PitStop
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ lap \in Laps
  /\ tireWear \in 0..2
  /\ stopped \in BOOLEAN
  /\ finished \in BOOLEAN

FinishRequiresStop == finished => stopped
FinishAtLastLap == finished => lap = 4
=============================================================================
