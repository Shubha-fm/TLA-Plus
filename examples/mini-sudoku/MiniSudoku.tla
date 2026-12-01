----------------------------- MODULE MiniSudoku -----------------------------
EXTENDS Naturals

Cells == 1..2
Digits == {1, 2}
VARIABLE board
vars == <<board>>

Init == board = [r \in Cells |-> [c \in Cells |->
          IF r = 1 /\ c = 1 THEN 1 ELSE 0]]

RowValid(b) ==
  \A r \in Cells : b[r][1] = 0 \/ b[r][2] = 0 \/
                     b[r][1] # b[r][2]
ColumnValid(b) ==
  \A c \in Cells : b[1][c] = 0 \/ b[2][c] = 0 \/
                     b[1][c] # b[2][c]

Place(r, c, d) ==
  /\ r \in Cells
  /\ c \in Cells
  /\ d \in Digits
  /\ board[r][c] = 0
  /\ LET candidate == [board EXCEPT ![r][c] = d]
     IN /\ RowValid(candidate)
        /\ ColumnValid(candidate)
        /\ board' = candidate

Next == \E r \in Cells : \E c \in Cells :
          \E d \in Digits : Place(r, c, d)
Spec == Init /\ [][Next]_vars

TypeOK == board \in [Cells -> [Cells -> Digits \cup {0}]]
RowsUnique == RowValid(board)
ColumnsUnique == ColumnValid(board)
Complete == \A r \in Cells : \A c \in Cells : board[r][c] # 0
=============================================================================
