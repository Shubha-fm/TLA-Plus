------------------------- MODULE AircraftFuelReserve -------------------------
EXTENDS Naturals

Capacity == 5
Reserve == 2
VARIABLES fuel, phase, arrived
vars == <<fuel, phase, arrived>>

Init ==
  /\ fuel = Capacity
  /\ phase = "ground"
  /\ arrived = FALSE

Depart ==
  /\ phase = "ground"
  /\ fuel >= Reserve + 2
  /\ phase' = "flight"
  /\ UNCHANGED <<fuel, arrived>>

Fly ==
  /\ phase = "flight"
  /\ fuel > Reserve
  /\ fuel' = fuel - 1
  /\ UNCHANGED <<phase, arrived>>

Land ==
  /\ phase = "flight"
  /\ fuel >= Reserve
  /\ phase' = "landed"
  /\ arrived' = TRUE
  /\ UNCHANGED fuel

Next == Depart \/ Fly \/ Land
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ fuel \in 0..Capacity
  /\ phase \in {"ground", "flight", "landed"}
  /\ arrived \in BOOLEAN

FuelReserve == fuel >= Reserve
ArrivalRequiresLanding == arrived => phase = "landed"
FlightRequiresReserve == phase = "flight" => fuel >= Reserve
=============================================================================
