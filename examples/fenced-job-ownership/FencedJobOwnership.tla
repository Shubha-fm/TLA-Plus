-------------------------- MODULE FencedJobOwnership --------------------------
EXTENDS Naturals

Workers == {"w1", "w2"}
MaxEpoch == 3
VARIABLES owner, epoch, completed
vars == <<owner, epoch, completed>>

Init ==
  /\ owner = "none"
  /\ epoch = 0
  /\ completed = FALSE

Acquire(w) ==
  /\ w \in Workers
  /\ ~completed
  /\ owner = "none"
  /\ epoch < MaxEpoch
  /\ owner' = w
  /\ epoch' = epoch + 1
  /\ UNCHANGED completed

Expire ==
  /\ owner \in Workers
  /\ ~completed
  /\ owner' = "none"
  /\ UNCHANGED <<epoch, completed>>

Complete(w, token) ==
  /\ w \in Workers
  /\ owner = w
  /\ token = epoch
  /\ ~completed
  /\ completed' = TRUE
  /\ UNCHANGED <<owner, epoch>>

Next ==
  \/ \E w \in Workers : Acquire(w)
  \/ Expire
  \/ \E w \in Workers : \E token \in 1..MaxEpoch : Complete(w, token)

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ owner \in Workers \cup {"none"}
  /\ epoch \in 0..MaxEpoch
  /\ completed \in BOOLEAN

OwnerHasEpoch == owner \in Workers => epoch > 0
CompletionHasOwner == completed => owner \in Workers
=============================================================================
