---------------------- MODULE PrivacyDeletionWorkflow ----------------------
EXTENDS FiniteSets

Stores == {"primary", "backup", "cache"}
VARIABLES request, erased, confirmed
vars == <<request, erased, confirmed>>

Init ==
  /\ request = FALSE
  /\ erased = {}
  /\ confirmed = FALSE

RequestDeletion ==
  /\ ~request
  /\ request' = TRUE
  /\ UNCHANGED <<erased, confirmed>>

Erase(s) ==
  /\ request
  /\ s \in Stores \ erased
  /\ erased' = erased \cup {s}
  /\ UNCHANGED <<request, confirmed>>

Confirm ==
  /\ request
  /\ erased = Stores
  /\ ~confirmed
  /\ confirmed' = TRUE
  /\ UNCHANGED <<request, erased>>

Next == RequestDeletion \/ (\E s \in Stores : Erase(s)) \/ Confirm
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ request \in BOOLEAN
  /\ erased \subseteq Stores
  /\ confirmed \in BOOLEAN

NoEraseWithoutRequest == erased # {} => request
ConfirmRequiresAllStores == confirmed => erased = Stores
ConfirmRequiresRequest == confirmed => request
=============================================================================
