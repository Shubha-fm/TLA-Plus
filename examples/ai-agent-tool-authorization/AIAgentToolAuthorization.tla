-------------------- MODULE AIAgentToolAuthorization --------------------
EXTENDS Naturals, FiniteSets

Tools == {"read", "write", "delete"}
VARIABLES allowed, requested, executed, denied
vars == <<allowed, requested, executed, denied>>

Init ==
  /\ allowed = {"read"}
  /\ requested = {}
  /\ executed = {}
  /\ denied = {}

AuthorizeWrite ==
  /\ "write" \notin allowed
  /\ allowed' = allowed \cup {"write"}
  /\ UNCHANGED <<requested, executed, denied>>

Request(t) ==
  /\ t \in Tools \ requested
  /\ requested' = requested \cup {t}
  /\ UNCHANGED <<allowed, executed, denied>>

Execute(t) ==
  /\ t \in requested
  /\ t \in allowed
  /\ t \notin executed \cup denied
  /\ executed' = executed \cup {t}
  /\ UNCHANGED <<allowed, requested, denied>>

Deny(t) ==
  /\ t \in requested
  /\ t \notin allowed
  /\ t \notin denied \cup executed
  /\ denied' = denied \cup {t}
  /\ UNCHANGED <<allowed, requested, executed>>

Next ==
  \/ AuthorizeWrite
  \/ \E t \in Tools : Request(t)
  \/ \E t \in Tools : Execute(t)
  \/ \E t \in Tools : Deny(t)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ allowed \subseteq Tools
  /\ requested \subseteq Tools
  /\ executed \subseteq Tools
  /\ denied \subseteq Tools

NoUnauthorizedExecution == executed \subseteq allowed
ExecutionRequiresRequest == executed \subseteq requested
DenyExecuteExclusive == executed \cap denied = {}
NoDeletePrivilege == "delete" \notin allowed
=============================================================================
