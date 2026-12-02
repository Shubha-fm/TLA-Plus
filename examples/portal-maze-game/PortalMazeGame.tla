---------------------------- MODULE PortalMazeGame ----------------------------
EXTENDS Naturals

Rooms == 0..5
Walls == {3}
VARIABLES room, portalUsed, finished
vars == <<room, portalUsed, finished>>

Init ==
  /\ room = 0
  /\ portalUsed = FALSE
  /\ finished = FALSE

Walk(r) ==
  /\ ~finished
  /\ r \in Rooms \ Walls
  /\ (r = room + 1 \/ room = r + 1)
  /\ room' = r
  /\ finished' = (r = 5)
  /\ UNCHANGED portalUsed

Teleport ==
  /\ room = 2
  /\ ~portalUsed
  /\ ~finished
  /\ room' = 4
  /\ portalUsed' = TRUE
  /\ UNCHANGED finished

Next == (\E r \in Rooms : Walk(r)) \/ Teleport
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ room \in Rooms
  /\ portalUsed \in BOOLEAN
  /\ finished \in BOOLEAN
AvoidWalls == room \notin Walls
FinishAtExit == finished => room = 5
BeyondWallNeedsPortal == room \in {4, 5} => portalUsed
=============================================================================
