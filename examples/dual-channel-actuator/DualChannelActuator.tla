-------------------------- MODULE DualChannelActuator --------------------------
EXTENDS Naturals

Channels == {"A", "B"}
VARIABLES approvals, actuator, emergency
vars == <<approvals, actuator, emergency>>

Init ==
  /\ approvals = {}
  /\ actuator = "off"
  /\ emergency = FALSE

Approve(c) ==
  /\ c \in Channels \ approvals
  /\ ~emergency
  /\ approvals' = approvals \cup {c}
  /\ UNCHANGED <<actuator, emergency>>

Activate ==
  /\ approvals = Channels
  /\ actuator = "off"
  /\ ~emergency
  /\ actuator' = "on"
  /\ UNCHANGED <<approvals, emergency>>

EmergencyStop ==
  /\ ~emergency
  /\ emergency' = TRUE
  /\ actuator' = "off"
  /\ UNCHANGED approvals

Reset ==
  /\ emergency
  /\ emergency' = FALSE
  /\ approvals' = {}
  /\ UNCHANGED actuator

Next ==
  \/ \E c \in Channels : Approve(c)
  \/ Activate
  \/ EmergencyStop
  \/ Reset
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ approvals \subseteq Channels
  /\ actuator \in {"off", "on"}
  /\ emergency \in BOOLEAN
ActivationNeedsBoth == actuator = "on" => approvals = Channels
EmergencyForcesOff == emergency => actuator = "off"
=============================================================================
