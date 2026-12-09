------------------------- MODULE EscapeLabPowerGrid -------------------------
EXTENDS FiniteSets

Circuits == {"lights", "ventilation", "door"}
VARIABLES powered, doorUnlocked, escaped
vars == <<powered, doorUnlocked, escaped>>

Init ==
  /\ powered = {}
  /\ doorUnlocked = FALSE
  /\ escaped = FALSE

Activate(c) ==
  /\ c \in Circuits \ powered
  /\ ~doorUnlocked
  /\ powered' = powered \cup {c}
  /\ UNCHANGED <<doorUnlocked, escaped>>

Deactivate(c) ==
  /\ c \in powered
  /\ ~doorUnlocked
  /\ powered' = powered \ {c}
  /\ UNCHANGED <<doorUnlocked, escaped>>

Unlock ==
  /\ powered = Circuits
  /\ ~doorUnlocked
  /\ doorUnlocked' = TRUE
  /\ UNCHANGED <<powered, escaped>>

Escape ==
  /\ doorUnlocked
  /\ ~escaped
  /\ escaped' = TRUE
  /\ UNCHANGED <<powered, doorUnlocked>>

Next ==
  \/ \E c \in Circuits : Activate(c) \/ Deactivate(c)
  \/ Unlock
  \/ Escape

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ powered \subseteq Circuits
  /\ doorUnlocked \in BOOLEAN
  /\ escaped \in BOOLEAN

UnlockRequiresAllCircuits == doorUnlocked => powered = Circuits
EscapeRequiresUnlock == escaped => doorUnlocked
=============================================================================
