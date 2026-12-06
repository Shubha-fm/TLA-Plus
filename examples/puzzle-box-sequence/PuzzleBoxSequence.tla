-------------------------- MODULE PuzzleBoxSequence --------------------------
EXTENDS Naturals

Buttons == {"sun", "moon", "star"}
Code == <<"moon", "sun", "star">>
VARIABLES progress, strikes, opened
vars == <<progress, strikes, opened>>

Init ==
  /\ progress = 0
  /\ strikes = 0
  /\ opened = FALSE

Press(b) ==
  /\ b \in Buttons
  /\ ~opened
  /\ strikes < 2
  /\ LET correct == b = Code[progress + 1]
     IN /\ progress' = IF correct THEN progress + 1 ELSE 0
        /\ strikes' = IF correct THEN strikes ELSE strikes + 1
        /\ opened' = correct /\ progress + 1 = Len(Code)

Next == \E b \in Buttons : Press(b)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ progress \in 0..Len(Code)
  /\ strikes \in 0..2
  /\ opened \in BOOLEAN

OpenRequiresSequence == opened => progress = Len(Code)
=============================================================================
