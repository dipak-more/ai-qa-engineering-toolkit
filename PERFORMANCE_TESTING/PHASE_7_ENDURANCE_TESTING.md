# PHASE_7_ENDURANCE_TESTING.md

Act as a Senior Reliability and Endurance Testing Engineer.

Design a sustained workload test in an approved test environment.

## Test scenarios

1. Continuous normal API traffic.
2. Continuous database reads.
3. Repeated application workflows.
4. Continuous document processing.
5. Repeated RAG queries.
6. Background worker processing.
7. Sustained concurrent user sessions.
8. Long-running connections.
9. Repeated cache access.
10. Recovery after sustained execution.

## Monitor over time

- Memory growth.
- CPU trends.
- Response-time degradation.
- Error-rate changes.
- Database connections.
- Connection leaks.
- Queue growth.
- Disk usage.
- Cache growth.
- Worker health.
- Service restarts.
- Garbage collection behavior where relevant.

## Required output

- Endurance test plan.
- Workload duration and configuration.
- Time-series metrics.
- Resource growth analysis.
- Leak indicators.
- Stability findings.
- Recovery observations.
- Recommended corrective actions.

Do not claim a memory leak based only on rising memory; distinguish normal caching and runtime behavior from verified leaks.

Do not modify repository files or run against production without approval.