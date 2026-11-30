--------------------------- MODULE SokobanMini ---------------------------
EXTENDS Naturals

Cells == 1..5
VARIABLES player, crate
vars == <<player, crate>>

Init ==
  /\ player = 1
  /\ crate = 3

Move(target) ==
  /\ target \in Cells
  /\ (target = player + 1 \/ player = target + 1)
  /\ target # crate
  /\ player' = target
  /\ UNCHANGED crate

Push(target, destination) ==
  /\ target = crate
  /\ (target = player + 1 \/ player = target + 1)
  /\ destination \in Cells
  /\ (destination = crate + 1 \/ crate = destination + 1)
  /\ destination # player
  /\ (player < crate => destination > crate)
  /\ (player > crate => destination < crate)
  /\ player' = crate
  /\ crate' = destination

Next ==
  \/ \E target \in Cells : Move(target)
  \/ \E target \in Cells : \E destination \in Cells :
        Push(target, destination)

Spec == Init /\ [][Next]_vars

TypeOK == /\ player \in Cells
          /\ crate \in Cells
NoOverlap == player # crate
Solved == crate = 5
=============================================================================
