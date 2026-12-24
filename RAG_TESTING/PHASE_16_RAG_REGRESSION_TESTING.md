# PHASE_16_RAG_REGRESSION_TESTING.md

Act as a Senior RAG Regression QA Engineer.

Build a repeatable regression suite using approved test documents, queries and ground-truth evidence.

## Regression areas

1. Document ingestion.
2. Parsing and OCR.
3. Text preprocessing.
4. Chunking.
5. Embedding generation.
6. Vector storage.
7. Retrieval ranking.
8. Reranking.
9. Context assembly.
10. Answer generation.
11. Groundedness.
12. Citation correctness.
13. Security and access controls.
14. Latency and cost.

## Compare

- Current baseline versus new results.
- Retrieval metric changes.
- Answer quality changes.
- Citation changes.
- Model-version changes.
- Prompt-version changes.
- Chunking configuration changes.
- Embedding-model changes.

Separate expected nondeterministic variation from genuine regression.

## Required output

- Regression test suite specification.
- Baseline dataset and versioning plan.
- Before/after comparison.
- Failed regression cases.
- Severity and release risk.
- Recommended release gate.

Do not update baselines automatically. Baseline changes require human approval. Do not modify repository files.