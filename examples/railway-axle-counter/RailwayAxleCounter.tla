-------------------------- MODULE RailwayAxleCounter --------------------------
EXTENDS Naturals

MaxAxles == 3
VARIABLES entered, exited, signal
vars == <<entered, exited, signal>>

Init ==
  /\ entered = 0
  /\ exited = 0
  /\ signal = "stop"

EnterAxle ==
  /\ entered < MaxAxles
  /\ signal = "go"
  /\ entered' = entered + 1
  /\ signal' = "stop"
  /\ UNCHANGED exited

ExitAxle ==
  /\ exited < entered
  /\ exited' = exited + 1
  /\ UNCHANGED <<entered, signal>>

SetGo ==
  /\ signal = "stop"
  /\ entered = exited
  /\ signal' = "go"
  /\ UNCHANGED <<entered, exited>>

SetStop ==
  /\ signal = "go"
  /\ signal' = "stop"
  /\ UNCHANGED <<entered, exited>>

Next == EnterAxle \/ ExitAxle \/ SetGo \/ SetStop
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ entered \in 0..MaxAxles
  /\ exited \in 0..MaxAxles
  /\ signal \in {"stop", "go"}
NoMoreExitsThanEntries == exited <= entered
ClearSignalOnlyWhenEmpty == signal = "go" => entered = exited
=============================================================================
