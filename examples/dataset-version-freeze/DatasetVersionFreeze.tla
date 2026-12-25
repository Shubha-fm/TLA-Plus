------------------------- MODULE DatasetVersionFreeze -------------------------
EXTENDS Naturals

MaxVersion == 3
VARIABLES dataVersion, validatedVersion, frozenVersion, training
vars == <<dataVersion, validatedVersion, frozenVersion, training>>

Init ==
  /\ dataVersion = 1
  /\ validatedVersion = 0
  /\ frozenVersion = 0
  /\ training = FALSE

UpdateData ==
  /\ ~training
  /\ frozenVersion = 0
  /\ dataVersion < MaxVersion
  /\ dataVersion' = dataVersion + 1
  /\ validatedVersion' = 0
  /\ UNCHANGED <<frozenVersion, training>>

Validate ==
  /\ ~training
  /\ frozenVersion = 0
  /\ validatedVersion' = dataVersion
  /\ UNCHANGED <<dataVersion, frozenVersion, training>>

Freeze ==
  /\ ~training
  /\ frozenVersion = 0
  /\ validatedVersion = dataVersion
  /\ frozenVersion' = dataVersion
  /\ UNCHANGED <<dataVersion, validatedVersion, training>>

StartTraining ==
  /\ ~training
  /\ frozenVersion = dataVersion
  /\ frozenVersion > 0
  /\ training' = TRUE
  /\ UNCHANGED <<dataVersion, validatedVersion, frozenVersion>>

FinishTraining ==
  /\ training
  /\ training' = FALSE
  /\ UNCHANGED <<dataVersion, validatedVersion, frozenVersion>>

Next == UpdateData \/ Validate \/ Freeze \/ StartTraining \/ FinishTraining
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ dataVersion \in 1..MaxVersion
  /\ validatedVersion \in 0..MaxVersion
  /\ frozenVersion \in 0..MaxVersion
  /\ training \in BOOLEAN

FrozenVersionValidated ==
  frozenVersion # 0 => frozenVersion = validatedVersion
TrainingUsesFrozenData ==
  training => frozenVersion = dataVersion /\ frozenVersion # 0
=============================================================================
