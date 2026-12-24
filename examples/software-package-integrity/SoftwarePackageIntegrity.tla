---------------------- MODULE SoftwarePackageIntegrity ----------------------
EXTENDS Naturals

VARIABLES downloaded, checksumOK, signatureOK, installed, rejected
vars == <<downloaded, checksumOK, signatureOK, installed, rejected>>

Init ==
  /\ downloaded = FALSE
  /\ checksumOK = FALSE
  /\ signatureOK = FALSE
  /\ installed = FALSE
  /\ rejected = FALSE

Download ==
  /\ ~downloaded
  /\ downloaded' = TRUE
  /\ UNCHANGED <<checksumOK, signatureOK, installed, rejected>>

CheckChecksum ==
  /\ downloaded
  /\ ~rejected
  /\ ~checksumOK
  /\ checksumOK' = TRUE
  /\ UNCHANGED <<downloaded, signatureOK, installed, rejected>>

CheckSignature ==
  /\ downloaded
  /\ checksumOK
  /\ ~rejected
  /\ ~signatureOK
  /\ signatureOK' = TRUE
  /\ UNCHANGED <<downloaded, checksumOK, installed, rejected>>

Reject ==
  /\ downloaded
  /\ ~installed
  /\ ~rejected
  /\ rejected' = TRUE
  /\ UNCHANGED <<downloaded, checksumOK, signatureOK, installed>>

Install ==
  /\ downloaded
  /\ checksumOK
  /\ signatureOK
  /\ ~rejected
  /\ ~installed
  /\ installed' = TRUE
  /\ UNCHANGED <<downloaded, checksumOK, signatureOK, rejected>>

Next == Download \/ CheckChecksum \/ CheckSignature \/ Reject \/ Install
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ downloaded \in BOOLEAN
  /\ checksumOK \in BOOLEAN
  /\ signatureOK \in BOOLEAN
  /\ installed \in BOOLEAN
  /\ rejected \in BOOLEAN

InstallRequiresChecks ==
  installed => downloaded /\ checksumOK /\ signatureOK
RejectExcludesInstall == rejected => ~installed
SignatureAfterChecksum == signatureOK => checksumOK
=============================================================================
