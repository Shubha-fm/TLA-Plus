---------------- MODULE SpacecraftThrusterArmBoard ----------------
EXTENDS FiniteSets

Approvers == {"flight", "navigation", "safety"}
VARIABLES prepared, votes, rejected, armed
vars == <<prepared, votes, rejected, armed>>

Init ==
  /\ prepared = FALSE
  /\ votes = {}
  /\ rejected = FALSE
  /\ armed = FALSE

Prepare ==
  /\ ~prepared
  /\ ~rejected
  /\ prepared' = TRUE
  /\ UNCHANGED <<votes, rejected, armed>>

Approve(a) ==
  /\ prepared
  /\ a \in Approvers \ votes
  /\ ~rejected
  /\ ~armed
  /\ votes' = votes \cup {a}
  /\ UNCHANGED <<prepared, rejected, armed>>

Reject ==
  /\ ~rejected
  /\ ~armed
  /\ rejected' = TRUE
  /\ UNCHANGED <<prepared, votes, armed>>

Execute ==
  /\ prepared
  /\ votes = Approvers
  /\ ~rejected
  /\ ~armed
  /\ armed' = TRUE
  /\ UNCHANGED <<prepared, votes, rejected>>

Next == Prepare \/ (\E a \in Approvers : Approve(a)) \/ Reject \/ Execute
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ prepared \in BOOLEAN
  /\ votes \subseteq Approvers
  /\ rejected \in BOOLEAN
  /\ armed \in BOOLEAN

VotesRequirePreparation == votes # {} => prepared
ExecutionRequiresUnanimity == armed => prepared /\ votes = Approvers
RejectExcludesExecution == rejected => ~armed
=============================================================================
