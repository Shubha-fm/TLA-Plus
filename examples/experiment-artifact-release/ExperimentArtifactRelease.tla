---------------------- MODULE ExperimentArtifactRelease ----------------------
EXTENDS FiniteSets

Artifacts == {"code", "config", "results"}
VARIABLES saved, checks, released
vars == <<saved, checks, released>>

Init ==
  /\ saved = {}
  /\ checks = {}
  /\ released = FALSE

Save(a) ==
  /\ ~released
  /\ a \in Artifacts \ saved
  /\ saved' = saved \cup {a}
  /\ UNCHANGED <<checks, released>>

Verify(a) ==
  /\ ~released
  /\ a \in saved \ checks
  /\ checks' = checks \cup {a}
  /\ UNCHANGED <<saved, released>>

Release ==
  /\ ~released
  /\ checks = Artifacts
  /\ released' = TRUE
  /\ UNCHANGED <<saved, checks>>

Next ==
  \/ \E a \in Artifacts : Save(a)
  \/ \E a \in Artifacts : Verify(a)
  \/ Release
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ saved \subseteq Artifacts
  /\ checks \subseteq Artifacts
  /\ released \in BOOLEAN
OnlySavedArtifactsVerified == checks \subseteq saved
ReleaseNeedsAllChecks == released => checks = Artifacts
=============================================================================
