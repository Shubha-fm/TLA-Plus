----------------------------- MODULE MLDriftResponse -----------------------------
EXTENDS Naturals

VARIABLES drift, candidateTested, approved, deployed
vars == <<drift, candidateTested, approved, deployed>>

Init ==
  /\ drift = FALSE
  /\ candidateTested = FALSE
  /\ approved = FALSE
  /\ deployed = FALSE

DetectDrift ==
  /\ ~drift
  /\ drift' = TRUE
  /\ candidateTested' = FALSE
  /\ approved' = FALSE
  /\ deployed' = FALSE

TestCandidate ==
  /\ drift
  /\ ~candidateTested
  /\ candidateTested' = TRUE
  /\ UNCHANGED <<drift, approved, deployed>>

ApproveCandidate ==
  /\ drift
  /\ candidateTested
  /\ ~approved
  /\ approved' = TRUE
  /\ UNCHANGED <<drift, candidateTested, deployed>>

DeployCandidate ==
  /\ drift
  /\ candidateTested
  /\ approved
  /\ ~deployed
  /\ deployed' = TRUE
  /\ UNCHANGED <<drift, candidateTested, approved>>

ResolveDrift ==
  /\ deployed
  /\ drift' = FALSE
  /\ UNCHANGED <<candidateTested, approved, deployed>>

Next == DetectDrift \/ TestCandidate \/ ApproveCandidate \/
        DeployCandidate \/ ResolveDrift

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ drift \in BOOLEAN
  /\ candidateTested \in BOOLEAN
  /\ approved \in BOOLEAN
  /\ deployed \in BOOLEAN

DeploymentNeedsApproval ==
  deployed => candidateTested /\ approved
ApprovalNeedsTesting == approved => candidateTested
=============================================================================
