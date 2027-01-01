# TLA+ Specifications and Examples

A growing collection of educational [TLA+](https://lamport.azurewebsites.net/tla/tla.html) specifications with finite TLC model configurations. Examples cover sequential state machines, concurrency, communication, queues, and invariants.

This repository focuses on **writing TLA+ specifications**. Model-checking algorithms and implementations belong in the separate [Model-Checking](https://github.com/Shubha-fm/Model-Checking) repository.

## Requirements

- Java 11 or newer
- `tla2tools.jar` from the [official TLA+ release page](https://github.com/tlaplus/tlaplus/releases)
- Optional: [TLA+ VS Code extension](https://marketplace.visualstudio.com/items?itemName=alygin.vscode-tlaplus)

## Example catalog

| # | Directory | Module | Purpose | TLC invariants |
|---|---|---|---|---|
| 1 | [counter](examples/counter) | `Counter` | Increment and reset a bounded counter | `TypeOK` |
| 2 | [mutex](examples/mutex) | `Mutex` | Mutual exclusion between two processes | `TypeOK`, `MutualExclusion` |
| 3 | [producer-consumer](examples/producer-consumer) | `ProducerConsumer` | Count buffered items produced and consumed | `TypeOK` |
| 4 | [traffic-light](examples/traffic-light) | `TrafficLight` | Cycle through traffic signal states | `TypeOK` |
| 5 | [token-ring](examples/token-ring) | `TokenRing` | Pass a token around a circular network | `TypeOK` |
| 6 | [bank-transfer](examples/bank-transfer) | `BankTransfer` | Transfer units between two balances | `TypeOK`, `Conservation` |
| 7 | [simple-queue](examples/simple-queue) | `SimpleQueue` | Enqueue and dequeue identical jobs in a bounded FIFO queue | `TypeOK` |
| 8 | [vending-machine](examples/vending-machine) | `VendingMachine` | Accept coins, dispense stock, and refund | `TypeOK` |
| 9 | [elevator](examples/elevator) | `Elevator` | Move between floors with door interlocks | `TypeOK` |
| 10 | [request-reply](examples/request-reply) | `RequestReply` | Client request and server response | `TypeOK`, `ReplyHasRequester` |
| 11 | [two-phase-commit](examples/two-phase-commit) | `TwoPhaseCommit` | Abstract two-participant voting and commit | `TypeOK`, `DisjointVotes`, `CommitOnlyOnUnanimity` |
| 12 | [bounded-retry](examples/bounded-retry) | `BoundedRetry` | Retry a pending operation up to a configured limit | `TypeOK`, `NoPrematureFailure` |
| 13 | [dining-philosophers](examples/dining-philosophers) | `DiningPhilosophers` | Atomic acquisition and release of adjacent forks | `TypeOK`, `NoAdjacentEating`, `ForkAccounting` |
| 14 | [leader-election](examples/leader-election) | `LeaderElection` | Elect highest active node and model failures | `TypeOK`, `LeaderActive` |
| 15 | [counting-semaphore](examples/counting-semaphore) | `CountingSemaphore` | Restrict concurrent client resource ownership | `TypeOK`, `CapacityBound` |
| 16 | [railway-crossing](examples/railway-crossing) | `RailwayCrossing` | Protect a single track crossing with a gate | `TypeOK`, `CrossingProtected` |
| 17 | [readers-writers](examples/readers-writers) | `ReadersWriters` | Allow concurrent readers and exclusive writer | `TypeOK`, `ExclusiveWrite` |
| 18 | [message-channel](examples/message-channel) | `MessageChannel` | Send and receive messages through a bounded FIFO channel | `TypeOK`, `Bounded` |
| 19 | [distributed-lock](examples/distributed-lock) | `DistributedLock` | Grant one atomic lock owner at a time | `TypeOK` |
| 20 | [cache-invalidation](examples/cache-invalidation) | `CacheInvalidation` | Invalidate stale cache data after source updates | `TypeOK`, `NoStaleValidCache` |
| 21 | [sensor-alarm](examples/sensor-alarm) | `SensorAlarm` | Trigger an alarm according to a sensor threshold | `TypeOK`, `AlarmCorrect` |
| 22 | [intersection-controller](examples/intersection-controller) | `IntersectionController` | Coordinate two traffic directions | `TypeOK`, `NoConflictingGreens` |
| 23 | [parking-lot](examples/parking-lot) | `ParkingLot` | Track parking occupancy with vehicle identities | `TypeOK`, `CapacitySafe` |
| 24 | [rate-limiter](examples/rate-limiter) | `RateLimiter` | Restrict accepted requests per abstract window | `TypeOK`, `WithinLimit` |
| 25 | [job-scheduler](examples/job-scheduler) | `JobScheduler` | Schedule one job at a time while preserving job ownership | `TypeOK`, `AtMostOneRunning`, `NoLostJobs`, `DisjointStates` |
| 26 | [access-control](examples/access-control) | `AccessControl` | Grant and revoke authorization for an active session | `TypeOK`, `OnlyAuthorizedSession` |
| 27 | [backup-recovery](examples/backup-recovery) | `BackupRecovery` | Model versioned backup, crashes, and recovery | `TypeOK`, `BackupNotAhead` |
| 28 | [handshake-protocol](examples/handshake-protocol) | `HandshakeProtocol` | Three-step client-server handshake and disconnect | `TypeOK`, `ConnectionAgreement` |
| 29 | [inventory-order](examples/inventory-order) | `InventoryOrder` | Reserve, cancel, and ship inventory | `TypeOK`, `StockConserved` |
| 30 | [battery-controller](examples/battery-controller) | `BatteryController` | Charging and consumption with capacity interlock | `TypeOK`, `NeverChargeWhenFull` |
| 31 | [replica-sync](examples/replica-sync) | `ReplicaSync` | Primary writes and replica synchronization | `TypeOK`, `ReplicaNotAhead`, `SyncAccurate` |
| 32 | [pedestrian-crossing](examples/pedestrian-crossing) | `PedestrianCrossing` | Coordinate pedestrian and vehicle signals | `TypeOK`, `NoVehiclePedestrianConflict` |
| 33 | [thermostat](examples/thermostat) | `Thermostat` | Heat and cool within a bounded temperature range | `TypeOK`, `HeaterPolicy` |
| 34 | [quorum-approval](examples/quorum-approval) | `QuorumApproval` | Gather three votes and require a quorum of two | `TypeOK`, `NoDoubleVoting`, `DecisionJustified` |
| 35 | [bounded-pipeline](examples/bounded-pipeline) | `BoundedPipeline` | Transfer jobs through a one-at-a-time processing stage | `TypeOK`, `Conservation` |
| 36 | [file-locking](examples/file-locking) | `FileLocking` | Permit shared readers or a single exclusive writer | `TypeOK`, `ExclusiveWriter` |
| 37 | [deployment-rollback](examples/deployment-rollback) | `DeploymentRollback` | Stage candidate deployment and roll back on failure | `TypeOK`, `ActiveNotAhead`, `RollbackPreservesActive` |
| 38 | [circuit-breaker](examples/circuit-breaker) | `CircuitBreaker` | Open a service circuit after repeated failures and probe recovery | `TypeOK`, `OpenAfterLimit` |
| 39 | [rover-obstacle](examples/rover-obstacle) | `RoverObstacle` | Halt rover motion when an obstacle is detected | `TypeOK`, `StopOnObstacle`, `NoOverrun` |
| 40 | [lease-manager](examples/lease-manager) | `LeaseManager` | Acquire, renew, release, and expire an exclusive lease | `TypeOK`, `LeaseConsistency` |
| 41 | [watchdog-monitor](examples/watchdog-monitor) | `WatchdogMonitor` | Track heartbeats and raise an alarm at a timeout | `TypeOK`, `AlarmAtTimeout` |
| 42 | [round-robin-scheduler](examples/round-robin-scheduler) | `RoundRobinScheduler` | Cycle through a finite set of tasks | `TypeOK` |
| 43 | [payment-escrow](examples/payment-escrow) | `PaymentEscrow` | Deposit, release, or refund an escrow payment | `TypeOK`, `Conservation`, `NoDoubleSettlement` |
| 44 | [api-idempotency](examples/api-idempotency) | `ApiIdempotency` | Process each request ID at most once | `TypeOK`, `AtMostOnce` |
| 45 | [emergency-stop](examples/emergency-stop) | `EmergencyStop` | Latch an emergency stop until reset and restart | `TypeOK`, `StoppedOnEmergency` |
| 46 | [bounded-broadcast](examples/bounded-broadcast) | `BoundedBroadcast` | Publish once and track delivery to three recipients | `TypeOK`, `OnlyAfterPublish` |
| 47 | [satellite-separation](examples/satellite-separation) | `SatelliteSeparation` | Allow bounded moves only when separation remains safe | `TypeOK`, `SafeSeparation` |
| 48 | [railway-platform](examples/railway-platform) | `RailwayPlatform` | Track platform occupancy and train accounting | `TypeOK`, `PlatformCapacity`, `TrainAccounting` |
| 49 | [transaction-commit](examples/transaction-commit) | `TransactionCommit` | Prepare, commit, abort, and reset a bounded transaction | `TypeOK`, `PreparedHasPending` |
| 50 | [dual-sensor-gate](examples/dual-sensor-gate) | `DualSensorGate` | Open only if both sensor conditions hold | `TypeOK`, `OnlyOpenOnAgreement` |
| 51 | [bounded-event-log](examples/bounded-event-log) | `BoundedEventLog` | Append or clear events in a bounded log | `TypeOK`, `WithinCapacity` |
| 52 | [drone-geofence](examples/drone-geofence) | `DroneGeofence` | Move a drone within a one-dimensional boundary | `TypeOK`, `InsideGeofence` |
| 53 | [two-factor-auth](examples/two-factor-auth) | `TwoFactorAuth` | Require both password and one-time-code checks before granting access | `TypeOK`, `AccessRequiresBoth` |
| 54 | [water-tank](examples/water-tank) | `WaterTank` | Control a bounded tank with an automatic full-level valve closure | `TypeOK`, `NoOverflow`, `ClosedAtFull` |
| 55 | [resource-allocation](examples/resource-allocation) | `ResourceAllocation` | Allocate two exclusive resources to clients | `TypeOK`, `OneResourcePerClient` |
| 56 | [firmware-update](examples/firmware-update) | `FirmwareUpdate` | Download, verify, install, or cancel a firmware candidate | `TypeOK`, `NoDowngrade`, `PendingIsNewer` |
| 57 | [train-signal](examples/train-signal) | `TrainSignal` | Keep an occupied rail block protected by a red signal | `TypeOK`, `OccupiedImpliesRed` |
| 58 | [charging-station](examples/charging-station) | `ChargingStation` | Allocate a limited number of charging ports to vehicles | `TypeOK`, `PortBound` |
| 59 | [railway-switch](examples/railway-switch) | `RailwaySwitch` | Select, lock, and unlock a route for one passing train | `TypeOK`, `TrainRequiresLock` |
| 60 | [feature-rollout](examples/feature-rollout) | `FeatureRollout` | Enable staged releases and disable on detected failure | `TypeOK`, `NoEnableWhenUnhealthy` |
| 61 | [warehouse-robot](examples/warehouse-robot) | `WarehouseRobot` | Move and carry a single item along a bounded aisle | `TypeOK` |
| 62 | [medical-triage-queue](examples/medical-triage-queue) | `MedicalTriageQueue` | Account for patients through waiting, treating, and completed states | `TypeOK`, `OneAtATime`, `NoLostPatients` |
| 63 | [spacecraft-command-gate](examples/spacecraft-command-gate) | `SpacecraftCommandGate` | Release a command only after a safe assessment | `TypeOK`, `SafeRelease`, `NoUnassessedSafe` |
| 64 | [railway-route-reservation](examples/railway-route-reservation) | `RailwayRouteReservation` | Reserve, occupy, and release a single rail route | `TypeOK`, `EntryRequiresReservation` |
| 65 | [approval-workflow](examples/approval-workflow) | `ApprovalWorkflow` | Require two independent approvals for release | `TypeOK`, `OnlyFullyApproved` |
| 66 | [checkpoint-recovery](examples/checkpoint-recovery) | `CheckpointRecovery` | Save a checkpoint and recover after an abstract failure | `TypeOK`, `CheckpointNotAhead` |
| 67 | [packet-acknowledgement](examples/packet-acknowledgement) | `PacketAcknowledgement` | Model sending, retries, acknowledgements, and giving up | `TypeOK`, `FailureAtLimit` |
| 68 | [object-isolation](examples/object-isolation) | `ObjectIsolation` | Track assessments and revisions for two independent objects | `TypeOK`, `AssessmentNotFuture` |
| 69 | [satellite-maneuver-approval](examples/satellite-maneuver-approval) | `SatelliteManeuverApproval` | Require a fresh, safe assessment before releasing a maneuver | `TypeOK`, `FreshSafeRelease` |
| 70 | [dependency-scheduler](examples/dependency-scheduler) | `DependencyScheduler` | Enforce prepare-before-build and build-before-test | `TypeOK`, `BuildRequiresPrepare`, `TestRequiresBuild` |
| 71 | [elevator-emergency-recall](examples/elevator-emergency-recall) | `ElevatorEmergencyRecall` | Restrict emergency door opening to the ground floor | `TypeOK`, `EmergencyDoorGround` |
| 72 | [bounded-message-dedup](examples/bounded-message-dedup) | `BoundedMessageDedup` | Record received messages and apply each identity at most once | `TypeOK`, `OnlyReceivedApplied` |
| 73 | [shared-corridor](examples/shared-corridor) | `SharedCorridor` | Coordinate two robots accessing one shared corridor | `TypeOK`, `ExclusiveCorridor` |
| 74 | [sensor-majority-vote](examples/sensor-majority-vote) | `SensorMajorityVote` | Resolve a three-sensor vote by a two-sensor majority | `TypeOK`, `DisjointReports`, `MajorityJustified` |
| 75 | [satellite-contact-window](examples/satellite-contact-window) | `SatelliteContactWindow` | Track bounded packet transfer during contact windows | `TypeOK`, `PacketConservation` |
| 76 | [permission-revocation](examples/permission-revocation) | `PermissionRevocation` | Revoke authorization and invalidate active sessions | `TypeOK`, `AuthorizedSession` |
| 77 | [traffic-incident-control](examples/traffic-incident-control) | `TrafficIncidentControl` | Close an incident lane and control its signal | `TypeOK`, `IncidentBlocksTraffic`, `GreenOnlyWhenOpen` |
| 78 | [spacecraft-safe-mode](examples/spacecraft-safe-mode) | `SpacecraftSafeMode` | Operate a bounded-energy spacecraft with a protective safe mode | `TypeOK`, `PayloadOffInSafeMode` |
| 79 | [quorum-configuration](examples/quorum-configuration) | `QuorumConfiguration` | Commit a configuration once two of three nodes acknowledge | `TypeOK`, `CommitHasQuorum` |
| 80 | [robot-battery-return](examples/robot-battery-return) | `RobotBatteryReturn` | Track outbound travel and retained battery for the journey home | `TypeOK`, `EnoughEnergyToReturn` |
| 81 | [atomic-file-replace](examples/atomic-file-replace) | `AtomicFileReplace` | Stage, commit, or abort a bounded file version | `TypeOK`, `StagedNotOlder` |
| 82 | [bounded-worker-pool](examples/bounded-worker-pool) | `BoundedWorkerPool` | Assign three jobs to a capacity-limited worker pool | `TypeOK`, `PoolCapacity`, `JobPartition` |
| 83 | [tic-tac-toe](examples/tic-tac-toe) | `TicTacToe` | Two-player marks on a 3-by-3 board; moves stop after a win | `TypeOK`, `NoDoubleWinner` |
| 84 | [nim-game](examples/nim-game) | `NimGame` | Remove one or two stones per turn and assign the winner | `TypeOK`, `WinnerOnlyAtZero` |
| 85 | [maze-escape](examples/maze-escape) | `MazeEscape` | Traverse bounded rooms, avoid a wall, and reach the exit | `TypeOK`, `AvoidWalls`, `EscapeAtExit` |
| 86 | [rock-paper-scissors](examples/rock-paper-scissors) | `RockPaperScissors` | Choose moves and reveal a rule-consistent result | `TypeOK`, `ResultConsistent` |
| 87 | [treasure-hunt](examples/treasure-hunt) | `TreasureHunt` | Collect a key, pass a gate, and reach treasure | `TypeOK`, `KeyBeforeTreasure`, `TreasureAtGoal` |
| 88 | [monty-hall-game](examples/monty-hall-game) | `MontyHallGame` | Choose a prize door, reveal a goat door, and stay or switch | `TypeOK`, `HostNeverShowsPrize`, `HostNeverShowsChoice`, `ValidFinalChoice` |
| 89 | [river-crossing-puzzle](examples/river-crossing-puzzle) | `RiverCrossingPuzzle` | Transport a wolf, goat, and cabbage without unsafe unattended pairs | `TypeOK`, `NeverLeavePreyUnprotected`, `CompletionMeansAllAcross` |
| 90 | [connect-three-game](examples/connect-three-game) | `ConnectThreeGame` | Drop alternating marks into a 3-by-3 gravity board | `TypeOK`, `NoTwoWinners`, `Gravity` |
| 91 | [dice-race-game](examples/dice-race-game) | `DiceRaceGame` | Alternate bounded dice steps toward a finish line | `TypeOK`, `WinnerReachedGoal` |
| 92 | [tower-of-hanoi](examples/tower-of-hanoi) | `TowerOfHanoi` | Move three ordered discs between pegs in up to seven moves | `TypeOK`, `MovedWithinBudget` |
| 93 | [lights-out-puzzle](examples/lights-out-puzzle) | `LightsOutPuzzle` | Toggle a 2-by-2 light grid with a limited number of presses | `TypeOK`, `PressLimit` |
| 94 | [mastermind-mini](examples/mastermind-mini) | `MastermindMini` | Guess a two-peg secret within a bounded number of attempts | `TypeOK`, `WinRequiresMatch`, `NoGuessBeforeAttempt` |
| 95 | [sliding-tile-puzzle](examples/sliding-tile-puzzle) | `SlidingTilePuzzle` | Slide numbered tiles into the empty cell without losing pieces | `TypeOK`, `TilePreservation` |
| 96 | [memory-pair-game](examples/memory-pair-game) | `MemoryPairGame` | Reveal cards and collect matching symbol pairs | `TypeOK`, `SecondRequiresFirst`, `MatchedInPairs`, `NoRepeatedSelection` |
| 97 | [simon-sequence-game](examples/simon-sequence-game) | `SimonSequenceGame` | Repeat a three-color sequence and track win/loss state | `TypeOK`, `WinMeansComplete`, `PlayingNotComplete` |
| 98 | [minesweeper-mini](examples/minesweeper-mini) | `MinesweeperMini` | Reveal safe tiles and stop after victory or mine detection | `TypeOK`, `WinRevealsSafeCells`, `LossRevealsMine` |
| 99 | [coin-collection-race](examples/coin-collection-race) | `CoinCollectionRace` | Alternate coin picks between two players without losing coins | `TypeOK`, `CoinConservation` |
| 100 | [dungeon-key-door](examples/dungeon-key-door) | `DungeonKeyDoor` | Unlock a dungeon door only after obtaining its key | `TypeOK`, `DoorNeedsKey`, `ExitNeedsOpenDoor` |
| 101 | [guess-the-number](examples/guess-the-number) | `GuessTheNumber` | Provide higher/lower feedback within bounded attempts | `TypeOK`, `WinHasCorrectFeedback`, `LossUsesAllGuesses` |
| 102 | [bridge-crossing-torch](examples/bridge-crossing-torch) | `BridgeCrossingTorch` | Carry a torch across a bridge with at most two people per crossing | `TypeOK`, `TorchWithSomeone` |
| 103 | [mini-battleship](examples/mini-battleship) | `MiniBattleship` | Fire at a four-cell board with a hidden two-cell ship | `TypeOK`, `HitsExactlyShotShips`, `NoDuplicateShots` |
| 104 | [mini-blackjack](examples/mini-blackjack) | `MiniBlackjack` | Draw bounded card values and stand or bust | `TypeOK`, `BustExceedsLimit`, `PlayingBelowLimit` |
| 105 | [cellular-automaton](examples/cellular-automaton) | `CellularAutomaton` | Evolve a five-cell binary automaton using neighbor counts | `TypeOK`, `BoundedGeneration` |
| 106 | [sokoban-mini](examples/sokoban-mini) | `SokobanMini` | Move a player and push one crate along a five-cell corridor | `TypeOK`, `NoOverlap` |
| 107 | [turn-based-arena](examples/turn-based-arena) | `TurnBasedArena` | Alternate attacks until a player has zero health | `TypeOK`, `WinnerDefeatedOpponent`, `NoDoubleKnockout` |
| 108 | [mini-sudoku](examples/mini-sudoku) | `MiniSudoku` | Fill a two-by-two number grid without duplicate values per row or column | `TypeOK`, `RowsUnique`, `ColumnsUnique` |
| 109 | [card-draft-game](examples/card-draft-game) | `CardDraftGame` | Alternate drafting of three cards without losing or duplicating cards | `TypeOK`, `CardConservation`, `NoDuplicateOwnership` |
| 110 | [word-guess-game](examples/word-guess-game) | `WordGuessGame` | Guess a two-letter word with a bounded number of attempts | `TypeOK`, `WinExact`, `LossAtLimit` |
| 111 | [checkpoint-race-game](examples/checkpoint-race-game) | `CheckpointRaceGame` | Alternate racing steps with mandatory checkpoint completion | `TypeOK`, `CheckpointBeforeWin` |
| 112 | [multiplayer-game-lobby](examples/multiplayer-game-lobby) | `MultiplayerGameLobby` | Join, ready up, leave, and start a match when all players are ready | `TypeOK`, `OnlyJoinedReady`, `StartNeedsReady` |
| 113 | [water-jug-puzzle](examples/water-jug-puzzle) | `WaterJugPuzzle` | Measure four units using jugs of capacity three and five | `TypeOK`, `CapacitySafe` |
| 114 | [knight-move-puzzle](examples/knight-move-puzzle) | `KnightMovePuzzle` | Move a knight on a four-by-four board without revisiting squares | `TypeOK`, `CurrentSquareVisited`, `NoRepeatedSquares` |
| 115 | [capture-the-flag-mini](examples/capture-the-flag-mini) | `CaptureTheFlagMini` | Carry an opposing flag home on a one-dimensional map | `TypeOK`, `WinnerCarriedFlag`, `WinnerAtHome` |
| 116 | [sealed-bid-auction](examples/sealed-bid-auction) | `SealedBidAuction` | Submit bids from three players and award to a highest bid | `TypeOK`, `WinnerHasTopBid`, `AwardOnlyAfterBids` |
| 117 | [cooperative-door-puzzle](examples/cooperative-door-puzzle) | `CooperativeDoorPuzzle` | Require two switches to unlock a door and allow escape | `TypeOK`, `EscapeRequiresOpen`, `OpenedWithBothPressed` |
| 118 | [chess-pawn-race](examples/chess-pawn-race) | `ChessPawnRace` | Alternate pawn advances toward promotion on a short track | `TypeOK`, `WinnerAtPromotion` |
| 119 | [potion-crafting-game](examples/potion-crafting-game) | `PotionCraftingGame` | Collect ingredients and craft a potion with required materials | `TypeOK`, `CraftConsumesIngredients` |
| 120 | [escape-room-combination](examples/escape-room-combination) | `EscapeRoomCombination` | Solve a three-dial combination to unlock an escape door | `TypeOK`, `OpenedOnlyWithCode`, `EscapeRequiresOpen` |
| 121 | [atomic-item-trade](examples/atomic-item-trade) | `AtomicItemTrade` | Require both players to agree before swapping two items | `TypeOK`, `ItemConservation`, `ExclusiveOwnership`, `TradeRequiresBothOffers` |
| 122 | [portal-maze-game](examples/portal-maze-game) | `PortalMazeGame` | Navigate a blocked corridor using a one-time portal | `TypeOK`, `AvoidWalls`, `FinishAtExit`, `BeyondWallNeedsPortal` |
| 123 | [laser-mirror-puzzle](examples/laser-mirror-puzzle) | `LaserMirrorPuzzle` | Align two mirrors before firing a beam to open a door | `TypeOK`, `DoorNeedsBothMirrors`, `NoDoorBeforeFiring` |
| 124 | [cooperative-bridge-build](examples/cooperative-bridge-build) | `CooperativeBridgeBuild` | Require two players to build a bridge before crossing | `TypeOK`, `CrossingNeedsBridge`, `BridgeNeedsBothPlanks` |
| 125 | [turn-based-healing-arena](examples/turn-based-healing-arena) | `TurnBasedHealingArena` | Alternate attacks and healing in a bounded two-player battle | `TypeOK`, `WinnerDefeatsOpponent`, `NoMutualDefeat` |
| 126 | [marketplace-item-trade](examples/marketplace-item-trade) | `MarketplaceItemTrade` | Atomically buy an item while conserving a fixed coin total | `TypeOK`, `CoinConservation`, `SoldMeansBuyerOwns` |
| 127 | [codebreaker-lockout](examples/codebreaker-lockout) | `CodebreakerLockout` | Unlock a code or block access after three failed guesses | `TypeOK`, `BlockedAtLimit`, `OpenBeforeLimit` |
| 128 | [nonogram-mini](examples/nonogram-mini) | `NonogramMini` | Fill a two-by-two picture grid while respecting row and column clue limits | `TypeOK`, `ClueBound` |
| 129 | [domino-chain-game](examples/domino-chain-game) | `DominoChainGame` | Connect three domino tiles by matching endpoints | `TypeOK`, `NoRepeatedTile` |
| 130 | [survival-camp-game](examples/survival-camp-game) | `SurvivalCampGame` | Forage, eat, and build a shelter within bounded resources | `TypeOK`, `ResourcesNonnegative` |
| 131 | [team-quest-voting](examples/team-quest-voting) | `TeamQuestVoting` | Decide a three-player quest by majority without duplicate voting | `TypeOK`, `NoDoubleVoting`, `ApprovalHasMajority`, `ClosedMeansAllVoted` |
| 132 | [keycard-access-puzzle](examples/keycard-access-puzzle) | `KeycardAccessPuzzle` | Collect two keycards and unlock doors in sequence | `TypeOK`, `RedDoorRequiresCard`, `BlueDoorRequiresCard`, `EscapeRequiresDoors` |
| 133 | [trap-disarm-puzzle](examples/trap-disarm-puzzle) | `TrapDisarmPuzzle` | Collect the necessary clue and tool before disarming a trap and escaping | `TypeOK`, `DisarmNeedsPreparation`, `SafeExit` |
| 134 | [turn-based-shop-game](examples/turn-based-shop-game) | `TurnBasedShopGame` | Alternate item purchases using bounded coins and stock | `TypeOK`, `ItemConservation`, `NoNegativeCoins` |
| 135 | [rescue-rover-mission](examples/rescue-rover-mission) | `RescueRoverMission` | Rescue a target and return on a limited battery budget | `TypeOK`, `EnoughBatteryToReturn`, `MissionCompletedSafely` |
| 136 | [treasure-weight-limit](examples/treasure-weight-limit) | `TreasureWeightLimit` | Pick and deposit treasure while respecting a carrying limit | `TypeOK`, `WithinCapacity`, `NoDuplicateOwnership` |
| 137 | [quiz-game-scoreboard](examples/quiz-game-scoreboard) | `QuizGameScoreboard` | Alternate quiz answers while maintaining a bounded scoreboard | `TypeOK`, `ScoreBound`, `NoExtraAnswers` |
| 138 | [robot-soccer-mini](examples/robot-soccer-mini) | `RobotSoccerMini` | Model two-team ball possession, passing, and scoring | `TypeOK`, `ScoreBound` |
| 139 | [submarine-oxygen-quest](examples/submarine-oxygen-quest) | `SubmarineOxygenQuest` | Collect a deep-water artifact while reserving oxygen to surface | `TypeOK`, `EnoughOxygenToAscend`, `MissionSuccess` |
| 140 | [cooperative-pressure-plates](examples/cooperative-pressure-plates) | `CooperativePressurePlates` | Open an escape gate when both players occupy pressure plates | `TypeOK`, `BothPlatesNeeded`, `EscapeNeedsOpen` |
| 141 | [asteroid-mining-mission](examples/asteroid-mining-mission) | `AsteroidMiningMission` | Mine bounded cargo while retaining fuel to return to base | `TypeOK`, `FuelForReturn`, `CargoBound` |
| 142 | [puzzle-box-sequence](examples/puzzle-box-sequence) | `PuzzleBoxSequence` | Unlock a box with the required three-button sequence | `TypeOK`, `OpenRequiresSequence` |
| 143 | [chess-clock](examples/chess-clock) | `ChessClock` | Alternate chess-clock turns with bounded time and timeout decisions | `TypeOK`, `WinnerByTimeout` |
| 144 | [robot-parcel-handoff](examples/robot-parcel-handoff) | `RobotParcelHandoff` | Transfer a parcel from one robot to another and deliver it | `TypeOK`, `NoLostParcel`, `DeliveryAtDestination` |
| 145 | [cooperative-bomb-defusal](examples/cooperative-bomb-defusal) | `CooperativeBombDefusal` | Require both players to approve before disarming a timed puzzle | `TypeOK`, `DisarmNeedsBoth`, `ExpiryAtZero`, `DisarmedBeforeExpiry` |
| 146 | [race-pit-stop](examples/race-pit-stop) | `RacePitStop` | Complete a four-lap race with tire wear and a pit stop | `TypeOK`, `FinishRequiresStop`, `FinishAtLastLap` |
| 147 | [museum-heist-alarm](examples/museum-heist-alarm) | `MuseumHeistAlarm` | Check whether active security devices trigger an alarm | `TypeOK`, `NoFalseAlarm`, `UndetectedRequiresBoth` |
| 148 | [space-station-airlock](examples/space-station-airlock) | `SpaceStationAirlock` | Coordinate airlock doors and chamber pressure in a space station | `TypeOK`, `NoBothDoorsOpen`, `InnerRequiresPressure`, `OuterRequiresVacuum` |
| 149 | [laser-tag-round](examples/laser-tag-round) | `LaserTagRound` | Track alternating turns, ammunition, hits and round completion | `TypeOK`, `FinishedMeansTwoHits`, `HitBudget` |
| 150 | [drone-delivery-checkpoints](examples/drone-delivery-checkpoints) | `DroneDeliveryCheckpoints` | Visit delivery checkpoints while reserving battery for the return trip | `TypeOK`, `DeliveryAfterCheckpoints`, `EnoughBatteryToReturn` |
| 151 | [turn-based-spell-duel](examples/turn-based-spell-duel) | `TurnBasedSpellDuel` | Exchange spells and recharge mana in a bounded two-player duel | `TypeOK`, `WinnerDefeatsOpponent`, `NoNegativeMana` |
| 152 | [escape-lab-power-grid](examples/escape-lab-power-grid) | `EscapeLabPowerGrid` | Activate three power circuits before unlocking a laboratory exit | `TypeOK`, `UnlockRequiresAllCircuits`, `EscapeRequiresUnlock` |
| 153 | [airport-runway-clearance](examples/airport-runway-clearance) | `AirportRunwayClearance` | Grant, occupy, and release one runway for two aircraft | `TypeOK`, `OccupancyRequiresClearance`, `NoRepeatLanding` |
| 154 | [distributed-barrier](examples/distributed-barrier) | `DistributedBarrier` | Synchronize three workers at a shared barrier | `TypeOK`, `AllArrivedBeforeRelease` |
| 155 | [api-key-rotation](examples/api-key-rotation) | `ApiKeyRotation` | Prepare, activate, and abort bounded key-version changes | `TypeOK`, `PendingIsNextVersion`, `IdleHasNoPending` |
| 156 | [parcel-locker](examples/parcel-locker) | `ParcelLocker` | Require access-code issuance before single-parcel retrieval | `TypeOK`, `CollectedRequiresCode`, `NoPrematureIssue`, `RetrievedMeansEmpty` |
| 157 | [turnstile-ticket-validation](examples/turnstile-ticket-validation) | `TurnstileTicketValidation` | Validate and consume tickets through a single turnstile | `TypeOK`, `UsedTicketsValidated`, `OpenGateValidated` |
| 158 | [reversible-lane-control](examples/reversible-lane-control) | `ReversibleLaneControl` | Reverse a traffic lane only after clearing it of vehicles | `TypeOK`, `EmptyBeforeReversal` |
| 159 | [ci-release-gate](examples/ci-release-gate) | `CIReleaseGate` | Require fresh test and scan completion before software release | `TypeOK`, `ReleaseNeedsChecks` |
| 160 | [library-book-loans](examples/library-book-loans) | `LibraryBookLoans` | Borrow and return two books while tracking each reader's outstanding count | `TypeOK`, `CountMatchesHolders` |
| 161 | [telemetry-ack-tracker](examples/telemetry-ack-tracker) | `TelemetryAckTracker` | Transmit three packets and acknowledge only transmitted messages | `TypeOK`, `AcksRequireTransmission`, `NoQueuedTransmission`, `PacketAccounting` |
| 162 | [cold-chain-delivery](examples/cold-chain-delivery) | `ColdChainDelivery` | Prevent acceptance of shipments after temperature compromise | `TypeOK`, `NeverAcceptCompromised`, `DeliveredAtDestination` |
| 163 | [microgrid-load-shedding](examples/microgrid-load-shedding) | `MicrogridLoadShedding` | Maintain critical supply and shed loads within a fixed generation limit | `TypeOK`, `WithinCapacity`, `NoLoadWithoutSupply`, `CriticalPriority` |
| 164 | [two-person-command-authorization](examples/two-person-command-authorization) | `TwoPersonCommandAuthorization` | Require both operators to approve the current command revision | `TypeOK`, `ExecutedWithTwoApprovals`, `NoStaleApprovals` |
| 165 | [container-health-rollback](examples/container-health-rollback) | `ContainerHealthRollback` | Promote a healthy container candidate or discard an unhealthy one | `TypeOK`, `StableHasNoCandidate`, `TestingHasNewCandidate` |
| 166 | [shared-charging-queue](examples/shared-charging-queue) | `SharedChargingQueue` | Assign three vehicles to one charging point without duplication | `TypeOK`, `NoDuplicateVehicle`, `VehicleAccounting` |
| 167 | [space-debris-alert-gate](examples/space-debris-alert-gate) | `SpaceDebrisAlertGate` | Gate spacecraft maneuver commands on risk assessment and approval | `TypeOK`, `ApprovalRequiresRisk`, `NoUnapprovedManeuver` |
| 168 | [train-door-departure](examples/train-door-departure) | `TrainDoorDeparture` | Interlock train motion with door closure and platform clearance | `TypeOK`, `DoorsClosedInMotion`, `ClearanceInMotion` |
| 169 | [sensor-failover-control](examples/sensor-failover-control) | `SensorFailoverControl` | Select a healthy primary or backup sensor, or enter shutdown | `TypeOK`, `ActiveSensorHealthy`, `ShutdownWhenNoActive` |
| 170 | [cancellable-job-queue](examples/cancellable-job-queue) | `CancellableJobQueue` | Start, finish, or cancel three jobs without duplication or loss | `TypeOK`, `DisjointTerminalStates`, `NoDuplicateJobs`, `AllJobsAccounted` |
| 171 | [qkd-basis-sifting](examples/qkd-basis-sifting) | `QKDBasisSifting` | Announce and sift a three-position QKD basis sequence | `TypeOK`, `SiftOnlyMatchingBases`, `SiftRequiresAnnouncement` |
| 172 | [data-consent-gate](examples/data-consent-gate) | `DataConsentGate` | Gate bounded data access behind explicit consent and a session | `TypeOK`, `SessionRequiresConsent`, `BoundedReadCount` |
| 173 | [emergency-intersection-preemption](examples/emergency-intersection-preemption) | `EmergencyIntersectionPreemption` | Clear traffic signals before granting emergency priority | `TypeOK`, `ClearingAllRed`, `PriorityRequiresEmergency`, `NoEWWithoutPriority` |
| 174 | [versioned-cache-read](examples/versioned-cache-read) | `VersionedCacheRead` | Invalidate cache on source updates and refresh before reading | `TypeOK`, `NoFutureReads`, `CacheNotAhead` |
| 175 | [secure-boot-verification](examples/secure-boot-verification) | `SecureBootVerification` | Boot only after signature and integrity verification | `TypeOK`, `BootRequiresVerification`, `RejectBlocksBoot` |
| 176 | [evacuation-shelter-capacity](examples/evacuation-shelter-capacity) | `EvacuationShelterCapacity` | Admit and discharge people without exceeding shelter capacity | `TypeOK`, `ShelterCapacity`, `NoDuplicatePersons`, `EveryoneAccounted` |
| 177 | [replicated-log-commit](examples/replicated-log-commit) | `ReplicatedLogCommit` | Require two acknowledgements before committing a log index | `TypeOK`, `CommitNeedsQuorum` |
| 178 | [ai-inference-safety-gate](examples/ai-inference-safety-gate) | `AIInferenceSafetyGate` | Accept only high-confidence safe predictions and route uncertain outcomes | `TypeOK`, `AcceptedOnlyWhenSafe`, `RejectedOnlyAfterReview`, `EscalatedWhenUncertain` |
| 179 | [quantum-teleportation-handshake](examples/quantum-teleportation-handshake) | `QuantumTeleportationHandshake` | Sequence entanglement, measurement, classical bits, and correction | `TypeOK`, `MeasurementNeedsPair`, `CorrectionNeedsBits`, `CompletionNeedsCorrection` |
| 180 | [privacy-deletion-workflow](examples/privacy-deletion-workflow) | `PrivacyDeletionWorkflow` | Delete records from three logical stores before confirming completion | `TypeOK`, `NoEraseWithoutRequest`, `ConfirmRequiresAllStores`, `ConfirmRequiresRequest` |
| 181 | [robot-tool-lease](examples/robot-tool-lease) | `RobotToolLease` | Lease one shared tool to two robots with bounded expiration | `TypeOK`, `NoLeaseWithoutTime`, `NoCompletedOwner` |
| 182 | [flood-gate-controller](examples/flood-gate-controller) | `FloodGateController` | Coordinate water-level changes, gate opening, and alarms | `TypeOK`, `HighWaterOpensGate`, `HighWaterRaisesAlarm`, `NoSpuriousAlarm` |
| 183 | [infusion-pump-interlock](examples/infusion-pump-interlock) | `InfusionPumpInterlock` | Gate bounded infusion delivery on prescription, door closure, and alarm state | `TypeOK`, `RunNeedsInterlocks`, `DoseBound` |
| 184 | [ai-model-release-approval](examples/ai-model-release-approval) | `AIModelReleaseApproval` | Require current safety and fairness check flags plus review before deployment | `TypeOK`, `ApprovalBeforeDeploy`, `ReviewRequiresChecks` |
| 185 | [database-schema-migration](examples/database-schema-migration) | `DatabaseSchemaMigration` | Back up, migrate, validate, or roll back a two-version schema | `TypeOK`, `MigrationHasBackup`, `CompleteIsCompatible`, `RollbackRestoresSchema` |
| 186 | [elevator-overload-interlock](examples/elevator-overload-interlock) | `ElevatorOverloadInterlock` | Bound passenger count and close elevator doors before movement | `TypeOK`, `SafeCapacity`, `DoorClosedWhileMoving` |
| 187 | [atomic-artifact-publishing](examples/atomic-artifact-publishing) | `AtomicArtifactPublishing` | Validate paper, code, and results before publishing as a single set | `TypeOK`, `ValidationRequiresStaging`, `AtomicPublication`, `PublishedOnlyAfterChecks`, `AbortDoesNotPublish` |
| 188 | [canary-deployment-monitor](examples/canary-deployment-monitor) | `CanaryDeploymentMonitor` | Promote a canary release only after two checks, or roll back on failure | `TypeOK`, `PromotionRequiresChecks`, `RollbackIsTerminal` |
| 189 | [rescue-team-dispatch](examples/rescue-team-dispatch) | `RescueTeamDispatch` | Assign two teams to calls without duplicate dispatch or reassignment of resolved calls | `TypeOK`, `ExclusiveDispatch`, `NoResolvedAssignment` |
| 190 | [federated-round-quorum](examples/federated-round-quorum) | `FederatedRoundQuorum` | Collect client updates and aggregate only when a two-client quorum is reached | `TypeOK`, `AggregateNeedsQuorum` |
| 191 | [satellite-telemetry-freshness](examples/satellite-telemetry-freshness) | `SatelliteTelemetryFreshness` | Send a satellite command only with recent telemetry | `TypeOK`, `NoFutureSample`, `FreshCommand` |
| 192 | [water-treatment-quality-gate](examples/water-treatment-quality-gate) | `WaterTreatmentQualityGate` | Release treated water only after filtration and a passing quality test | `TypeOK`, `TestingRequiresFilter`, `ReleaseNeedsQuality` |
| 193 | [autonomous-vehicle-fallback](examples/autonomous-vehicle-fallback) | `AutonomousVehicleFallback` | Enter a braked fallback mode on hazard detection | `TypeOK`, `HazardForcesFallback`, `FallbackHasBrake`, `AutonomyExcludesHazard` |
| 194 | [data-pipeline-lineage](examples/data-pipeline-lineage) | `DataPipelineLineage` | Preserve provenance across ingestion, validation, transformation, and publishing | `TypeOK`, `LineagePreserved` |
| 195 | [railway-maintenance-lockout](examples/railway-maintenance-lockout) | `RailwayMaintenanceLockout` | Exclude train occupancy and permissive signals during track maintenance | `TypeOK`, `MaintenanceExcludesTrains`, `MaintenanceBlocksSignal`, `TrainOccupancyStopsSignal` |
| 196 | [payment-refund-once](examples/payment-refund-once) | `PaymentRefundOnce` | Refund charged payments at most once and conserve outstanding balance | `TypeOK`, `OnlyChargedRefunded`, `BalanceMatchesOutstanding` |
| 197 | [ml-drift-response](examples/ml-drift-response) | `MLDriftResponse` | Gate replacement-model deployment after a drift event on testing and approval | `TypeOK`, `DeploymentNeedsApproval`, `ApprovalNeedsTesting` |
| 198 | [ai-human-override](examples/ai-human-override) | `AIHumanOverride` | Require explicit human approval before executing a proposed AI action | `TypeOK`, `ExecutionNeedsApproval`, `VetoPreventsExecution` |
| 199 | [multi-tenant-quota](examples/multi-tenant-quota) | `MultiTenantQuota` | Bound concurrent resource allocations by tenant and global capacity | `TypeOK`, `CapacityConserved`, `TenantLimits` |
| 200 | [satellite-payload-power](examples/satellite-payload-power) | `SatellitePayloadPower` | Protect spacecraft power reserves and disable payloads during eclipse | `TypeOK`, `ReserveProtected`, `NoPayloadInEclipse`, `PoweredPayload` |
| 201 | [one-person-one-ballot](examples/one-person-one-ballot) | `OnePersonOneBallot` | Record one ballot per voter and keep candidate tallies consistent | `TypeOK`, `TallyMatchesVotes`, `AtMostOnePerVoter` |
| 202 | [firmware-attestation-gate](examples/firmware-attestation-gate) | `FirmwareAttestationGate` | Require current-version firmware attestation before service activation | `TypeOK`, `ServiceNeedsCurrentAttestation`, `NoFutureAttestation` |
| 203 | [aircraft-fuel-reserve](examples/aircraft-fuel-reserve) | `AircraftFuelReserve` | Preserve an aircraft fuel reserve during bounded flight steps | `TypeOK`, `FuelReserve`, `ArrivalRequiresLanding`, `FlightRequiresReserve` |
| 204 | [data-retention-legal-hold](examples/data-retention-legal-hold) | `DataRetentionLegalHold` | Delete expired records only when legal holds have been released | `TypeOK`, `NoHeldRecordDeleted`, `StorageAccounting`, `DeletionRequiresExpiry` |
| 205 | [service-dependency-startup](examples/service-dependency-startup) | `ServiceDependencyStartup` | Start and stop database, API, and frontend services in dependency order | `TypeOK`, `DependenciesSatisfied`, `DisjointServiceStates` |
| 206 | [robot-narrow-passage](examples/robot-narrow-passage) | `RobotNarrowPassage` | Coordinate two robots through a single-occupancy corridor | `TypeOK`, `ExclusiveOccupancy`, `NoDuplicateVisits`, `EveryRobotAccounted` |
| 207 | [bounded-retry-backoff](examples/bounded-retry-backoff) | `BoundedRetryBackoff` | Bound request attempts and require logical time before retries | `TypeOK`, `FailureAtLimit`, `SuccessAfterAttempt`, `NoOverRetry` |
| 208 | [access-token-expiry](examples/access-token-expiry) | `AccessTokenExpiry` | Issue, use, expire, and revoke bounded access tokens | `TypeOK`, `ActiveTokenNotExpired`, `BoundedAccesses` |
| 209 | [distributed-snapshot-cut](examples/distributed-snapshot-cut) | `DistributedSnapshotCut` | Record a two-node snapshot after bounded sends and receives | `TypeOK`, `NoPhantomDelivery`, `CompleteNeedsBothRecords` |
| 210 | [railway-axle-counter](examples/railway-axle-counter) | `RailwayAxleCounter` | Interlock track signals using bounded axle entry and exit counts | `TypeOK`, `NoMoreExitsThanEntries`, `ClearSignalOnlyWhenEmpty` |
| 211 | [dual-channel-actuator](examples/dual-channel-actuator) | `DualChannelActuator` | Require two independent channel approvals and support emergency shutdown | `TypeOK`, `ActivationNeedsBoth`, `EmergencyForcesOff` |
| 212 | [experiment-artifact-release](examples/experiment-artifact-release) | `ExperimentArtifactRelease` | Save and verify code, configuration, and results before release | `TypeOK`, `OnlySavedArtifactsVerified`, `ReleaseNeedsAllChecks` |
| 213 | [medical-sample-custody](examples/medical-sample-custody) | `MedicalSampleCustody` | Seal, transport, receive, and test a sample through a bounded custody workflow | `TypeOK`, `SealedInTransit`, `LabReceptionLogged`, `TestingRequiresCustody` |
| 214 | [single-use-password-reset](examples/single-use-password-reset) | `SingleUsePasswordReset` | Issue and consume a bounded, expiring one-use password-reset token | `TypeOK`, `ValidNotExpired`, `UsedCannotBeValid`, `ChangeRequiresUse` |
| 215 | [warehouse-recall-quarantine](examples/warehouse-recall-quarantine) | `WarehouseRecallQuarantine` | Quarantine or dispose of recalled batches without shipping them | `TypeOK`, `NoRecalledShipments`, `NoStockedShipments` |
| 216 | [robot-zone-reservation](examples/robot-zone-reservation) | `RobotZoneReservation` | Coordinate three robots through a single-reservation zone | `TypeOK`, `NoDuplicateRobot`, `AllRobotsAccounted` |
| 217 | [flood-sensor-voting-gate](examples/flood-sensor-voting-gate) | `FloodSensorVotingGate` | Open a flood-control gate after a two-sensor vote and absent manual lock | `TypeOK`, `OpeningRequiresQuorum`, `LockPreventsOpening` |
| 218 | [transactional-outbox](examples/transactional-outbox) | `TransactionalOutbox` | Stage, commit and publish bounded order events in order | `TypeOK`, `NoUncommittedPublish`, `CommitRequiresPrepare` |
| 219 | [railway-obstacle-interlock](examples/railway-obstacle-interlock) | `RailwayObstacleInterlock` | Apply brakes and stop motion on obstacle detection | `TypeOK`, `ObstacleStopsMovement`, `ObstacleEngagesBrake`, `NoMovementWithBrake` |
| 220 | [service-secret-rollover](examples/service-secret-rollover) | `ServiceSecretRollover` | Coordinate versioned secret rollout after acknowledgements from three services | `TypeOK`, `NoOrphanAcks`, `PendingIsNewVersion` |
| 221 | [research-consent-withdrawal](examples/research-consent-withdrawal) | `ResearchConsentWithdrawal` | Collect data only from consenting, non-withdrawn participants | `TypeOK`, `CollectionNeedsPriorConsent`, `WithdrawalNeedsPriorConsent` |
| 222 | [digital-twin-sync-gate](examples/digital-twin-sync-gate) | `DigitalTwinSyncGate` | Issue a bounded command only after synchronizing the digital-twin revision | `TypeOK`, `TwinNeverAhead`, `CommandNeedsFreshTwin` |
| 223 | [software-package-integrity](examples/software-package-integrity) | `SoftwarePackageIntegrity` | Require package checksum and signature checks before installation | `TypeOK`, `InstallRequiresChecks`, `RejectExcludesInstall`, `SignatureAfterChecksum` |
| 224 | [robot-battery-thermal-guard](examples/robot-battery-thermal-guard) | `RobotBatteryThermalGuard` | Stop robotic charging when overheated and maintain charge limits | `TypeOK`, `NoHotCharging`, `NoChargingDuringStop`, `NoOvercharge` |
| 225 | [time-limited-quorum-approval](examples/time-limited-quorum-approval) | `TimeLimitedQuorumApproval` | Require two distinct approvals before a bounded deadline | `TypeOK`, `AcceptanceHasQuorum`, `AcceptedBeforeDeadline`, `ExpiredAtDeadline` |
| 226 | [hospital-bed-transfer](examples/hospital-bed-transfer) | `HospitalBedTransfer` | Admit, transfer, and discharge three patients across two beds | `TypeOK`, `NoDoubleBookedBeds`, `DischargedHaveNoBed` |
| 227 | [append-only-audit-log](examples/append-only-audit-log) | `AppendOnlyAuditLog` | Append at most three audit events and seal before export | `TypeOK`, `ExportRequiresSeal` |
| 228 | [drone-geofence-reentry](examples/drone-geofence-reentry) | `DroneGeofenceReentry` | Authorize restricted-zone entry and enforce landed motor shutdown | `TypeOK`, `RestrictedRequiresPermit`, `LandedMotorsOff`, `FlyingMotorsOn` |
| 229 | [satellite-uplink-sequence](examples/satellite-uplink-sequence) | `SatelliteUplinkSequence` | Send and acknowledge three ordered uplink commands | `TypeOK`, `MonotonicAcknowledgements`, `PendingMatchesExpected` |
| 230 | [read-replica-freshness](examples/read-replica-freshness) | `ReadReplicaFreshness` | Replicate primary database versions and gate strict reads on synchronization | `TypeOK`, `ReplicaNeverAhead`, `ReadNeverFromFuture` |
| 231 | [stairwell-evacuation-flow](examples/stairwell-evacuation-flow) | `StairwellEvacuationFlow` | Coordinate three evacuees through a capacity-limited stairwell | `TypeOK`, `StairwellCapacity`, `DisjointPositions`, `PeopleAccounted` |
| 232 | [dataset-version-freeze](examples/dataset-version-freeze) | `DatasetVersionFreeze` | Validate and freeze a dataset revision before training | `TypeOK`, `FrozenVersionValidated`, `TrainingUsesFrozenData` |
| 233 | [ml-inference-budget](examples/ml-inference-budget) | `MLInferenceBudget` | Bound inference requests and apply a risk-triggered request guard | `TypeOK`, `CallsWithinBudget`, `ServedEqualsCalls` |
| 234 | [fenced-job-ownership](examples/fenced-job-ownership) | `FencedJobOwnership` | Give job owners increasing epochs and require a matching token for completion | `TypeOK`, `OwnerHasEpoch`, `CompletionHasOwner` |
| 235 | [laboratory-containment-door](examples/laboratory-containment-door) | `LaboratoryContainmentDoor` | Interlock a laboratory airlock and require decontamination before opening the inner door | `TypeOK`, `NeverBothDoorsOpen`, `InnerNeedsDecontamination` |
| 236 | [ev-charger-fault-isolation](examples/ev-charger-fault-isolation) | `EVChargerFaultIsolation` | Enforce a disconnected contactor after charging faults | `TypeOK`, `FaultIsolatesPower`, `PowerRequiresPlug` |
| 237 | [checkpoint-hash-validation](examples/checkpoint-hash-validation) | `CheckpointHashValidation` | Restore only a checkpoint marked as validated for the copied version | `TypeOK`, `CheckedWasCopied`, `RestoreNeedsValidatedCopy` |
| 238 | [quantum-key-lifecycle](examples/quantum-key-lifecycle) | `QuantumKeyLifecycle` | Generate, authenticate, consume, and revoke a symbolic key | `TypeOK`, `AuthenticatedOnlyIfGenerated`, `ConsumedOnlyIfAuthenticated`, `RevocationRequiresGeneration` |
| 239 | [satellite-conjunction-approval](examples/satellite-conjunction-approval) | `SatelliteConjunctionApproval` | Require a high-risk assessment and approval before a maneuver | `TypeOK`, `ApprovalNeedsHighRisk`, `ManeuverNeedsApproval`, `CancellationPreventsManeuver` |
| 240 | [ci-supply-chain-attestation](examples/ci-supply-chain-attestation) | `CISupplyChainAttestation` | Gate release on completed tests, inventory, and a signing step | `TypeOK`, `SignedNeedsChecks`, `ReleaseNeedsSignature` |
| 241 | [robot-payload-weight-check](examples/robot-payload-weight-check) | `RobotPayloadWeightCheck` | Keep payload weight within capacity and require inspection before movement | `TypeOK`, `BoundedLoad`, `MovementRequiresInspection`, `AlarmStopsMovement` |
| 242 | [hospital-oxygen-reserve](examples/hospital-oxygen-reserve) | `HospitalOxygenReserve` | Enforce a symbolic oxygen reserve and stop therapy on alarm | `TypeOK`, `OxygenReserveProtected`, `TherapyNeedsReserve`, `AlarmStopsTherapy` |
| 243 | [privacy-budget-accountant](examples/privacy-budget-accountant) | `PrivacyBudgetAccountant` | Charge each query at most once against a bounded abstract privacy budget | `TypeOK`, `NoDoubleAccounting`, `BudgetConservation`, `WithinBudget` |
| 244 | [rail-platform-screen-doors](examples/rail-platform-screen-doors) | `RailPlatformScreenDoors` | Open platform doors only while an aligned train is stopped at the platform | `TypeOK`, `OpenOnlyWhenSafe`, `AbsenceClosesDoors`, `AlignmentNeedsTrain` |
| 245 | [idempotent-webhook-ledger](examples/idempotent-webhook-ledger) | `IdempotentWebhookLedger` | Process repeated webhook deliveries with one logical side effect per event | `TypeOK`, `ProcessingRequiresReceipt`, `ExactlyOneEffectPerProcessedEvent` |
| 246 | [microgrid-islanding-interlock](examples/microgrid-islanding-interlock) | `MicrogridIslandingInterlock` | Isolate failed grid connections before energizing local supply | `TypeOK`, `NoBackfeed`, `GridModeNeedsHealthyGrid`, `FailedGridIsolated` |
| 247 | [ai-evaluation-freeze](examples/ai-evaluation-freeze) | `AIEvaluationFreeze` | Freeze an evaluated AI model revision before release | `TypeOK`, `FrozenIsEvaluated`, `ReleasedIsFrozenAndEvaluated` |
| 248 | [tls-certificate-renewal](examples/tls-certificate-renewal) | `TLSCertificateRenewal` | Renew an expiring symbolic TLS certificate while gating service availability | `TypeOK`, `ServiceHasValidCertificate`, `CheckedCandidatePresent` |
| 249 | [forklift-load-interlock](examples/forklift-load-interlock) | `ForkliftLoadInterlock` | Block forklift motion until a load is secured and pedestrians have left | `TypeOK`, `MovementRequiresSecuredLoad`, `PedestrianStopsMovement`, `LoadBound` |
| 250 | [reservoir-pump-dry-run](examples/reservoir-pump-dry-run) | `ReservoirPumpDryRun` | Stop a reservoir pump when water reaches zero and enforce fault alarms | `TypeOK`, `NoDryRunning`, `EmptyPumpOff`, `AlarmStopsPump` |
| 251 | [replicated-write-quorum](examples/replicated-write-quorum) | `ReplicatedWriteQuorum` | Commit a symbolic write only after two distinct replica acknowledgements | `TypeOK`, `CommitNeedsQuorum`, `AcknowledgementsNeedPrepare`, `CommitAbortExclusive` |
| 252 | [single-track-slot-booking](examples/single-track-slot-booking) | `SingleTrackSlotBooking` | Reserve distinct time slots for two trains on a single track | `TypeOK`, `UniqueSlots`, `OccupiedMatchesBookings` |
| 253 | [railway-approach-locking](examples/railway-approach-locking) | `RailwayApproachLocking` | Reserve and lock points before a train approaches and release after passage | `TypeOK`, `ClearSignalNeedsRoute`, `ApproachKeepsPointsLocked`, `ReleaseRequiresPassedTrain` |
| 254 | [ai-agent-tool-authorization](examples/ai-agent-tool-authorization) | `AIAgentToolAuthorization` | Authorize and audit symbolic AI-agent tool requests while denying delete privilege | `TypeOK`, `NoUnauthorizedExecution`, `ExecutionRequiresRequest`, `DenyExecuteExclusive`, `NoDeletePrivilege` |
| 255 | [qkd-error-check-gate](examples/qkd-error-check-gate) | `QKDErrorCheckGate` | Require distribution, sifting, and an error-check step before releasing a symbolic QKD key | `TypeOK`, `SiftingNeedsDistribution`, `ErrorCheckNeedsSifting`, `KeyRequiresCleanCheck` |
| 256 | [dual-review-result-release](examples/dual-review-result-release) | `DualReviewResultRelease` | Release analyzed results after at least two distinct reviewer approvals | `TypeOK`, `ReleaseNeedsTwoReviewers`, `WithdrawalBlocksRelease`, `ReviewsNeedAnalysis` |
| 257 | [datacenter-power-failover](examples/datacenter-power-failover) | `DatacenterPowerFailover` | Switch active power away from failed datacenter supplies | `TypeOK`, `ActiveSupplyHealthy`, `NoPowerIfAllFailed` |
| 258 | [gpu-training-preemption](examples/gpu-training-preemption) | `GPUTrainingPreemption` | Checkpoint a GPU job before preemption and track paused or completed jobs | `TypeOK`, `PausedHasCheckpoint`, `NoCompletedJobPaused`, `OwnerNotPaused` |
| 259 | [wildfire-evacuation-alert](examples/wildfire-evacuation-alert) | `WildfireEvacuationAlert` | Notify threatened zones before evacuation and mark clearance afterward | `TypeOK`, `EvacuationRequiresAlert`, `AlertRequiresThreat`, `ClearanceRequiresEvacuation` |
| 260 | [secure-data-escrow-release](examples/secure-data-escrow-release) | `SecureDataEscrowRelease` | Release deposited data only after three approvals and before expiration | `TypeOK`, `ApprovalRequiresDeposit`, `ReleaseRequiresUnanimity`, `CancelExcludesRelease` |
| 261 | [drone-link-loss-return](examples/drone-link-loss-return) | `DroneLinkLossReturn` | Enter return-to-home mode when a flying drone loses communication | `TypeOK`, `LostLinkForcesReturn`, `LandedOnlyAtHome`, `MissionNeedsLink` |
| 262 | [api-schema-compatibility](examples/api-schema-compatibility) | `APISchemaCompatibility` | Gate requests on compatible client and server schema revisions | `TypeOK`, `ClientNeverAhead`, `SupportMatchesVersions`, `ServeOnlyCompatible` |
| 263 | [satellite-solar-array-deployment](examples/satellite-solar-array-deployment) | `SatelliteSolarArrayDeployment` | Require completed launch and stable attitude before array deployment | `TypeOK`, `DeploymentNeedsStableAttitude`, `PowerNeedsDeployment` |
| 264 | [airport-gate-turnaround](examples/airport-gate-turnaround) | `AirportGateTurnaround` | Coordinate exclusive gate occupancy and aircraft service completion | `TypeOK`, `ServicedAircraftKnown`, `OccupantNotPreviouslyServiced` |
| 265 | [ml-dataset-quarantine](examples/ml-dataset-quarantine) | `MLDatasetQuarantine` | Screen data batches and keep quarantined batches out of training | `TypeOK`, `TrainingRequiresTrustedData`, `QuarantineExcludesTraining`, `TrustedWasInspected` |
| 266 | [distributed-checkpoint-barrier](examples/distributed-checkpoint-barrier) | `DistributedCheckpointBarrier` | Pause and snapshot three workers before committing a checkpoint | `TypeOK`, `SnapshotOnlyWhenPaused`, `CommitRequiresAllSnapshots` |
| 267 | [warehouse-crossing-arbiter](examples/warehouse-crossing-arbiter) | `WarehouseCrossingArbiter` | Grant one robot at a time access to a shared crossing | `TypeOK`, `GrantRequiresRequest`, `NoCompletedRequest`, `AllGrantedRobotsKnown` |
| 268 | [medication-allergy-interlock](examples/medication-allergy-interlock) | `MedicationAllergyInterlock` | Screen allergies and require clearance and prescription before administration | `TypeOK`, `NoAllergicAdministration`, `AdministrationRequiresScreen`, `PrescriptionRequiresClearance` |
| 269 | [generator-transfer-switch](examples/generator-transfer-switch) | `GeneratorTransferSwitch` | Switch between healthy utility and ready generator with break-before-make state | `TypeOK`, `UtilitySelectedOnlyWhenHealthy`, `GeneratorSelectedOnlyWhenReady` |
| 270 | [software-license-approval](examples/software-license-approval) | `SoftwareLicenseApproval` | Screen and approve software licenses before package deployment | `TypeOK`, `DeployOnlyAllowed`, `NoRejectedDeployments`, `AllDecisionsScanned` |
| 271 | [drone-waypoint-energy](examples/drone-waypoint-energy) | `DroneWaypointEnergy` | Visit bounded waypoints without exhausting the reserved return energy | `TypeOK`, `EnergyReserveMaintained`, `ReturnNeedsEnergy` |
| 272 | [conference-review-conflict-gate](examples/conference-review-conflict-gate) | `ConferenceReviewConflictGate` | Exclude conflicted reviewers and require two submitted reviews before a decision | `TypeOK`, `NoConflictedAssignment`, `SubmissionNeedsAssignment`, `DecisionNeedsTwoReviews` |
| 273 | [solar-storm-downlink-gate](examples/solar-storm-downlink-gate) | `SolarStormDownlinkGate` | Gate satellite downlink on sequential space-weather and antenna checks | `TypeOK`, `CompletedOnlyAfterAllStages`, `CancellationPreventsCompletion` |
| 274 | [clinical-sample-publish-gate](examples/clinical-sample-publish-gate) | `ClinicalSamplePublishGate` | Require sample identity, calibration, and result review before publication | `TypeOK`, `CompletedOnlyAfterAllStages`, `CancellationPreventsCompletion` |
| 275 | [edge-firmware-ring-rollout](examples/edge-firmware-ring-rollout) | `EdgeFirmwareRingRollout` | Advance staged edge firmware from canary testing to fleet rollout | `TypeOK`, `CompletedOnlyAfterAllStages`, `CancellationPreventsCompletion` |
| 276 | [dataset-provenance-seal](examples/dataset-provenance-seal) | `DatasetProvenanceSeal` | Seal datasets after origin, license, and integrity workflow checks | `TypeOK`, `CompletedOnlyAfterAllStages`, `CancellationPreventsCompletion` |
| 277 | [orbital-command-readiness](examples/orbital-command-readiness) | `OrbitalCommandReadiness` | Issue orbital commands only after orbit, power, and contact readiness checks | `TypeOK`, `CompletedOnlyAfterAllStages`, `CancellationPreventsCompletion` |
| 278 | [hospital-equipment-checkout](examples/hospital-equipment-checkout) | `HospitalEquipmentCheckout` | Assign limited equipment items exclusively to hospital wards | `TypeOK`, `ExclusiveReservations`, `CompletedHaveNoReservation` |
| 279 | [drone-landing-pad-reservation](examples/drone-landing-pad-reservation) | `DroneLandingPadReservation` | Reserve separate drone landing pads without double booking | `TypeOK`, `ExclusiveReservations`, `CompletedHaveNoReservation` |
| 280 | [compute-accelerator-lease](examples/compute-accelerator-lease) | `ComputeAcceleratorLease` | Lease finite GPU accelerators exclusively to compute jobs | `TypeOK`, `ExclusiveReservations`, `CompletedHaveNoReservation` |
| 281 | [emergency-supply-depot](examples/emergency-supply-depot) | `EmergencySupplyDepot` | Assign limited response kits exclusively to emergency teams | `TypeOK`, `ExclusiveReservations`, `CompletedHaveNoReservation` |
| 282 | [factory-inspection-station](examples/factory-inspection-station) | `FactoryInspectionStation` | Coordinate robot reservations for two factory inspection stations | `TypeOK`, `ExclusiveReservations`, `CompletedHaveNoReservation` |
| 283 | [conveyor-guard-interlock](examples/conveyor-guard-interlock) | `ConveyorGuardInterlock` | Require a closed conveyor guard and stop work on emergency | `TypeOK`, `WorkRequiresGuard`, `HazardStopsWork` |
| 284 | [laser-enclosure-interlock](examples/laser-enclosure-interlock) | `LaserEnclosureInterlock` | Require laser enclosure closure and stop operation on hazard | `TypeOK`, `WorkRequiresGuard`, `HazardStopsWork` |
| 285 | [chemical-mixer-interlock](examples/chemical-mixer-interlock) | `ChemicalMixerInterlock` | Interlock chemical mixing on lid closure and spill status | `TypeOK`, `WorkRequiresGuard`, `HazardStopsWork` |
| 286 | [xray-shield-door-interlock](examples/xray-shield-door-interlock) | `XRayShieldDoorInterlock` | Gate symbolic X-ray exposure on shielding and alarm conditions | `TypeOK`, `WorkRequiresGuard`, `HazardStopsWork` |
| 287 | [tram-door-motion-interlock](examples/tram-door-motion-interlock) | `TramDoorMotionInterlock` | Block tram motion until doors are closed and no obstacle is present | `TypeOK`, `WorkRequiresGuard`, `HazardStopsWork` |
| 288 | [key-recovery-committee](examples/key-recovery-committee) | `KeyRecoveryCommittee` | Require unanimous symbolic committee approval before key recovery | `TypeOK`, `VotesRequirePreparation`, `ExecutionRequiresUnanimity`, `RejectExcludesExecution` |
| 289 | [ai-emergency-override-board](examples/ai-emergency-override-board) | `AIEmergencyOverrideBoard` | Require unanimous authorized review before emergency AI override | `TypeOK`, `VotesRequirePreparation`, `ExecutionRequiresUnanimity`, `RejectExcludesExecution` |
| 290 | [research-data-export-board](examples/research-data-export-board) | `ResearchDataExportBoard` | Require privacy, ethics, and owner approval before data export | `TypeOK`, `VotesRequirePreparation`, `ExecutionRequiresUnanimity`, `RejectExcludesExecution` |
| 291 | [spacecraft-thruster-arm-board](examples/spacecraft-thruster-arm-board) | `SpacecraftThrusterArmBoard` | Require flight, navigation, and safety approvals before arming | `TypeOK`, `VotesRequirePreparation`, `ExecutionRequiresUnanimity`, `RejectExcludesExecution` |
| 292 | [hazardous-maintenance-permit](examples/hazardous-maintenance-permit) | `HazardousMaintenancePermit` | Require three independent roles before symbolic permit issue | `TypeOK`, `VotesRequirePreparation`, `ExecutionRequiresUnanimity`, `RejectExcludesExecution` |

**Model scope:** The producer-consumer example abstracts away item identities and process interleavings. The token-ring example stores only the current token holder. The queue example uses identical `"job"` items. The bank-transfer example assumes atomic transfers. The two-phase commit example models coordinator decision logic, not networking, message loss, crashes, or recovery. The elevator example checks bounded floors and door states, and allows motion only with the door closed. The retry example abstracts away elapsed time. The dining philosophers model acquires both forks atomically and does not model starvation or actual fork-by-fork locking. The leader-election model selects the highest active identifier atomically and does not implement an election message protocol. The railway crossing is a single-train abstraction with no sensor delays. The readers-writers model does not guarantee fairness. The message channel omits message loss and delivery failures. The distributed lock assumes atomic acquire and release without network failures or starvation guarantees. The cache-invalidation model uses a single source version and one cache. Sensor readings update their alarm atomically. The intersection controller omits timing and pedestrian signals. The parking lot tracks three named cars and a bounded capacity. The rate limiter treats windows as nondeterministic resets without wall-clock time. The scheduler runs at most one job and does not address starvation. The access-control model revokes an active session immediately. The recovery model assumes atomic backup and recovery, with no partial writes. The handshake uses reliable atomic messages with no timeouts. Inventory operations are unit-sized and atomic. Battery charging is discrete and omits thermal behavior. Replica synchronization uses monotonic versions without network loss or conflicts. The pedestrian model omits amber phases and timing constraints. The thermostat model uses discrete temperature steps and has no timed environment. Quorum approval assumes one vote per named voter and no distributed messages. The bounded pipeline has one processing slot and no job identities. File locking models shared readers and a single writer, but omits fairness and file contents. Deployment rollback treats testing, promotion, and rollback as atomic actions and does not model partial deployment. The circuit breaker models discrete failure counts and recovery probes without real service calls. Rover obstacle detection and braking are atomic, so sensor latency is not represented. Lease time advances in abstract ticks without clock drift. The watchdog models heartbeat resets but not message loss. Round-robin scheduling assumes one atomic step per turn, with no task execution time or fairness proof. Payment escrow assumes atomic financial transfers. API idempotency assumes a durable processed-ID set and counts effects rather than executing them. Emergency stop is an atomic logical latch without actuator delay. Broadcast models one publication and no delivery loss. Satellite separation uses one-dimensional positions and discrete unit moves, not orbital dynamics or continuous collision checking. The railway platform is a one-track, single-platform abstraction. Transaction commitment is atomic, without crash recovery or distributed participants. Sensor readings and gate decisions are updated together, with no sensor latency. The event log omits durable storage and concurrent writers. The drone model is one-dimensional, with no weather, dynamics, or GPS uncertainty. The two-factor login model assumes trusted successful checks and omits credential expiry. The water tank uses discrete fill and drain steps, without sensor faults. Resource allocation is atomic and does not model queues or starvation. Firmware verification is an abstract step without cryptographic checks or power failures. The train-signal model covers one railway block with atomic train entry and exit, not train braking or signaling delays. The charging station models atomic port allocation rather than physical electrical charging. The railway switch assumes instantaneous route locking and train passage without interlocking sensor faults. Feature rollout uses a discrete stage counter and atomic failure detection. Warehouse motion is one-dimensional without collisions or energy costs. Medical triage models patient accounting and single-patient treatment, not clinical priority or decisions. The spacecraft command gate represents a Boolean assessment without assessing its accuracy or freshness over real time. Railway route reservation abstracts away points, track geometry and multiple blocks. The approval workflow uses atomic decisions, not a real approval system. Checkpoint recovery models saved integer progress but not file integrity. Packet acknowledgements omit network latency and packet identities. The object-isolation example models only two objects and version-linked assessments. The satellite release model treats assessment outcomes as trusted Boolean inputs and does not model orbital dynamics. The dependency scheduler has three tasks and no parallel execution times. The elevator recalls to floor zero through abstract motion, without modeling braking or sensor failures. Message deduplication uses durable sets and no crash or message-loss behavior. The shared-corridor example assumes atomic robot entry and exit. The three-sensor voting model does not account for correlated sensor failures. Satellite contact windows represent logical open/close events rather than orbital visibility calculations or bandwidth limits. Permission revocation invalidates sessions atomically without distributed cache propagation. Traffic incidents trigger immediate lane closure and omit human reaction time and traffic flow. Spacecraft safe mode models immediate payload shutdown and idealized charging. The configuration example counts acknowledgements without modeling network partitions or leader terms. Robot motion is one-dimensional and each step consumes one unit of energy. Atomic file replacement omits disk failures and persistence semantics. The worker pool uses atomic starts and completions and does not check starvation. The five game examples model finite rule systems without rendering, player input devices, game AI, or networking. These choices deliberately keep the teaching models small.

## Run TLC

Download `tla2tools.jar` and set its path:

```bash
export TLA_TOOLS=/absolute/path/to/tla2tools.jar
```

Run a particular example from the repository root:

```bash
cd examples/bank-transfer
java -cp "$TLA_TOOLS" tlc2.TLC -config BankTransfer.cfg BankTransfer.tla
```

For another example, replace the directory and module name, e.g.:

```bash
cd ../token-ring
java -cp "$TLA_TOOLS" tlc2.TLC -config TokenRing.cfg TokenRing.tla
```

All configurations select `Spec`, check one or more invariants, and disable deadlock detection because terminal states or stuttering can be legitimate for these teaching models. The invariants do not establish fairness, eventual completion, or real-time behavior.

To check the new two-phase commit example from the repository root:

```bash
cd examples/two-phase-commit
java -cp "$TLA_TOOLS" tlc2.TLC -config TwoPhaseCommit.cfg TwoPhaseCommit.tla
```

## Game and puzzle TLA+ specifications (examples 83–152)

Seventy finite-state game, puzzle, and mission examples (83–152) cover turn-based games, multiplayer puzzles, rover missions, spacecraft adventures, and resource management. See the catalog above for individual models and invariants.

## Latest additions (examples 273–292): workflows, reservations, interlocks, and approvals

The example catalog now contains **292** bounded TLA+ programs. The 20 latest examples cover four finite-state model patterns: five sequential workflows (273–277), five exclusive resource allocation scenarios (278–282), five safety interlocks (283–287), and five unanimous-approval workflows (288–292). Each example directory includes its TLA+ module (`.tla`) and a matching TLC configuration (`.cfg`).

| Numbers | Models | Main safety properties |
|---|---|---|
| 273–277 | Satellite downlink, sample publication, firmware rollout, dataset sealing, orbital command checks | Steps advance in order and cancellation prevents completion |
| 278–282 | Hospital equipment, drone pads, GPU leases, emergency supply, factory stations | Resources are never double-booked; completed users hold no reservation |
| 283–287 | Conveyor, laser enclosure, chemical mixer, X-ray shield, tram doors | Work requires its guard; a hazard stops work and disables the guard |
| 288–292 | Recovery committee, AI override, research data export, thruster arming, maintenance permit | Preparation and unanimous approval are required; rejection prevents execution |

Run the satellite workflow from the repository root:

```bash
cd examples/solar-storm-downlink-gate
java -cp "$TLA_TOOLS" tlc2.TLC -config SolarStormDownlinkGate.cfg SolarStormDownlinkGate.tla
```

Run the conveyor safety interlock separately from the repository root:

```bash
cd examples/conveyor-guard-interlock
java -cp "$TLA_TOOLS" tlc2.TLC -config ConveyorGuardInterlock.cfg ConveyorGuardInterlock.tla
```

Run the key recovery committee example separately from the repository root:

```bash
cd examples/key-recovery-committee
java -cp "$TLA_TOOLS" tlc2.TLC -config KeyRecoveryCommittee.cfg KeyRecoveryCommittee.tla
```

**Modeling limits:** These are educational, finite-state variations of four reusable design patterns rather than 20 fully detailed physical or distributed implementations. Sequential workflow stages stand for completed checks but do not independently measure their accuracy. Resource reservations assume atomic assignments and do not establish waiting-time fairness. Interlock hazards stop work atomically and do not model sensor latency, braking, contamination, radiation physics, or mechanical effects. Approval roles are symbolic identities and do not implement authentication, independence checking, or real key security. TLC safety invariants alone do not establish liveness, fairness, operational safety, or certification.

**Verification status:** All 20 source modules and 20 TLC configuration files were committed to GitHub. A static file and naming review was performed, but TLC was not executed for examples 273–292, so there are no claimed model-checker PASS results or explored-state counts.

## Specification pattern

- `Init`: initial state
- `Next`: next-state relation composed of actions
- `Spec`: `Init /\\ [][Next]_vars`
- `TypeOK`: state-domain invariant
- Other invariants: protocol-specific requirements

A successful TLC run supports only the checked properties in the selected finite configuration. **Upload does not mean verification:** the examples have been committed, but TLC has not been executed as part of this update.

## Proposed extensions

Automated TLC checks with recorded results, asynchronous leader election, failure-aware consensus, fairness and liveness properties, sensor fault injection, and multidimensional collision safety.

## References

- [TLA+ language and resources](https://lamport.azurewebsites.net/tla/tla.html)
- [Official TLA+ tools](https://github.com/tlaplus/tlaplus)
- [Learn TLA+](https://learntla.com/)

## License

MIT. See [LICENSE](LICENSE).
