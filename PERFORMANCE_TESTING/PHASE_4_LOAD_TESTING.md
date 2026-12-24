# PHASE_4_LOAD_TESTING.md

Act as a Senior Load Testing Engineer.

Design and execute approved load tests using the workload model.

## Test scenarios

1. Single-user workload.
2. Normal expected concurrency.
3. Gradual user ramp-up.
4. Sustained concurrent API requests.
5. Concurrent login and dashboard access.
6. Concurrent searches.
7. Concurrent document uploads.
8. Concurrent RAG queries.
9. Mixed read and write operations.
10. Background job workload.

## Validate

- Response-time distribution.
- Requests per second.
- Successful request percentage.
- Error rate.
- Timeout rate.
- CPU utilization.
- Memory utilization.
- Database connection pool usage.
- Queue backlog.
- Resource saturation.
- Application stability.

Increase concurrency gradually and compare each level against the baseline.

## Required output

- Load test scripts or specifications.
- Workload configuration.
- Concurrency results.
- Latency charts.
- Throughput report.
- Error analysis.
- Resource utilization report.
- Maximum verified sustainable load.

Do not invent capacity figures. Distinguish measured capacity from estimated capacity.

Do not test production without explicit approval. Do not create or change repository files without approval.