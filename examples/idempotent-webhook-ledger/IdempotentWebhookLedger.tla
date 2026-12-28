--------------------- MODULE IdempotentWebhookLedger ---------------------
EXTENDS Naturals, FiniteSets

Events == {"e1", "e2"}
VARIABLES received, processed, effects
vars == <<received, processed, effects>>

Init ==
  /\ received = {}
  /\ processed = {}
  /\ effects = [e \in Events |-> 0]

Receive(e) ==
  /\ e \in Events
  /\ received' = received \cup {e}
  /\ UNCHANGED <<processed, effects>>

Process(e) ==
  /\ e \in received \ processed
  /\ processed' = processed \cup {e}
  /\ effects' = [effects EXCEPT ![e] = @ + 1]
  /\ UNCHANGED received

Next ==
  \/ \E e \in Events : Receive(e)
  \/ \E e \in Events : Process(e)

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ received \subseteq Events
  /\ processed \subseteq Events
  /\ effects \in [Events -> 0..1]

ProcessingRequiresReceipt == processed \subseteq received
ExactlyOneEffectPerProcessedEvent ==
  \A e \in Events : effects[e] = (IF e \in processed THEN 1 ELSE 0)
=============================================================================
