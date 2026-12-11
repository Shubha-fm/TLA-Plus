------------------------- MODULE TelemetryAckTracker -------------------------
EXTENDS FiniteSets

Packets == {"p1", "p2", "p3"}
VARIABLES queued, transmitted, acknowledged
vars == <<queued, transmitted, acknowledged>>

Init ==
  /\ queued = Packets
  /\ transmitted = {}
  /\ acknowledged = {}

Transmit(p) ==
  /\ p \in queued
  /\ queued' = queued \ {p}
  /\ transmitted' = transmitted \cup {p}
  /\ UNCHANGED acknowledged

Acknowledge(p) ==
  /\ p \in transmitted \ acknowledged
  /\ acknowledged' = acknowledged \cup {p}
  /\ UNCHANGED <<queued, transmitted>>

Next ==
  \/ \E p \in Packets : Transmit(p)
  \/ \E p \in Packets : Acknowledge(p)

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ queued \subseteq Packets
  /\ transmitted \subseteq Packets
  /\ acknowledged \subseteq Packets

AcksRequireTransmission == acknowledged \subseteq transmitted
NoQueuedTransmission == queued \cap transmitted = {}
PacketAccounting == queued \cup transmitted = Packets
=============================================================================
