----------------------------- MODULE ApiKeyRotation -----------------------------
EXTENDS Naturals

MaxVersion == 3
VARIABLES activeVersion, pendingVersion, phase
vars == <<activeVersion, pendingVersion, phase>>

Init == /\ activeVersion = 1
        /\ pendingVersion = 0
        /\ phase = "idle"

Prepare ==
  /\ phase = "idle"
  /\ activeVersion < MaxVersion
  /\ pendingVersion' = activeVersion + 1
  /\ phase' = "prepared"
  /\ UNCHANGED activeVersion

Activate ==
  /\ phase = "prepared"
  /\ pendingVersion = activeVersion + 1
  /\ activeVersion' = pendingVersion
  /\ pendingVersion' = 0
  /\ phase' = "idle"

Abort ==
  /\ phase = "prepared"
  /\ pendingVersion' = 0
  /\ phase' = "idle"
  /\ UNCHANGED activeVersion

Next == Prepare \/ Activate \/ Abort
Spec == Init /\ [][Next]_vars

TypeOK == /\ activeVersion \in 1..MaxVersion
          /\ pendingVersion \in 0..MaxVersion
          /\ phase \in {"idle", "prepared"}
PendingIsNextVersion ==
  phase = "prepared" => pendingVersion = activeVersion + 1
IdleHasNoPending ==
  phase = "idle" => pendingVersion = 0
=============================================================================
