-------------------------- MODULE CodebreakerLockout --------------------------
EXTENDS Naturals

Codes == 0..3
Secret == 2
MaxTries == 3

VARIABLES failures, status
vars == <<failures, status>>

Init ==
  /\ failures = 0
  /\ status = "locked"

Attempt(c) ==
  /\ status = "locked"
  /\ c \in Codes
  /\ failures < MaxTries
  /\ failures' = IF c = Secret THEN failures ELSE failures + 1
  /\ status' = IF c = Secret THEN "open"
               ELSE IF failures + 1 = MaxTries
               THEN "blocked" ELSE "locked"

Next == \E c \in Codes : Attempt(c)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ failures \in 0..MaxTries
  /\ status \in {"locked", "open", "blocked"}

BlockedAtLimit == status = "blocked" => failures = MaxTries
OpenBeforeLimit == status = "open" => failures < MaxTries
=============================================================================
