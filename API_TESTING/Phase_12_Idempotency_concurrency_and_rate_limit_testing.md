# PROMPT 12 – IDEMPOTENCY AND CONCURRENCY TESTING

Act as a Senior Distributed Systems QA Engineer.

Evaluate idempotency, duplicate processing, concurrency and rate limiting.

## Idempotency tests

1. Repeat the same request with the same idempotency key.
2. Repeat the request with a different key.
3. Reuse a key with a different payload.
4. Retry after a timeout.
5. Retry after a partial failure.
6. Verify duplicate transaction prevention.
7. Verify idempotency key expiration rules.

## Concurrency tests

1. Simultaneous updates to the same record.
2. Simultaneous creation of duplicate resources.
3. Concurrent requests using the same account.
4. Conflicting updates.
5. Race conditions.
6. Lost update scenarios.
7. Concurrent inventory changes, where applicable.

## Rate limiting tests

1. Normal request frequency.
2. Configured rate-limit boundary.
3. Requests above the limit.
4. Retry-After behaviour.
5. Rate-limit reset.
6. Different user or API-key limits.
7. Recovery after the limit resets.

## Requirements

- Identify expected concurrency rules before execution.
- Use controlled test data.
- Start with low request volumes.
- Never execute payment or destructive concurrency tests without explicit approval.
- Do not generate excessive traffic.
- Verify actual server-side state, not only HTTP responses.

## Required output

A. Idempotency test matrix.

B. Concurrency scenarios.

C. Rate-limit test matrix.

D. Duplicate processing findings.

E. Data integrity evidence.

F. Risk and recommendations.

Mark unapproved or unexecuted tests as BLOCKED or NOT RUN.