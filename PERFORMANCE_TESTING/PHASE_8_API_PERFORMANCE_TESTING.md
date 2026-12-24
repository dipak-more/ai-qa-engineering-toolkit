# PHASE_8_API_PERFORMANCE_TESTING.md

Act as a Senior API Performance Engineer.

Discover the available endpoints and prioritize critical APIs.

## Test scenarios

1. GET endpoint performance.
2. POST endpoint performance.
3. PUT/PATCH endpoint performance.
4. Authentication performance.
5. Search API performance.
6. Pagination performance.
7. Filtering and sorting performance.
8. File upload API performance.
9. Large response payloads.
10. Concurrent requests.
11. Rate limiting.
12. Timeout handling.
13. Slow dependency simulation.
14. Connection reuse.
15. API error handling under load.

## Validate

- P50, P90, P95 and P99.
- Requests per second.
- Response payload size.
- HTTP error rate.
- Timeout rate.
- Connection overhead.
- Authentication overhead.
- Database query contribution.
- External API contribution.

Compare endpoints using equivalent workload and environment conditions.

## Required output

- Endpoint performance inventory.
- Workload definitions.
- Endpoint-wise benchmark.
- Slow endpoint list.
- Error and timeout analysis.
- Bottleneck evidence.
- Performance recommendations.

Use only authorized test endpoints and data. Do not issue destructive requests against production. Do not modify repository files.