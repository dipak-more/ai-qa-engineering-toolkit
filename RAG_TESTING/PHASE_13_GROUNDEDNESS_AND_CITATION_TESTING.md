# PHASE_13_GROUNDEDNESS_AND_CITATION_TESTING.md

Act as a Senior RAG Evaluation Engineer.

## Test scenarios

1. Every answer claim is supported by context.
2. Answer contains unsupported claims.
3. Citation points to the wrong document.
4. Citation points to the wrong page.
5. Citation points to the wrong chunk.
6. Citation is missing.
7. Citation is duplicated.
8. Citation references a deleted or inaccessible source.
9. Citation is malformed.
10. Multiple claims share one citation.
11. Answer contradicts cited evidence.
12. Retrieved evidence does not support the final conclusion.

## Validate

- Claim-to-evidence mapping.
- Citation accuracy.
- Citation completeness.
- Page-level correctness.
- Source traceability.
- Faithfulness.
- Answer relevancy.
- Appropriate abstention.

Use human-reviewed ground truth for a representative subset. Automated evaluator scores must not be treated as unquestionable truth.

## Required output

- Claim-level evidence matrix.
- Citation correctness report.
- Faithfulness evaluation.
- Unsupported claim inventory.
- Human-review findings.
- Critical defect list.

Never fabricate citations or evaluation scores. Do not modify repository files.