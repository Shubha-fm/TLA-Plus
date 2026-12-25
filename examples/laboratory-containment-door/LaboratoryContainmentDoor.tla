--------------------- MODULE LaboratoryContainmentDoor ---------------------
EXTENDS Naturals

VARIABLES inner, outer, decontaminated, personInside
vars == <<inner, outer, decontaminated, personInside>>

Init ==
  /\ inner = "closed"
  /\ outer = "closed"
  /\ decontaminated = FALSE
  /\ personInside = FALSE

OpenOuter ==
  /\ outer = "closed"
  /\ inner = "closed"
  /\ ~personInside
  /\ outer' = "open"
  /\ UNCHANGED <<inner, decontaminated, personInside>>

EnterChamber ==
  /\ outer = "open"
  /\ ~personInside
  /\ personInside' = TRUE
  /\ decontaminated' = FALSE
  /\ UNCHANGED <<inner, outer>>

CloseOuter ==
  /\ outer = "open"
  /\ outer' = "closed"
  /\ UNCHANGED <<inner, decontaminated, personInside>>

Decontaminate ==
  /\ personInside
  /\ inner = "closed"
  /\ outer = "closed"
  /\ ~decontaminated
  /\ decontaminated' = TRUE
  /\ UNCHANGED <<inner, outer, personInside>>

OpenInner ==
  /\ personInside
  /\ outer = "closed"
  /\ inner = "closed"
  /\ decontaminated
  /\ inner' = "open"
  /\ UNCHANGED <<outer, decontaminated, personInside>>

ExitToLab ==
  /\ inner = "open"
  /\ personInside
  /\ personInside' = FALSE
  /\ UNCHANGED <<inner, outer, decontaminated>>

CloseInner ==
  /\ inner = "open"
  /\ inner' = "closed"
  /\ UNCHANGED <<outer, decontaminated, personInside>>

Next == OpenOuter \/ EnterChamber \/ CloseOuter \/
        Decontaminate \/ OpenInner \/ ExitToLab \/ CloseInner
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ inner \in {"open", "closed"}
  /\ outer \in {"open", "closed"}
  /\ decontaminated \in BOOLEAN
  /\ personInside \in BOOLEAN

NeverBothDoorsOpen == ~(inner = "open" /\ outer = "open")
InnerNeedsDecontamination == inner = "open" => decontaminated
=============================================================================
