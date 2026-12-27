(* SPDX-FileCopyrightText: 2026 Cyprien PIERRE *)
(* SPDX-License-Identifier: CC-BY-4.0 *)
(* TLA-08 bounded candidate: snapshot overlays, fork token, branch frontiers and indexed results.
   The emission log is scheduler order; traceEdges is the causal partial order. *)
---------------- MODULE K7PLForkJoinSnapshot ----------------
EXTENDS FiniteSets, Naturals, Sequences

CONSTANTS
    BranchCount,
    UnsafeSharedRead,
    UnsafeWriteOverlap,
    UnsafeEarlyJoin,
    UnsafeTotalOrder,
    LinearCapture

VARIABLES
    pc,
    overlay,
    sharedMemory,
    reads,
    branchDone,
    closureUsed,
    forked,
    forkToken,
    parentSuspended,
    parentResumed,
    resultVector,
    mergedMemory,
    emitted,
    emissionLog,
    traceEdges,
    frontier,
    joinFrontier,
    parentEventEmitted,
    parentFrontier

ASSUME
    /\ BranchCount \in {0, 1, 2}
    /\ UnsafeSharedRead \in BOOLEAN
    /\ UnsafeWriteOverlap \in BOOLEAN
    /\ UnsafeEarlyJoin \in BOOLEAN
    /\ UnsafeTotalOrder \in BOOLEAN
    /\ LinearCapture \in BOOLEAN

vars ==
    <<pc, overlay, sharedMemory, reads, branchDone, closureUsed,
      forked, forkToken, parentSuspended, parentResumed, resultVector,
      mergedMemory, emitted, emissionLog, traceEdges, frontier,
      joinFrontier, parentEventEmitted, parentFrontier>>

\* Numeric sentinels keep TLC comparisons within one value domain.
BranchOrder ==
    IF BranchCount = 0 THEN <<>>
    ELSE IF BranchCount = 1 THEN <<"Left">>
    ELSE <<"Left", "Right">>
Branches == {BranchOrder[i] : i \in 1..Len(BranchOrder)}
Locations == {"x", "y"}
Values == {0, 1, 2}
NoWrite == 3
NoRead == 4
\* Distinct reads make swapping the two result slots observable.
InitialMemory == [loc \in Locations |-> IF loc = "x" THEN 0 ELSE 2]

BaseEvent == <<"Parent", 0>>
ParentEvent == <<"Parent", 1>>

EventOf(b, k) == <<b, k>>
EventIds == {EventOf(b, k) : b \in Branches, k \in 1..2} \cup {ParentEvent}
NodeIds == EventIds \cup {BaseEvent}

WriteLoc(b) ==
    IF b = "Left" THEN "x"
    ELSE IF UnsafeWriteOverlap THEN "x" ELSE "y"

ReadLoc(b) == IF b = "Left" THEN "y" ELSE "x"

BranchView(b, loc) ==
    IF overlay[b][loc] # NoWrite
    THEN overlay[b][loc]
    ELSE InitialMemory[loc]

ReadValue(b) ==
    IF UnsafeSharedRead
    THEN sharedMemory[ReadLoc(b)]
    ELSE BranchView(b, ReadLoc(b))

MergeValue(loc) ==
    IF "Left" \in Branches THEN
        IF overlay["Left"][loc] # NoWrite THEN overlay["Left"][loc]
        ELSE IF "Right" \in Branches THEN
                 IF overlay["Right"][loc] # NoWrite THEN overlay["Right"][loc]
                 ELSE InitialMemory[loc]
             ELSE InitialMemory[loc]
    ELSE IF "Right" \in Branches THEN
             IF overlay["Right"][loc] # NoWrite THEN overlay["Right"][loc]
             ELSE InitialMemory[loc]
         ELSE InitialMemory[loc]

MergeMemory == [loc \in Locations |-> MergeValue(loc)]

ExpectedMemory ==
    [loc \in Locations |->
        IF \E b \in Branches: WriteLoc(b) = loc
        THEN 1 ELSE InitialMemory[loc]]

Init ==
    /\ pc = [b \in Branches |-> 0]
    /\ overlay = [b \in Branches |-> [loc \in Locations |-> NoWrite]]
    /\ sharedMemory = InitialMemory
    /\ reads = [b \in Branches |-> NoRead]
    /\ branchDone = {}
    /\ closureUsed = {}
    /\ forked = FALSE
    /\ forkToken = FALSE
    /\ parentSuspended = FALSE
    /\ parentResumed = FALSE
    /\ resultVector = <<>>
    /\ mergedMemory = InitialMemory
    /\ emitted = {}
    /\ emissionLog = <<>>
    /\ traceEdges = {}
    /\ frontier = [b \in Branches |-> {}]
    /\ joinFrontier = {}
    /\ parentEventEmitted = FALSE
    /\ parentFrontier = {}

