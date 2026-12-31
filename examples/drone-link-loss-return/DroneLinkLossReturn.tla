----------------------- MODULE DroneLinkLossReturn -----------------------
EXTENDS Naturals

VARIABLES link, position, mode, landed
vars == <<link, position, mode, landed>>

Init ==
  /\ link = "connected"
  /\ position = "home"
  /\ mode = "idle"
  /\ landed = TRUE

Takeoff ==
  /\ link = "connected"
  /\ mode = "idle"
  /\ landed
  /\ mode' = "mission"
  /\ position' = "field"
  /\ landed' = FALSE
  /\ UNCHANGED link

LoseLink ==
  /\ link = "connected"
  /\ ~landed
  /\ link' = "lost"
  /\ mode' = "return"
  /\ UNCHANGED <<position, landed>>

ReturnHome ==
  /\ mode = "return"
  /\ position = "field"
  /\ position' = "home"
  /\ UNCHANGED <<link, mode, landed>>

Land ==
  /\ position = "home"
  /\ ~landed
  /\ mode = "return"
  /\ mode' = "idle"
  /\ landed' = TRUE
  /\ UNCHANGED <<link, position>>

RestoreLink ==
  /\ link = "lost"
  /\ link' = "connected"
  /\ UNCHANGED <<position, mode, landed>>

Next == Takeoff \/ LoseLink \/ ReturnHome \/ Land \/ RestoreLink
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ link \in {"connected", "lost"}
  /\ position \in {"home", "field"}
  /\ mode \in {"idle", "mission", "return"}
  /\ landed \in BOOLEAN

LostLinkForcesReturn ==
  link = "lost" /\ ~landed => mode = "return"
LandedOnlyAtHome == landed => position = "home" /\ mode = "idle"
MissionNeedsLink == mode = "mission" => link = "connected"
=============================================================================
