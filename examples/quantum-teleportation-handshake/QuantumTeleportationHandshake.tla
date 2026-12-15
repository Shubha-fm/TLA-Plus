----------------- MODULE QuantumTeleportationHandshake -----------------
EXTENDS Naturals

VARIABLES entangled, measured, classicalBits, corrected, completed
vars == <<entangled, measured, classicalBits, corrected, completed>>

Init ==
  /\ entangled = FALSE
  /\ measured = FALSE
  /\ classicalBits = "none"
  /\ corrected = FALSE
  /\ completed = FALSE

DistributePair ==
  /\ ~entangled
  /\ entangled' = TRUE
  /\ UNCHANGED <<measured, classicalBits, corrected, completed>>

Measure(b) ==
  /\ entangled
  /\ ~measured
  /\ b \in {"00", "01", "10", "11"}
  /\ measured' = TRUE
  /\ classicalBits' = b
  /\ UNCHANGED <<entangled, corrected, completed>>

ApplyCorrection ==
  /\ measured
  /\ classicalBits # "none"
  /\ ~corrected
  /\ corrected' = TRUE
  /\ UNCHANGED <<entangled, measured, classicalBits, completed>>

Complete ==
  /\ corrected
  /\ ~completed
  /\ completed' = TRUE
  /\ UNCHANGED <<entangled, measured, classicalBits, corrected>>

Next ==
  \/ DistributePair
  \/ \E b \in {"00", "01", "10", "11"} : Measure(b)
  \/ ApplyCorrection
  \/ Complete

Spec == Init /\ [][Next]_vars
TypeOK ==
  /\ entangled \in BOOLEAN
  /\ measured \in BOOLEAN
  /\ classicalBits \in {"none", "00", "01", "10", "11"}
  /\ corrected \in BOOLEAN
  /\ completed \in BOOLEAN

MeasurementNeedsPair == measured => entangled
CorrectionNeedsBits ==
  corrected => measured /\ classicalBits # "none"
CompletionNeedsCorrection == completed => corrected
=============================================================================
