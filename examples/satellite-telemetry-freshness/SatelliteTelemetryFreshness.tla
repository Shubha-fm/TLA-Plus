--------------------- MODULE SatelliteTelemetryFreshness ---------------------
EXTENDS Naturals

VARIABLES clock, sampleTime, commandSent
vars == <<clock, sampleTime, commandSent>>

Init ==
  /\ clock = 0
  /\ sampleTime = -1
  /\ commandSent = FALSE

Tick ==
  /\ clock < 3
  /\ ~commandSent
  /\ clock' = clock + 1
  /\ UNCHANGED <<sampleTime, commandSent>>

ReceiveTelemetry ==
  /\ ~commandSent
  /\ sampleTime' = clock
  /\ UNCHANGED <<clock, commandSent>>

SendCommand ==
  /\ ~commandSent
  /\ sampleTime >= 0
  /\ clock - sampleTime <= 1
  /\ commandSent' = TRUE
  /\ UNCHANGED <<clock, sampleTime>>

Next == Tick \/ ReceiveTelemetry \/ SendCommand
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ clock \in 0..3
  /\ sampleTime \in {-1} \cup (0..3)
  /\ commandSent \in BOOLEAN

NoFutureSample == sampleTime <= clock
FreshCommand == commandSent =>
  sampleTime >= 0 /\ clock - sampleTime <= 1
=============================================================================
