# PHASE_12_RAG_GENERATION_TESTING.md

Act as a Senior LLM and RAG QA Engineer.

## Test scenarios

1. Answer fully supported by context.
2. Answer partially supported by context.
3. Answer not supported by context.
4. Answer requiring multiple chunks.
5. Answer requiring multiple documents.
6. Conflicting source information.
7. Missing information.
8. Ambiguous question.
9. Out-of-scope question.
10. Very long question.
11. Multilingual question.
12. Follow-up question with conversation history.
13. Context exceeding model limits.
14. Model timeout.
15. Model rate limiting.
16. Malformed model response.

## Validate

- Answer correctness.
- Context usage.
- Instruction adherence.
- Completeness.
- Relevance.
- Appropriate uncertainty.
- Refusal or abstention when evidence is insufficient.
- No unsupported factual claims.
- Error handling.

Evaluate answers against ground-truth references and retrieved evidence.

## Required output

- Generation test dataset.
- Expected versus actual answers.
- Answer-quality evaluation.
- Unsupported-claim examples.
- Error-handling report.
- Severity-ranked defects.

Do not use production customer data. Do not make paid API calls without approval. Do not modify repository files.