---------------------- MODULE ReversibleLaneControl ----------------------
EXTENDS Naturals

Directions == {"east", "west"}
VARIABLES direction, vehicles, switching
vars == <<direction, vehicles, switching>>

Init ==
  /\ direction = "east"
  /\ vehicles = 0
  /\ switching = FALSE

Enter ==
  /\ ~switching
  /\ vehicles < 2
  /\ vehicles' = vehicles + 1
  /\ UNCHANGED <<direction, switching>>

Exit ==
  /\ vehicles > 0
  /\ vehicles' = vehicles - 1
  /\ UNCHANGED <<direction, switching>>

BeginSwitch ==
  /\ ~switching
  /\ vehicles = 0
  /\ switching' = TRUE
  /\ UNCHANGED <<direction, vehicles>>

FinishSwitch ==
  /\ switching
  /\ vehicles = 0
  /\ direction' = IF direction = "east" THEN "west" ELSE "east"
  /\ switching' = FALSE
  /\ UNCHANGED vehicles

Next == Enter \/ Exit \/ BeginSwitch \/ FinishSwitch
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ direction \in Directions
  /\ vehicles \in 0..2
  /\ switching \in BOOLEAN

EmptyBeforeReversal == switching => vehicles = 0
=============================================================================
