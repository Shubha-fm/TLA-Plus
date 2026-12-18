-------------------------- MODULE MultiTenantQuota --------------------------
EXTENDS Naturals

Tenants == {"alpha", "beta"}
MaxPerTenant == 2
GlobalCapacity == 3
VARIABLES allocation, free
vars == <<allocation, free>>

Init ==
  /\ allocation = [t \in Tenants |-> 0]
  /\ free = GlobalCapacity

Acquire(t) ==
  /\ t \in Tenants
  /\ allocation[t] < MaxPerTenant
  /\ free > 0
  /\ allocation' = [allocation EXCEPT ![t] = @ + 1]
  /\ free' = free - 1

Release(t) ==
  /\ t \in Tenants
  /\ allocation[t] > 0
  /\ allocation' = [allocation EXCEPT ![t] = @ - 1]
  /\ free' = free + 1

Next ==
  \/ \E t \in Tenants : Acquire(t)
  \/ \E t \in Tenants : Release(t)

Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ allocation \in [Tenants -> 0..MaxPerTenant]
  /\ free \in 0..GlobalCapacity

CapacityConserved ==
  allocation["alpha"] + allocation["beta"] + free = GlobalCapacity
TenantLimits ==
  \A t \in Tenants : allocation[t] <= MaxPerTenant
=============================================================================
