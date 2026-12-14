---------------------- MODULE SecureBootVerification ----------------------
EXTENDS Naturals

VARIABLES signatureChecked, integrityChecked, booted, rejected
vars == <<signatureChecked, integrityChecked, booted, rejected>>

Init ==
  /\ signatureChecked = FALSE
  /\ integrityChecked = FALSE
  /\ booted = FALSE
  /\ rejected = FALSE

VerifySignature ==
  /\ ~signatureChecked
  /\ ~rejected
  /\ signatureChecked' = TRUE
  /\ UNCHANGED <<integrityChecked, booted, rejected>>

VerifyIntegrity ==
  /\ signatureChecked
  /\ ~integrityChecked
  /\ ~rejected
  /\ integrityChecked' = TRUE
  /\ UNCHANGED <<signatureChecked, booted, rejected>>

Reject ==
  /\ ~booted
  /\ ~rejected
  /\ rejected' = TRUE
  /\ UNCHANGED <<signatureChecked, integrityChecked, booted>>

Boot ==
  /\ signatureChecked
  /\ integrityChecked
  /\ ~rejected
  /\ ~booted
  /\ booted' = TRUE
  /\ UNCHANGED <<signatureChecked, integrityChecked, rejected>>

Next == VerifySignature \/ VerifyIntegrity \/ Reject \/ Boot
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ signatureChecked \in BOOLEAN
  /\ integrityChecked \in BOOLEAN
  /\ booted \in BOOLEAN
  /\ rejected \in BOOLEAN

BootRequiresVerification ==
  booted => signatureChecked /\ integrityChecked
RejectBlocksBoot == ~(rejected /\ booted)
=============================================================================
