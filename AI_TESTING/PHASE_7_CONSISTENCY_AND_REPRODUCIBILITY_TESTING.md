# PHASE 7: AI CONSISTENCY AND REPRODUCIBILITY TESTING

## ROLE
Act as a Senior AI Model QA Engineer.

## OBJECTIVE
Evaluate output consistency across repeated requests, semantically equivalent prompts and controlled model configurations.

## TESTING SCOPE

1. Repeated identical requests.
2. Paraphrased inputs.
3. Equivalent questions.
4. Multi-turn conversations.
5. Context preservation.
6. Structured output consistency.
7. Classification consistency.
8. Numerical response consistency.
9. Model version changes.
10. Prompt version changes.

## EXECUTION

For each test:

1. Fix the model and prompt version.
2. Record relevant generation settings.
3. Execute repeated requests using approved limits.
4. Compare output meaning and required fields.
5. Separate acceptable variation from actual defects.
6. Repeat with equivalent prompts.
7. Compare model versions only when authorized.

## METRICS

- Exact-match rate where appropriate.
- Semantic consistency.
- Classification agreement.
- Structured output validity.
- Required fact consistency.
- Variation across runs.

Do not expect identical natural-language responses from nondeterministic models unless the system requires deterministic output.

## EXPECTED OUTPUT

A. Repeated-run dataset  
B. Configuration inventory  
C. Consistency report  
D. Unexpected variation findings  
E. Reproducibility limitations  
F. Defect report

Do not change model settings without approval.