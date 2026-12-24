# PHASE_1_PERFORMANCE_TEST_DISCOVERY.md

Act as a Principal Performance Test Architect.

Perform a complete READ-ONLY performance discovery of the application.

## Tasks

1. Identify frontend, backend and database architecture.
2. Identify API endpoints and high-traffic workflows.
3. Identify background jobs, queues and workers.
4. Identify caching layers and cache policies.
5. Identify database engines, indexes and connection pools.
6. Identify external APIs and third-party dependencies.
7. Identify AI model providers and inference endpoints.
8. Identify RAG ingestion, embedding and retrieval components.
9. Identify file storage and document-processing services.
10. Identify authentication and session management.
11. Identify existing monitoring, logging and tracing.
12. Identify CPU, memory, disk and network monitoring.
13. Identify deployment infrastructure and scaling configuration.
14. Identify rate limits, timeouts and retry policies.
15. Identify existing performance tests and historical benchmarks.

## Required output

- Application architecture diagram.
- Performance-sensitive component inventory.
- API and workflow inventory.
- Database and cache inventory.
- Infrastructure inventory.
- External dependency inventory.
- Existing monitoring capabilities.
- Performance risks.
- Missing observability gaps.
- Candidate workloads for testing.

For each finding, include evidence and file references where available.

## Safety

- READ-ONLY inspection.
- Do not run load tests.
- Do not install tools.
- Do not change configurations.
- Do not modify repository files.
- Do not expose credentials or production data.
- Preserve tracked and untracked changes.

Mark findings VERIFIED, PARTIALLY VERIFIED, UNKNOWN or NOT APPLICABLE.