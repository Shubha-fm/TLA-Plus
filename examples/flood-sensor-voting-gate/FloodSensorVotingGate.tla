------------------------ MODULE FloodSensorVotingGate ------------------------
EXTENDS FiniteSets

Sensors == {"s1", "s2", "s3"}
VARIABLES alarmVotes, opened, manualLock
vars == <<alarmVotes, opened, manualLock>>

Init ==
  /\ alarmVotes = {}
  /\ opened = FALSE
  /\ manualLock = FALSE

VoteHigh(s) ==
  /\ s \in Sensors \ alarmVotes
  /\ ~opened
  /\ alarmVotes' = alarmVotes \cup {s}
  /\ UNCHANGED <<opened, manualLock>>

Lock ==
  /\ ~opened
  /\ ~manualLock
  /\ manualLock' = TRUE
  /\ UNCHANGED <<alarmVotes, opened>>

Unlock ==
  /\ ~opened
  /\ manualLock
  /\ manualLock' = FALSE
  /\ UNCHANGED <<alarmVotes, opened>>

OpenGate ==
  /\ ~opened
  /\ ~manualLock
  /\ Cardinality(alarmVotes) >= 2
  /\ opened' = TRUE
  /\ UNCHANGED <<alarmVotes, manualLock>>

Next ==
  \/ \E s \in Sensors : VoteHigh(s)
  \/ Lock
  \/ Unlock
  \/ OpenGate
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ alarmVotes \subseteq Sensors
  /\ opened \in BOOLEAN
  /\ manualLock \in BOOLEAN

OpeningRequiresQuorum == opened => Cardinality(alarmVotes) >= 2
LockPreventsOpening == manualLock => ~opened
=============================================================================
