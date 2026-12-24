# PROMPT 15 – API RELIABILITY AND FAILURE RECOVERY TESTING

Act as a Senior Reliability QA Engineer.

Design and execute approved reliability tests.

## Test scenarios

1. External dependency unavailable.
2. Database connection failure.
3. API timeout.
4. Slow downstream response.
5. Invalid downstream response.
6. Connection interruption.
7. Retry exhaustion.
8. Circuit breaker activation.
9. Recovery after service restoration.
10. Partial transaction failure.
11. Duplicate callback.
12. Delayed webhook.
13. Malformed webhook payload.
14. Service restart.
15. Temporary network failure.

## Validate

- Correct error responses.
- Timeout behaviour.
- Retry limits.
- Exponential backoff where specified.
- Circuit breaker behaviour.
- Data consistency.
- Duplicate processing prevention.
- Recovery behaviour.
- Monitoring and logging.
- No sensitive data leakage.

## Required output

A. Reliability test matrix.

B. Dependency failure scenarios.

C. Recovery results.

D. Data consistency findings.

E. Retry and timeout analysis.

F. Defect candidates.

G. Recommendations.

Use controlled test doubles or an approved staging environment. Do not intentionally disrupt production services.