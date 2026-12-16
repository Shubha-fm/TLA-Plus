---------------------- MODULE AtomicArtifactPublishing ----------------------
EXTENDS FiniteSets

Files == {"paper", "code", "results"}
VARIABLES staged, validated, published, state
vars == <<staged, validated, published, state>>

Init ==
  /\ staged = {}
  /\ validated = {}
  /\ published = {}
  /\ state = "preparing"

Stage(f) ==
  /\ state = "preparing"
  /\ f \in Files \ staged
  /\ staged' = staged \cup {f}
  /\ UNCHANGED <<validated, published, state>>

Validate(f) ==
  /\ state = "preparing"
  /\ f \in staged \ validated
  /\ validated' = validated \cup {f}
  /\ UNCHANGED <<staged, published, state>>

Publish ==
  /\ state = "preparing"
  /\ validated = Files
  /\ published' = Files
  /\ state' = "published"
  /\ UNCHANGED <<staged, validated>>

Abort ==
  /\ state = "preparing"
  /\ state' = "aborted"
  /\ UNCHANGED <<staged, validated, published>>

Next ==
  \/ \E f \in Files : Stage(f) \/ Validate(f)
  \/ Publish
  \/ Abort
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ staged \subseteq Files
  /\ validated \subseteq Files
  /\ published \subseteq Files
  /\ state \in {"preparing", "published", "aborted"}

ValidationRequiresStaging == validated \subseteq staged
AtomicPublication == published = {} \/ published = Files
PublishedOnlyAfterChecks ==
  state = "published" => validated = Files /\ published = Files
AbortDoesNotPublish == state = "aborted" => published = {}
=============================================================================
