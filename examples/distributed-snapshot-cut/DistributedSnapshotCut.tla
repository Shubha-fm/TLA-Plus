---------------------- MODULE DistributedSnapshotCut ----------------------
EXTENDS Naturals

Nodes == {"n1", "n2"}
VARIABLES sent, received, recorded, complete
vars == <<sent, received, recorded, complete>>

Init ==
  /\ sent = 0
  /\ received = 0
  /\ recorded = {}
  /\ complete = FALSE

Send ==
  /\ ~complete
  /\ sent < 2
  /\ sent' = sent + 1
  /\ UNCHANGED <<received, recorded, complete>>

Receive ==
  /\ ~complete
  /\ received < sent
  /\ received' = received + 1
  /\ UNCHANGED <<sent, recorded, complete>>

Record(n) ==
  /\ ~complete
  /\ n \in Nodes \ recorded
  /\ recorded' = recorded \cup {n}
  /\ UNCHANGED <<sent, received, complete>>

Finish ==
  /\ recorded = Nodes
  /\ ~complete
  /\ complete' = TRUE
  /\ UNCHANGED <<sent, received, recorded>>

Next ==
  \/ Send
  \/ Receive
  \/ \E n \in Nodes : Record(n)
  \/ Finish
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ sent \in 0..2
  /\ received \in 0..2
  /\ recorded \subseteq Nodes
  /\ complete \in BOOLEAN
NoPhantomDelivery == received <= sent
CompleteNeedsBothRecords == complete => recorded = Nodes
=============================================================================
