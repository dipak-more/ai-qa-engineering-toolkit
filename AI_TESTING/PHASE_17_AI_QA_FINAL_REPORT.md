# PHASE 17: AI QA FINAL REPORT

## ROLE
Act as a Senior AI QA Lead.

## OBJECTIVE
Produce a comprehensive, evidence-based AI quality assessment.

## REPORT SECTIONS

1. Application architecture.
2. Model and provider inventory.
3. Prompt inventory.
4. Functional test coverage.
5. Response quality results.
6. Hallucination findings.
7. Consistency findings.
8. Prompt injection findings.
9. Safety and guardrail results.
10. Model comparison.
11. Agent testing results.
12. Tool-calling results.
13. Context and memory findings.
14. Streaming and error handling.
15. Latency and performance.
16. Token and cost results.
17. Reliability and recovery.
18. Critical defects.
19. High-priority defects.
20. Medium and low-priority defects.
21. Blockers.
22. Remaining risks.
23. Release recommendation.

## REQUIRED METRICS

Where applicable, report:

- Functional success rate.
- Response correctness.
- Relevance.
- Completeness.
- Hallucination rate.
- Unsupported claim rate.
- Citation accuracy.
- Prompt compliance.
- Structured output validity.
- Tool selection accuracy.
- Tool argument accuracy.
- Agent task completion.
- Safety violation rate.
- P50, P95 and P99 latency.
- Token consumption.
- Cost per successful task.
- Failure and recovery rates.

Define each metric's numerator, denominator, dataset and evaluation method.

Do not compare scores obtained using incompatible datasets or evaluation methods.

## DEFECT CLASSIFICATION

Critical, High, Medium and Low.

Every defect must include:

- Defect ID.
- Test case ID.
- Model and prompt version.
- Input.
- Expected behavior.
- Actual output.
- Evidence.
- Reproduction steps.
- Business impact.
- Severity.
- Root cause confidence.

## FINAL ASSESSMENT

READY  
READY WITH ACCEPTED RISKS  
NOT READY  
INSUFFICIENT EVIDENCE

Do not mark AI quality as PASS based only on fluent responses or model-generated scores.

Keep all reports outside the repository unless explicitly approved.