---------------------- MODULE CooperativeBridgeBuild ----------------------
EXTENDS FiniteSets

Players == {"P1", "P2"}
VARIABLES planks, bridgeReady, crossed
vars == <<planks, bridgeReady, crossed>>

Init ==
  /\ planks = {}
  /\ bridgeReady = FALSE
  /\ crossed = {}

PlacePlank(p) ==
  /\ p \in Players \ planks
  /\ ~bridgeReady
  /\ planks' = planks \cup {p}
  /\ UNCHANGED <<bridgeReady, crossed>>

CompleteBridge ==
  /\ planks = Players
  /\ ~bridgeReady
  /\ bridgeReady' = TRUE
  /\ UNCHANGED <<planks, crossed>>

Cross(p) ==
  /\ p \in Players \ crossed
  /\ bridgeReady
  /\ crossed' = crossed \cup {p}
  /\ UNCHANGED <<planks, bridgeReady>>

Next ==
  \/ \E p \in Players : PlacePlank(p)
  \/ CompleteBridge
  \/ \E p \in Players : Cross(p)

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ planks \subseteq Players
  /\ bridgeReady \in BOOLEAN
  /\ crossed \subseteq Players

CrossingNeedsBridge == crossed # {} => bridgeReady
BridgeNeedsBothPlanks == bridgeReady => planks = Players
=============================================================================
