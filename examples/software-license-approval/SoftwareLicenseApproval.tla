----------------------- MODULE SoftwareLicenseApproval -----------------------
EXTENDS FiniteSets

Packages == {"libA", "libB", "libC"}
VARIABLES scanned, allowed, rejected, deployed
vars == <<scanned, allowed, rejected, deployed>>

Init ==
  /\ scanned = {}
  /\ allowed = {}
  /\ rejected = {}
  /\ deployed = {}

Allow(p) ==
  /\ p \in Packages \ scanned
  /\ scanned' = scanned \cup {p}
  /\ allowed' = allowed \cup {p}
  /\ UNCHANGED <<rejected, deployed>>

Reject(p) ==
  /\ p \in Packages \ scanned
  /\ scanned' = scanned \cup {p}
  /\ rejected' = rejected \cup {p}
  /\ UNCHANGED <<allowed, deployed>>

Deploy(p) ==
  /\ p \in allowed \ deployed
  /\ deployed' = deployed \cup {p}
  /\ UNCHANGED <<scanned, allowed, rejected>>

Next ==
  \/ \E p \in Packages : Allow(p)
  \/ \E p \in Packages : Reject(p)
  \/ \E p \in Packages : Deploy(p)

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ scanned \subseteq Packages
  /\ allowed \subseteq Packages
  /\ rejected \subseteq Packages
  /\ deployed \subseteq Packages

DeployOnlyAllowed == deployed \subseteq allowed
NoRejectedDeployments == rejected \cap deployed = {}
AllDecisionsScanned == allowed \cup rejected = scanned
=============================================================================
