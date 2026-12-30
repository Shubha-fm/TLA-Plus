---------------------- MODULE DatacenterPowerFailover ----------------------
EXTENDS Naturals

Supplies == {"primary", "backup"}
VARIABLES healthy, active
vars == <<healthy, active>>

Init ==
  /\ healthy = Supplies
  /\ active = "primary"

Fail(s) ==
  /\ s \in healthy
  /\ healthy' = healthy \ {s}
  /\ active' =
       IF active = s
       THEN IF (Supplies \ {s}) \cap healthy # {}
            THEN CHOOSE t \in (Supplies \ {s}) \cap healthy : TRUE
            ELSE "none"
       ELSE active

Restore(s) ==
  /\ s \in Supplies \ healthy
  /\ healthy' = healthy \cup {s}
  /\ UNCHANGED active

Select(s) ==
  /\ s \in healthy
  /\ active # s
  /\ active' = s
  /\ UNCHANGED healthy

Next ==
  \/ \E s \in Supplies : Fail(s)
  \/ \E s \in Supplies : Restore(s)
  \/ \E s \in Supplies : Select(s)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ healthy \subseteq Supplies
  /\ active \in Supplies \cup {"none"}

ActiveSupplyHealthy ==
  active = "none" \/ active \in healthy
NoPowerIfAllFailed ==
  healthy = {} => active = "none"
=============================================================================
