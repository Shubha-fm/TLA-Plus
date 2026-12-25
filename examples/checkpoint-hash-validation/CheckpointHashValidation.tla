--------------------- MODULE CheckpointHashValidation ---------------------
EXTENDS Naturals

Versions == 1..3
VARIABLES version, copied, checked, restored
vars == <<version, copied, checked, restored>>

Init ==
  /\ version = 1
  /\ copied = 0
  /\ checked = 0
  /\ restored = FALSE

AdvanceVersion ==
  /\ version < 3
  /\ ~restored
  /\ version' = version + 1
  /\ UNCHANGED <<copied, checked, restored>>

CopyCheckpoint ==
  /\ ~restored
  /\ copied # version
  /\ copied' = version
  /\ checked' = 0
  /\ UNCHANGED <<version, restored>>

ValidateCheckpoint ==
  /\ ~restored
  /\ copied > 0
  /\ checked # copied
  /\ checked' = copied
  /\ UNCHANGED <<version, copied, restored>>

Restore ==
  /\ ~restored
  /\ copied > 0
  /\ checked = copied
  /\ version' = copied
  /\ restored' = TRUE
  /\ UNCHANGED <<copied, checked>>

Next == AdvanceVersion \/ CopyCheckpoint \/
        ValidateCheckpoint \/ Restore
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ version \in Versions
  /\ copied \in {0} \cup Versions
  /\ checked \in {0} \cup Versions
  /\ restored \in BOOLEAN

CheckedWasCopied == checked # 0 => checked = copied
RestoreNeedsValidatedCopy ==
  restored => version = copied /\ checked = copied /\ copied > 0
=============================================================================
