------------------------ MODULE AsteroidMiningMission ------------------------
EXTENDS Naturals

MaxCargo == 3
VARIABLES site, cargo, delivered, fuel
vars == <<site, cargo, delivered, fuel>>

Init ==
  /\ site = "base"
  /\ cargo = 0
  /\ delivered = 0
  /\ fuel = 4

TravelOut ==
  /\ site = "base"
  /\ fuel >= 2
  /\ site' = "asteroid"
  /\ fuel' = fuel - 1
  /\ UNCHANGED <<cargo, delivered>>

Mine ==
  /\ site = "asteroid"
  /\ cargo < MaxCargo
  /\ cargo' = cargo + 1
  /\ UNCHANGED <<site, delivered, fuel>>

TravelBack ==
  /\ site = "asteroid"
  /\ fuel >= 1
  /\ site' = "base"
  /\ fuel' = fuel - 1
  /\ UNCHANGED <<cargo, delivered>>

Unload ==
  /\ site = "base"
  /\ cargo > 0
  /\ delivered' = delivered + cargo
  /\ cargo' = 0
  /\ UNCHANGED <<site, fuel>>

Next == TravelOut \/ Mine \/ TravelBack \/ Unload
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ site \in {"base", "asteroid"}
  /\ cargo \in 0..MaxCargo
  /\ delivered \in 0..6
  /\ fuel \in 0..4

FuelForReturn == site = "asteroid" => fuel >= 1
CargoBound == cargo <= MaxCargo
=============================================================================
