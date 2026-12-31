---------------------- MODULE SecureDataEscrowRelease ----------------------
EXTENDS Naturals, FiniteSets

Approvers == {"legal", "security", "owner"}
VARIABLES deposited, approvals, deadlinePassed, released, cancelled
vars == <<deposited, approvals, deadlinePassed, released, cancelled>>

Init ==
  /\ deposited = FALSE
  /\ approvals = {}
  /\ deadlinePassed = FALSE
  /\ released = FALSE
  /\ cancelled = FALSE

Deposit ==
  /\ ~deposited
  /\ ~cancelled
  /\ deposited' = TRUE
  /\ UNCHANGED <<approvals, deadlinePassed, released, cancelled>>

Approve(a) ==
  /\ a \in Approvers \ approvals
  /\ deposited
  /\ ~deadlinePassed
  /\ ~released
  /\ ~cancelled
  /\ approvals' = approvals \cup {a}
  /\ UNCHANGED <<deposited, deadlinePassed, released, cancelled>>

Expire ==
  /\ ~deadlinePassed
  /\ ~released
  /\ deadlinePassed' = TRUE
  /\ UNCHANGED <<deposited, approvals, released, cancelled>>

Release ==
  /\ deposited
  /\ approvals = Approvers
  /\ ~deadlinePassed
  /\ ~released
  /\ ~cancelled
  /\ released' = TRUE
  /\ UNCHANGED <<deposited, approvals, deadlinePassed, cancelled>>

Cancel ==
  /\ ~released
  /\ ~cancelled
  /\ cancelled' = TRUE
  /\ UNCHANGED <<deposited, approvals, deadlinePassed, released>>

Next == Deposit \/ (\E a \in Approvers : Approve(a)) \/
        Expire \/ Release \/ Cancel

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ deposited \in BOOLEAN
  /\ approvals \subseteq Approvers
  /\ deadlinePassed \in BOOLEAN
  /\ released \in BOOLEAN
  /\ cancelled \in BOOLEAN

ApprovalRequiresDeposit == approvals # {} => deposited
ReleaseRequiresUnanimity ==
  released => deposited /\ approvals = Approvers /\ ~deadlinePassed
CancelExcludesRelease == cancelled => ~released
=============================================================================
