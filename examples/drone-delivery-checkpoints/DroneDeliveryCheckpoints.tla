---------------------- MODULE DroneDeliveryCheckpoints ----------------------
EXTENDS Naturals, FiniteSets

Stops == 0..3
VARIABLES position, visited, delivered, battery
vars == <<position, visited, delivered, battery>>

Init ==
  /\ position = 0
  /\ visited = {0}
  /\ delivered = FALSE
  /\ battery = 6

FlyForward ==
  /\ ~delivered
  /\ position < 3
  /\ battery > position + 1
  /\ position' = position + 1
  /\ battery' = battery - 1
  /\ visited' = visited \cup {position + 1}
  /\ UNCHANGED delivered

Deliver ==
  /\ position = 3
  /\ {1, 2} \subseteq visited
  /\ ~delivered
  /\ delivered' = TRUE
  /\ UNCHANGED <<position, visited, battery>>

FlyHome ==
  /\ delivered
  /\ position > 0
  /\ battery > 0
  /\ position' = position - 1
  /\ battery' = battery - 1
  /\ UNCHANGED <<visited, delivered>>

Next == FlyForward \/ Deliver \/ FlyHome
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ position \in Stops
  /\ visited \subseteq Stops
  /\ delivered \in BOOLEAN
  /\ battery \in 0..6

DeliveryAfterCheckpoints ==
  delivered => {1, 2, 3} \subseteq visited
EnoughBatteryToReturn == battery >= position
=============================================================================
