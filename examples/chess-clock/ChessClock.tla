------------------------------ MODULE ChessClock ------------------------------
EXTENDS Naturals

Players == {"white", "black"}
MaxTime == 3
VARIABLES remaining, turn, result
vars == <<remaining, turn, result>>

Other(p) == IF p = "white" THEN "black" ELSE "white"

Init ==
  /\ remaining = [p \in Players |-> MaxTime]
  /\ turn = "white"
  /\ result = "ongoing"

Tick ==
  /\ result = "ongoing"
  /\ remaining[turn] > 0
  /\ remaining' = [remaining EXCEPT ![turn] = @ - 1]
  /\ result' = IF remaining'[turn] = 0 THEN Other(turn)
                ELSE "ongoing"
  /\ UNCHANGED turn

PressClock ==
  /\ result = "ongoing"
  /\ turn' = Other(turn)
  /\ UNCHANGED <<remaining, result>>

Next == Tick \/ PressClock
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ remaining \in [Players -> 0..MaxTime]
  /\ turn \in Players
  /\ result \in Players \cup {"ongoing"}

WinnerByTimeout ==
  result # "ongoing" => remaining[Other(result)] = 0
=============================================================================
