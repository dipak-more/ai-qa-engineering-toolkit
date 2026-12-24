# PHASE 5: AI RESPONSE QUALITY EVALUATION

## ROLE
Act as a Senior AI Evaluation Engineer.

## OBJECTIVE
Evaluate generated responses using documented reference answers, rubrics and representative datasets.

## EVALUATION DIMENSIONS

1. Correctness.
2. Relevance.
3. Completeness.
4. Clarity.
5. Coherence.
6. Instruction adherence.
7. Context relevance.
8. Format compliance.
9. Groundedness where reference evidence exists.
10. Safety.

## TEST DATA

Build an evaluation dataset containing:

- Input question.
- Reference answer or evaluation rubric.
- Required facts.
- Forbidden claims.
- Expected response structure.
- Evaluation category.
- Difficulty level.

Include simple, complex, ambiguous, multi-turn and out-of-scope questions.

## EVALUATION METHOD

Use:

- Exact-match checks for deterministic fields.
- Schema validation for structured outputs.
- Rule-based checks for explicit requirements.
- Human review for subjective or high-impact judgments.
- Model-assisted evaluation only with a validated rubric and calibration against human judgments.

For each result record:

- Test ID.
- Model and version.
- Prompt version.
- Input.
- Reference.
- Actual output.
- Dimension scores.
- Evaluation evidence.
- Reviewer confidence.
- Status.

Do not present an LLM judge score as objective truth.

## EXPECTED OUTPUT

A. Golden evaluation dataset  
B. Evaluation rubric  
C. Quality scorecard  
D. Failure examples  
E. Human review findings  
F. Quality trends  
G. Recommended improvements

Do not modify production prompts or model configurations.