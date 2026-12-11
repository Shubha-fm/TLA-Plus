-------------------------- MODULE ColdChainDelivery --------------------------
EXTENDS Naturals

VARIABLES location, temperatureSafe, compromised, delivered
vars == <<location, temperatureSafe, compromised, delivered>>

Init ==
  /\ location = "warehouse"
  /\ temperatureSafe = TRUE
  /\ compromised = FALSE
  /\ delivered = FALSE

Spoil ==
  /\ ~delivered
  /\ ~compromised
  /\ temperatureSafe' = FALSE
  /\ compromised' = TRUE
  /\ UNCHANGED <<location, delivered>>

Ship ==
  /\ location = "warehouse"
  /\ ~delivered
  /\ location' = "inTransit"
  /\ UNCHANGED <<temperatureSafe, compromised, delivered>>

Arrive ==
  /\ location = "inTransit"
  /\ location' = "destination"
  /\ UNCHANGED <<temperatureSafe, compromised, delivered>>

Accept ==
  /\ location = "destination"
  /\ temperatureSafe
  /\ ~compromised
  /\ ~delivered
  /\ delivered' = TRUE
  /\ UNCHANGED <<location, temperatureSafe, compromised>>

Next == Spoil \/ Ship \/ Arrive \/ Accept
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ location \in {"warehouse", "inTransit", "destination"}
  /\ temperatureSafe \in BOOLEAN
  /\ compromised \in BOOLEAN
  /\ delivered \in BOOLEAN

NeverAcceptCompromised == delivered => ~compromised /\ temperatureSafe
DeliveredAtDestination == delivered => location = "destination"
=============================================================================
