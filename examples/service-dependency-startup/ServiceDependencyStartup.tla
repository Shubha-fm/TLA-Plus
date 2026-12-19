---------------------- MODULE ServiceDependencyStartup ----------------------
EXTENDS FiniteSets

Services == {"database", "api", "frontend"}
VARIABLES running, stopped
vars == <<running, stopped>>

Init ==
  /\ running = {}
  /\ stopped = {}

StartDatabase ==
  /\ "database" \notin running \cup stopped
  /\ running' = running \cup {"database"}
  /\ UNCHANGED stopped

StartAPI ==
  /\ "api" \notin running \cup stopped
  /\ "database" \in running
  /\ running' = running \cup {"api"}
  /\ UNCHANGED stopped

StartFrontend ==
  /\ "frontend" \notin running \cup stopped
  /\ "api" \in running
  /\ running' = running \cup {"frontend"}
  /\ UNCHANGED stopped

StopFrontend ==
  /\ "frontend" \in running
  /\ running' = running \ {"frontend"}
  /\ stopped' = stopped \cup {"frontend"}

StopAPI ==
  /\ "api" \in running
  /\ "frontend" \notin running
  /\ running' = running \ {"api"}
  /\ stopped' = stopped \cup {"api"}

StopDatabase ==
  /\ "database" \in running
  /\ "api" \notin running
  /\ running' = running \ {"database"}
  /\ stopped' = stopped \cup {"database"}

Next == StartDatabase \/ StartAPI \/ StartFrontend \/
        StopFrontend \/ StopAPI \/ StopDatabase
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ running \subseteq Services
  /\ stopped \subseteq Services
DependenciesSatisfied ==
  /\ ("frontend" \in running => "api" \in running)
  /\ ("api" \in running => "database" \in running)
DisjointServiceStates == running \cap stopped = {}
=============================================================================
