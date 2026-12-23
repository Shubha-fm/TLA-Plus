------------------------- MODULE DigitalTwinSyncGate -------------------------
EXTENDS Naturals

MaxRevision == 3
VARIABLES physicalRevision, twinRevision, commandIssued
vars == <<physicalRevision, twinRevision, commandIssued>>

Init ==
  /\ physicalRevision = 0
  /\ twinRevision = 0
  /\ commandIssued = FALSE

PhysicalUpdate ==
  /\ physicalRevision < MaxRevision
  /\ ~commandIssued
  /\ physicalRevision' = physicalRevision + 1
  /\ UNCHANGED <<twinRevision, commandIssued>>

SyncTwin ==
  /\ twinRevision < physicalRevision
  /\ ~commandIssued
  /\ twinRevision' = physicalRevision
  /\ UNCHANGED <<physicalRevision, commandIssued>>

IssueCommand ==
  /\ ~commandIssued
  /\ twinRevision = physicalRevision
  /\ commandIssued' = TRUE
  /\ UNCHANGED <<physicalRevision, twinRevision>>

Next == PhysicalUpdate \/ SyncTwin \/ IssueCommand
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ physicalRevision \in 0..MaxRevision
  /\ twinRevision \in 0..MaxRevision
  /\ commandIssued \in BOOLEAN

TwinNeverAhead == twinRevision <= physicalRevision
CommandNeedsFreshTwin ==
  commandIssued => twinRevision = physicalRevision
=============================================================================
