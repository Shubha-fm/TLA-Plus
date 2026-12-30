---------------------- MODULE DualReviewResultRelease ----------------------
EXTENDS Naturals, FiniteSets

Reviewers == {"reviewer1", "reviewer2", "reviewer3"}
VARIABLES analyzed, reviewers, released, withdrawn
vars == <<analyzed, reviewers, released, withdrawn>>

Init ==
  /\ analyzed = FALSE
  /\ reviewers = {}
  /\ released = FALSE
  /\ withdrawn = FALSE

Analyze ==
  /\ ~analyzed
  /\ ~withdrawn
  /\ analyzed' = TRUE
  /\ UNCHANGED <<reviewers, released, withdrawn>>

Review(r) ==
  /\ analyzed
  /\ ~released
  /\ ~withdrawn
  /\ r \in Reviewers \ reviewers
  /\ reviewers' = reviewers \cup {r}
  /\ UNCHANGED <<analyzed, released, withdrawn>>

Release ==
  /\ analyzed
  /\ Cardinality(reviewers) >= 2
  /\ ~released
  /\ ~withdrawn
  /\ released' = TRUE
  /\ UNCHANGED <<analyzed, reviewers, withdrawn>>

Withdraw ==
  /\ ~released
  /\ ~withdrawn
  /\ withdrawn' = TRUE
  /\ UNCHANGED <<analyzed, reviewers, released>>

Next == Analyze \/ (\E r \in Reviewers : Review(r)) \/ Release \/ Withdraw
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ analyzed \in BOOLEAN
  /\ reviewers \subseteq Reviewers
  /\ released \in BOOLEAN
  /\ withdrawn \in BOOLEAN

ReleaseNeedsTwoReviewers ==
  released => analyzed /\ Cardinality(reviewers) >= 2
WithdrawalBlocksRelease == withdrawn => ~released
ReviewsNeedAnalysis == reviewers # {} => analyzed
=============================================================================
