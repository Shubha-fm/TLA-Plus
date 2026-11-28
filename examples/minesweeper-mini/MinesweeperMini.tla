-------------------------- MODULE MinesweeperMini --------------------------
EXTENDS Naturals

Cells == 1..4
Mines == {2}
VARIABLES revealed, status
vars == <<revealed, status>>

Init ==
  /\ revealed = {}
  /\ status = "playing"

Reveal(c) ==
  /\ status = "playing"
  /\ c \in Cells \ revealed
  /\ revealed' = revealed \cup {c}
  /\ status' = IF c \in Mines THEN "lost"
               ELSE IF (revealed \cup {c}) = (Cells \ Mines)
               THEN "won" ELSE "playing"

Next == \E c \in Cells : Reveal(c)
Spec == Init /\ [][Next]_vars

TypeOK == /\ revealed \subseteq Cells
          /\ status \in {"playing", "won", "lost"}
WinRevealsSafeCells == status = "won" => revealed = Cells \ Mines
LossRevealsMine == status = "lost" => revealed \cap Mines # {}
=============================================================================
