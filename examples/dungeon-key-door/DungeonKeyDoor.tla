-------------------------- MODULE DungeonKeyDoor --------------------------
EXTENDS Naturals

Rooms == {"entry", "armory", "lockedDoor", "exit"}
VARIABLES room, keyHeld, doorOpen
vars == <<room, keyHeld, doorOpen>>

Init ==
  /\ room = "entry"
  /\ keyHeld = FALSE
  /\ doorOpen = FALSE

VisitArmory ==
  /\ room = "entry"
  /\ room' = "armory"
  /\ keyHeld' = TRUE
  /\ UNCHANGED doorOpen

ApproachDoor ==
  /\ room = "armory"
  /\ room' = "lockedDoor"
  /\ UNCHANGED <<keyHeld, doorOpen>>

Unlock ==
  /\ room = "lockedDoor"
  /\ keyHeld
  /\ ~doorOpen
  /\ doorOpen' = TRUE
  /\ UNCHANGED <<room, keyHeld>>

Leave ==
  /\ room = "lockedDoor"
  /\ doorOpen
  /\ room' = "exit"
  /\ UNCHANGED <<keyHeld, doorOpen>>

Next == VisitArmory \/ ApproachDoor \/ Unlock \/ Leave
Spec == Init /\ [][Next]_vars

TypeOK == /\ room \in Rooms
          /\ keyHeld \in BOOLEAN
          /\ doorOpen \in BOOLEAN
DoorNeedsKey == doorOpen => keyHeld
ExitNeedsOpenDoor == room = "exit" => doorOpen
=============================================================================
