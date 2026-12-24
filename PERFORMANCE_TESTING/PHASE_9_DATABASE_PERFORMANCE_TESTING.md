# PHASE_9_DATABASE_PERFORMANCE_TESTING.md

Act as a Senior Database Performance Engineer.

Inspect the actual database engine and approved test environment.

## Test scenarios

1. Simple SELECT queries.
2. Complex JOIN queries.
3. Filtered queries.
4. Sorting and pagination.
5. Aggregations.
6. Large-table reads.
7. Approved write workloads.
8. Concurrent database connections.
9. Connection pool saturation.
10. Transaction contention.
11. Lock waits.
12. Index usage.
13. Query plan analysis.
14. Slow query analysis.
15. Database connection recovery.

## Validate

- Query execution time.
- Query plans.
- Sequential versus index scans.
- Index effectiveness.
- Rows scanned versus returned.
- Connection pool utilization.
- Lock waits.
- Deadlocks.
- Transaction duration.
- Database CPU and memory.

Use EXPLAIN or the database's equivalent. Use EXPLAIN ANALYZE only where safe because it executes the query.

## Required output

- Slow query inventory.
- Query plan evidence.
- Index observations.
- Connection-pool analysis.
- Lock and contention report.
- Database bottleneck ranking.
- Optimization recommendations.

Use the approved disposable database for mutation testing. Do not modify schemas, indexes or production data without explicit approval. Do not modify repository files.