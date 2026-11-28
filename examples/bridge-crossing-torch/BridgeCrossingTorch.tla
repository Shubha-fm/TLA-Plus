------------------------ MODULE BridgeCrossingTorch ------------------------
EXTENDS Naturals, FiniteSets

People == {"a", "b", "c"}
VARIABLES left, torch
vars == <<left, torch>>

Init ==
  /\ left = People
  /\ torch = "left"

Cross(group) ==
  /\ group \subseteq People
  /\ Cardinality(group) \in {1, 2}
  /\ IF torch = "left"
     THEN group \subseteq left
     ELSE group \subseteq (People \ left)
  /\ left' = IF torch = "left"
             THEN left \ group ELSE left \cup group
  /\ torch' = IF torch = "left" THEN "right" ELSE "left"

Next == \E group \in SUBSET People : Cross(group)
Spec == Init /\ [][Next]_vars

TypeOK == /\ left \subseteq People
          /\ torch \in {"left", "right"}
TorchWithSomeone ==
  IF torch = "left" THEN left # {} ELSE People \ left # {}
AllAcross == left = {}
=============================================================================
