------------------------- MODULE SealedBidAuction -------------------------
EXTENDS Naturals, FiniteSets

Bidders == {"A", "B", "C"}
BidValues == 1..3
VARIABLES bids, phase, winner
vars == <<bids, phase, winner>>

Init ==
  /\ bids = [b \in Bidders |-> 0]
  /\ phase = "bidding"
  /\ winner = "none"

Submit(b, value) ==
  /\ phase = "bidding"
  /\ b \in Bidders
  /\ value \in BidValues
  /\ bids[b] = 0
  /\ bids' = [bids EXCEPT ![b] = value]
  /\ UNCHANGED <<phase, winner>>

Close ==
  /\ phase = "bidding"
  /\ \A b \in Bidders : bids[b] # 0
  /\ phase' = "closed"
  /\ UNCHANGED <<bids, winner>>

Award(b) ==
  /\ phase = "closed"
  /\ b \in Bidders
  /\ \A other \in Bidders : bids[b] >= bids[other]
  /\ winner' = b
  /\ phase' = "awarded"
  /\ UNCHANGED bids

Next ==
  \/ \E b \in Bidders : \E v \in BidValues : Submit(b, v)
  \/ Close
  \/ \E b \in Bidders : Award(b)

Spec == Init /\ [][Next]_vars
TypeOK ==
  /\ bids \in [Bidders -> 0..3]
  /\ phase \in {"bidding", "closed", "awarded"}
  /\ winner \in Bidders \cup {"none"}

WinnerHasTopBid == winner # "none" =>
  \A b \in Bidders : bids[winner] >= bids[b]
AwardOnlyAfterBids == phase = "awarded" =>
  \A b \in Bidders : bids[b] # 0
=============================================================================
