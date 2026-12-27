-------------------- MODULE SatelliteConjunctionApproval --------------------
EXTENDS Naturals

VARIABLES assessment, approved, maneuvered, cancelled
vars == <<assessment, approved, maneuvered, cancelled>>

Init ==
  /\ assessment = "unknown"
  /\ approved = FALSE
  /\ maneuvered = FALSE
  /\ cancelled = FALSE

Assess(r) ==
  /\ assessment = "unknown"
  /\ r \in {"low", "high"}
  /\ assessment' = r
  /\ UNCHANGED <<approved, maneuvered, cancelled>>

Approve ==
  /\ assessment = "high"
  /\ ~approved
  /\ ~cancelled
  /\ approved' = TRUE
  /\ UNCHANGED <<assessment, maneuvered, cancelled>>

Maneuver ==
  /\ assessment = "high"
  /\ approved
  /\ ~maneuvered
  /\ ~cancelled
  /\ maneuvered' = TRUE
  /\ UNCHANGED <<assessment, approved, cancelled>>

Cancel ==
  /\ ~maneuvered
  /\ ~cancelled
  /\ cancelled' = TRUE
  /\ UNCHANGED <<assessment, approved, maneuvered>>

Next ==
  \/ \E r \in {"low", "high"} : Assess(r)
  \/ Approve
  \/ Maneuver
  \/ Cancel

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ assessment \in {"unknown", "low", "high"}
  /\ approved \in BOOLEAN
  /\ maneuvered \in BOOLEAN
  /\ cancelled \in BOOLEAN

ApprovalNeedsHighRisk == approved => assessment = "high"
ManeuverNeedsApproval == maneuvered => approved /\ assessment = "high"
CancellationPreventsManeuver == cancelled => ~maneuvered
=============================================================================
