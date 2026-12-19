------------------------- MODULE BoundedRetryBackoff -------------------------
EXTENDS Naturals

MaxAttempts == 3
VARIABLES attempts, clock, readyAt, status
vars == <<attempts, clock, readyAt, status>>

Init ==
  /\ attempts = 0
  /\ clock = 0
  /\ readyAt = 0
  /\ status = "pending"

AttemptFailure ==
  /\ status = "pending"
  /\ attempts < MaxAttempts
  /\ clock >= readyAt
  /\ attempts' = attempts + 1
  /\ readyAt' = clock + 1
  /\ status' = IF attempts' = MaxAttempts THEN "failed" ELSE "pending"
  /\ UNCHANGED clock

AttemptSuccess ==
  /\ status = "pending"
  /\ attempts < MaxAttempts
  /\ clock >= readyAt
  /\ attempts' = attempts + 1
  /\ status' = "succeeded"
  /\ UNCHANGED <<clock, readyAt>>

Tick ==
  /\ status = "pending"
  /\ clock < 5
  /\ clock' = clock + 1
  /\ UNCHANGED <<attempts, readyAt, status>>

Next == AttemptFailure \/ AttemptSuccess \/ Tick
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ attempts \in 0..MaxAttempts
  /\ clock \in 0..5
  /\ readyAt \in 0..6
  /\ status \in {"pending", "succeeded", "failed"}

FailureAtLimit == status = "failed" => attempts = MaxAttempts
SuccessAfterAttempt == status = "succeeded" => attempts > 0
NoOverRetry == attempts <= MaxAttempts
=============================================================================
