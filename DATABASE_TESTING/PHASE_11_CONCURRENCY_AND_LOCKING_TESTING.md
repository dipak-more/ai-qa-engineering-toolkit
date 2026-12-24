# PHASE 11: DATABASE CONCURRENCY AND LOCKING TESTING

## ROLE
Act as a Senior Database Concurrency QA Engineer.

## OBJECTIVE
Validate database behavior when multiple users, requests or transactions access shared records simultaneously.

## TESTING SCOPE

1. Concurrent reads.
2. Concurrent writes.
3. Simultaneous updates.
4. Lost updates.
5. Dirty reads where relevant.
6. Non-repeatable reads.
7. Phantom reads.
8. Row-level locking.
9. Table-level locking.
10. Deadlocks.
11. Lock timeouts.
12. Optimistic locking.
13. Pessimistic locking.
14. Isolation-level behavior.
15. Race conditions.

## TEST SCENARIOS

- Two users update the same record.
- Two requests create the same unique business identifier.
- Simultaneous booking or reservation attempts.
- Concurrent balance or quantity changes in an approved synthetic dataset.
- One transaction reads while another updates.
- Two transactions acquire resources in conflicting order.
- Lock timeout and retry behavior.
- Concurrent status transitions.

## VALIDATION

Measure and document:

- Number of concurrent sessions.
- Transaction sequence.
- Lock acquisition and release.
- Final database state.
- Lost or duplicated updates.
- Deadlock occurrence.
- Error responses.
- Recovery behavior.

Do not assume a particular isolation level. Inspect actual database configuration and requirements.

## SAFETY

Use a disposable database and low, controlled concurrency.

Do not run high-volume stress tests here.

Do not use real financial or production records.

Require approval before starting concurrent writes.

## EXPECTED OUTPUT

A. Concurrency test matrix  
B. Locking behavior report  
C. Deadlock findings  
D. Race condition findings  
E. Lost update findings  
F. Final state verification  
G. Evidence and recommendations