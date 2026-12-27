-------------------- MODULE CISupplyChainAttestation --------------------
EXTENDS Naturals

VARIABLES built, testsPassed, inventoryRecorded, signed, released
vars == <<built, testsPassed, inventoryRecorded, signed, released>>

Init ==
  /\ built = FALSE
  /\ testsPassed = FALSE
  /\ inventoryRecorded = FALSE
  /\ signed = FALSE
  /\ released = FALSE

Build ==
  /\ ~built
  /\ built' = TRUE
  /\ UNCHANGED <<testsPassed, inventoryRecorded, signed, released>>

PassTests ==
  /\ built
  /\ ~testsPassed
  /\ testsPassed' = TRUE
  /\ UNCHANGED <<built, inventoryRecorded, signed, released>>

RecordInventory ==
  /\ built
  /\ ~inventoryRecorded
  /\ inventoryRecorded' = TRUE
  /\ UNCHANGED <<built, testsPassed, signed, released>>

Sign ==
  /\ built
  /\ testsPassed
  /\ inventoryRecorded
  /\ ~signed
  /\ signed' = TRUE
  /\ UNCHANGED <<built, testsPassed, inventoryRecorded, released>>

Release ==
  /\ signed
  /\ ~released
  /\ released' = TRUE
  /\ UNCHANGED <<built, testsPassed, inventoryRecorded, signed>>

Next == Build \/ PassTests \/ RecordInventory \/ Sign \/ Release
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ built \in BOOLEAN
  /\ testsPassed \in BOOLEAN
  /\ inventoryRecorded \in BOOLEAN
  /\ signed \in BOOLEAN
  /\ released \in BOOLEAN

SignedNeedsChecks == signed => built /\ testsPassed /\ inventoryRecorded
ReleaseNeedsSignature == released => signed
=============================================================================
