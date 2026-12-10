---------------------- MODULE AirportRunwayClearance ----------------------
EXTENDS Naturals

Aircraft == {"A", "B"}
VARIABLES cleared, occupying, landed
vars == <<cleared, occupying, landed>>

Init == /\ cleared = "none"
        /\ occupying = "none"
        /\ landed = {}

Grant(a) ==
  /\ a \in Aircraft \ landed
  /\ cleared = "none"
  /\ occupying = "none"
  /\ cleared' = a
  /\ UNCHANGED <<occupying, landed>>

Enter(a) ==
  /\ a \in Aircraft
  /\ cleared = a
  /\ occupying = "none"
  /\ occupying' = a
  /\ UNCHANGED <<cleared, landed>>

Finish(a) ==
  /\ a \in Aircraft
  /\ occupying = a
  /\ landed' = landed \cup {a}
  /\ occupying' = "none"
  /\ cleared' = "none"

Cancel(a) ==
  /\ a \in Aircraft
  /\ cleared = a
  /\ occupying = "none"
  /\ cleared' = "none"
  /\ UNCHANGED <<occupying, landed>>

Next == \E a \in Aircraft : Grant(a) \/ Enter(a) \/
        Finish(a) \/ Cancel(a)
Spec == Init /\ [][Next]_vars

TypeOK == /\ cleared \in Aircraft \cup {"none"}
          /\ occupying \in Aircraft \cup {"none"}
          /\ landed \subseteq Aircraft
OccupancyRequiresClearance ==
  occupying # "none" => occupying = cleared
NoRepeatLanding == occupying = "none" \/ occupying \notin landed
=============================================================================
