----------------------- MODULE SurvivalCampGame -----------------------
EXTENDS Naturals

MaxFood == 4
MaxEnergy == 3
VARIABLES food, energy, shelter
vars == <<food, energy, shelter>>

Init ==
  /\ food = 2
  /\ energy = MaxEnergy
  /\ shelter = FALSE

Forage ==
  /\ energy > 0
  /\ food < MaxFood
  /\ food' = food + 1
  /\ energy' = energy - 1
  /\ UNCHANGED shelter

Eat ==
  /\ food > 0
  /\ energy < MaxEnergy
  /\ food' = food - 1
  /\ energy' = energy + 1
  /\ UNCHANGED shelter

BuildShelter ==
  /\ ~shelter
  /\ food >= 1
  /\ energy >= 1
  /\ food' = food - 1
  /\ energy' = energy - 1
  /\ shelter' = TRUE

Next == Forage \/ Eat \/ BuildShelter
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ food \in 0..MaxFood
  /\ energy \in 0..MaxEnergy
  /\ shelter \in BOOLEAN
ResourcesNonnegative == food >= 0 /\ energy >= 0
=============================================================================
