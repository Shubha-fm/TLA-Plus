----------------------- MODULE SubmarineOxygenQuest -----------------------
EXTENDS Naturals

MaxOxygen == 5
VARIABLES depth, oxygen, artifact, surfaced
vars == <<depth, oxygen, artifact, surfaced>>

Init ==
  /\ depth = 0
  /\ oxygen = MaxOxygen
  /\ artifact = FALSE
  /\ surfaced = FALSE

Dive ==
  /\ ~surfaced
  /\ depth < 2
  /\ oxygen > depth + 1
  /\ depth' = depth + 1
  /\ oxygen' = oxygen - 1
  /\ UNCHANGED <<artifact, surfaced>>

Collect ==
  /\ depth = 2
  /\ ~artifact
  /\ artifact' = TRUE
  /\ UNCHANGED <<depth, oxygen, surfaced>>

Ascend ==
  /\ depth > 0
  /\ oxygen > 0
  /\ depth' = depth - 1
  /\ oxygen' = oxygen - 1
  /\ UNCHANGED <<artifact, surfaced>>

Surface ==
  /\ depth = 0
  /\ artifact
  /\ ~surfaced
  /\ surfaced' = TRUE
  /\ UNCHANGED <<depth, oxygen, artifact>>

Next == Dive \/ Collect \/ Ascend \/ Surface
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ depth \in 0..2
  /\ oxygen \in 0..MaxOxygen
  /\ artifact \in BOOLEAN
  /\ surfaced \in BOOLEAN
EnoughOxygenToAscend == oxygen >= depth
MissionSuccess == surfaced => (artifact /\ depth = 0)
=============================================================================
