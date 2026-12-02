---------------------- MODULE EscapeRoomCombination ----------------------
EXTENDS Naturals

Dials == 1..3
Digits == 0..2
Code == <<2, 0, 1>>
VARIABLES settings, door, escaped
vars == <<settings, door, escaped>>

Init ==
  /\ settings = [d \in Dials |-> 0]
  /\ door = "locked"
  /\ escaped = FALSE

Rotate(d) ==
  /\ d \in Dials
  /\ door = "locked"
  /\ settings' = [settings EXCEPT ![d] = (@ + 1) % 3]
  /\ UNCHANGED <<door, escaped>>

Unlock ==
  /\ door = "locked"
  /\ \A d \in Dials : settings[d] = Code[d]
  /\ door' = "open"
  /\ UNCHANGED <<settings, escaped>>

Leave ==
  /\ door = "open"
  /\ ~escaped
  /\ escaped' = TRUE
  /\ UNCHANGED <<settings, door>>

Next == (\E d \in Dials : Rotate(d)) \/ Unlock \/ Leave
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ settings \in [Dials -> Digits]
  /\ door \in {"locked", "open"}
  /\ escaped \in BOOLEAN

OpenedOnlyWithCode ==
  door = "open" => \A d \in Dials : settings[d] = Code[d]
EscapeRequiresOpen == escaped => door = "open"
=============================================================================
