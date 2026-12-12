-------------------------- MODULE SpaceDebrisAlertGate --------------------------
EXTENDS Naturals

VARIABLES observation, maneuverApproved, maneuverSent
vars == <<observation, maneuverApproved, maneuverSent>>

Init ==
  /\ observation = "unknown"
  /\ maneuverApproved = FALSE
  /\ maneuverSent = FALSE

AssessSafe ==
  /\ ~maneuverSent
  /\ observation' = "safe"
  /\ maneuverApproved' = FALSE
  /\ UNCHANGED maneuverSent

AssessRisk ==
  /\ ~maneuverSent
  /\ observation' = "risk"
  /\ maneuverApproved' = FALSE
  /\ UNCHANGED maneuverSent

Approve ==
  /\ ~maneuverSent
  /\ observation = "risk"
  /\ ~maneuverApproved
  /\ maneuverApproved' = TRUE
  /\ UNCHANGED <<observation, maneuverSent>>

Send ==
  /\ observation = "risk"
  /\ maneuverApproved
  /\ ~maneuverSent
  /\ maneuverSent' = TRUE
  /\ UNCHANGED <<observation, maneuverApproved>>

Next == AssessSafe \/ AssessRisk \/ Approve \/ Send
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ observation \in {"unknown", "safe", "risk"}
  /\ maneuverApproved \in BOOLEAN
  /\ maneuverSent \in BOOLEAN
ApprovalRequiresRisk == maneuverApproved => observation = "risk"
NoUnapprovedManeuver ==
  maneuverSent => (maneuverApproved /\ observation = "risk")
=============================================================================
