------------------------- MODULE AIEvaluationFreeze -------------------------
EXTENDS Naturals

MaxRevision == 3
VARIABLES revision, evaluation, frozen, released
vars == <<revision, evaluation, frozen, released>>

Init ==
  /\ revision = 1
  /\ evaluation = 0
  /\ frozen = 0
  /\ released = FALSE

Revise ==
  /\ ~released
  /\ frozen = 0
  /\ revision < MaxRevision
  /\ revision' = revision + 1
  /\ evaluation' = 0
  /\ UNCHANGED <<frozen, released>>

Evaluate ==
  /\ ~released
  /\ frozen = 0
  /\ evaluation # revision
  /\ evaluation' = revision
  /\ UNCHANGED <<revision, frozen, released>>

Freeze ==
  /\ ~released
  /\ frozen = 0
  /\ evaluation = revision
  /\ frozen' = revision
  /\ UNCHANGED <<revision, evaluation, released>>

Release ==
  /\ ~released
  /\ frozen = revision
  /\ evaluation = revision
  /\ released' = TRUE
  /\ UNCHANGED <<revision, evaluation, frozen>>

Next == Revise \/ Evaluate \/ Freeze \/ Release
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ revision \in 1..MaxRevision
  /\ evaluation \in 0..MaxRevision
  /\ frozen \in 0..MaxRevision
  /\ released \in BOOLEAN

FrozenIsEvaluated == frozen # 0 => frozen = evaluation
ReleasedIsFrozenAndEvaluated ==
  released => frozen = revision /\ evaluation = revision
=============================================================================
