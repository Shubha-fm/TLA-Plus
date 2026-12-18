-------------------------- MODULE AIHumanOverride --------------------------
EXTENDS Naturals

VARIABLES recommendation, humanDecision, actuator
vars == <<recommendation, humanDecision, actuator>>

Init ==
  /\ recommendation = "none"
  /\ humanDecision = "pending"
  /\ actuator = "idle"

Recommend(r) ==
  /\ recommendation = "none"
  /\ r \in {"proceed", "halt"}
  /\ recommendation' = r
  /\ UNCHANGED <<humanDecision, actuator>>

Review(d) ==
  /\ recommendation # "none"
  /\ humanDecision = "pending"
  /\ d \in {"approve", "veto"}
  /\ humanDecision' = d
  /\ UNCHANGED <<recommendation, actuator>>

Execute ==
  /\ recommendation = "proceed"
  /\ humanDecision = "approve"
  /\ actuator = "idle"
  /\ actuator' = "executed"
  /\ UNCHANGED <<recommendation, humanDecision>>

Halt ==
  /\ actuator = "idle"
  /\ (recommendation = "halt" \/ humanDecision = "veto")
  /\ actuator' = "halted"
  /\ UNCHANGED <<recommendation, humanDecision>>

Next ==
  \/ \E r \in {"proceed", "halt"} : Recommend(r)
  \/ \E d \in {"approve", "veto"} : Review(d)
  \/ Execute
  \/ Halt

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ recommendation \in {"none", "proceed", "halt"}
  /\ humanDecision \in {"pending", "approve", "veto"}
  /\ actuator \in {"idle", "executed", "halted"}

ExecutionNeedsApproval ==
  actuator = "executed" => recommendation = "proceed" /\ humanDecision = "approve"
VetoPreventsExecution ==
  humanDecision = "veto" => actuator # "executed"
=============================================================================