Fork ==
    /\ ~forked
    /\ ~parentResumed
    /\ forked' = TRUE
    /\ forkToken' = TRUE
    /\ parentSuspended' = TRUE
    /\ pc' = [b \in Branches |-> 1]
    /\ frontier' = [b \in Branches |-> {BaseEvent}]
    /\ parentFrontier' = {BaseEvent}
    /\ UNCHANGED
         <<overlay, sharedMemory, reads, branchDone, closureUsed,
           parentResumed, resultVector, mergedMemory, emitted, emissionLog,
           traceEdges, joinFrontier, parentEventEmitted>>

Write(b) ==
    /\ b \in Branches
    /\ forkToken
    /\ parentSuspended
    /\ ~parentResumed
    /\ pc[b] = 1
    /\ EventOf(b, 1) \notin emitted
    /\ LET loc == WriteLoc(b) IN
         /\ overlay' = [overlay EXCEPT ![b][loc] = 1]
         /\ sharedMemory' = [sharedMemory EXCEPT ![loc] = 1]
         /\ pc' = [pc EXCEPT ![b] = 2]
         /\ closureUsed' = closureUsed \cup {b}
         /\ emitted' = emitted \cup {EventOf(b, 1)}
         /\ emissionLog' = Append(emissionLog, EventOf(b, 1))
         /\ traceEdges' =
              traceEdges
                \cup {<<BaseEvent, EventOf(b, 1)>>}
                \cup (IF UnsafeTotalOrder
                     THEN {<<e, EventOf(b, 1)>> : e \in emitted}
                     ELSE {})
         /\ frontier' = [frontier EXCEPT ![b] = {EventOf(b, 1)}]
    /\ UNCHANGED
         <<reads, branchDone, forked, forkToken, parentSuspended,
           parentResumed, resultVector, mergedMemory, joinFrontier,
           parentEventEmitted, parentFrontier>>

Read(b) ==
    /\ b \in Branches
    /\ forkToken
    /\ parentSuspended
    /\ ~parentResumed
    /\ pc[b] = 2
    /\ EventOf(b, 2) \notin emitted
    /\ LET value == ReadValue(b) IN
         /\ reads' = [reads EXCEPT ![b] = value]
         /\ pc' = [pc EXCEPT ![b] = 3]
         /\ emitted' = emitted \cup {EventOf(b, 2)}
         /\ emissionLog' = Append(emissionLog, EventOf(b, 2))
         /\ traceEdges' =
              traceEdges
                \cup {<<EventOf(b, 1), EventOf(b, 2)>>}
                \cup (IF UnsafeTotalOrder
                     THEN {<<e, EventOf(b, 2)>> : e \in emitted}
                     ELSE {})
         /\ frontier' = [frontier EXCEPT ![b] = {EventOf(b, 2)}]
    /\ UNCHANGED
         <<overlay, sharedMemory, branchDone, closureUsed, forked,
           forkToken, parentSuspended, parentResumed, resultVector,
           mergedMemory, joinFrontier, parentEventEmitted, parentFrontier>>

Complete(b) ==
    /\ b \in Branches
    /\ forkToken
    /\ parentSuspended
    /\ ~parentResumed
    /\ pc[b] = 3
    /\ b \notin branchDone
    /\ branchDone' = branchDone \cup {b}
    /\ UNCHANGED
         <<pc, overlay, sharedMemory, reads, closureUsed, forked,
           forkToken, parentSuspended, parentResumed, resultVector,
           mergedMemory, emitted, emissionLog, traceEdges, frontier,
           joinFrontier, parentEventEmitted, parentFrontier>>

Join ==
    /\ forkToken
    /\ parentSuspended
    /\ ~parentResumed
    /\ (UnsafeEarlyJoin \/ branchDone = Branches)
    /\ mergedMemory' = MergeMemory
    /\ resultVector' =
         [i \in 1..Len(BranchOrder) |-> reads[BranchOrder[i]]]
    /\ parentResumed' = TRUE
    /\ parentSuspended' = FALSE
    /\ forkToken' = FALSE
    /\ joinFrontier' =
         IF Branches = {} THEN {BaseEvent}
         ELSE UNION {frontier[b] : b \in Branches}
    /\ parentFrontier' =
         IF Branches = {} THEN {BaseEvent}
         ELSE UNION {frontier[b] : b \in Branches}
    /\ UNCHANGED
         <<pc, overlay, sharedMemory, reads, branchDone, closureUsed,
           forked, emitted, emissionLog, traceEdges, frontier,
           parentEventEmitted>>

