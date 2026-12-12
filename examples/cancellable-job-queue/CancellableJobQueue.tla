------------------------- MODULE CancellableJobQueue -------------------------
EXTENDS Naturals, FiniteSets

Jobs == {"j1", "j2", "j3"}
VARIABLES queued, running, completed, cancelled
vars == <<queued, running, completed, cancelled>>

Init ==
  /\ queued = Jobs
  /\ running = "none"
  /\ completed = {}
  /\ cancelled = {}

Start(j) ==
  /\ j \in queued
  /\ running = "none"
  /\ queued' = queued \ {j}
  /\ running' = j
  /\ UNCHANGED <<completed, cancelled>>

Complete ==
  /\ running \in Jobs
  /\ completed' = completed \cup {running}
  /\ running' = "none"
  /\ UNCHANGED <<queued, cancelled>>

CancelQueued(j) ==
  /\ j \in queued
  /\ queued' = queued \ {j}
  /\ cancelled' = cancelled \cup {j}
  /\ UNCHANGED <<running, completed>>

CancelRunning ==
  /\ running \in Jobs
  /\ cancelled' = cancelled \cup {running}
  /\ running' = "none"
  /\ UNCHANGED <<queued, completed>>

Next ==
  \/ \E j \in Jobs : Start(j) \/ CancelQueued(j)
  \/ Complete
  \/ CancelRunning

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ queued \subseteq Jobs
  /\ running \in Jobs \cup {"none"}
  /\ completed \subseteq Jobs
  /\ cancelled \subseteq Jobs

DisjointTerminalStates == completed \cap cancelled = {}
NoDuplicateJobs ==
  /\ queued \cap (completed \cup cancelled) = {}
  /\ running = "none" \/
       (running \notin queued \cup completed \cup cancelled)
AllJobsAccounted ==
  Cardinality(queued) + Cardinality(completed) +
  Cardinality(cancelled) +
  (IF running = "none" THEN 0 ELSE 1) = Cardinality(Jobs)
=============================================================================
