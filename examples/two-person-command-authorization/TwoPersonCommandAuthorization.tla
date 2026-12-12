------------------ MODULE TwoPersonCommandAuthorization ------------------
EXTENDS FiniteSets

Operators == {"operator1", "operator2"}
VARIABLES approved, commandVersion, approvedVersion, executed
vars == <<approved, commandVersion, approvedVersion, executed>>

Init ==
  /\ approved = {}
  /\ commandVersion = 0
  /\ approvedVersion = 0
  /\ executed = FALSE

Revise ==
  /\ ~executed
  /\ commandVersion < 2
  /\ commandVersion' = commandVersion + 1
  /\ approvedVersion' = commandVersion + 1
  /\ approved' = {}
  /\ UNCHANGED executed

Approve(op) ==
  /\ op \in Operators \ approved
  /\ ~executed
  /\ approved' = approved \cup {op}
  /\ UNCHANGED <<commandVersion, approvedVersion, executed>>

Execute ==
  /\ ~executed
  /\ approved = Operators
  /\ approvedVersion = commandVersion
  /\ executed' = TRUE
  /\ UNCHANGED <<approved, commandVersion, approvedVersion>>

Next == Revise \/ (\E op \in Operators : Approve(op)) \/ Execute
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ approved \subseteq Operators
  /\ commandVersion \in 0..2
  /\ approvedVersion \in 0..2
  /\ executed \in BOOLEAN
ExecutedWithTwoApprovals == executed => approved = Operators
NoStaleApprovals == approvedVersion = commandVersion
=============================================================================
