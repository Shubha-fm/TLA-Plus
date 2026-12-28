--------------------- MODULE PrivacyBudgetAccountant ---------------------
EXTENDS Naturals, FiniteSets

Queries == {"q1", "q2", "q3"}
Budget == 3
VARIABLES used, charged, rejected
vars == <<used, charged, rejected>>

Init ==
  /\ used = 0
  /\ charged = {}
  /\ rejected = {}

Accept(q) ==
  /\ q \in Queries \ (charged \cup rejected)
  /\ used < Budget
  /\ charged' = charged \cup {q}
  /\ used' = used + 1
  /\ UNCHANGED rejected

Reject(q) ==
  /\ q \in Queries \ (charged \cup rejected)
  /\ (used = Budget)
  /\ rejected' = rejected \cup {q}
  /\ UNCHANGED <<used, charged>>

Next ==
  \/ \E q \in Queries : Accept(q)
  \/ \E q \in Queries : Reject(q)

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ used \in 0..Budget
  /\ charged \subseteq Queries
  /\ rejected \subseteq Queries

NoDoubleAccounting == charged \cap rejected = {}
BudgetConservation == used = Cardinality(charged)
WithinBudget == used <= Budget
=============================================================================
