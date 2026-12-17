------------------------- MODULE FederatedRoundQuorum -------------------------
EXTENDS Naturals, FiniteSets

Clients == {"c1", "c2", "c3"}
VARIABLES round, updates, aggregated
vars == <<round, updates, aggregated>>

Init ==
  /\ round = 1
  /\ updates = {}
  /\ aggregated = FALSE

Submit(c) ==
  /\ c \in Clients \ updates
  /\ ~aggregated
  /\ updates' = updates \cup {c}
  /\ UNCHANGED <<round, aggregated>>

Aggregate ==
  /\ ~aggregated
  /\ Cardinality(updates) >= 2
  /\ aggregated' = TRUE
  /\ UNCHANGED <<round, updates>>

AdvanceRound ==
  /\ aggregated
  /\ round < 2
  /\ round' = round + 1
  /\ updates' = {}
  /\ aggregated' = FALSE

Next == (\E c \in Clients : Submit(c)) \/ Aggregate \/ AdvanceRound
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ round \in 1..2
  /\ updates \subseteq Clients
  /\ aggregated \in BOOLEAN

AggregateNeedsQuorum ==
  aggregated => Cardinality(updates) >= 2
=============================================================================
