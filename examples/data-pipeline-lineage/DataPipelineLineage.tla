------------------------- MODULE DataPipelineLineage -------------------------
EXTENDS FiniteSets

Batches == {"batch1", "batch2"}
VARIABLES ingested, validated, transformed, published
vars == <<ingested, validated, transformed, published>>

Init ==
  /\ ingested = {}
  /\ validated = {}
  /\ transformed = {}
  /\ published = {}

Ingest(b) ==
  /\ b \in Batches \ ingested
  /\ ingested' = ingested \cup {b}
  /\ UNCHANGED <<validated, transformed, published>>

Validate(b) ==
  /\ b \in ingested \ validated
  /\ validated' = validated \cup {b}
  /\ UNCHANGED <<ingested, transformed, published>>

Transform(b) ==
  /\ b \in validated \ transformed
  /\ transformed' = transformed \cup {b}
  /\ UNCHANGED <<ingested, validated, published>>

Publish(b) ==
  /\ b \in transformed \ published
  /\ published' = published \cup {b}
  /\ UNCHANGED <<ingested, validated, transformed>>

Next ==
  \/ \E b \in Batches : Ingest(b)
  \/ \E b \in Batches : Validate(b)
  \/ \E b \in Batches : Transform(b)
  \/ \E b \in Batches : Publish(b)

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ ingested \subseteq Batches
  /\ validated \subseteq Batches
  /\ transformed \subseteq Batches
  /\ published \subseteq Batches

LineagePreserved ==
  published \subseteq transformed /\
  transformed \subseteq validated /\
  validated \subseteq ingested
=============================================================================
