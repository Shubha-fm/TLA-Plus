---------------- MODULE EmergencyIntersectionPreemption ----------------
EXTENDS Naturals

VARIABLES signal, emergency, mode
vars == <<signal, emergency, mode>>

Init ==
  /\ signal = "NS"
  /\ emergency = FALSE
  /\ mode = "normal"

RequestEmergency ==
  /\ ~emergency
  /\ emergency' = TRUE
  /\ signal' = "allRed"
  /\ mode' = "clearing"

GrantEmergency ==
  /\ emergency
  /\ mode = "clearing"
  /\ signal = "allRed"
  /\ signal' = "EW"
  /\ mode' = "priority"
  /\ UNCHANGED emergency

ReleaseEmergency ==
  /\ emergency
  /\ mode = "priority"
  /\ emergency' = FALSE
  /\ signal' = "allRed"
  /\ mode' = "normal"

NormalSwitch ==
  /\ ~emergency
  /\ mode = "normal"
  /\ signal' = IF signal = "NS" THEN "allRed" ELSE "NS"
  /\ UNCHANGED <<emergency, mode>>

Next == RequestEmergency \/ GrantEmergency \/
        ReleaseEmergency \/ NormalSwitch
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ signal \in {"NS", "EW", "allRed"}
  /\ emergency \in BOOLEAN
  /\ mode \in {"normal", "clearing", "priority"}
ClearingAllRed == mode = "clearing" => signal = "allRed"
PriorityRequiresEmergency ==
  mode = "priority" => emergency /\ signal = "EW"
NoEWWithoutPriority == signal = "EW" => mode = "priority"
=============================================================================