ParentContinue ==
    /\ parentResumed
    /\ ~parentEventEmitted
    /\ ParentEvent \notin emitted
    /\ emitted' = emitted \cup {ParentEvent}
    /\ emissionLog' = Append(emissionLog, ParentEvent)
    /\ traceEdges' =
         traceEdges \cup {<<e, ParentEvent>> : e \in joinFrontier}
    /\ parentEventEmitted' = TRUE
    /\ parentFrontier' = {ParentEvent}
    /\ UNCHANGED
         <<pc, overlay, sharedMemory, reads, branchDone, closureUsed,
           forked, forkToken, parentSuspended, parentResumed, resultVector,
           mergedMemory, frontier, joinFrontier>>

Next ==
    \/ Fork
    \/ \E b \in Branches: Write(b)
    \/ \E b \in Branches: Read(b)
    \/ \E b \in Branches: Complete(b)
    \/ Join
    \/ ParentContinue

Spec == Init /\ [][Next]_vars

TypeOK ==
    /\ pc \in [Branches -> {0, 1, 2, 3}]
    /\ overlay \in [Branches -> [Locations -> ({NoWrite} \cup Values)]]
    /\ sharedMemory \in [Locations -> Values]
    /\ reads \in [Branches -> ({NoRead} \cup Values)]
    /\ branchDone \subseteq Branches
    /\ closureUsed \subseteq Branches
    /\ forked \in BOOLEAN
    /\ forkToken \in BOOLEAN
    /\ parentSuspended \in BOOLEAN
    /\ parentResumed \in BOOLEAN
    /\ resultVector \in Seq({NoRead} \cup Values)
    /\ mergedMemory \in [Locations -> Values]
    /\ emitted \subseteq EventIds
    /\ emissionLog \in Seq(EventIds)
    /\ traceEdges \subseteq NodeIds \X NodeIds
    /\ frontier \in [Branches -> SUBSET NodeIds]
    /\ joinFrontier \subseteq NodeIds
    /\ parentEventEmitted \in BOOLEAN
    /\ parentFrontier \subseteq NodeIds

\* The scripted read targets a sibling location. Check the entire local
\* view independently against the branch program counter, including own writes.
LocalView ==
    \A b \in Branches, loc \in Locations:
        BranchView(b, loc) =
            (IF pc[b] >= 2 /\ loc = WriteLoc(b) THEN 1 ELSE InitialMemory[loc])

\* CHECK_DEADLOCK is off for the intended terminal state. Detect stuck
\* prefixes explicitly, including the empty fork. No fairness is assumed.
NoPrematureStop == parentEventEmitted \/ ENABLED Next

SnapshotIsolation ==
    \A b \in Branches:
        reads[b] # NoRead => reads[b] = InitialMemory[ReadLoc(b)]

NoWriteOverlap ==
    \A b1, b2 \in Branches:
        b1 # b2 =>
            \A loc \in Locations:
                overlay[b1][loc] # NoWrite => overlay[b2][loc] = NoWrite

NoLostUpdates ==
    parentResumed => mergedMemory = ExpectedMemory

JoinRequiresAllBranches ==
    parentResumed => branchDone = Branches

ForkTokenConsumedOnce ==
    /\ (forkToken <=> (forked /\ ~parentResumed))
    /\ (parentSuspended <=> forkToken)
    /\ (parentResumed => forked)

ResultOrder ==
    parentResumed =>
        resultVector = [i \in DOMAIN BranchOrder |-> InitialMemory[ReadLoc(BranchOrder[i])]]

CausalOrder ==
    \A b \in Branches:
        /\ (EventOf(b, 1) \in emitted =>
              <<BaseEvent, EventOf(b, 1)>> \in traceEdges)
        /\ (EventOf(b, 2) \in emitted =>
              /\ EventOf(b, 1) \in emitted
              /\ <<EventOf(b, 1), EventOf(b, 2)>> \in traceEdges)

NoCrossBranchOrder ==
    \A b1, b2 \in Branches:
        b1 # b2 =>
            \A k1, k2 \in 1..2:
                /\ <<EventOf(b1, k1), EventOf(b2, k2)>> \notin traceEdges
                /\ <<EventOf(b2, k2), EventOf(b1, k1)>> \notin traceEdges

NoDuplicateEvent ==
    /\ emitted = {emissionLog[i] : i \in DOMAIN emissionLog}
    /\ Cardinality(emitted) = Len(emissionLog)
    /\ \A i, j \in DOMAIN emissionLog:
          <<emissionLog[i], emissionLog[j]>> \in traceEdges => i < j

NoLinearCaptureDuplication ==
    ~LinearCapture \/ Cardinality(closureUsed) <= 1

ParentFrontierUnion ==
    parentResumed =>
        joinFrontier =
            IF Branches = {} THEN {BaseEvent}
            ELSE UNION {frontier[b] : b \in Branches}

ParentEventAfterJoin ==
    parentEventEmitted =>
        /\ parentResumed
        /\ \A e \in joinFrontier: <<e, ParentEvent>> \in traceEdges

NoParentResumeBeforeFork ==
    parentResumed => forked
====
