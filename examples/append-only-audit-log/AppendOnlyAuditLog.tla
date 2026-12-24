-------------------------- MODULE AppendOnlyAuditLog --------------------------
EXTENDS Naturals, Sequences

Events == {"login", "update", "logout"}
MaxEntries == 3
VARIABLES log, sealed, exported
vars == <<log, sealed, exported>>

Init ==
  /\ log = <<>>
  /\ sealed = FALSE
  /\ exported = FALSE

AppendEvent(e) ==
  /\ e \in Events
  /\ ~sealed
  /\ Len(log) < MaxEntries
  /\ log' = Append(log, e)
  /\ UNCHANGED <<sealed, exported>>

Seal ==
  /\ ~sealed
  /\ sealed' = TRUE
  /\ UNCHANGED <<log, exported>>

Export ==
  /\ sealed
  /\ ~exported
  /\ exported' = TRUE
  /\ UNCHANGED <<log, sealed>>

Next == (\E e \in Events : AppendEvent(e)) \/ Seal \/ Export
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ log \in Seq(Events)
  /\ Len(log) <= MaxEntries
  /\ sealed \in BOOLEAN
  /\ exported \in BOOLEAN

ExportRequiresSeal == exported => sealed
=============================================================================
