--------------------------- MODULE LibraryBookLoans ---------------------------
EXTENDS Naturals, FiniteSets

Books == {"b1", "b2"}
Readers == {"alice", "bob"}
VARIABLES holder, borrowedCount
vars == <<holder, borrowedCount>>

Init ==
  /\ holder = [b \in Books |-> "library"]
  /\ borrowedCount = [r \in Readers |-> 0]

Borrow(b, r) ==
  /\ b \in Books
  /\ r \in Readers
  /\ holder[b] = "library"
  /\ borrowedCount[r] < 2
  /\ holder' = [holder EXCEPT ![b] = r]
  /\ borrowedCount' = [borrowedCount EXCEPT ![r] = @ + 1]

Return(b, r) ==
  /\ b \in Books
  /\ r \in Readers
  /\ holder[b] = r
  /\ holder' = [holder EXCEPT ![b] = "library"]
  /\ borrowedCount' = [borrowedCount EXCEPT ![r] = @ - 1]

Next == \E b \in Books : \E r \in Readers :
  Borrow(b, r) \/ Return(b, r)

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ holder \in [Books -> Readers \cup {"library"}]
  /\ borrowedCount \in [Readers -> 0..2]

CountMatchesHolders ==
  \A r \in Readers :
    borrowedCount[r] = Cardinality({b \in Books : holder[b] = r})
=============================================================================
