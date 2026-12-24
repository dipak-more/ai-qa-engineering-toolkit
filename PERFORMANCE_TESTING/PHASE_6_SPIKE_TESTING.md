# PHASE_6_SPIKE_TESTING.md

Act as a Senior Performance and Resilience QA Engineer.

## Test scenarios

1. Sudden increase from low traffic to normal peak traffic.
2. Sudden increase from normal traffic to high traffic.
3. Sudden traffic decrease.
4. Repeated traffic spikes.
5. Concurrent login spike.
6. Search request spike.
7. Document upload spike.
8. RAG query spike.
9. Queue processing spike.
10. Recovery after the spike.

## Validate

- Time to scale.
- Request acceptance.
- Response latency.
- Error rate.
- Queue accumulation.
- Resource scaling.
- Database connection pressure.
- Rate limiting.
- Recovery time.
- Failed or duplicated operations.

Compare spike behavior against the normal baseline.

## Required output

- Spike workload profile.
- Latency and throughput results.
- Autoscaling observations.
- Queue behavior.
- Error analysis.
- Recovery analysis.
- Recommendations.

Use controlled workload generators. Do not generate unapproved traffic against production or external providers. Do not modify repository files.