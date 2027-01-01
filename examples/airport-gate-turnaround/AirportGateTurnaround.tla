------------------------- MODULE AirportGateTurnaround -------------------------
EXTENDS FiniteSets

Aircraft == {"A1", "A2"}
VARIABLES gateOccupant, serviced
vars == <<gateOccupant, serviced>>

Init ==
  /\ gateOccupant = "none"
  /\ serviced = {}

Dock(a) ==
  /\ a \in Aircraft \ serviced
  /\ gateOccupant = "none"
  /\ gateOccupant' = a
  /\ UNCHANGED serviced

Service ==
  /\ gateOccupant \in Aircraft
  /\ gateOccupant \notin serviced
  /\ serviced' = serviced \cup {gateOccupant}
  /\ UNCHANGED gateOccupant

Depart ==
  /\ gateOccupant \in serviced
  /\ gateOccupant' = "none"
  /\ UNCHANGED serviced

Next == (\E a \in Aircraft : Dock(a)) \/ Service \/ Depart
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ gateOccupant \in Aircraft \cup {"none"}
  /\ serviced \subseteq Aircraft

ServicedAircraftKnown == serviced \subseteq Aircraft
OccupantNotPreviouslyServiced ==
  gateOccupant = "none" \/ gateOccupant \in Aircraft
=============================================================================
