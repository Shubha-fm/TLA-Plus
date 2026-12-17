-------------------- MODULE WaterTreatmentQualityGate --------------------
EXTENDS Naturals

VARIABLES filtered, tested, quality, released
vars == <<filtered, tested, quality, released>>

Init ==
  /\ filtered = FALSE
  /\ tested = FALSE
  /\ quality = "unknown"
  /\ released = FALSE

Filter ==
  /\ ~filtered
  /\ filtered' = TRUE
  /\ UNCHANGED <<tested, quality, released>>

Test(q) ==
  /\ filtered
  /\ ~tested
  /\ q \in {"pass", "fail"}
  /\ tested' = TRUE
  /\ quality' = q
  /\ UNCHANGED <<filtered, released>>

Release ==
  /\ filtered
  /\ tested
  /\ quality = "pass"
  /\ ~released
  /\ released' = TRUE
  /\ UNCHANGED <<filtered, tested, quality>>

Next == Filter \/ (\E q \in {"pass", "fail"} : Test(q)) \/ Release
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ filtered \in BOOLEAN
  /\ tested \in BOOLEAN
  /\ quality \in {"unknown", "pass", "fail"}
  /\ released \in BOOLEAN

TestingRequiresFilter == tested => filtered
ReleaseNeedsQuality ==
  released => filtered /\ tested /\ quality = "pass"
=============================================================================
