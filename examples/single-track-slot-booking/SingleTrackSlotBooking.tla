---------------------- MODULE SingleTrackSlotBooking ----------------------
EXTENDS Naturals

Trains == {"A", "B"}
Slots == 1..3
VARIABLES bookings, occupied
vars == <<bookings, occupied>>

Init ==
  /\ bookings = [t \in Trains |-> 0]
  /\ occupied = {}

Book(t,s) ==
  /\ t \in Trains
  /\ s \in Slots \ occupied
  /\ bookings[t] = 0
  /\ bookings' = [bookings EXCEPT ![t] = s]
  /\ occupied' = occupied \cup {s}

Cancel(t) ==
  /\ t \in Trains
  /\ bookings[t] \in Slots
  /\ occupied' = occupied \ {bookings[t]}
  /\ bookings' = [bookings EXCEPT ![t] = 0]

Next ==
  \/ \E t \in Trains : \E s \in Slots : Book(t,s)
  \/ \E t \in Trains : Cancel(t)
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ bookings \in [Trains -> {0} \cup Slots]
  /\ occupied \subseteq Slots

UniqueSlots ==
  bookings["A"] = 0 \/ bookings["B"] = 0 \/
  bookings["A"] # bookings["B"]

OccupiedMatchesBookings ==
  occupied = {s \in Slots : \E t \in Trains : bookings[t] = s}
=============================================================================
