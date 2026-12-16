---------------------- MODULE AIModelReleaseApproval ----------------------
EXTENDS Naturals

MaxVersion == 3
VARIABLES version, safetyPassed, fairnessPassed, reviewed, deployed
vars == <<version, safetyPassed, fairnessPassed, reviewed, deployed>>

Init ==
  /\ version = 1
  /\ safetyPassed = FALSE
  /\ fairnessPassed = FALSE
  /\ reviewed = FALSE
  /\ deployed = FALSE

Revise ==
  /\ ~deployed
  /\ version < MaxVersion
  /\ version' = version + 1
  /\ safetyPassed' = FALSE
  /\ fairnessPassed' = FALSE
  /\ reviewed' = FALSE
  /\ UNCHANGED deployed

SafetyCheck ==
  /\ ~deployed
  /\ ~safetyPassed
  /\ safetyPassed' = TRUE
  /\ UNCHANGED <<version, fairnessPassed, reviewed, deployed>>

FairnessCheck ==
  /\ ~deployed
  /\ ~fairnessPassed
  /\ fairnessPassed' = TRUE
  /\ UNCHANGED <<version, safetyPassed, reviewed, deployed>>

Review ==
  /\ ~deployed
  /\ safetyPassed
  /\ fairnessPassed
  /\ ~reviewed
  /\ reviewed' = TRUE
  /\ UNCHANGED <<version, safetyPassed, fairnessPassed, deployed>>

Deploy ==
  /\ ~deployed
  /\ safetyPassed
  /\ fairnessPassed
  /\ reviewed
  /\ deployed' = TRUE
  /\ UNCHANGED <<version, safetyPassed, fairnessPassed, reviewed>>

Next == Revise \/ SafetyCheck \/ FairnessCheck \/ Review \/ Deploy
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ version \in 1..MaxVersion
  /\ safetyPassed \in BOOLEAN
  /\ fairnessPassed \in BOOLEAN
  /\ reviewed \in BOOLEAN
  /\ deployed \in BOOLEAN

ApprovalBeforeDeploy ==
  deployed => safetyPassed /\ fairnessPassed /\ reviewed
ReviewRequiresChecks ==
  reviewed => safetyPassed /\ fairnessPassed
=============================================================================
