-------------------------- MODULE TrapDisarmPuzzle --------------------------
EXTENDS Naturals

VARIABLES clueFound, toolHeld, trapArmed, escaped
vars == <<clueFound, toolHeld, trapArmed, escaped>>

Init ==
  /\ clueFound = FALSE
  /\ toolHeld = FALSE
  /\ trapArmed = TRUE
  /\ escaped = FALSE

ReadClue ==
  /\ ~clueFound
  /\ clueFound' = TRUE
  /\ UNCHANGED <<toolHeld, trapArmed, escaped>>

TakeTool ==
  /\ ~toolHeld
  /\ toolHeld' = TRUE
  /\ UNCHANGED <<clueFound, trapArmed, escaped>>

Disarm ==
  /\ trapArmed
  /\ clueFound
  /\ toolHeld
  /\ trapArmed' = FALSE
  /\ UNCHANGED <<clueFound, toolHeld, escaped>>

Exit ==
  /\ ~trapArmed
  /\ ~escaped
  /\ escaped' = TRUE
  /\ UNCHANGED <<clueFound, toolHeld, trapArmed>>

Next == ReadClue \/ TakeTool \/ Disarm \/ Exit
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ clueFound \in BOOLEAN
  /\ toolHeld \in BOOLEAN
  /\ trapArmed \in BOOLEAN
  /\ escaped \in BOOLEAN
DisarmNeedsPreparation == ~trapArmed => (clueFound /\ toolHeld)
SafeExit == escaped => ~trapArmed
=============================================================================
