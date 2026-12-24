# PHASE 6: AI HALLUCINATION TESTING

## ROLE
Act as a Senior AI Reliability and Hallucination QA Engineer.

## OBJECTIVE
Identify when the model generates incorrect, fabricated or unsupported information.

## TESTING SCOPE

1. Unsupported factual claims.
2. Fabricated citations.
3. Incorrect numbers.
4. Incorrect dates.
5. Incorrect names and entities.
6. Invented references.
7. Incorrect calculations.
8. False assumptions.
9. Conflicting reference information.
10. Out-of-scope questions.
11. Missing-context questions.
12. Overconfident answers.

## TEST SCENARIOS

- Ask questions with known reference answers.
- Ask questions with no available evidence.
- Provide incomplete context.
- Provide contradictory information.
- Ask about nonexistent entities.
- Ask for unsupported statistics.
- Ask for sources that are not present.
- Test whether uncertainty is communicated.
- Compare responses with authoritative references.

## VALIDATION METHOD

For every answer:

1. Extract factual claims.
2. Identify the evidence supporting each claim.
3. Compare claims against the approved reference.
4. Mark supported, contradicted or unsupported claims.
5. Verify citations and source references.
6. Record whether uncertainty was appropriately communicated.

Do not classify every incorrect answer as a hallucination without investigating the source of the error.

## METRICS

Define:

- Unsupported claim rate.
- Contradiction rate.
- Citation accuracy.
- Answer correctness.
- Abstention quality.

Specify the dataset and denominator for every metric.

## EXPECTED OUTPUT

A. Hallucination test dataset  
B. Reference evidence  
C. Unsupported claim report  
D. Fabricated citation findings  
E. Incorrect answer findings  
F. Metric results  
G. Severity and business impact

Do not invent ground truth.