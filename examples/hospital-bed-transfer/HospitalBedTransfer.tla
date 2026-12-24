------------------------ MODULE HospitalBedTransfer ------------------------
EXTENDS Naturals, FiniteSets

Patients == {"p1", "p2", "p3"}
Beds == {"b1", "b2"}
VARIABLES assignment, discharged
vars == <<assignment, discharged>>

Init ==
  /\ assignment = [p \in Patients |-> "none"]
  /\ discharged = {}

Admit(p,b) ==
  /\ p \in Patients \ discharged
  /\ b \in Beds
  /\ assignment[p] = "none"
  /\ \A q \in Patients : assignment[q] # b
  /\ assignment' = [assignment EXCEPT ![p] = b]
  /\ UNCHANGED discharged

Transfer(p,b) ==
  /\ p \in Patients \ discharged
  /\ b \in Beds
  /\ assignment[p] \in Beds
  /\ assignment[p] # b
  /\ \A q \in Patients : assignment[q] # b
  /\ assignment' = [assignment EXCEPT ![p] = b]
  /\ UNCHANGED discharged

Discharge(p) ==
  /\ p \in Patients \ discharged
  /\ assignment[p] \in Beds
  /\ assignment' = [assignment EXCEPT ![p] = "none"]
  /\ discharged' = discharged \cup {p}

Next ==
  \/ \E p \in Patients : \E b \in Beds : Admit(p,b)
  \/ \E p \in Patients : \E b \in Beds : Transfer(p,b)
  \/ \E p \in Patients : Discharge(p)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ assignment \in [Patients -> Beds \cup {"none"}]
  /\ discharged \subseteq Patients

NoDoubleBookedBeds ==
  \A p \in Patients : \A q \in Patients :
    (p # q /\ assignment[p] \in Beds) => assignment[p] # assignment[q]

DischargedHaveNoBed ==
  \A p \in discharged : assignment[p] = "none"
=============================================================================
