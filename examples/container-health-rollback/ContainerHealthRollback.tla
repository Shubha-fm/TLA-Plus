----------------------- MODULE ContainerHealthRollback -----------------------
EXTENDS Naturals

VARIABLES active, candidate, health, stage
vars == <<active, candidate, health, stage>>

Init ==
  /\ active = 1
  /\ candidate = 0
  /\ health = "unknown"
  /\ stage = "stable"

Stage ==
  /\ stage = "stable"
  /\ active < 3
  /\ candidate' = active + 1
  /\ health' = "unknown"
  /\ stage' = "testing"
  /\ UNCHANGED active

TestHealthy ==
  /\ stage = "testing"
  /\ health' = "healthy"
  /\ UNCHANGED <<active, candidate, stage>>

TestUnhealthy ==
  /\ stage = "testing"
  /\ health' = "unhealthy"
  /\ UNCHANGED <<active, candidate, stage>>

Promote ==
  /\ stage = "testing"
  /\ health = "healthy"
  /\ active' = candidate
  /\ candidate' = 0
  /\ stage' = "stable"
  /\ health' = "unknown"

Rollback ==
  /\ stage = "testing"
  /\ health = "unhealthy"
  /\ candidate' = 0
  /\ stage' = "stable"
  /\ health' = "unknown"
  /\ UNCHANGED active

Next == Stage \/ TestHealthy \/ TestUnhealthy \/ Promote \/ Rollback
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ active \in 1..3
  /\ candidate \in 0..3
  /\ health \in {"unknown", "healthy", "unhealthy"}
  /\ stage \in {"stable", "testing"}

StableHasNoCandidate == stage = "stable" => candidate = 0
TestingHasNewCandidate == stage = "testing" => candidate = active + 1
=============================================================================
