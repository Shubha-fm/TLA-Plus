------------------------- MODULE QKDErrorCheckGate -------------------------
EXTENDS Naturals

VARIABLES distributed, sifted, errorChecked, compromised, ready
vars == <<distributed, sifted, errorChecked, compromised, ready>>

Init ==
  /\ distributed = FALSE
  /\ sifted = FALSE
  /\ errorChecked = FALSE
  /\ compromised = FALSE
  /\ ready = FALSE

Distribute ==
  /\ ~distributed
  /\ distributed' = TRUE
  /\ UNCHANGED <<sifted, errorChecked, compromised, ready>>

Sift ==
  /\ distributed
  /\ ~sifted
  /\ sifted' = TRUE
  /\ UNCHANGED <<distributed, errorChecked, compromised, ready>>

CheckErrors ==
  /\ sifted
  /\ ~errorChecked
  /\ errorChecked' = TRUE
  /\ UNCHANGED <<distributed, sifted, compromised, ready>>

DetectCompromise ==
  /\ distributed
  /\ ~compromised
  /\ ~ready
  /\ compromised' = TRUE
  /\ UNCHANGED <<distributed, sifted, errorChecked, ready>>

FinalizeKey ==
  /\ errorChecked
  /\ ~compromised
  /\ ~ready
  /\ ready' = TRUE
  /\ UNCHANGED <<distributed, sifted, errorChecked, compromised>>

Next == Distribute \/ Sift \/ CheckErrors \/ DetectCompromise \/ FinalizeKey
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ distributed \in BOOLEAN
  /\ sifted \in BOOLEAN
  /\ errorChecked \in BOOLEAN
  /\ compromised \in BOOLEAN
  /\ ready \in BOOLEAN

SiftingNeedsDistribution == sifted => distributed
ErrorCheckNeedsSifting == errorChecked => sifted
KeyRequiresCleanCheck == ready => errorChecked /\ ~compromised
=============================================================================
