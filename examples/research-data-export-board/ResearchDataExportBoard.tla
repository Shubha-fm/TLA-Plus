---------------- MODULE ResearchDataExportBoard ----------------
EXTENDS FiniteSets

Approvers == {"privacy", "ethics", "owner"}
VARIABLES prepared, votes, rejected, exported
vars == <<prepared, votes, rejected, exported>>

Init ==
  /\ prepared = FALSE
  /\ votes = {}
  /\ rejected = FALSE
  /\ exported = FALSE

Prepare ==
  /\ ~prepared
  /\ ~rejected
  /\ prepared' = TRUE
  /\ UNCHANGED <<votes, rejected, exported>>

Approve(a) ==
  /\ prepared
  /\ a \in Approvers \ votes
  /\ ~rejected
  /\ ~exported
  /\ votes' = votes \cup {a}
  /\ UNCHANGED <<prepared, rejected, exported>>

Reject ==
  /\ ~rejected
  /\ ~exported
  /\ rejected' = TRUE
  /\ UNCHANGED <<prepared, votes, exported>>

Execute ==
  /\ prepared
  /\ votes = Approvers
  /\ ~rejected
  /\ ~exported
  /\ exported' = TRUE
  /\ UNCHANGED <<prepared, votes, rejected>>

Next == Prepare \/ (\E a \in Approvers : Approve(a)) \/ Reject \/ Execute
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ prepared \in BOOLEAN
  /\ votes \subseteq Approvers
  /\ rejected \in BOOLEAN
  /\ exported \in BOOLEAN

VotesRequirePreparation == votes # {} => prepared
ExecutionRequiresUnanimity == exported => prepared /\ votes = Approvers
RejectExcludesExecution == rejected => ~exported
=============================================================================
