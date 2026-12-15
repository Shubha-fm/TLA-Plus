----------------------- MODULE FloodGateController -----------------------
EXTENDS Naturals

VARIABLES water, gate, alarm
vars == <<water, gate, alarm>>

Init ==
  /\ water = 1
  /\ gate = "closed"
  /\ alarm = FALSE

Rain ==
  /\ water < 3
  /\ water' = water + 1
  /\ alarm' = water' >= 2
  /\ gate' = IF water' >= 2 THEN "open" ELSE gate

Drain ==
  /\ water > 0
  /\ gate = "open"
  /\ water' = water - 1
  /\ alarm' = water' >= 2
  /\ UNCHANGED gate

CloseGate ==
  /\ water < 2
  /\ gate = "open"
  /\ gate' = "closed"
  /\ UNCHANGED <<water, alarm>>

Next == Rain \/ Drain \/ CloseGate
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ water \in 0..3
  /\ gate \in {"open", "closed"}
  /\ alarm \in BOOLEAN

HighWaterOpensGate == water >= 2 => gate = "open"
HighWaterRaisesAlarm == water >= 2 => alarm
NoSpuriousAlarm == alarm => water >= 2
=============================================================================
