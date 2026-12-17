------------------------- MODULE RescueTeamDispatch -------------------------
EXTENDS Naturals, FiniteSets

Teams == {"alpha", "beta"}
Calls == {"c1", "c2"}
VARIABLES assignment, resolved
vars == <<assignment, resolved>>

Init ==
  /\ assignment = [t \in Teams |-> "none"]
  /\ resolved = {}

Assign(t,c) ==
  /\ t \in Teams
  /\ c \in Calls \ resolved
  /\ assignment[t] = "none"
  /\ \A other \in Teams : assignment[other] # c
  /\ assignment' = [assignment EXCEPT ![t] = c]
  /\ UNCHANGED resolved

Resolve(t) ==
  /\ t \in Teams
  /\ assignment[t] \in Calls
  /\ resolved' = resolved \cup {assignment[t]}
  /\ assignment' = [assignment EXCEPT ![t] = "none"]

Next ==
  \/ \E t \in Teams : \E c \in Calls : Assign(t,c)
  \/ \E t \in Teams : Resolve(t)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ assignment \in [Teams -> Calls \cup {"none"}]
  /\ resolved \subseteq Calls

ExclusiveDispatch ==
  assignment["alpha"] = "none" \/
  assignment["beta"] = "none" \/
  assignment["alpha"] # assignment["beta"]

NoResolvedAssignment ==
  \A t \in Teams : assignment[t] \notin resolved
=============================================================================
