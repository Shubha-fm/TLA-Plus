---------------- MODULE DatasetProvenanceSeal ----------------
EXTENDS Naturals

VARIABLES stage, cancelled
vars == <<stage, cancelled>>

Init == /\ stage = 0 /\ cancelled = FALSE

CaptureOrigin ==
  /\ stage = 0
  /\ ~cancelled
  /\ stage' = 1
  /\ UNCHANGED cancelled

RecordLicense ==
  /\ stage = 1
  /\ ~cancelled
  /\ stage' = 2
  /\ UNCHANGED cancelled

CheckIntegrity ==
  /\ stage = 2
  /\ ~cancelled
  /\ stage' = 3
  /\ UNCHANGED cancelled

SealDataset ==
  /\ stage = 3
  /\ ~cancelled
  /\ stage' = 4
  /\ UNCHANGED cancelled

Cancel ==
  /\ stage < 4
  /\ ~cancelled
  /\ cancelled' = TRUE
  /\ UNCHANGED stage

Next == CaptureOrigin \/ RecordLicense \/ CheckIntegrity \/ SealDataset \/ Cancel
Spec == Init /\ [][Next]_vars

TypeOK == /\ stage \in 0..4 /\ cancelled \in BOOLEAN
CompletedOnlyAfterAllStages == stage = 4 => ~cancelled
CancellationPreventsCompletion == cancelled => stage < 4
=============================================================================
