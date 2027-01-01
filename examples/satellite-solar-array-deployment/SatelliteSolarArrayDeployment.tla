-------------------- MODULE SatelliteSolarArrayDeployment --------------------
EXTENDS Naturals

VARIABLES launchComplete, attitudeStable, array, powerReady
vars == <<launchComplete, attitudeStable, array, powerReady>>

Init ==
  /\ launchComplete = FALSE
  /\ attitudeStable = FALSE
  /\ array = "stowed"
  /\ powerReady = FALSE

FinishLaunch ==
  /\ ~launchComplete
  /\ launchComplete' = TRUE
  /\ UNCHANGED <<attitudeStable, array, powerReady>>

Stabilize ==
  /\ launchComplete
  /\ ~attitudeStable
  /\ attitudeStable' = TRUE
  /\ UNCHANGED <<launchComplete, array, powerReady>>

Deploy ==
  /\ launchComplete
  /\ attitudeStable
  /\ array = "stowed"
  /\ array' = "deployed"
  /\ UNCHANGED <<launchComplete, attitudeStable, powerReady>>

EnablePower ==
  /\ array = "deployed"
  /\ attitudeStable
  /\ ~powerReady
  /\ powerReady' = TRUE
  /\ UNCHANGED <<launchComplete, attitudeStable, array>>

Next == FinishLaunch \/ Stabilize \/ Deploy \/ EnablePower
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ launchComplete \in BOOLEAN
  /\ attitudeStable \in BOOLEAN
  /\ array \in {"stowed", "deployed"}
  /\ powerReady \in BOOLEAN

DeploymentNeedsStableAttitude ==
  array = "deployed" => launchComplete /\ attitudeStable
PowerNeedsDeployment == powerReady => array = "deployed"
=============================================================================
