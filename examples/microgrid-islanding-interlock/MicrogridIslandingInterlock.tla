-------------------- MODULE MicrogridIslandingInterlock --------------------
EXTENDS Naturals

VARIABLES gridHealthy, breaker, localSupply, mode
vars == <<gridHealthy, breaker, localSupply, mode>>

Init ==
  /\ gridHealthy = TRUE
  /\ breaker = "closed"
  /\ localSupply = FALSE
  /\ mode = "grid"

GridFailure ==
  /\ gridHealthy
  /\ gridHealthy' = FALSE
  /\ breaker' = "open"
  /\ mode' = "island"
  /\ localSupply' = FALSE

StartLocalSupply ==
  /\ ~gridHealthy
  /\ breaker = "open"
  /\ mode = "island"
  /\ ~localSupply
  /\ localSupply' = TRUE
  /\ UNCHANGED <<gridHealthy, breaker, mode>>

StopLocalSupply ==
  /\ localSupply
  /\ localSupply' = FALSE
  /\ UNCHANGED <<gridHealthy, breaker, mode>>

GridRestored ==
  /\ ~gridHealthy
  /\ ~localSupply
  /\ breaker = "open"
  /\ gridHealthy' = TRUE
  /\ UNCHANGED <<breaker, localSupply, mode>>

Reconnect ==
  /\ gridHealthy
  /\ mode = "island"
  /\ breaker = "open"
  /\ ~localSupply
  /\ breaker' = "closed"
  /\ mode' = "grid"
  /\ UNCHANGED <<gridHealthy, localSupply>>

Next == GridFailure \/ StartLocalSupply \/ StopLocalSupply \/
        GridRestored \/ Reconnect
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ gridHealthy \in BOOLEAN
  /\ breaker \in {"open", "closed"}
  /\ localSupply \in BOOLEAN
  /\ mode \in {"grid", "island"}

NoBackfeed == localSupply => breaker = "open" /\ mode = "island"
GridModeNeedsHealthyGrid ==
  mode = "grid" => gridHealthy /\ breaker = "closed"
FailedGridIsolated == ~gridHealthy => breaker = "open"
=============================================================================
