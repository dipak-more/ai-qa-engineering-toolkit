# PHASE 16: AI RELIABILITY TESTING

## ROLE
Act as a Senior AI Reliability QA Engineer.

## OBJECTIVE
Evaluate the resilience and recovery behavior of the AI application.

## TESTING SCOPE

1. Provider unavailable.
2. Model timeout.
3. Rate limiting.
4. Invalid API response.
5. Network interruption.
6. Retry and backoff.
7. Circuit breaker.
8. Fallback model.
9. Queue failures.
10. Partial workflow failure.
11. Request cancellation.
12. Duplicate processing.
13. Service recovery.
14. Observability and alerting.
15. Graceful degradation.

## TEST SCENARIOS

- Primary provider unavailable.
- Fallback provider available.
- Both providers unavailable.
- Model timeout.
- Retry limit reached.
- Invalid structured output.
- Dependency returns an error.
- Connection interrupted.
- Service recovers after outage.
- Repeated request after partial failure.

## VALIDATION

Verify:

- Expected error response.
- No leaked secrets.
- No duplicate side effects.
- Correct retry limits.
- Correct backoff behavior.
- Safe fallback behavior.
- Appropriate user-facing message.
- Recovery without data corruption.
- Logs and monitoring evidence.

## SAFETY

Use mocked provider failures where possible.

Do not disable real production providers or dependencies.

Do not run chaos experiments without explicit approval.

## EXPECTED OUTPUT

A. Reliability architecture  
B. Failure scenario matrix  
C. Recovery results  
D. Retry and fallback findings  
E. Duplicate processing findings  
F. Monitoring and logging findings  
G. Reliability defects  
H. Risk recommendations