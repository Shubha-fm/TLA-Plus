----------------------- MODULE TurnstileTicketValidation -----------------------
EXTENDS FiniteSets

Tickets == {"t1", "t2"}
VARIABLES validated, used, gate
vars == <<validated, used, gate>>

Init == /\ validated = {}
        /\ used = {}
        /\ gate = "closed"

Validate(t) ==
  /\ t \in Tickets \ used
  /\ gate = "closed"
  /\ validated' = validated \cup {t}
  /\ UNCHANGED <<used, gate>>

OpenGate(t) ==
  /\ t \in validated \ used
  /\ gate = "closed"
  /\ gate' = t
  /\ UNCHANGED <<validated, used>>

Pass(t) ==
  /\ gate = t
  /\ t \in Tickets \ used
  /\ used' = used \cup {t}
  /\ gate' = "closed"
  /\ UNCHANGED validated

Next == (\E t \in Tickets : Validate(t) \/ OpenGate(t) \/ Pass(t))
Spec == Init /\ [][Next]_vars

TypeOK == /\ validated \subseteq Tickets
          /\ used \subseteq Tickets
          /\ gate \in Tickets \cup {"closed"}
UsedTicketsValidated == used \subseteq validated
OpenGateValidated == gate # "closed" => gate \in validated \ used
=============================================================================
