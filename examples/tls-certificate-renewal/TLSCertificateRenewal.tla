---------------------- MODULE TLSCertificateRenewal ----------------------
EXTENDS Naturals

MaxClock == 4
VARIABLES clock, activeExpiry, candidateExpiry, checked, serviceOn
vars == <<clock, activeExpiry, candidateExpiry, checked, serviceOn>>

Init ==
  /\ clock = 0
  /\ activeExpiry = 2
  /\ candidateExpiry = 0
  /\ checked = FALSE
  /\ serviceOn = TRUE

Tick ==
  /\ clock < MaxClock
  /\ clock' = clock + 1
  /\ serviceOn' = serviceOn /\ (clock' < activeExpiry)
  /\ UNCHANGED <<activeExpiry, candidateExpiry, checked>>

Stage ==
  /\ candidateExpiry = 0
  /\ clock <= 1
  /\ candidateExpiry' = MaxClock
  /\ checked' = FALSE
  /\ UNCHANGED <<clock, activeExpiry, serviceOn>>

Validate ==
  /\ candidateExpiry > clock
  /\ ~checked
  /\ checked' = TRUE
  /\ UNCHANGED <<clock, activeExpiry, candidateExpiry, serviceOn>>

Activate ==
  /\ checked
  /\ candidateExpiry > clock
  /\ candidateExpiry > activeExpiry
  /\ activeExpiry' = candidateExpiry
  /\ candidateExpiry' = 0
  /\ checked' = FALSE
  /\ serviceOn' = TRUE
  /\ UNCHANGED clock

Stop ==
  /\ serviceOn
  /\ serviceOn' = FALSE
  /\ UNCHANGED <<clock, activeExpiry, candidateExpiry, checked>>

Next == Tick \/ Stage \/ Validate \/ Activate \/ Stop
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ clock \in 0..MaxClock
  /\ activeExpiry \in 0..MaxClock
  /\ candidateExpiry \in 0..MaxClock
  /\ checked \in BOOLEAN
  /\ serviceOn \in BOOLEAN

ServiceHasValidCertificate == serviceOn => clock < activeExpiry
CheckedCandidatePresent == checked => candidateExpiry > 0
=============================================================================
