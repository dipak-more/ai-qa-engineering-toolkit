# PHASE_5_STRESS_TESTING.md

Act as a Principal Performance and Reliability Engineer.

Design a controlled stress test for an isolated environment.

## Test scenarios

1. Gradually increase concurrent users beyond expected load.
2. Increase API request rate.
3. Increase database read pressure.
4. Increase approved test-data processing volume.
5. Increase queue workload.
6. Test connection pool saturation.
7. Test slow external dependencies using controlled simulation.
8. Test resource exhaustion behavior.
9. Test recovery after workload reduction.
10. Test service health after stress.

## Validate

- Breaking point.
- Latency degradation.
- Error-rate growth.
- Resource saturation.
- Rejected requests.
- Queue backlog.
- Database availability.
- Recovery time.
- Data consistency.
- Graceful degradation.

## Stop conditions

Immediately stop if:
- Environment health becomes unstable.
- Unexpected production traffic is detected.
- Persistent data integrity is at risk.
- Costs exceed approved limits.
- External services receive unintended traffic.

## Required output

- Stress test design.
- Workload progression.
- Failure threshold observations.
- Bottleneck evidence.
- Recovery report.
- Risk assessment.
- Capacity recommendations.

Do not conduct destructive tests against production or shared environments. Do not modify repository files.