---------------- MODULE AIEmergencyOverrideBoard ----------------
EXTENDS FiniteSets

Approvers == {"operator", "safety", "supervisor"}
VARIABLES prepared, votes, rejected, overrideDone
vars == <<prepared, votes, rejected, overrideDone>>

Init ==
  /\ prepared = FALSE
  /\ votes = {}
  /\ rejected = FALSE
  /\ overrideDone = FALSE

Prepare ==
  /\ ~prepared
  /\ ~rejected
  /\ prepared' = TRUE
  /\ UNCHANGED <<votes, rejected, overrideDone>>

Approve(a) ==
  /\ prepared
  /\ a \in Approvers \ votes
  /\ ~rejected
  /\ ~overrideDone
  /\ votes' = votes \cup {a}
  /\ UNCHANGED <<prepared, rejected, overrideDone>>

Reject ==
  /\ ~rejected
  /\ ~overrideDone
  /\ rejected' = TRUE
  /\ UNCHANGED <<prepared, votes, overrideDone>>

Execute ==
  /\ prepared
  /\ votes = Approvers
  /\ ~rejected
  /\ ~overrideDone
  /\ overrideDone' = TRUE
  /\ UNCHANGED <<prepared, votes, rejected>>

Next == Prepare \/ (\E a \in Approvers : Approve(a)) \/ Reject \/ Execute
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ prepared \in BOOLEAN
  /\ votes \subseteq Approvers
  /\ rejected \in BOOLEAN
  /\ overrideDone \in BOOLEAN

VotesRequirePreparation == votes # {} => prepared
ExecutionRequiresUnanimity == overrideDone => prepared /\ votes = Approvers
RejectExcludesExecution == rejected => ~overrideDone
=============================================================================
