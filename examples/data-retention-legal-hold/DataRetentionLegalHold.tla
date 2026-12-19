---------------------- MODULE DataRetentionLegalHold ----------------------
EXTENDS FiniteSets

Records == {"r1", "r2", "r3"}
VARIABLES stored, held, expired, deleted
vars == <<stored, held, expired, deleted>>

Init ==
  /\ stored = Records
  /\ held = {}
  /\ expired = {}
  /\ deleted = {}

PlaceHold(r) ==
  /\ r \in stored \ deleted
  /\ r \notin held
  /\ held' = held \cup {r}
  /\ UNCHANGED <<stored, expired, deleted>>

ReleaseHold(r) ==
  /\ r \in held
  /\ held' = held \ {r}
  /\ UNCHANGED <<stored, expired, deleted>>

Expire(r) ==
  /\ r \in stored \ expired
  /\ expired' = expired \cup {r}
  /\ UNCHANGED <<stored, held, deleted>>

Delete(r) ==
  /\ r \in stored
  /\ r \in expired
  /\ r \notin held
  /\ stored' = stored \ {r}
  /\ deleted' = deleted \cup {r}
  /\ UNCHANGED <<held, expired>>

Next ==
  \/ \E r \in Records : PlaceHold(r)
  \/ \E r \in Records : ReleaseHold(r)
  \/ \E r \in Records : Expire(r)
  \/ \E r \in Records : Delete(r)

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ stored \subseteq Records
  /\ held \subseteq Records
  /\ expired \subseteq Records
  /\ deleted \subseteq Records

NoHeldRecordDeleted == held \cap deleted = {}
StorageAccounting == stored \cap deleted = {} /\
  stored \cup deleted = Records
DeletionRequiresExpiry == deleted \subseteq expired
=============================================================================
