---------------------------- MODULE QKDBasisSifting ----------------------------
EXTENDS Naturals, FiniteSets

Positions == 1..3
Bases == {"Z", "X"}
VARIABLES alice, bob, announced, sifted
vars == <<alice, bob, announced, sifted>>

Init ==
  /\ alice \in [Positions -> Bases]
  /\ bob \in [Positions -> Bases]
  /\ announced = FALSE
  /\ sifted = {}

AnnounceBases ==
  /\ ~announced
  /\ announced' = TRUE
  /\ UNCHANGED <<alice, bob, sifted>>

Sift(p) ==
  /\ announced
  /\ p \in Positions \ sifted
  /\ alice[p] = bob[p]
  /\ sifted' = sifted \cup {p}
  /\ UNCHANGED <<alice, bob, announced>>

Next == AnnounceBases \/ (\E p \in Positions : Sift(p))
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ alice \in [Positions -> Bases]
  /\ bob \in [Positions -> Bases]
  /\ announced \in BOOLEAN
  /\ sifted \subseteq Positions

SiftOnlyMatchingBases ==
  \A p \in sifted : alice[p] = bob[p]
SiftRequiresAnnouncement == sifted # {} => announced
=============================================================================
