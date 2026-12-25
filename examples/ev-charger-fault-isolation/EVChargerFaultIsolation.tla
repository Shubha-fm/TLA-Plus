---------------------- MODULE EVChargerFaultIsolation ----------------------
EXTENDS Naturals

VARIABLES plugged, fault, contactor, energy
vars == <<plugged, fault, contactor, energy>>

Init ==
  /\ plugged = FALSE
  /\ fault = FALSE
  /\ contactor = "open"
  /\ energy = 0

PlugIn ==
  /\ ~plugged
  /\ ~fault
  /\ plugged' = TRUE
  /\ UNCHANGED <<fault, contactor, energy>>

Energize ==
  /\ plugged
  /\ ~fault
  /\ contactor = "open"
  /\ contactor' = "closed"
  /\ UNCHANGED <<plugged, fault, energy>>

ChargeUnit ==
  /\ plugged
  /\ ~fault
  /\ contactor = "closed"
  /\ energy < 3
  /\ energy' = energy + 1
  /\ UNCHANGED <<plugged, fault, contactor>>

DetectFault ==
  /\ ~fault
  /\ fault' = TRUE
  /\ contactor' = "open"
  /\ UNCHANGED <<plugged, energy>>

StopCharging ==
  /\ contactor = "closed"
  /\ contactor' = "open"
  /\ UNCHANGED <<plugged, fault, energy>>

Unplug ==
  /\ plugged
  /\ contactor = "open"
  /\ plugged' = FALSE
  /\ UNCHANGED <<fault, contactor, energy>>

ResetFault ==
  /\ fault
  /\ contactor = "open"
  /\ ~plugged
  /\ fault' = FALSE
  /\ UNCHANGED <<plugged, contactor, energy>>

Next == PlugIn \/ Energize \/ ChargeUnit \/ DetectFault \/
        StopCharging \/ Unplug \/ ResetFault
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ plugged \in BOOLEAN
  /\ fault \in BOOLEAN
  /\ contactor \in {"open", "closed"}
  /\ energy \in 0..3

FaultIsolatesPower == fault => contactor = "open"
PowerRequiresPlug == contactor = "closed" => plugged /\ ~fault
=============================================================================
