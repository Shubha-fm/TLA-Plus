----------------------- MODULE SatellitePayloadPower -----------------------
EXTENDS Naturals

Capacity == 4
SafeReserve == 1
VARIABLES charge, payloadOn, eclipse
vars == <<charge, payloadOn, eclipse>>

Init ==
  /\ charge = Capacity
  /\ payloadOn = FALSE
  /\ eclipse = FALSE

EnablePayload ==
  /\ ~payloadOn
  /\ ~eclipse
  /\ charge >= SafeReserve + 2
  /\ payloadOn' = TRUE
  /\ UNCHANGED <<charge, eclipse>>

DisablePayload ==
  /\ payloadOn
  /\ payloadOn' = FALSE
  /\ UNCHANGED <<charge, eclipse>>

PayloadTick ==
  /\ payloadOn
  /\ charge > SafeReserve + 1
  /\ charge' = charge - 1
  /\ UNCHANGED <<payloadOn, eclipse>>

EnterEclipse ==
  /\ ~eclipse
  /\ eclipse' = TRUE
  /\ payloadOn' = FALSE
  /\ UNCHANGED charge

ExitEclipse ==
  /\ eclipse
  /\ eclipse' = FALSE
  /\ UNCHANGED <<charge, payloadOn>>

Recharge ==
  /\ ~eclipse
  /\ ~payloadOn
  /\ charge < Capacity
  /\ charge' = charge + 1
  /\ UNCHANGED <<payloadOn, eclipse>>

Next == EnablePayload \/ DisablePayload \/ PayloadTick \/
        EnterEclipse \/ ExitEclipse \/ Recharge

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ charge \in 0..Capacity
  /\ payloadOn \in BOOLEAN
  /\ eclipse \in BOOLEAN

ReserveProtected == charge >= SafeReserve
NoPayloadInEclipse == eclipse => ~payloadOn
PoweredPayload == payloadOn => charge >= SafeReserve + 2
=============================================================================
