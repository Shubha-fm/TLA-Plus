------------------------ MODULE TeamQuestVoting ------------------------
EXTENDS FiniteSets

Players == {"A","B","C"}
VARIABLES yesVotes, noVotes, phase, accepted
vars == <<yesVotes, noVotes, phase, accepted>>

Init ==
  /\ yesVotes = {}
  /\ noVotes = {}
  /\ phase = "voting"
  /\ accepted = FALSE

VoteYes(p) ==
  /\ phase = "voting"
  /\ p \in Players \ (yesVotes \cup noVotes)
  /\ yesVotes' = yesVotes \cup {p}
  /\ UNCHANGED <<noVotes, phase, accepted>>

VoteNo(p) ==
  /\ phase = "voting"
  /\ p \in Players \ (yesVotes \cup noVotes)
  /\ noVotes' = noVotes \cup {p}
  /\ UNCHANGED <<yesVotes, phase, accepted>>

Finish ==
  /\ phase = "voting"
  /\ yesVotes \cup noVotes = Players
  /\ phase' = "closed"
  /\ accepted' = Cardinality(yesVotes) >= 2
  /\ UNCHANGED <<yesVotes, noVotes>>

Next ==
  \/ \E p \in Players : VoteYes(p) \/ VoteNo(p)
  \/ Finish

Spec == Init /\ [][Next]_vars
TypeOK ==
  /\ yesVotes \subseteq Players
  /\ noVotes \subseteq Players
  /\ phase \in {"voting","closed"}
  /\ accepted \in BOOLEAN
NoDoubleVoting == yesVotes \cap noVotes = {}
ApprovalHasMajority == accepted => Cardinality(yesVotes) >= 2
ClosedMeansAllVoted == phase = "closed" =>
  yesVotes \cup noVotes = Players
=============================================================================
