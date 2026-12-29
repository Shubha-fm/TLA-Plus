----------------------- MODULE ForkliftLoadInterlock -----------------------
EXTENDS Naturals

MaxLoad == 3
VARIABLES load, secured, moving, pedestrianPresent
vars == <<load, secured, moving, pedestrianPresent>>

Init ==
  /\ load = 0
  /\ secured = FALSE
  /\ moving = FALSE
  /\ pedestrianPresent = FALSE

LoadUnit ==
  /\ ~moving
  /\ ~secured
  /\ load < MaxLoad
  /\ load' = load + 1
  /\ UNCHANGED <<secured, moving, pedestrianPresent>>

Secure ==
  /\ ~moving
  /\ ~secured
  /\ load > 0
  /\ secured' = TRUE
  /\ UNCHANGED <<load, moving, pedestrianPresent>>

Start ==
  /\ secured
  /\ load > 0
  /\ ~moving
  /\ ~pedestrianPresent
  /\ moving' = TRUE
  /\ UNCHANGED <<load, secured, pedestrianPresent>>

Stop ==
  /\ moving
  /\ moving' = FALSE
  /\ UNCHANGED <<load, secured, pedestrianPresent>>

PedestrianEnters ==
  /\ ~pedestrianPresent
  /\ pedestrianPresent' = TRUE
  /\ moving' = FALSE
  /\ UNCHANGED <<load, secured>>

PedestrianLeaves ==
  /\ pedestrianPresent
  /\ pedestrianPresent' = FALSE
  /\ UNCHANGED <<load, secured, moving>>

Unload ==
  /\ ~moving
  /\ ~pedestrianPresent
  /\ load > 0
  /\ load' = 0
  /\ secured' = FALSE
  /\ UNCHANGED <<moving, pedestrianPresent>>

Next == LoadUnit \/ Secure \/ Start \/ Stop \/
        PedestrianEnters \/ PedestrianLeaves \/ Unload
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ load \in 0..MaxLoad
  /\ secured \in BOOLEAN
  /\ moving \in BOOLEAN
  /\ pedestrianPresent \in BOOLEAN

MovementRequiresSecuredLoad == moving => secured /\ load > 0
PedestrianStopsMovement == pedestrianPresent => ~moving
LoadBound == load <= MaxLoad
=============================================================================
