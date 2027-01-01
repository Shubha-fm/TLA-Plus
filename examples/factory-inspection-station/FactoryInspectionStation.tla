---------------- MODULE FactoryInspectionStation ----------------
EXTENDS FiniteSets

Users == {"robotA", "robotB", "robotC"}
Resources == {"station1", "station2"}
VARIABLES assigned, completed
vars == <<assigned, completed>>

Init ==
  /\ assigned = [u \in Users |-> "none"]
  /\ completed = {}

Reserve(u,r) ==
  /\ u \in Users \ completed
  /\ r \in Resources
  /\ assigned[u] = "none"
  /\ \A v \in Users : assigned[v] # r
  /\ assigned' = [assigned EXCEPT ![u] = r]
  /\ UNCHANGED completed

Release(u) ==
  /\ u \in Users
  /\ assigned[u] \in Resources
  /\ assigned' = [assigned EXCEPT ![u] = "none"]
  /\ completed' = completed \cup {u}

Next ==
  \/ \E u \in Users : \E r \in Resources : Reserve(u,r)
  \/ \E u \in Users : Release(u)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ assigned \in [Users -> Resources \cup {"none"}]
  /\ completed \subseteq Users

ExclusiveReservations ==
  \A u \in Users : \A v \in Users :
    (u # v /\ assigned[u] \in Resources) => assigned[u] # assigned[v]
CompletedHaveNoReservation ==
  \A u \in completed : assigned[u] = "none"
=============================================================================
