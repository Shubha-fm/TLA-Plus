-------------------------- MODULE MLInferenceBudget --------------------------
EXTENDS Naturals

MaxCalls == 3
MaxRisk == 2
VARIABLES calls, risk, blocked, served
vars == <<calls, risk, blocked, served>>

Init ==
  /\ calls = 0
  /\ risk = 0
  /\ blocked = FALSE
  /\ served = 0

RaiseRisk ==
  /\ ~blocked
  /\ risk < MaxRisk
  /\ risk' = risk + 1
  /\ UNCHANGED <<calls, blocked, served>>

Serve ==
  /\ ~blocked
  /\ risk < MaxRisk
  /\ calls < MaxCalls
  /\ calls' = calls + 1
  /\ served' = served + 1
  /\ UNCHANGED <<risk, blocked>>

TripGuard ==
  /\ ~blocked
  /\ (risk = MaxRisk \/ calls = MaxCalls)
  /\ blocked' = TRUE
  /\ UNCHANGED <<calls, risk, served>>

ResetWindow ==
  /\ blocked
  /\ calls' = 0
  /\ risk' = 0
  /\ served' = 0
  /\ blocked' = FALSE

Next == RaiseRisk \/ Serve \/ TripGuard \/ ResetWindow
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ calls \in 0..MaxCalls
  /\ risk \in 0..MaxRisk
  /\ blocked \in BOOLEAN
  /\ served \in 0..MaxCalls

CallsWithinBudget == calls <= MaxCalls
ServedEqualsCalls == served = calls
=============================================================================
