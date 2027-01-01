---------------- MODULE HazardousMaintenancePermit ----------------
EXTENDS FiniteSets

Approvers == {"operator", "engineer", "inspector"}
VARIABLES prepared, votes, rejected, permitIssued
vars == <<prepared, votes, rejected, permitIssued>>

Init ==
  /\ prepared = FALSE
  /\ votes = {}
  /\ rejected = FALSE
  /\ permitIssued = FALSE

Prepare ==
  /\ ~prepared
  /\ ~rejected
  /\ prepared' = TRUE
  /\ UNCHANGED <<votes, rejected, permitIssued>>

Approve(a) ==
  /\ prepared
  /\ a \in Approvers \ votes
  /\ ~rejected
  /\ ~permitIssued
  /\ votes' = votes \cup {a}
  /\ UNCHANGED <<prepared, rejected, permitIssued>>

Reject ==
  /\ ~rejected
  /\ ~permitIssued
  /\ rejected' = TRUE
  /\ UNCHANGED <<prepared, votes, permitIssued>>

Execute ==
  /\ prepared
  /\ votes = Approvers
  /\ ~rejected
  /\ ~permitIssued
  /\ permitIssued' = TRUE
  /\ UNCHANGED <<prepared, votes, rejected>>

Next == Prepare \/ (\E a \in Approvers : Approve(a)) \/ Reject \/ Execute
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ prepared \in BOOLEAN
  /\ votes \subseteq Approvers
  /\ rejected \in BOOLEAN
  /\ permitIssued \in BOOLEAN

VotesRequirePreparation == votes # {} => prepared
ExecutionRequiresUnanimity == permitIssued => prepared /\ votes = Approvers
RejectExcludesExecution == rejected => ~permitIssued
=============================================================================
