---------------------- MODULE SensorFailoverControl ----------------------
EXTENDS Naturals

Sensors == {"primary", "backup"}
VARIABLES healthy, active, shutdown
vars == <<healthy, active, shutdown>>

Init ==
  /\ healthy = [s \in Sensors |-> TRUE]
  /\ active = "primary"
  /\ shutdown = FALSE

FailPrimary ==
  /\ healthy["primary"]
  /\ healthy' = [healthy EXCEPT !["primary"] = FALSE]
  /\ active' = IF healthy["backup"] THEN "backup" ELSE "none"
  /\ shutdown' = ~healthy["backup"]

FailBackup ==
  /\ healthy["backup"]
  /\ healthy' = [healthy EXCEPT !["backup"] = FALSE]
  /\ active' = IF active = "backup"
               THEN IF healthy["primary"] THEN "primary" ELSE "none"
               ELSE active
  /\ shutdown' = active' = "none"

Restore(s) ==
  /\ s \in Sensors
  /\ ~healthy[s]
  /\ healthy' = [healthy EXCEPT ![s] = TRUE]
  /\ active' = IF shutdown THEN s ELSE active
  /\ shutdown' = FALSE

Next == FailPrimary \/ FailBackup \/ (\E s \in Sensors : Restore(s))
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ healthy \in [Sensors -> BOOLEAN]
  /\ active \in Sensors \cup {"none"}
  /\ shutdown \in BOOLEAN

ActiveSensorHealthy == active # "none" => healthy[active]
ShutdownWhenNoActive == shutdown <=> active = "none"
=============================================================================
