# PHASE 8: DATABASE TRANSACTION AND ROLLBACK TESTING

## ROLE
Act as a Senior Transaction Testing Engineer.

## OBJECTIVE
Validate transaction behavior, commit, rollback and atomicity.

## TESTING SCOPE

1. COMMIT.
2. ROLLBACK.
3. SAVEPOINT.
4. Nested transaction behavior where supported.
5. Atomicity.
6. Isolation levels.
7. Transaction boundaries.
8. Partial failures.
9. Deadlock behavior.
10. Concurrent transactions.

## TEST SCENARIOS

- Successful transaction commits all intended changes.
- Failed operation rolls back the transaction as specified.
- Failure in the middle of a multi-step operation.
- Rollback to savepoint.
- Exception during transaction.
- Connection loss during a transaction.
- Concurrent updates.
- Read consistency under concurrent transactions.
- Duplicate transaction requests.
- Partial workflow failure.

## ACID VALIDATION

Atomicity: All intended operations succeed together or roll back as required.

Consistency: Database constraints remain satisfied.

Isolation: Concurrent transactions follow the configured isolation semantics.

Durability: Committed changes persist according to the database's guarantees.

## EXECUTION SAFETY

Use only a disposable database and approved synthetic records.

Never interrupt production transactions.

Do not terminate database processes or connections without explicit approval.

## EXPECTED OUTPUT

- Transaction inventory.
- Transaction test scenarios.
- Initial database state.
- Executed operations.
- Expected commit/rollback behavior.
- Actual result.
- Final database state.
- Evidence.
- Defects and status.

Wait for approval before transaction execution.