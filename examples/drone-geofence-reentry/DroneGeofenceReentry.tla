----------------------- MODULE DroneGeofenceReentry -----------------------
EXTENDS Naturals

VARIABLES zone, permit, motors, landing
vars == <<zone, permit, motors, landing>>

Init ==
  /\ zone = "home"
  /\ permit = FALSE
  /\ motors = "off"
  /\ landing = TRUE

GrantPermit ==
  /\ zone = "home"
  /\ ~permit
  /\ permit' = TRUE
  /\ UNCHANGED <<zone, motors, landing>>

TakeOff ==
  /\ zone = "home"
  /\ landing
  /\ permit
  /\ motors' = "on"
  /\ landing' = FALSE
  /\ UNCHANGED <<zone, permit>>

EnterRestricted ==
  /\ motors = "on"
  /\ permit
  /\ zone = "home"
  /\ zone' = "restricted"
  /\ UNCHANGED <<permit, motors, landing>>

ReturnHome ==
  /\ motors = "on"
  /\ zone = "restricted"
  /\ zone' = "home"
  /\ UNCHANGED <<permit, motors, landing>>

Land ==
  /\ motors = "on"
  /\ zone = "home"
  /\ motors' = "off"
  /\ landing' = TRUE
  /\ UNCHANGED <<zone, permit>>

RevokePermit ==
  /\ zone = "home"
  /\ permit
  /\ permit' = FALSE
  /\ UNCHANGED <<zone, motors, landing>>

Next == GrantPermit \/ TakeOff \/ EnterRestricted \/
        ReturnHome \/ Land \/ RevokePermit
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ zone \in {"home", "restricted"}
  /\ permit \in BOOLEAN
  /\ motors \in {"on", "off"}
  /\ landing \in BOOLEAN

RestrictedRequiresPermit == zone = "restricted" => permit
LandedMotorsOff == landing => motors = "off"
FlyingMotorsOn == ~landing => motors = "on"
=============================================================================
