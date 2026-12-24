# PHASE 13: DATABASE PERFORMANCE TESTING

## ROLE
Act as a Senior Database Performance QA Engineer.

## OBJECTIVE
Evaluate query efficiency, database response times and resource usage.

## TESTING SCOPE

1. Query execution time.
2. Execution plans.
3. Index effectiveness.
4. Full table scans.
5. Join efficiency.
6. Aggregation performance.
7. Pagination performance.
8. Connection pooling.
9. Connection limits.
10. Slow query identification.
11. Database CPU and memory usage.
12. Lock contention.
13. Database throughput.
14. Large table behavior.

## TEST APPROACH

1. Identify critical queries.
2. Establish baseline measurements.
3. Inspect EXPLAIN or equivalent execution plans.
4. Compare indexed and non-indexed access patterns where safely possible.
5. Inspect query plans for inefficient operations.
6. Analyze join and aggregation costs.
7. Inspect connection usage.
8. Identify database bottlenecks.
9. Compare measurements against approved targets.

Where supported, use EXPLAIN ANALYZE only after assessing whether the query can execute mutations or expensive operations.

## METRICS

- Average query latency.
- P50 latency.
- P95 latency.
- P99 latency.
- Rows scanned.
- Rows returned.
- Execution plan.
- Index usage.
- CPU and memory utilization.
- Active connections.
- Lock wait time.

## SAFETY

Do not run uncontrolled load against production.

Do not change indexes, schema or database settings.

Do not execute expensive queries without approval.

## EXPECTED OUTPUT

A. Performance baseline  
B. Critical query inventory  
C. Query execution plan analysis  
D. Slow query findings  
E. Index recommendations  
F. Resource bottlenecks  
G. Performance comparison  
H. Defects and recommendations