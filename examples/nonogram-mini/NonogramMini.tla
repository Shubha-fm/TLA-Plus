---------------------------- MODULE NonogramMini ----------------------------
EXTENDS Naturals, FiniteSets

Rows == 1..2
Cols == 1..2
VARIABLE board
vars == <<board>>

Init == board = [r \in Rows |-> [c \in Cols |-> "blank"]]

Fill(r,c) ==
  /\ r \in Rows
  /\ c \in Cols
  /\ board[r][c] = "blank"
  /\ Cardinality({x \in Cols : board[r][x] = "filled"}) = 0
  /\ Cardinality({x \in Rows : board[x][c] = "filled"}) = 0
  /\ board' = [board EXCEPT ![r][c] = "filled"]

MarkEmpty(r,c) ==
  /\ r \in Rows
  /\ c \in Cols
  /\ board[r][c] = "blank"
  /\ board' = [board EXCEPT ![r][c] = "empty"]

Next == \E r \in Rows : \E c \in Cols :
          Fill(r,c) \/ MarkEmpty(r,c)
Spec == Init /\ [][Next]_vars

TypeOK == board \in [Rows -> [Cols -> {"blank","filled","empty"}]]
Solved ==
  /\ board[1][1] = "filled"
  /\ board[1][2] = "empty"
  /\ board[2][1] = "empty"
  /\ board[2][2] = "filled"
ClueBound ==
  /\ \A r \in Rows : Cardinality({x \in Cols : board[r][x] = "filled"}) <= 1
  /\ \A col \in Cols : Cardinality({x \in Rows : board[x][col] = "filled"}) <= 1
=============================================================================
