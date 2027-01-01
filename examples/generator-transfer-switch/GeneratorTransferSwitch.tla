------------------------ MODULE GeneratorTransferSwitch ------------------------
EXTENDS Naturals

VARIABLES utilityHealthy, generatorReady, source
vars == <<utilityHealthy, generatorReady, source>>

Init ==
  /\ utilityHealthy = TRUE
  /\ generatorReady = FALSE
  /\ source = "utility"

UtilityFails ==
  /\ utilityHealthy
  /\ utilityHealthy' = FALSE
  /\ source' = "none"
  /\ UNCHANGED generatorReady

StartGenerator ==
  /\ ~generatorReady
  /\ generatorReady' = TRUE
  /\ UNCHANGED <<utilityHealthy, source>>

SwitchToGenerator ==
  /\ source = "none"
  /\ generatorReady
  /\ source' = "generator"
  /\ UNCHANGED <<utilityHealthy, generatorReady>>

UtilityRecovers ==
  /\ ~utilityHealthy
  /\ utilityHealthy' = TRUE
  /\ UNCHANGED <<generatorReady, source>>

DisconnectGenerator ==
  /\ source = "generator"
  /\ source' = "none"
  /\ UNCHANGED <<utilityHealthy, generatorReady>>

SwitchToUtility ==
  /\ source = "none"
  /\ utilityHealthy
  /\ source' = "utility"
  /\ UNCHANGED <<utilityHealthy, generatorReady>>

Next == UtilityFails \/ StartGenerator \/ SwitchToGenerator \/
        UtilityRecovers \/ DisconnectGenerator \/ SwitchToUtility
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ utilityHealthy \in BOOLEAN
  /\ generatorReady \in BOOLEAN
  /\ source \in {"utility", "generator", "none"}

UtilitySelectedOnlyWhenHealthy ==
  source = "utility" => utilityHealthy
GeneratorSelectedOnlyWhenReady ==
  source = "generator" => generatorReady
=============================================================================
