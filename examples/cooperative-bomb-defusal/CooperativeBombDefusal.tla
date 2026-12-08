---------------------- MODULE CooperativeBombDefusal ----------------------
EXTENDS FiniteSets

Players == {"engineer", "analyst"}
VARIABLES approvals, timer, state
vars == <<approvals, timer, state>>

Init ==
  /\ approvals = {}
  /\ timer = 3
  /\ state = "active"

Approve(p) ==
  /\ p \in Players \ approvals
  /\ state = "active"
  /\ approvals' = approvals \cup {p}
  /\ UNCHANGED <<timer, state>>

Tick ==
  /\ state = "active"
  /\ timer > 0
  /\ timer' = timer - 1
  /\ state' = IF timer' = 0 THEN "expired" ELSE "active"
  /\ UNCHANGED approvals

Disarm ==
  /\ state = "active"
  /\ timer > 0
  /\ approvals = Players
  /\ state' = "disarmed"
  /\ UNCHANGED <<approvals, timer>>

Next == (\E p \in Players : Approve(p)) \/ Tick \/ Disarm
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ approvals \subseteq Players
  /\ timer \in 0..3
  /\ state \in {"active", "disarmed", "expired"}

DisarmNeedsBoth == state = "disarmed" => approvals = Players
ExpiryAtZero == state = "expired" => timer = 0
DisarmedBeforeExpiry == state = "disarmed" => timer > 0
=============================================================================
