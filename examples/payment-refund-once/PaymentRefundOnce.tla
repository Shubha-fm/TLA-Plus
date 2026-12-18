--------------------------- MODULE PaymentRefundOnce ---------------------------
EXTENDS Naturals, FiniteSets

Payments == {"p1", "p2"}
VARIABLES charged, refunded, balance
vars == <<charged, refunded, balance>>

Init ==
  /\ charged = {}
  /\ refunded = {}
  /\ balance = 0

Charge(p) ==
  /\ p \in Payments \ charged
  /\ charged' = charged \cup {p}
  /\ balance' = balance + 1
  /\ UNCHANGED refunded

Refund(p) ==
  /\ p \in charged \ refunded
  /\ refunded' = refunded \cup {p}
  /\ balance' = balance - 1
  /\ UNCHANGED charged

Next ==
  \/ \E p \in Payments : Charge(p)
  \/ \E p \in Payments : Refund(p)

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ charged \subseteq Payments
  /\ refunded \subseteq Payments
  /\ balance \in 0..2

OnlyChargedRefunded == refunded \subseteq charged
BalanceMatchesOutstanding ==
  balance = Cardinality(charged \ refunded)
=============================================================================
