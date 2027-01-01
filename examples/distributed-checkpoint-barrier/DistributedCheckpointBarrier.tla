-------------------- MODULE DistributedCheckpointBarrier --------------------
EXTENDS FiniteSets

Workers == {"w1", "w2", "w3"}
VARIABLES paused, snapshotted, committed
vars == <<paused, snapshotted, committed>>

Init ==
  /\ paused = {}
  /\ snapshotted = {}
  /\ committed = FALSE

Pause(w) ==
  /\ w \in Workers \ paused
  /\ ~committed
  /\ paused' = paused \cup {w}
  /\ UNCHANGED <<snapshotted, committed>>

Snapshot(w) ==
  /\ w \in paused \ snapshotted
  /\ ~committed
  /\ snapshotted' = snapshotted \cup {w}
  /\ UNCHANGED <<paused, committed>>

Commit ==
  /\ paused = Workers
  /\ snapshotted = Workers
  /\ ~committed
  /\ committed' = TRUE
  /\ UNCHANGED <<paused, snapshotted>>

Next ==
  \/ \E w \in Workers : Pause(w)
  \/ \E w \in Workers : Snapshot(w)
  \/ Commit
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ paused \subseteq Workers
  /\ snapshotted \subseteq Workers
  /\ committed \in BOOLEAN

SnapshotOnlyWhenPaused == snapshotted \subseteq paused
CommitRequiresAllSnapshots == committed => snapshotted = Workers
=============================================================================
