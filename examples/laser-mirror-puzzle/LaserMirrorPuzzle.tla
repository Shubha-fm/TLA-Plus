------------------------- MODULE LaserMirrorPuzzle -------------------------
EXTENDS Naturals

Mirrors == {"left", "right"}
VARIABLES aligned, beamFired, doorOpen
vars == <<aligned, beamFired, doorOpen>>

Init ==
  /\ aligned = [m \in Mirrors |-> FALSE]
  /\ beamFired = FALSE
  /\ doorOpen = FALSE

Rotate(m) ==
  /\ m \in Mirrors
  /\ ~beamFired
  /\ aligned' = [aligned EXCEPT ![m] = ~@]
  /\ UNCHANGED <<beamFired, doorOpen>>

Fire ==
  /\ ~beamFired
  /\ beamFired' = TRUE
  /\ doorOpen' = \A m \in Mirrors : aligned[m]
  /\ UNCHANGED aligned

Next == (\E m \in Mirrors : Rotate(m)) \/ Fire
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ aligned \in [Mirrors -> BOOLEAN]
  /\ beamFired \in BOOLEAN
  /\ doorOpen \in BOOLEAN

DoorNeedsBothMirrors ==
  doorOpen => (beamFired /\ \A m \in Mirrors : aligned[m])
NoDoorBeforeFiring == ~beamFired => ~doorOpen
=============================================================================
