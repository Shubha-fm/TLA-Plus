----------------------- MODULE APISchemaCompatibility -----------------------
EXTENDS Naturals

MaxVersion == 3
VARIABLES clientVersion, serverVersion, supported, requestServed
vars == <<clientVersion, serverVersion, supported, requestServed>>

Init ==
  /\ clientVersion = 1
  /\ serverVersion = 1
  /\ supported = TRUE
  /\ requestServed = FALSE

UpgradeServer ==
  /\ ~requestServed
  /\ serverVersion < MaxVersion
  /\ serverVersion' = serverVersion + 1
  /\ supported' = (clientVersion >= serverVersion' - 1)
  /\ UNCHANGED <<clientVersion, requestServed>>

UpgradeClient ==
  /\ ~requestServed
  /\ clientVersion < serverVersion
  /\ clientVersion' = clientVersion + 1
  /\ supported' = (clientVersion' >= serverVersion - 1)
  /\ UNCHANGED <<serverVersion, requestServed>>

ServeRequest ==
  /\ ~requestServed
  /\ supported
  /\ requestServed' = TRUE
  /\ UNCHANGED <<clientVersion, serverVersion, supported>>

Next == UpgradeServer \/ UpgradeClient \/ ServeRequest
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ clientVersion \in 1..MaxVersion
  /\ serverVersion \in 1..MaxVersion
  /\ supported \in BOOLEAN
  /\ requestServed \in BOOLEAN

ClientNeverAhead == clientVersion <= serverVersion
SupportMatchesVersions == supported = (clientVersion >= serverVersion - 1)
ServeOnlyCompatible == requestServed => supported
=============================================================================
