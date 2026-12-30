---------------------- MODULE RailwayApproachLocking ----------------------
EXTENDS Naturals

VARIABLES reserved, pointsLocked, signal, train
vars == <<reserved, pointsLocked, signal, train>>

Init ==
  /\ reserved = FALSE
  /\ pointsLocked = FALSE
  /\ signal = "stop"
  /\ train = "away"

ReserveRoute ==
  /\ ~reserved
  /\ train = "away"
  /\ reserved' = TRUE
  /\ pointsLocked' = TRUE
  /\ UNCHANGED <<signal, train>>

ClearSignal ==
  /\ reserved
  /\ pointsLocked
  /\ train = "away"
  /\ signal = "stop"
  /\ signal' = "go"
  /\ UNCHANGED <<reserved, pointsLocked, train>>

TrainApproaches ==
  /\ signal = "go"
  /\ train = "away"
  /\ train' = "approaching"
  /\ signal' = "stop"
  /\ UNCHANGED <<reserved, pointsLocked>>

TrainPasses ==
  /\ train = "approaching"
  /\ train' = "passed"
  /\ UNCHANGED <<reserved, pointsLocked, signal>>

ReleaseRoute ==
  /\ train = "passed"
  /\ reserved
  /\ signal = "stop"
  /\ reserved' = FALSE
  /\ pointsLocked' = FALSE
  /\ UNCHANGED <<signal, train>>

Next == ReserveRoute \/ ClearSignal \/ TrainApproaches \/
        TrainPasses \/ ReleaseRoute

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ reserved \in BOOLEAN
  /\ pointsLocked \in BOOLEAN
  /\ signal \in {"stop", "go"}
  /\ train \in {"away", "approaching", "passed"}

ClearSignalNeedsRoute ==
  signal = "go" => reserved /\ pointsLocked
ApproachKeepsPointsLocked ==
  train = "approaching" => reserved /\ pointsLocked
ReleaseRequiresPassedTrain ==
  ~pointsLocked => ~reserved
=============================================================================
