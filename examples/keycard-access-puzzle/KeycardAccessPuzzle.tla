----------------------- MODULE KeycardAccessPuzzle -----------------------
EXTENDS FiniteSets

Cards == {"red","blue"}
VARIABLES collected, redDoor, blueDoor, escaped
vars == <<collected, redDoor, blueDoor, escaped>>

Init ==
  /\ collected = {}
  /\ redDoor = FALSE
  /\ blueDoor = FALSE
  /\ escaped = FALSE

Collect(c) ==
  /\ c \in Cards \ collected
  /\ collected' = collected \cup {c}
  /\ UNCHANGED <<redDoor, blueDoor, escaped>>

OpenRed ==
  /\ "red" \in collected
  /\ ~redDoor
  /\ redDoor' = TRUE
  /\ UNCHANGED <<collected, blueDoor, escaped>>

OpenBlue ==
  /\ "blue" \in collected
  /\ redDoor
  /\ ~blueDoor
  /\ blueDoor' = TRUE
  /\ UNCHANGED <<collected, redDoor, escaped>>

Escape ==
  /\ redDoor
  /\ blueDoor
  /\ ~escaped
  /\ escaped' = TRUE
  /\ UNCHANGED <<collected, redDoor, blueDoor>>

Next ==
  \/ \E c \in Cards : Collect(c)
  \/ OpenRed
  \/ OpenBlue
  \/ Escape

Spec == Init /\ [][Next]_vars
TypeOK ==
  /\ collected \subseteq Cards
  /\ redDoor \in BOOLEAN
  /\ blueDoor \in BOOLEAN
  /\ escaped \in BOOLEAN
RedDoorRequiresCard == redDoor => "red" \in collected
BlueDoorRequiresCard == blueDoor => ("blue" \in collected /\ redDoor)
EscapeRequiresDoors == escaped => (redDoor /\ blueDoor)
=============================================================================
