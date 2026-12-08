------------------------- MODULE MuseumHeistAlarm -------------------------
EXTENDS Naturals

VARIABLES laserDisabled, cameraDisabled, artifactTaken, alarm
vars == <<laserDisabled, cameraDisabled, artifactTaken, alarm>>

Init ==
  /\ laserDisabled = FALSE
  /\ cameraDisabled = FALSE
  /\ artifactTaken = FALSE
  /\ alarm = FALSE

DisableLaser ==
  /\ ~artifactTaken
  /\ laserDisabled' = TRUE
  /\ UNCHANGED <<cameraDisabled, artifactTaken, alarm>>

DisableCamera ==
  /\ ~artifactTaken
  /\ cameraDisabled' = TRUE
  /\ UNCHANGED <<laserDisabled, artifactTaken, alarm>>

TakeArtifact ==
  /\ ~artifactTaken
  /\ artifactTaken' = TRUE
  /\ alarm' = ~(laserDisabled /\ cameraDisabled)
  /\ UNCHANGED <<laserDisabled, cameraDisabled>>

Next == DisableLaser \/ DisableCamera \/ TakeArtifact
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ laserDisabled \in BOOLEAN
  /\ cameraDisabled \in BOOLEAN
  /\ artifactTaken \in BOOLEAN
  /\ alarm \in BOOLEAN

NoFalseAlarm == alarm => artifactTaken
UndetectedRequiresBoth ==
  (artifactTaken /\ ~alarm) => (laserDisabled /\ cameraDisabled)
=============================================================================
