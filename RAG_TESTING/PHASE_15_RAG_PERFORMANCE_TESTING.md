# PHASE_15_RAG_PERFORMANCE_TESTING.md

Act as a Senior Performance QA Engineer specializing in RAG applications.

## Measure individual stages

1. Document ingestion latency.
2. Parsing and OCR latency.
3. Preprocessing latency.
4. Chunking latency.
5. Embedding latency.
6. Vector insertion latency.
7. Retrieval latency.
8. Reranking latency.
9. Context assembly latency.
10. LLM generation latency.
11. End-to-end response latency.

## Test scenarios

- Single-user baseline.
- Concurrent queries.
- Increasing document corpus size.
- Increasing query length.
- Increasing context size.
- Cold-start behavior.
- Warm-cache behavior.
- Provider timeout.
- Rate limiting.
- Large document ingestion.
- Sustained workload.

## Metrics

Report:
- Average latency.
- P50 latency.
- P95 latency.
- P99 latency.
- Throughput.
- Error rate.
- Token usage.
- Cost per query where measurable.
- Resource utilization.

## Required output

- Performance test plan.
- Baseline measurements.
- Stage-level latency breakdown.
- Bottleneck analysis.
- Capacity observations.
- Proposed performance thresholds.

Do not run load tests against production without explicit authorization. Avoid unexpected paid API usage. Do not modify repository files.