------------------------- MODULE VersionedCacheRead -------------------------
EXTENDS Naturals

MaxVersion == 3
VARIABLES sourceVersion, cachedVersion, lastRead
vars == <<sourceVersion, cachedVersion, lastRead>>

Init ==
  /\ sourceVersion = 0
  /\ cachedVersion = -1
  /\ lastRead = -1

UpdateSource ==
  /\ sourceVersion < MaxVersion
  /\ sourceVersion' = sourceVersion + 1
  /\ cachedVersion' = -1
  /\ UNCHANGED lastRead

RefreshCache ==
  /\ cachedVersion # sourceVersion
  /\ cachedVersion' = sourceVersion
  /\ UNCHANGED <<sourceVersion, lastRead>>

Read ==
  /\ cachedVersion = sourceVersion
  /\ lastRead' = sourceVersion
  /\ UNCHANGED <<sourceVersion, cachedVersion>>

Next == UpdateSource \/ RefreshCache \/ Read
Spec == Init /\ [][Next]_vars

TypeOK ==
  /\ sourceVersion \in 0..MaxVersion
  /\ cachedVersion \in {-1} \cup (0..MaxVersion)
  /\ lastRead \in {-1} \cup (0..MaxVersion)

NoFutureReads == lastRead <= sourceVersion
CacheNotAhead == cachedVersion <= sourceVersion
=============================================================================
