--------------------- MODULE CooperativePressurePlates ---------------------
EXTENDS FiniteSets

Players == {"A", "B"}
VARIABLES standing, opened, escaped
vars == <<standing, opened, escaped>>

Init ==
  /\ standing = {}
  /\ opened = FALSE
  /\ escaped = FALSE

StepOn(p) ==
  /\ p \in Players \ standing
  /\ ~opened
  /\ standing' = standing \cup {p}
  /\ UNCHANGED <<opened, escaped>>

StepOff(p) ==
  /\ p \in standing
  /\ ~opened
  /\ standing' = standing \ {p}
  /\ UNCHANGED <<opened, escaped>>

Open ==
  /\ standing = Players
  /\ ~opened
  /\ opened' = TRUE
  /\ UNCHANGED <<standing, escaped>>

Escape ==
  /\ opened
  /\ ~escaped
  /\ escaped' = TRUE
  /\ UNCHANGED <<standing, opened>>

Next ==
  \/ \E p \in Players : StepOn(p) \/ StepOff(p)
  \/ Open
  \/ Escape
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ standing \subseteq Players
  /\ opened \in BOOLEAN
  /\ escaped \in BOOLEAN

BothPlatesNeeded == opened => standing = Players
EscapeNeedsOpen == escaped => opened
=============================================================================
