---------------------- MODULE AIInferenceSafetyGate ----------------------
EXTENDS Naturals

VARIABLES confidence, risk, reviewed, decision
vars == <<confidence, risk, reviewed, decision>>

Init ==
  /\ confidence = "unknown"
  /\ risk = "unknown"
  /\ reviewed = FALSE
  /\ decision = "pending"

Assess(c, r) ==
  /\ decision = "pending"
  /\ c \in {"high", "low"}
  /\ r \in {"safe", "unsafe"}
  /\ confidence' = c
  /\ risk' = r
  /\ reviewed' = FALSE
  /\ UNCHANGED decision

HumanReview ==
  /\ decision = "pending"
  /\ confidence # "unknown"
  /\ risk # "unknown"
  /\ ~reviewed
  /\ reviewed' = TRUE
  /\ UNCHANGED <<confidence, risk, decision>>

Accept ==
  /\ decision = "pending"
  /\ confidence = "high"
  /\ risk = "safe"
  /\ decision' = "accepted"
  /\ UNCHANGED <<confidence, risk, reviewed>>

Reject ==
  /\ decision = "pending"
  /\ reviewed
  /\ risk = "unsafe"
  /\ decision' = "rejected"
  /\ UNCHANGED <<confidence, risk, reviewed>>

Escalate ==
  /\ decision = "pending"
  /\ confidence = "low"
  /\ risk = "safe"
  /\ decision' = "escalated"
  /\ UNCHANGED <<confidence, risk, reviewed>>

Next ==
  \/ \E c \in {"high", "low"} :
       \E r \in {"safe", "unsafe"} : Assess(c, r)
  \/ HumanReview
  \/ Accept
  \/ Reject
  \/ Escalate

Spec == Init /\ [][Next]_vars
TypeOK ==
  /\ confidence \in {"unknown", "high", "low"}
  /\ risk \in {"unknown", "safe", "unsafe"}
  /\ reviewed \in BOOLEAN
  /\ decision \in {"pending", "accepted", "rejected", "escalated"}

AcceptedOnlyWhenSafe ==
  decision = "accepted" => confidence = "high" /\ risk = "safe"
RejectedOnlyAfterReview ==
  decision = "rejected" => reviewed /\ risk = "unsafe"
EscalatedWhenUncertain ==
  decision = "escalated" => confidence = "low"
=============================================================================
