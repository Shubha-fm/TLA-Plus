-------------------------- MODULE DistributedBarrier --------------------------
EXTENDS FiniteSets

Workers == {"w1", "w2", "w3"}
VARIABLES arrived, released
vars == <<arrived, released>>

Init == /\ arrived = {}
        /\ released = FALSE

Arrive(w) ==
  /\ w \in Workers \ arrived
  /\ ~released
  /\ arrived' = arrived \cup {w}
  /\ UNCHANGED released

Release ==
  /\ arrived = Workers
  /\ ~released
  /\ released' = TRUE
  /\ UNCHANGED arrived

Next == (\E w \in Workers : Arrive(w)) \/ Release
Spec == Init /\ [][Next]_vars

TypeOK == /\ arrived \subseteq Workers
          /\ released \in BOOLEAN
AllArrivedBeforeRelease == released => arrived = Workers
=============================================================================
