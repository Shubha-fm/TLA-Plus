--------------------- MODULE ResearchConsentWithdrawal ---------------------
EXTENDS Naturals, FiniteSets

Participants == {"p1", "p2"}
VARIABLES consented, withdrawn, collected
vars == <<consented, withdrawn, collected>>

Init ==
  /\ consented = {}
  /\ withdrawn = {}
  /\ collected = {}

GiveConsent(p) ==
  /\ p \in Participants \ (consented \cup withdrawn)
  /\ consented' = consented \cup {p}
  /\ UNCHANGED <<withdrawn, collected>>

Collect(p) ==
  /\ p \in consented \ (withdrawn \cup collected)
  /\ collected' = collected \cup {p}
  /\ UNCHANGED <<consented, withdrawn>>

Withdraw(p) ==
  /\ p \in consented \ withdrawn
  /\ withdrawn' = withdrawn \cup {p}
  /\ UNCHANGED <<consented, collected>>

Next ==
  \/ \E p \in Participants : GiveConsent(p)
  \/ \E p \in Participants : Collect(p)
  \/ \E p \in Participants : Withdraw(p)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ consented \subseteq Participants
  /\ withdrawn \subseteq Participants
  /\ collected \subseteq Participants

CollectionNeedsPriorConsent == collected \subseteq consented
WithdrawalNeedsPriorConsent == withdrawn \subseteq consented
=============================================================================
