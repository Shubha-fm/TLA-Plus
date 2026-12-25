---------------------- MODULE SatelliteUplinkSequence ----------------------
EXTENDS Naturals

MaxSeq == 3
VARIABLES nextSeq, pending, acknowledged
vars == <<nextSeq, pending, acknowledged>>

Init ==
  /\ nextSeq = 1
  /\ pending = 0
  /\ acknowledged = 0

Send ==
  /\ pending = 0
  /\ nextSeq <= MaxSeq
  /\ pending' = nextSeq
  /\ UNCHANGED <<nextSeq, acknowledged>>

Ack ==
  /\ pending # 0
  /\ pending = nextSeq
  /\ acknowledged' = pending
  /\ nextSeq' = nextSeq + 1
  /\ pending' = 0

Next == Send \/ Ack
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ nextSeq \in 1..(MaxSeq + 1)
  /\ pending \in 0..MaxSeq
  /\ acknowledged \in 0..MaxSeq

MonotonicAcknowledgements == acknowledged = nextSeq - 1
PendingMatchesExpected == pending # 0 => pending = nextSeq
=============================================================================
