---------------------- MODULE CanaryDeploymentMonitor ----------------------
EXTENDS Naturals

VARIABLES stage, checks, rollback
vars == <<stage, checks, rollback>>

Init ==
  /\ stage = "stable"
  /\ checks = 0
  /\ rollback = FALSE

StartCanary ==
  /\ stage = "stable"
  /\ ~rollback
  /\ stage' = "canary"
  /\ UNCHANGED <<checks, rollback>>

PassCheck ==
  /\ stage = "canary"
  /\ checks < 2
  /\ checks' = checks + 1
  /\ UNCHANGED <<stage, rollback>>

Promote ==
  /\ stage = "canary"
  /\ checks = 2
  /\ stage' = "promoted"
  /\ UNCHANGED <<checks, rollback>>

DetectFailure ==
  /\ stage = "canary"
  /\ stage' = "rolledBack"
  /\ rollback' = TRUE
  /\ UNCHANGED checks

Next == StartCanary \/ PassCheck \/ Promote \/ DetectFailure
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ stage \in {"stable", "canary", "promoted", "rolledBack"}
  /\ checks \in 0..2
  /\ rollback \in BOOLEAN

PromotionRequiresChecks == stage = "promoted" => checks = 2
RollbackIsTerminal == rollback => stage = "rolledBack"
=============================================================================
