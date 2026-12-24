-------------------- MODULE TimeLimitedQuorumApproval --------------------
EXTENDS Naturals, FiniteSets

Reviewers == {"r1", "r2", "r3"}
Deadline == 2
VARIABLES clock, approvals, decision
vars == <<clock, approvals, decision>>

Init ==
  /\ clock = 0
  /\ approvals = {}
  /\ decision = "pending"

Approve(r) ==
  /\ r \in Reviewers \ approvals
  /\ decision = "pending"
  /\ clock < Deadline
  /\ approvals' = approvals \cup {r}
  /\ UNCHANGED <<clock, decision>>

Tick ==
  /\ clock < Deadline
  /\ decision = "pending"
  /\ clock' = clock + 1
  /\ UNCHANGED <<approvals, decision>>

Accept ==
  /\ decision = "pending"
  /\ clock < Deadline
  /\ Cardinality(approvals) >= 2
  /\ decision' = "accepted"
  /\ UNCHANGED <<clock, approvals>>

Expire ==
  /\ decision = "pending"
  /\ clock = Deadline
  /\ decision' = "expired"
  /\ UNCHANGED <<clock, approvals>>

Next == (\E r \in Reviewers : Approve(r)) \/ Tick \/ Accept \/ Expire
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ clock \in 0..Deadline
  /\ approvals \subseteq Reviewers
  /\ decision \in {"pending", "accepted", "expired"}

AcceptanceHasQuorum ==
  decision = "accepted" => Cardinality(approvals) >= 2
AcceptedBeforeDeadline ==
  decision = "accepted" => clock < Deadline
ExpiredAtDeadline ==
  decision = "expired" => clock = Deadline
=============================================================================
