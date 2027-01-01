---------------- MODULE ChemicalMixerInterlock ----------------
EXTENDS Naturals

VARIABLES lidClosed, mixerRunning, spillDetected
vars == <<lidClosed, mixerRunning, spillDetected>>

Init ==
  /\ lidClosed = FALSE
  /\ mixerRunning = FALSE
  /\ spillDetected = FALSE

EnableGuard ==
  /\ ~spillDetected
  /\ ~lidClosed
  /\ lidClosed' = TRUE
  /\ UNCHANGED <<mixerRunning, spillDetected>>

StartWork ==
  /\ lidClosed
  /\ ~spillDetected
  /\ ~mixerRunning
  /\ mixerRunning' = TRUE
  /\ UNCHANGED <<lidClosed, spillDetected>>

StopWork ==
  /\ mixerRunning
  /\ mixerRunning' = FALSE
  /\ UNCHANGED <<lidClosed, spillDetected>>

DetectHazard ==
  /\ ~spillDetected
  /\ spillDetected' = TRUE
  /\ mixerRunning' = FALSE
  /\ lidClosed' = FALSE

ClearHazard ==
  /\ spillDetected
  /\ ~mixerRunning
  /\ spillDetected' = FALSE
  /\ UNCHANGED <<lidClosed, mixerRunning>>

DisableGuard ==
  /\ lidClosed
  /\ ~mixerRunning
  /\ lidClosed' = FALSE
  /\ UNCHANGED <<mixerRunning, spillDetected>>

Next == EnableGuard \/ StartWork \/ StopWork \/
        DetectHazard \/ ClearHazard \/ DisableGuard
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ lidClosed \in BOOLEAN
  /\ mixerRunning \in BOOLEAN
  /\ spillDetected \in BOOLEAN

WorkRequiresGuard == mixerRunning => lidClosed
HazardStopsWork == spillDetected => ~mixerRunning /\ ~lidClosed
=============================================================================
