---------------------- MODULE FirmwareAttestationGate ----------------------
EXTENDS Naturals

Versions == 1..2
VARIABLES installed, attested, serviceEnabled
vars == <<installed, attested, serviceEnabled>>

Init ==
  /\ installed = 1
  /\ attested = 0
  /\ serviceEnabled = FALSE

Attest ==
  /\ ~serviceEnabled
  /\ attested # installed
  /\ attested' = installed
  /\ UNCHANGED <<installed, serviceEnabled>>

EnableService ==
  /\ ~serviceEnabled
  /\ attested = installed
  /\ serviceEnabled' = TRUE
  /\ UNCHANGED <<installed, attested>>

DisableService ==
  /\ serviceEnabled
  /\ serviceEnabled' = FALSE
  /\ UNCHANGED <<installed, attested>>

UpdateFirmware ==
  /\ ~serviceEnabled
  /\ installed = 1
  /\ installed' = 2
  /\ attested' = 0
  /\ UNCHANGED serviceEnabled

Next == Attest \/ EnableService \/ DisableService \/ UpdateFirmware

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ installed \in Versions
  /\ attested \in {0} \cup Versions
  /\ serviceEnabled \in BOOLEAN

ServiceNeedsCurrentAttestation ==
  serviceEnabled => attested = installed
NoFutureAttestation == attested <= installed
=============================================================================
