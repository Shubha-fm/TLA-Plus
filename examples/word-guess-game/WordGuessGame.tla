-------------------------- MODULE WordGuessGame --------------------------
EXTENDS Naturals, FiniteSets

Letters == {"A", "B", "C"}
Words == [1..2 -> Letters]
CONSTANT MaxAttempts
ASSUME /\ MaxAttempts \in Nat
       /\ MaxAttempts > 0

VARIABLES secret, attempt, last, correct, status
vars == <<secret, attempt, last, correct, status>>

Init ==
  /\ secret \in Words
  /\ attempt = 0
  /\ last = [i \in 1..2 |-> "-"]
  /\ correct = 0
  /\ status = "playing"

Guess(w) ==
  /\ status = "playing"
  /\ w \in Words
  /\ attempt < MaxAttempts
  /\ attempt' = attempt + 1
  /\ last' = w
  /\ correct' = Cardinality({i \in 1..2 : w[i] = secret[i]})
  /\ status' = IF w = secret THEN "won"
               ELSE IF attempt + 1 = MaxAttempts THEN "lost"
               ELSE "playing"
  /\ UNCHANGED secret

Next == \E w \in Words : Guess(w)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ secret \in Words
  /\ attempt \in 0..MaxAttempts
  /\ last \in [1..2 -> Letters \cup {"-"}]
  /\ correct \in 0..2
  /\ status \in {"playing", "won", "lost"}

WinExact == status = "won" => (last = secret /\ correct = 2)
LossAtLimit == status = "lost" => attempt = MaxAttempts
=============================================================================
