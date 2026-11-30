--------------------------- MODULE MiniBlackjack ---------------------------
EXTENDS Naturals

Cards == 1..5
VARIABLES total, drawn, status
vars == <<total, drawn, status>>

Init ==
  /\ total = 0
  /\ drawn = 0
  /\ status = "playing"

Hit(v) ==
  /\ status = "playing"
  /\ v \in Cards
  /\ drawn < 3
  /\ total' = total + v
  /\ drawn' = drawn + 1
  /\ status' = IF total' > 10 THEN "bust"
               ELSE IF drawn' = 3 THEN "stand" ELSE "playing"

Stand ==
  /\ status = "playing"
  /\ status' = "stand"
  /\ UNCHANGED <<total, drawn>>

Next == (\E v \in Cards : Hit(v)) \/ Stand
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ total \in 0..15
  /\ drawn \in 0..3
  /\ status \in {"playing", "stand", "bust"}
BustExceedsLimit == status = "bust" => total > 10
PlayingBelowLimit == status = "playing" => total <= 10
=============================================================================
