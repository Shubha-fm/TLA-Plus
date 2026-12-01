--------------------------- MODULE WaterJugPuzzle ---------------------------
EXTENDS Naturals

VARIABLES small, large
vars == <<small, large>>

SmallCapacity == 3
LargeCapacity == 5

Init == /\ small = 0
        /\ large = 0

FillSmall == /\ small < SmallCapacity
             /\ small' = SmallCapacity
             /\ UNCHANGED large

FillLarge == /\ large < LargeCapacity
             /\ large' = LargeCapacity
             /\ UNCHANGED small

EmptySmall == /\ small > 0
              /\ small' = 0
              /\ UNCHANGED large

EmptyLarge == /\ large > 0
              /\ large' = 0
              /\ UNCHANGED small

PourSmallToLarge ==
  /\ small > 0
  /\ large < LargeCapacity
  /\ LET amount == Min(small, LargeCapacity - large)
     IN /\ small' = small - amount
        /\ large' = large + amount

PourLargeToSmall ==
  /\ large > 0
  /\ small < SmallCapacity
  /\ LET amount == Min(large, SmallCapacity - small)
     IN /\ large' = large - amount
        /\ small' = small + amount

Min(a, b) == IF a < b THEN a ELSE b

Next == FillSmall \/ FillLarge \/ EmptySmall \/ EmptyLarge \/
        PourSmallToLarge \/ PourLargeToSmall
Spec == Init /\ [][Next]_vars

TypeOK == /\ small \in 0..SmallCapacity
          /\ large \in 0..LargeCapacity
CapacitySafe == /\ small <= SmallCapacity
                /\ large <= LargeCapacity
Goal == large = 4
=============================================================================
