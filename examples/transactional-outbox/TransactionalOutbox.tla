------------------------- MODULE TransactionalOutbox -------------------------
EXTENDS Naturals, FiniteSets

Orders == {"o1", "o2"}
VARIABLES prepared, committed, published
vars == <<prepared, committed, published>>

Init ==
  /\ prepared = {}
  /\ committed = {}
  /\ published = {}

Prepare(o) ==
  /\ o \in Orders \ prepared
  /\ prepared' = prepared \cup {o}
  /\ UNCHANGED <<committed, published>>

Commit(o) ==
  /\ o \in prepared \ committed
  /\ committed' = committed \cup {o}
  /\ UNCHANGED <<prepared, published>>

Publish(o) ==
  /\ o \in committed \ published
  /\ published' = published \cup {o}
  /\ UNCHANGED <<prepared, committed>>

Next ==
  \/ \E o \in Orders : Prepare(o)
  \/ \E o \in Orders : Commit(o)
  \/ \E o \in Orders : Publish(o)

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ prepared \subseteq Orders
  /\ committed \subseteq Orders
  /\ published \subseteq Orders

NoUncommittedPublish == published \subseteq committed
CommitRequiresPrepare == committed \subseteq prepared
=============================================================================
