--------------------- MODULE RailwayMaintenanceLockout ---------------------
EXTENDS Naturals

VARIABLES maintenance, trainOnTrack, signal
vars == <<maintenance, trainOnTrack, signal>>

Init ==
  /\ maintenance = FALSE
  /\ trainOnTrack = FALSE
  /\ signal = "stop"

SetSignalGo ==
  /\ ~maintenance
  /\ ~trainOnTrack
  /\ signal' = "go"
  /\ UNCHANGED <<maintenance, trainOnTrack>>

EnterTrain ==
  /\ ~maintenance
  /\ ~trainOnTrack
  /\ signal = "go"
  /\ trainOnTrack' = TRUE
  /\ signal' = "stop"
  /\ UNCHANGED maintenance

ExitTrain ==
  /\ trainOnTrack
  /\ trainOnTrack' = FALSE
  /\ UNCHANGED <<maintenance, signal>>

StartMaintenance ==
  /\ ~maintenance
  /\ ~trainOnTrack
  /\ signal = "stop"
  /\ maintenance' = TRUE
  /\ UNCHANGED <<trainOnTrack, signal>>

EndMaintenance ==
  /\ maintenance
  /\ maintenance' = FALSE
  /\ UNCHANGED <<trainOnTrack, signal>>

SetSignalStop ==
  /\ signal = "go"
  /\ signal' = "stop"
  /\ UNCHANGED <<maintenance, trainOnTrack>>

Next == SetSignalGo \/ SetSignalStop \/ EnterTrain \/
        ExitTrain \/ StartMaintenance \/ EndMaintenance
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ maintenance \in BOOLEAN
  /\ trainOnTrack \in BOOLEAN
  /\ signal \in {"stop", "go"}

MaintenanceExcludesTrains == maintenance => ~trainOnTrack
MaintenanceBlocksSignal == maintenance => signal = "stop"
TrainOccupancyStopsSignal == trainOnTrack => signal = "stop"
=============================================================================
