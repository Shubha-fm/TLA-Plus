---------------------- MODULE CooperativeDoorPuzzle ----------------------
EXTENDS FiniteSets

Players == {"P1", "P2"}
VARIABLES switches, door, escaped
vars == <<switches, door, escaped>>

Init ==
  /\ switches = {}
  /\ door = "locked"
  /\ escaped = FALSE

Press(p) ==
  /\ p \in Players
  /\ door = "locked"
  /\ switches' = switches \cup {p}
  /\ UNCHANGED <<door, escaped>>

Release(p) ==
  /\ p \in switches
  /\ door = "locked"
  /\ switches' = switches \ {p}
  /\ UNCHANGED <<door, escaped>>

Unlock ==
  /\ door = "locked"
  /\ switches = Players
  /\ door' = "open"
  /\ UNCHANGED <<switches, escaped>>

Escape ==
  /\ door = "open"
  /\ ~escaped
  /\ escaped' = TRUE
  /\ UNCHANGED <<switches, door>>

Next ==
  \/ \E p \in Players : Press(p) \/ Release(p)
  \/ Unlock
  \/ Escape

Spec == Init /\ [][Next]_vars
TypeOK ==
  /\ switches \subseteq Players
  /\ door \in {"locked", "open"}
  /\ escaped \in BOOLEAN

EscapeRequiresOpen == escaped => door = "open"
OpenedWithBothPressed == door = "open" => switches = Players
=============================================================================
