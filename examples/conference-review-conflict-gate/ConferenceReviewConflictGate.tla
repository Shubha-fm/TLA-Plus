--------------------- MODULE ConferenceReviewConflictGate ---------------------
EXTENDS FiniteSets

Reviewers == {"r1", "r2", "r3"}
VARIABLES conflicted, assigned, submitted, decision
vars == <<conflicted, assigned, submitted, decision>>

Init ==
  /\ conflicted = {"r3"}
  /\ assigned = {}
  /\ submitted = {}
  /\ decision = "pending"

Assign(r) ==
  /\ r \in Reviewers \ (conflicted \cup assigned)
  /\ decision = "pending"
  /\ assigned' = assigned \cup {r}
  /\ UNCHANGED <<conflicted, submitted, decision>>

Submit(r) ==
  /\ r \in assigned \ submitted
  /\ decision = "pending"
  /\ submitted' = submitted \cup {r}
  /\ UNCHANGED <<conflicted, assigned, decision>>

Decide ==
  /\ decision = "pending"
  /\ Cardinality(submitted) >= 2
  /\ decision' = "reviewed"
  /\ UNCHANGED <<conflicted, assigned, submitted>>

Next == (\E r \in Reviewers : Assign(r)) \/
        (\E r \in Reviewers : Submit(r)) \/ Decide

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ conflicted \subseteq Reviewers
  /\ assigned \subseteq Reviewers
  /\ submitted \subseteq Reviewers
  /\ decision \in {"pending", "reviewed"}

NoConflictedAssignment == assigned \cap conflicted = {}
SubmissionNeedsAssignment == submitted \subseteq assigned
DecisionNeedsTwoReviews ==
  decision = "reviewed" => Cardinality(submitted) >= 2
=============================================================================
