-------------------------- MODULE MLDatasetQuarantine --------------------------
EXTENDS FiniteSets

Batches == {"b1", "b2", "b3"}
VARIABLES inspected, quarantined, trusted, trainedOn
vars == <<inspected, quarantined, trusted, trainedOn>>

Init ==
  /\ inspected = {}
  /\ quarantined = {}
  /\ trusted = {}
  /\ trainedOn = {}

InspectClean(b) ==
  /\ b \in Batches \ inspected
  /\ inspected' = inspected \cup {b}
  /\ trusted' = trusted \cup {b}
  /\ UNCHANGED <<quarantined, trainedOn>>

InspectSuspicious(b) ==
  /\ b \in Batches \ inspected
  /\ inspected' = inspected \cup {b}
  /\ quarantined' = quarantined \cup {b}
  /\ UNCHANGED <<trusted, trainedOn>>

UseForTraining(b) ==
  /\ b \in trusted \ trainedOn
  /\ b \notin quarantined
  /\ trainedOn' = trainedOn \cup {b}
  /\ UNCHANGED <<inspected, quarantined, trusted>>

Next ==
  \/ \E b \in Batches : InspectClean(b)
  \/ \E b \in Batches : InspectSuspicious(b)
  \/ \E b \in Batches : UseForTraining(b)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ inspected \subseteq Batches
  /\ quarantined \subseteq Batches
  /\ trusted \subseteq Batches
  /\ trainedOn \subseteq Batches

TrainingRequiresTrustedData == trainedOn \subseteq trusted
QuarantineExcludesTraining == quarantined \cap trainedOn = {}
TrustedWasInspected == trusted \subseteq inspected
=============================================================================
