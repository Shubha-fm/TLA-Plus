----------------------- MODULE ReservoirPumpDryRun -----------------------
EXTENDS Naturals

Capacity == 4
VARIABLES water, pumpOn, alarm
vars == <<water, pumpOn, alarm>>

Init ==
  /\ water = Capacity
  /\ pumpOn = FALSE
  /\ alarm = FALSE

StartPump ==
  /\ ~pumpOn
  /\ ~alarm
  /\ water > 0
  /\ pumpOn' = TRUE
  /\ UNCHANGED <<water, alarm>>

PumpUnit ==
  /\ pumpOn
  /\ water > 0
  /\ water' = water - 1
  /\ pumpOn' = water' > 0
  /\ alarm' = (water' = 0)

StopPump ==
  /\ pumpOn
  /\ pumpOn' = FALSE
  /\ UNCHANGED <<water, alarm>>

Refill ==
  /\ ~pumpOn
  /\ water < Capacity
  /\ water' = water + 1
  /\ UNCHANGED <<pumpOn, alarm>>

ResetAlarm ==
  /\ alarm
  /\ water > 0
  /\ alarm' = FALSE
  /\ UNCHANGED <<water, pumpOn>>

Next == StartPump \/ PumpUnit \/ StopPump \/ Refill \/ ResetAlarm
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ water \in 0..Capacity
  /\ pumpOn \in BOOLEAN
  /\ alarm \in BOOLEAN

NoDryRunning == pumpOn => water > 0
EmptyPumpOff == water = 0 => ~pumpOn
AlarmStopsPump == alarm => ~pumpOn
=============================================================================
