----------------------------- MODULE CIReleaseGate -----------------------------
EXTENDS Naturals

MaxRevision == 2
VARIABLES revision, tested, scanned, released
vars == <<revision, tested, scanned, released>>

Init ==
  /\ revision = 0
  /\ tested = FALSE
  /\ scanned = FALSE
  /\ released = FALSE

Edit ==
  /\ ~released
  /\ revision < MaxRevision
  /\ revision' = revision + 1
  /\ tested' = FALSE
  /\ scanned' = FALSE
  /\ UNCHANGED released

RunTests ==
  /\ ~released
  /\ ~tested
  /\ tested' = TRUE
  /\ UNCHANGED <<revision, scanned, released>>

RunScan ==
  /\ ~released
  /\ ~scanned
  /\ scanned' = TRUE
  /\ UNCHANGED <<revision, tested, released>>

Release ==
  /\ ~released
  /\ tested
  /\ scanned
  /\ released' = TRUE
  /\ UNCHANGED <<revision, tested, scanned>>

Next == Edit \/ RunTests \/ RunScan \/ Release
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ revision \in 0..MaxRevision
  /\ tested \in BOOLEAN
  /\ scanned \in BOOLEAN
  /\ released \in BOOLEAN

ReleaseNeedsChecks == released => tested /\ scanned
=============================================================================
