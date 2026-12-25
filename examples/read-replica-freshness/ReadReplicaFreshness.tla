------------------------ MODULE ReadReplicaFreshness ------------------------
EXTENDS Naturals

MaxVersion == 3
VARIABLES primary, replica, lastServed
vars == <<primary, replica, lastServed>>

Init ==
  /\ primary = 0
  /\ replica = 0
  /\ lastServed = -1

WritePrimary ==
  /\ primary < MaxVersion
  /\ primary' = primary + 1
  /\ UNCHANGED <<replica, lastServed>>

Replicate ==
  /\ replica < primary
  /\ replica' = replica + 1
  /\ UNCHANGED <<primary, lastServed>>

ServeStrictRead ==
  /\ replica = primary
  /\ lastServed' = replica
  /\ UNCHANGED <<primary, replica>>

Next == WritePrimary \/ Replicate \/ ServeStrictRead
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ primary \in 0..MaxVersion
  /\ replica \in 0..MaxVersion
  /\ lastServed \in {-1} \cup (0..MaxVersion)

ReplicaNeverAhead == replica <= primary
ReadNeverFromFuture == lastServed <= replica
=============================================================================
