------------------------ MODULE ServiceSecretRollover ------------------------
EXTENDS Naturals, FiniteSets

Services == {"api", "worker", "gateway"}
VARIABLES current, pending, acknowledged
vars == <<current, pending, acknowledged>>

Init ==
  /\ current = 1
  /\ pending = 0
  /\ acknowledged = {}

Stage ==
  /\ pending = 0
  /\ current = 1
  /\ pending' = 2
  /\ acknowledged' = {}
  /\ UNCHANGED current

Acknowledge(s) ==
  /\ s \in Services \ acknowledged
  /\ pending = 2
  /\ acknowledged' = acknowledged \cup {s}
  /\ UNCHANGED <<current, pending>>

Activate ==
  /\ pending = 2
  /\ acknowledged = Services
  /\ current' = pending
  /\ pending' = 0
  /\ acknowledged' = {}

Cancel ==
  /\ pending = 2
  /\ pending' = 0
  /\ acknowledged' = {}
  /\ UNCHANGED current

Next == Stage \/ (\E s \in Services : Acknowledge(s)) \/
        Activate \/ Cancel
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ current \in {1, 2}
  /\ pending \in {0, 2}
  /\ acknowledged \subseteq Services

NoOrphanAcks == pending = 0 => acknowledged = {}
PendingIsNewVersion == pending # 0 => (current = 1 /\ pending = 2)
=============================================================================
