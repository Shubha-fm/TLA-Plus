---------------------- MODULE MultiplayerGameLobby ----------------------
EXTENDS FiniteSets

Players == {"P1", "P2", "P3"}
VARIABLES joined, ready, phase
vars == <<joined, ready, phase>>

Init ==
  /\ joined = {}
  /\ ready = {}
  /\ phase = "lobby"

Join(p) ==
  /\ phase = "lobby"
  /\ p \in Players \ joined
  /\ joined' = joined \cup {p}
  /\ UNCHANGED <<ready, phase>>

MarkReady(p) ==
  /\ phase = "lobby"
  /\ p \in joined \ ready
  /\ ready' = ready \cup {p}
  /\ UNCHANGED <<joined, phase>>

Leave(p) ==
  /\ phase = "lobby"
  /\ p \in joined
  /\ joined' = joined \ {p}
  /\ ready' = ready \ {p}
  /\ UNCHANGED phase

Start ==
  /\ phase = "lobby"
  /\ Cardinality(joined) >= 2
  /\ ready = joined
  /\ phase' = "playing"
  /\ UNCHANGED <<joined, ready>>

Finish ==
  /\ phase = "playing"
  /\ phase' = "finished"
  /\ UNCHANGED <<joined, ready>>

Next ==
  \/ \E p \in Players : Join(p) \/ MarkReady(p) \/ Leave(p)
  \/ Start
  \/ Finish

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ joined \subseteq Players
  /\ ready \subseteq Players
  /\ phase \in {"lobby", "playing", "finished"}
OnlyJoinedReady == ready \subseteq joined
StartNeedsReady == phase # "lobby" =>
  (Cardinality(joined) >= 2 /\ ready = joined)
=============================================================================
