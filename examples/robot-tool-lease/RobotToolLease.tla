--------------------------- MODULE RobotToolLease ---------------------------
EXTENDS Naturals

Robots == {"r1", "r2"}
MaxTicks == 2
VARIABLES owner, ticks, completed
vars == <<owner, ticks, completed>>

Init ==
  /\ owner = "none"
  /\ ticks = 0
  /\ completed = {}

Acquire(r) ==
  /\ r \in Robots \ completed
  /\ owner = "none"
  /\ owner' = r
  /\ ticks' = MaxTicks
  /\ UNCHANGED completed

Work ==
  /\ owner \in Robots
  /\ ticks > 0
  /\ completed' = completed \cup {owner}
  /\ owner' = "none"
  /\ ticks' = 0

Tick ==
  /\ owner \in Robots
  /\ ticks > 0
  /\ ticks' = ticks - 1
  /\ owner' = IF ticks' = 0 THEN "none" ELSE owner
  /\ UNCHANGED completed

Next == (\E r \in Robots : Acquire(r)) \/ Work \/ Tick
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ owner \in Robots \cup {"none"}
  /\ ticks \in 0..MaxTicks
  /\ completed \subseteq Robots

NoLeaseWithoutTime == owner = "none" <=> ticks = 0
NoCompletedOwner == owner \notin completed
=============================================================================
