----------------------- MODULE MedicationAllergyInterlock -----------------------
EXTENDS Naturals

VARIABLES allergyChecked, allergic, prescribed, administered
vars == <<allergyChecked, allergic, prescribed, administered>>

Init ==
  /\ allergyChecked = FALSE
  /\ allergic = FALSE
  /\ prescribed = FALSE
  /\ administered = FALSE

Screen(a) ==
  /\ ~allergyChecked
  /\ a \in BOOLEAN
  /\ allergyChecked' = TRUE
  /\ allergic' = a
  /\ UNCHANGED <<prescribed, administered>>

Prescribe ==
  /\ allergyChecked
  /\ ~allergic
  /\ ~prescribed
  /\ prescribed' = TRUE
  /\ UNCHANGED <<allergyChecked, allergic, administered>>

Administer ==
  /\ allergyChecked
  /\ ~allergic
  /\ prescribed
  /\ ~administered
  /\ administered' = TRUE
  /\ UNCHANGED <<allergyChecked, allergic, prescribed>>

Next == (\E a \in BOOLEAN : Screen(a)) \/ Prescribe \/ Administer
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ allergyChecked \in BOOLEAN
  /\ allergic \in BOOLEAN
  /\ prescribed \in BOOLEAN
  /\ administered \in BOOLEAN

NoAllergicAdministration == administered => ~allergic
AdministrationRequiresScreen ==
  administered => allergyChecked /\ prescribed
PrescriptionRequiresClearance == prescribed => allergyChecked /\ ~allergic
=============================================================================
