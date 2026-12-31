---------------------- MODULE GPUTrainingPreemption ----------------------
EXTENDS Naturals

Jobs == {"jobA", "jobB"}
VARIABLES owner, paused, completed, checkpointed
vars == <<owner, paused, completed, checkpointed>>

Init ==
  /\ owner = "none"
  /\ paused = {}
  /\ completed = {}
  /\ checkpointed = {}

Start(j) ==
  /\ j \in Jobs \ completed
  /\ j \notin paused
  /\ owner = "none"
  /\ owner' = j
  /\ UNCHANGED <<paused, completed, checkpointed>>

SaveCheckpoint ==
  /\ owner \in Jobs
  /\ owner \notin checkpointed
  /\ checkpointed' = checkpointed \cup {owner}
  /\ UNCHANGED <<owner, paused, completed>>

Preempt ==
  /\ owner \in checkpointed
  /\ owner \in Jobs
  /\ paused' = paused \cup {owner}
  /\ owner' = "none"
  /\ UNCHANGED <<completed, checkpointed>>

Resume(j) ==
  /\ owner = "none"
  /\ j \in paused
  /\ owner' = j
  /\ paused' = paused \ {j}
  /\ UNCHANGED <<completed, checkpointed>>

Finish ==
  /\ owner \in Jobs
  /\ completed' = completed \cup {owner}
  /\ owner' = "none"
  /\ UNCHANGED <<paused, checkpointed>>

Next ==
  \/ \E j \in Jobs : Start(j)
  \/ SaveCheckpoint
  \/ Preempt
  \/ \E j \in Jobs : Resume(j)
  \/ Finish

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ owner \in Jobs \cup {"none"}
  /\ paused \subseteq Jobs
  /\ completed \subseteq Jobs
  /\ checkpointed \subseteq Jobs

PausedHasCheckpoint == paused \subseteq checkpointed
NoCompletedJobPaused == completed \cap paused = {}
OwnerNotPaused ==
  owner = "none" \/ owner \notin paused \cup completed
=============================================================================
