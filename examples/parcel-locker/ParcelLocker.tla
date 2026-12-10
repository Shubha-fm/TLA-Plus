------------------------------- MODULE ParcelLocker -------------------------------
EXTENDS Naturals

VARIABLES state, codeIssued, retrieved
vars == <<state, codeIssued, retrieved>>

Init == /\ state = "empty"
        /\ codeIssued = FALSE
        /\ retrieved = FALSE

Deposit ==
  /\ state = "empty"
  /\ ~retrieved
  /\ state' = "occupied"
  /\ UNCHANGED <<codeIssued, retrieved>>

IssueCode ==
  /\ state = "occupied"
  /\ ~codeIssued
  /\ codeIssued' = TRUE
  /\ UNCHANGED <<state, retrieved>>

Collect ==
  /\ state = "occupied"
  /\ codeIssued
  /\ state' = "empty"
  /\ retrieved' = TRUE
  /\ UNCHANGED codeIssued

Next == Deposit \/ IssueCode \/ Collect
Spec == Init /\ [][Next]_vars

TypeOK == /\ state \in {"empty", "occupied"}
          /\ codeIssued \in BOOLEAN
          /\ retrieved \in BOOLEAN
CollectedRequiresCode == retrieved => codeIssued
NoPrematureIssue == codeIssued => (state = "occupied" \/ retrieved)
RetrievedMeansEmpty == retrieved => state = "empty"
=============================================================================
