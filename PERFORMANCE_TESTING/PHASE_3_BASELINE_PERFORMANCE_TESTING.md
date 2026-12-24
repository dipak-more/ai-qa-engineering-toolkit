# PHASE_3_BASELINE_PERFORMANCE_TESTING.md

Act as a Senior Performance Test Engineer.

Establish a baseline in an approved, representative test environment.

## Test scenarios

1. Application startup.
2. Homepage load.
3. Login workflow.
4. Dashboard load.
5. Normal API request.
6. Database read operation.
7. Database write operation in test data only.
8. File upload using approved test files.
9. Document processing.
10. RAG query.
11. AI response generation.
12. Search and filtering.
13. Background job processing.

## Measurement

For each scenario, capture:
- Number of requests.
- Average latency.
- P50.
- P90.
- P95.
- P99.
- Throughput.
- Error count.
- Timeout count.
- CPU and memory usage.
- Database metrics.
- Environment details.

Repeat tests sufficiently to identify variation.

Separate application latency from external provider latency wherever possible.

## Required output

- Baseline test cases.
- Raw measurement summary.
- Latency distribution.
- Error analysis.
- Resource utilization.
- Environment description.
- Baseline benchmark table.
- Measurement limitations.

Do not run against production without explicit authorization. Do not modify repository files or configurations.