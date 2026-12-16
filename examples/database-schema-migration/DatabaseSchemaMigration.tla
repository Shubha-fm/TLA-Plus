---------------------- MODULE DatabaseSchemaMigration ----------------------
EXTENDS Naturals

VARIABLES schema, backup, compatible, phase
vars == <<schema, backup, compatible, phase>>

Init ==
  /\ schema = 1
  /\ backup = 0
  /\ compatible = TRUE
  /\ phase = "idle"

Backup ==
  /\ phase = "idle"
  /\ schema = 1
  /\ backup' = schema
  /\ phase' = "backedUp"
  /\ UNCHANGED <<schema, compatible>>

Migrate ==
  /\ phase = "backedUp"
  /\ backup = 1
  /\ schema' = 2
  /\ compatible' = FALSE
  /\ phase' = "testing"
  /\ UNCHANGED backup

Validate ==
  /\ phase = "testing"
  /\ compatible' = TRUE
  /\ phase' = "complete"
  /\ UNCHANGED <<schema, backup>>

Rollback ==
  /\ phase = "testing"
  /\ backup = 1
  /\ schema' = backup
  /\ compatible' = TRUE
  /\ phase' = "rolledBack"
  /\ UNCHANGED backup

Next == Backup \/ Migrate \/ Validate \/ Rollback
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ schema \in {1, 2}
  /\ backup \in {0, 1}
  /\ compatible \in BOOLEAN
  /\ phase \in {"idle", "backedUp", "testing", "complete", "rolledBack"}

MigrationHasBackup == schema = 2 => backup = 1
CompleteIsCompatible == phase = "complete" => schema = 2 /\ compatible
RollbackRestoresSchema == phase = "rolledBack" => schema = 1 /\ compatible
=============================================================================
