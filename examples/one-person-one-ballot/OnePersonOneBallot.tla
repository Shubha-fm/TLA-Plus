------------------------- MODULE OnePersonOneBallot -------------------------
EXTENDS Naturals, FiniteSets

Voters == {"v1", "v2", "v3"}
Candidates == {"yes", "no"}
VARIABLES votes, closed, tally
vars == <<votes, closed, tally>>

Init ==
  /\ votes = [v \in Voters |-> "none"]
  /\ closed = FALSE
  /\ tally = [c \in Candidates |-> 0]

Vote(v, c) ==
  /\ ~closed
  /\ v \in Voters
  /\ c \in Candidates
  /\ votes[v] = "none"
  /\ votes' = [votes EXCEPT ![v] = c]
  /\ tally' = [tally EXCEPT ![c] = @ + 1]
  /\ UNCHANGED closed

Close ==
  /\ ~closed
  /\ closed' = TRUE
  /\ UNCHANGED <<votes, tally>>

Next ==
  \/ \E v \in Voters : \E c \in Candidates : Vote(v, c)
  \/ Close

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ votes \in [Voters -> Candidates \cup {"none"}]
  /\ closed \in BOOLEAN
  /\ tally \in [Candidates -> 0..Cardinality(Voters)]

TallyMatchesVotes ==
  \A c \in Candidates :
    tally[c] = Cardinality({v \in Voters : votes[v] = c})
AtMostOnePerVoter ==
  tally["yes"] + tally["no"] <= Cardinality(Voters)
=============================================================================
