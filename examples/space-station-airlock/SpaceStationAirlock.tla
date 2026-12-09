------------------------- MODULE SpaceStationAirlock -------------------------
EXTENDS Naturals

VARIABLES innerDoor, outerDoor, chamber, astronautOutside
vars == <<innerDoor, outerDoor, chamber, astronautOutside>>

Init ==
  /\ innerDoor = "closed"
  /\ outerDoor = "closed"
  /\ chamber = "pressurized"
  /\ astronautOutside = FALSE

OpenInner ==
  /\ innerDoor = "closed"
  /\ outerDoor = "closed"
  /\ chamber = "pressurized"
  /\ innerDoor' = "open"
  /\ UNCHANGED <<outerDoor, chamber, astronautOutside>>

CloseInner ==
  /\ innerDoor = "open"
  /\ innerDoor' = "closed"
  /\ UNCHANGED <<outerDoor, chamber, astronautOutside>>

Depressurize ==
  /\ innerDoor = "closed"
  /\ outerDoor = "closed"
  /\ chamber = "pressurized"
  /\ chamber' = "vacuum"
  /\ UNCHANGED <<innerDoor, outerDoor, astronautOutside>>

OpenOuter ==
  /\ outerDoor = "closed"
  /\ innerDoor = "closed"
  /\ chamber = "vacuum"
  /\ outerDoor' = "open"
  /\ UNCHANGED <<innerDoor, chamber, astronautOutside>>

ExitStation ==
  /\ outerDoor = "open"
  /\ ~astronautOutside
  /\ astronautOutside' = TRUE
  /\ UNCHANGED <<innerDoor, outerDoor, chamber>>

CloseOuter ==
  /\ outerDoor = "open"
  /\ outerDoor' = "closed"
  /\ UNCHANGED <<innerDoor, chamber, astronautOutside>>

Pressurize ==
  /\ innerDoor = "closed"
  /\ outerDoor = "closed"
  /\ chamber = "vacuum"
  /\ chamber' = "pressurized"
  /\ UNCHANGED <<innerDoor, outerDoor, astronautOutside>>

Next == OpenInner \/ CloseInner \/ Depressurize \/
        OpenOuter \/ ExitStation \/ CloseOuter \/ Pressurize
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ innerDoor \in {"open", "closed"}
  /\ outerDoor \in {"open", "closed"}
  /\ chamber \in {"vacuum", "pressurized"}
  /\ astronautOutside \in BOOLEAN

NoBothDoorsOpen == ~(innerDoor = "open" /\ outerDoor = "open")
InnerRequiresPressure == innerDoor = "open" => chamber = "pressurized"
OuterRequiresVacuum == outerDoor = "open" => chamber = "vacuum"
=============================================================================
