----------------------- MODULE ReplicatedWriteQuorum -----------------------
EXTENDS Naturals, FiniteSets

Replicas == {"n1", "n2", "n3"}
VARIABLES prepared, acknowledged, committed, aborted
vars == <<prepared, acknowledged, committed, aborted>>

Init ==
  /\ prepared = FALSE
  /\ acknowledged = {}
  /\ committed = FALSE
  /\ aborted = FALSE

Prepare ==
  /\ ~prepared
  /\ ~aborted
  /\ prepared' = TRUE
  /\ UNCHANGED <<acknowledged, committed, aborted>>

Acknowledge(r) ==
  /\ r \in Replicas \ acknowledged
  /\ prepared
  /\ ~committed
  /\ ~aborted
  /\ acknowledged' = acknowledged \cup {r}
  /\ UNCHANGED <<prepared, committed, aborted>>

Commit ==
  /\ prepared
  /\ Cardinality(acknowledged) >= 2
  /\ ~committed
  /\ ~aborted
  /\ committed' = TRUE
  /\ UNCHANGED <<prepared, acknowledged, aborted>>

Abort ==
  /\ ~committed
  /\ ~aborted
  /\ aborted' = TRUE
  /\ UNCHANGED <<prepared, acknowledged, committed>>

Next == Prepare \/
        (\E r \in Replicas : Acknowledge(r)) \/
        Commit \/ Abort
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ prepared \in BOOLEAN
  /\ acknowledged \subseteq Replicas
  /\ committed \in BOOLEAN
  /\ aborted \in BOOLEAN

CommitNeedsQuorum == committed => Cardinality(acknowledged) >= 2
AcknowledgementsNeedPrepare == acknowledged # {} => prepared
CommitAbortExclusive == ~(committed /\ aborted)
=============================================================================
