---------------- MODULE KeyRecoveryCommittee ----------------
EXTENDS FiniteSets

Approvers == {"custodian1", "custodian2", "auditor"}
VARIABLES prepared, votes, rejected, recovered
vars == <<prepared, votes, rejected, recovered>>

Init ==
  /\ prepared = FALSE
  /\ votes = {}
  /\ rejected = FALSE
  /\ recovered = FALSE

Prepare ==
  /\ ~prepared
  /\ ~rejected
  /\ prepared' = TRUE
  /\ UNCHANGED <<votes, rejected, recovered>>

Approve(a) ==
  /\ prepared
  /\ a \in Approvers \ votes
  /\ ~rejected
  /\ ~recovered
  /\ votes' = votes \cup {a}
  /\ UNCHANGED <<prepared, rejected, recovered>>

Reject ==
  /\ ~rejected
  /\ ~recovered
  /\ rejected' = TRUE
  /\ UNCHANGED <<prepared, votes, recovered>>

Execute ==
  /\ prepared
  /\ votes = Approvers
  /\ ~rejected
  /\ ~recovered
  /\ recovered' = TRUE
  /\ UNCHANGED <<prepared, votes, rejected>>

Next == Prepare \/ (\E a \in Approvers : Approve(a)) \/ Reject \/ Execute
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ prepared \in BOOLEAN
  /\ votes \subseteq Approvers
  /\ rejected \in BOOLEAN
  /\ recovered \in BOOLEAN

VotesRequirePreparation == votes # {} => prepared
ExecutionRequiresUnanimity == recovered => prepared /\ votes = Approvers
RejectExcludesExecution == rejected => ~recovered
=============================================================================
