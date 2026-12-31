---------------------- MODULE WildfireEvacuationAlert ----------------------
EXTENDS Naturals, FiniteSets

Zones == {"north", "south", "east"}
VARIABLES threatened, alerted, evacuated, allClear
vars == <<threatened, alerted, evacuated, allClear>>

Init ==
  /\ threatened = {}
  /\ alerted = {}
  /\ evacuated = {}
  /\ allClear = {}

DetectThreat(z) ==
  /\ z \in Zones \ threatened
  /\ z \notin allClear
  /\ threatened' = threatened \cup {z}
  /\ UNCHANGED <<alerted, evacuated, allClear>>

Notify(z) ==
  /\ z \in threatened \ alerted
  /\ alerted' = alerted \cup {z}
  /\ UNCHANGED <<threatened, evacuated, allClear>>

Evacuate(z) ==
  /\ z \in alerted \ evacuated
  /\ evacuated' = evacuated \cup {z}
  /\ UNCHANGED <<threatened, alerted, allClear>>

ClearZone(z) ==
  /\ z \in evacuated
  /\ z \notin allClear
  /\ allClear' = allClear \cup {z}
  /\ UNCHANGED <<threatened, alerted, evacuated>>

Next ==
  \/ \E z \in Zones : DetectThreat(z)
  \/ \E z \in Zones : Notify(z)
  \/ \E z \in Zones : Evacuate(z)
  \/ \E z \in Zones : ClearZone(z)

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ threatened \subseteq Zones
  /\ alerted \subseteq Zones
  /\ evacuated \subseteq Zones
  /\ allClear \subseteq Zones

EvacuationRequiresAlert == evacuated \subseteq alerted
AlertRequiresThreat == alerted \subseteq threatened
ClearanceRequiresEvacuation == allClear \subseteq evacuated
=============================================================================
