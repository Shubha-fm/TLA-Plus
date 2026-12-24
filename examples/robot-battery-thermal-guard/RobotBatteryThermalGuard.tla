--------------------- MODULE RobotBatteryThermalGuard ---------------------
EXTENDS Naturals

Capacity == 3
VARIABLES charge, hot, charging, stopped
vars == <<charge, hot, charging, stopped>>

Init ==
  /\ charge = 1
  /\ hot = FALSE
  /\ charging = FALSE
  /\ stopped = FALSE

StartCharging ==
  /\ ~charging
  /\ ~hot
  /\ ~stopped
  /\ charge < Capacity
  /\ charging' = TRUE
  /\ UNCHANGED <<charge, hot, stopped>>

ChargeStep ==
  /\ charging
  /\ ~hot
  /\ charge < Capacity
  /\ charge' = charge + 1
  /\ charging' = charge' < Capacity
  /\ UNCHANGED <<hot, stopped>>

Overheat ==
  /\ ~hot
  /\ hot' = TRUE
  /\ charging' = FALSE
  /\ stopped' = TRUE
  /\ UNCHANGED charge

CoolDown ==
  /\ hot
  /\ hot' = FALSE
  /\ UNCHANGED <<charge, charging, stopped>>

Reset ==
  /\ stopped
  /\ ~hot
  /\ stopped' = FALSE
  /\ UNCHANGED <<charge, hot, charging>>

Next == StartCharging \/ ChargeStep \/ Overheat \/ CoolDown \/ Reset
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ charge \in 0..Capacity
  /\ hot \in BOOLEAN
  /\ charging \in BOOLEAN
  /\ stopped \in BOOLEAN

NoHotCharging == hot => ~charging
NoChargingDuringStop == stopped => ~charging
NoOvercharge == charge <= Capacity
=============================================================================
