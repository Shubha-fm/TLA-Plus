----------------------- MODULE HospitalOxygenReserve -----------------------
EXTENDS Naturals

Capacity == 4
Reserve == 1
VARIABLES oxygen, therapyOn, alarm
vars == <<oxygen, therapyOn, alarm>>

Init ==
  /\ oxygen = Capacity
  /\ therapyOn = FALSE
  /\ alarm = FALSE

StartTherapy ==
  /\ ~therapyOn
  /\ ~alarm
  /\ oxygen > Reserve + 1
  /\ therapyOn' = TRUE
  /\ UNCHANGED <<oxygen, alarm>>

ConsumeUnit ==
  /\ therapyOn
  /\ oxygen > Reserve
  /\ oxygen' = oxygen - 1
  /\ therapyOn' = oxygen' > Reserve + 1
  /\ alarm' = oxygen' <= Reserve + 1

Refill ==
  /\ ~therapyOn
  /\ oxygen < Capacity
  /\ oxygen' = oxygen + 1
  /\ alarm' = FALSE
  /\ UNCHANGED therapyOn

StopTherapy ==
  /\ therapyOn
  /\ therapyOn' = FALSE
  /\ UNCHANGED <<oxygen, alarm>>

Next == StartTherapy \/ ConsumeUnit \/ Refill \/ StopTherapy
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ oxygen \in 0..Capacity
  /\ therapyOn \in BOOLEAN
  /\ alarm \in BOOLEAN

OxygenReserveProtected == oxygen >= Reserve
TherapyNeedsReserve == therapyOn => oxygen > Reserve + 1
AlarmStopsTherapy == alarm => ~therapyOn
=============================================================================
