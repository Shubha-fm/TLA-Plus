------------------------ MODULE RobotParcelHandoff ------------------------
EXTENDS Naturals

Robots == {"r1", "r2"}
Locations == {"depot", "hub", "destination"}
VARIABLES location, parcelOwner, delivered
vars == <<location, parcelOwner, delivered>>

Init ==
  /\ location = [r \in Robots |->
       IF r = "r1" THEN "depot" ELSE "hub"]
  /\ parcelOwner = "r1"
  /\ delivered = FALSE

MoveR1 ==
  /\ location["r1"] = "depot"
  /\ location' = [location EXCEPT !["r1"] = "hub"]
  /\ UNCHANGED <<parcelOwner, delivered>>

Handoff ==
  /\ location["r1"] = "hub"
  /\ location["r2"] = "hub"
  /\ parcelOwner = "r1"
  /\ parcelOwner' = "r2"
  /\ UNCHANGED <<location, delivered>>

MoveR2 ==
  /\ parcelOwner = "r2"
  /\ location["r2"] = "hub"
  /\ location' = [location EXCEPT !["r2"] = "destination"]
  /\ UNCHANGED <<parcelOwner, delivered>>

Deliver ==
  /\ parcelOwner = "r2"
  /\ location["r2"] = "destination"
  /\ ~delivered
  /\ delivered' = TRUE
  /\ parcelOwner' = "none"
  /\ UNCHANGED location

Next == MoveR1 \/ Handoff \/ MoveR2 \/ Deliver
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ location \in [Robots -> Locations]
  /\ parcelOwner \in Robots \cup {"none"}
  /\ delivered \in BOOLEAN

NoLostParcel == delivered <=> parcelOwner = "none"
DeliveryAtDestination ==
  delivered => location["r2"] = "destination"
=============================================================================
