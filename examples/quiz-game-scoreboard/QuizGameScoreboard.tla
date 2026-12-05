------------------------- MODULE QuizGameScoreboard -------------------------
EXTENDS Naturals, FiniteSets

Players == {"A", "B"}
Questions == {1, 2, 3}
VARIABLES answered, scores, current
vars == <<answered, scores, current>>

Init ==
  /\ answered = {}
  /\ scores = [p \in Players |-> 0]
  /\ current = "A"

Other(p) == IF p = "A" THEN "B" ELSE "A"

Answer(q, correct) ==
  /\ q \in Questions \ answered
  /\ correct \in BOOLEAN
  /\ answered' = answered \cup {q}
  /\ scores' = IF correct
              THEN [scores EXCEPT ![current] = @ + 1]
              ELSE scores
  /\ current' = Other(current)

Next == \E q \in Questions : \E correct \in BOOLEAN :
          Answer(q, correct)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ answered \subseteq Questions
  /\ scores \in [Players -> 0..3]
  /\ current \in Players

ScoreBound == scores["A"] + scores["B"] <= Cardinality(answered)
NoExtraAnswers == Cardinality(answered) <= Cardinality(Questions)
=============================================================================
