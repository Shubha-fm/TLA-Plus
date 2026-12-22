------------------------- MODULE MedicalSampleCustody -------------------------
EXTENDS Naturals

Locations == {"clinic", "courier", "lab"}
VARIABLES location, sealed, logged, tested
vars == <<location, sealed, logged, tested>>

Init ==
  /\ location = "clinic"
  /\ sealed = FALSE
  /\ logged = FALSE
  /\ tested = FALSE

Seal ==
  /\ location = "clinic"
  /\ ~sealed
  /\ sealed' = TRUE
  /\ UNCHANGED <<location, logged, tested>>

Dispatch ==
  /\ location = "clinic"
  /\ sealed
  /\ location' = "courier"
  /\ UNCHANGED <<sealed, logged, tested>>

Receive ==
  /\ location = "courier"
  /\ sealed
  /\ location' = "lab"
  /\ logged' = TRUE
  /\ UNCHANGED <<sealed, tested>>

Test ==
  /\ location = "lab"
  /\ sealed
  /\ logged
  /\ ~tested
  /\ tested' = TRUE
  /\ UNCHANGED <<location, sealed, logged>>

Next == Seal \/ Dispatch \/ Receive \/ Test
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ location \in Locations
  /\ sealed \in BOOLEAN
  /\ logged \in BOOLEAN
  /\ tested \in BOOLEAN

SealedInTransit == location = "courier" => sealed
LabReceptionLogged == location = "lab" => logged /\ sealed
TestingRequiresCustody == tested => location = "lab" /\ logged
=============================================================================
