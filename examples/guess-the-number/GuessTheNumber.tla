------------------------ MODULE GuessTheNumber ------------------------
EXTENDS Naturals

Values == 1..4
CONSTANT MaxGuesses
ASSUME /\ MaxGuesses \in Nat
       /\ MaxGuesses > 0

VARIABLES target, attempts, status, feedback
vars == <<target, attempts, status, feedback>>

Init ==
  /\ target \in Values
  /\ attempts = 0
  /\ status = "playing"
  /\ feedback = "none"

Guess(n) ==
  /\ status = "playing"
  /\ n \in Values
  /\ attempts < MaxGuesses
  /\ attempts' = attempts + 1
  /\ feedback' = IF n = target THEN "correct"
                  ELSE IF n < target THEN "higher" ELSE "lower"
  /\ status' = IF n = target THEN "won"
               ELSE IF attempts + 1 = MaxGuesses THEN "lost"
               ELSE "playing"
  /\ UNCHANGED target

Next == \E n \in Values : Guess(n)
Spec == Init /\ [][Next]_vars

TypeOK == /\ target \in Values
          /\ attempts \in 0..MaxGuesses
          /\ status \in {"playing", "won", "lost"}
          /\ feedback \in {"none", "correct", "higher", "lower"}
WinHasCorrectFeedback == status = "won" => feedback = "correct"
LossUsesAllGuesses == status = "lost" => attempts = MaxGuesses
=============================================================================
